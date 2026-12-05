#include "actorpool.h"
#include "../GUI/guiinterface.h"
#include "../ModelInfo/ModelUtil.h"
#include "../Core/Timer.h"
#include "../Core/Camera.h"
#include "../Collision/Collision.h"
#include "../Collision/ColLine.h"
#include "../Collision/ColSphere.h"
#include "../Collision/ColModel.h"
#include "../ModelInfo/ModelInfo.h"
#include "../Core/World.h"
#include "../Core/Pools.h"
#include "../Event/Events.h"
#include "../Scripts/ScriptState.h"
#include "../Weapons/WeaponInfo.h"
#include "../Maths/Maths.h"
#include "../Animation/AnimBlendAssociation.h"
#include "../Animation/AnimManager.h"
#include "../Peds/CivilianPed.h"
#include "../Peds/PedIntelligence.h"
#include "../Peds/Population.h"
#include "../Renderer/Streaming.h"
#include "../Task/TaskAnims.h"
#include "../Task/TaskBasic.h"
#include "../Task/TaskManager.h"

CActorPool::CActorPool()
{
    memset(m_Actors, 0, sizeof(m_Actors));
    for (int i = 0; i < MAX_ACTORS; i++)
        m_bActorSlotState[i] = false;
    m_iLastActorId = 0;
}

CActorPool::~CActorPool()
{
    for (int i = 0; i < MAX_ACTORS; i++)
        Delete((WORD)i);
}

void CActorPool::UpdateLastActorId()
{
    m_iLastActorId = 0;
    for (int i = 0; i < MAX_ACTORS; i++)
        if (m_bActorSlotState[i])
            m_iLastActorId = i;
}

bool CActorPool::New(NEW_ACTOR *pNewActor)
{
    WORD wActorID = pNewActor->wActorID;
    if (wActorID >= MAX_ACTORS)
        return false;
    if (m_bActorSlotState[wActorID])
    {
        if (pChatWindow)
            pChatWindow->AddDebugMessage("Warning: actor %u was not deleted", wActorID);
        Delete(wActorID);
    }
    if (!LoadModel(pNewActor->iSkinID))
        return false;

    CPed *pPed = CPed::CreateScriptActor(pNewActor->iSkinID, pNewActor->vecPos, pNewActor->fRotation);

    pPed->SetActorHealth(pNewActor->fHealth);
    pPed->SetActorProofs(pNewActor->bInvulnerable != 0);

    NetActor *pNet = &m_Actors[wActorID];
    pNet->pPed = pPed;
    pNet->iSkin = pNewActor->iSkinID;
    pNet->fHealth = pNewActor->fHealth;
    pNet->bInvulnerable = pNewActor->bInvulnerable != 0;

    m_bActorSlotState[wActorID] = true;
    UpdateLastActorId();
    return true;
}

bool CActorPool::Delete(WORD wActorID)
{
    if (wActorID >= MAX_ACTORS || !m_bActorSlotState[wActorID])
        return false;

    // CScriptState::RemoveThisPed, actors never sit in vehicles
    CPed *pPed = m_Actors[wActorID].pPed;
    if (pPed)
        CPed::DestroyScriptActor(pPed);
    memset(&m_Actors[wActorID], 0, sizeof(NetActor));
    m_bActorSlotState[wActorID] = false;
    UpdateLastActorId();
    return true;
}

WORD CActorPool::FindIDFromGtaPtr(CPed *pGtaPed)
{
    for (int i = 0; i <= m_iLastActorId; i++)
        if (m_bActorSlotState[i] && m_Actors[i].pPed == pGtaPed)
            return (WORD)i;
    return INVALID_ACTOR_ID;
}

// sa-mp's GameTestEntityLineSphere: the ray against a sphere round the entity's bound centre
static bool TestEntityLineSphere(const CVector &vecOrigin, const CVector &vecEnd, CEntity *pEntity, const CVector &vecCentre, float fScale)
{
    if (!pEntity->m_pRwObject)
        return false;
    CBaseModelInfo *pModel = CModelInfo::GetModelInfo(pEntity->m_nModelIndex);
    if (!pModel || !pModel->HasColModel())
        return false;
    float fBoundRadius = pModel->GetColModel().GetBoundSphere().m_fRadius;
    RwSphere cameraSphere;
    cameraSphere.center.x = vecCentre.x;
    cameraSphere.center.y = vecCentre.y;
    cameraSphere.center.z = vecCentre.z;
    cameraSphere.radius = fBoundRadius;
    if (RwCameraFrustumTestSphere(TheCamera.m_pRwCamera, &cameraSphere) == rwSPHEREOUTSIDE)
        return false;
    CColLine line(vecOrigin - vecCentre, vecEnd - vecCentre);
    double dRadius = fBoundRadius;
    if (dRadius < 0.5)
        dRadius = 0.5;
    if (dRadius < 1.0)
        dRadius *= 1.5;
    CColSphere sphere;
    sphere.Set((float)(dRadius * fScale), CVector(0.0f, 0.0f, 0.0f), 0, 0, 0);
    return CCollision::TestLineSphere(line, sphere);
}

// sa-mp's CActorPool::FindInRay: the nearest actor within maxCameraDistance whose bound sphere the ray crosses
WORD CActorPool::FindInRay(float fMaxCameraDistance, const CVector &vecOrigin, const CVector &vecEnd)
{
    float fClosest = 100000.0f;
    WORD wSelected = INVALID_ACTOR_ID;
    for (int i = 0; i <= m_iLastActorId; i++)
    {
        CPed *pPed = GetAt((WORD)i);
        if (!pPed || !pPed->m_pRwObject)
            continue;
        if (!((pPed->GetPosition() - TheCamera.GetPosition()).Magnitude() < fMaxCameraDistance))
            continue;
        CVector vecCentre;
        pPed->GetBoundCentre(vecCentre);
        if (!TestEntityLineSphere(vecOrigin, vecEnd, pPed, vecCentre, 1.5f))
            continue;
        float fDistance = (pPed->GetPosition() - vecOrigin).Magnitude();
        if (fDistance < fClosest)
        {
            fClosest = fDistance;
            wSelected = (WORD)i;
        }
    }
    return wSelected;
}

void CActorPool::ApplyAnimation(WORD wActorID, const char *szAnimLib, const char *szAnimName, float fDelta, bool bLoop, bool bLockX, bool bLockY, bool bFreeze, int iTime)
{
    CPed *pPed = GetAt(wActorID);
    if (pPed)
        pPed->ApplyScriptAnimation(szAnimLib, szAnimName, fDelta, bLoop, bLockX, bLockY, bFreeze, iTime);
}

void CActorPool::ClearAnimations(WORD wActorID)
{
    CPed *pPed = GetAt(wActorID);
    if (!pPed)
        return;
    // COMMAND_CLEAR_CHAR_TASKS_IMMEDIATELY
    pPed->GetPedIntelligence()->FlushImmediately(true);
}

void CActorPool::SetFacingAngle(WORD wActorID, float fAngle)
{
    CPed *pPed = GetAt(wActorID);
    if (!pPed)
        return;
    // as sa-mp's CActor::SetRotation: only the desired heading, the ped turns to it; outside 0..360 is 0
    float fRad;
    if (fAngle > 360.0f || fAngle < 0.0f)
        fRad = 0.0f;
    else if (fAngle > 180.0f)
        fRad = -(PI - (fAngle - 180.0f) * PI / 180.0f);
    else
        fRad = fAngle * PI / 180.0f;
    pPed->m_fDesiredHeading = fRad;
}

void CActorPool::SetPos(WORD wActorID, CVector vecPos)
{
    CPed *pPed = GetAt(wActorID);
    if (pPed)
        pPed->TeleportTo(vecPos);
}

void CActorPool::SetHealth(WORD wActorID, float fHealth)
{
    NetActor *pNet = GetNetActor(wActorID);
    if (!pNet || !pNet->pPed)
        return;
    pNet->fHealth = fHealth;
    pNet->pPed->SetActorHealth(fHealth);
}
