#include "actorpool.h"

#include "../Animation/AnimBlendAssociation.h"
#include "../Animation/AnimManager.h"
#include "../Collision/ColLine.h"
#include "../Collision/ColModel.h"
#include "../Collision/ColSphere.h"
#include "../Collision/Collision.h"
#include "../Core/Camera.h"
#include "../Core/Pools.h"
#include "../Core/Timer.h"
#include "../Core/World.h"
#include "../Event/Events.h"
#include "../GUI/gui.h"
#include "../Maths/Maths.h"
#include "../ModelInfo/ModelInfo.h"
#include "../ModelInfo/ModelUtil.h"
#include "../Peds/CivilianPed.h"
#include "../Peds/PedIntelligence.h"
#include "../Peds/Population.h"
#include "../Renderer/Streaming.h"
#include "../Scripts/ScriptState.h"
#include "../Task/TaskAnims.h"
#include "../Task/TaskBasic.h"
#include "../Task/TaskManager.h"
#include "../Weapons/WeaponInfo.h"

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
        Delete((uint16)i);
}

void CActorPool::UpdateLastActorId()
{
    m_iLastActorId = 0;
    for (int i = 0; i < MAX_ACTORS; i++)
        if (m_bActorSlotState[i])
            m_iLastActorId = i;
}

bool CActorPool::New(NEW_ACTOR* pNewActor)
{
    uint16 wActorID = pNewActor->wActorID;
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

    CPed* pPed = CPed::CreateScriptActor(pNewActor->iSkinID, pNewActor->vecPos, pNewActor->fRotation);

    pPed->SetActorHealth(pNewActor->fHealth);
    pPed->SetActorProofs(pNewActor->bInvulnerable != 0);

    NetActor* pNet = &m_Actors[wActorID];
    pNet->pPed = pPed;
    pNet->iSkin = pNewActor->iSkinID;
    pNet->fHealth = pNewActor->fHealth;
    pNet->bInvulnerable = pNewActor->bInvulnerable != 0;

    m_bActorSlotState[wActorID] = true;
    UpdateLastActorId();
    return true;
}

bool CActorPool::Delete(uint16 wActorID)
{
    if (wActorID >= MAX_ACTORS || !m_bActorSlotState[wActorID])
        return false;

    // CScriptState::RemoveThisPed, actors never sit in vehicles
    CPed* pPed = m_Actors[wActorID].pPed;
    if (pPed)
        CPed::DestroyScriptActor(pPed);
    memset(&m_Actors[wActorID], 0, sizeof(NetActor));
    m_bActorSlotState[wActorID] = false;
    UpdateLastActorId();
    return true;
}

uint16 CActorPool::FindIDFromGtaPtr(CPed* pGtaPed)
{
    for (int i = 0; i <= m_iLastActorId; i++)
        if (m_bActorSlotState[i] && m_Actors[i].pPed == pGtaPed)
            return (uint16)i;
    return INVALID_ACTOR_ID;
}

// sa-mp's GameTestEntityLineSphere: the ray against a sphere round the entity's bound centre
static bool TestEntityLineSphere(const CVector& vecOrigin, const CVector& vecEnd, CEntity* pEntity, const CVector& vecCentre, float fScale)
{
    if (!pEntity->m_pRwObject)
        return false;
    CBaseModelInfo* pModel = CModelInfo::GetModelInfo(pEntity->m_nModelIndex);
    if (!pModel || !pModel->HasColModel())
        return false;
    float fBoundRadius = pModel->GetColModel().GetBoundSphere().m_fRadius;
    rw::Sphere cameraSphere;
    cameraSphere.center.x = vecCentre.x;
    cameraSphere.center.y = vecCentre.y;
    cameraSphere.center.z = vecCentre.z;
    cameraSphere.radius = fBoundRadius;
    if (TheCamera.m_pRwCamera->frustumTestSphere(&cameraSphere) == rw::Camera::SPHEREOUTSIDE)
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

void CActorPool::ApplyAnimation(uint16 wActorID, const char* szAnimLib, const char* szAnimName, float fDelta, bool bLoop, bool bLockX, bool bLockY, bool bFreeze, int iTime)
{
    CPed* pPed = GetAt(wActorID);
    if (pPed)
        pPed->ApplyScriptAnimation(szAnimLib, szAnimName, fDelta, bLoop, bLockX, bLockY, bFreeze, iTime);
}

void CActorPool::ClearAnimations(uint16 wActorID)
{
    CPed* pPed = GetAt(wActorID);
    if (!pPed)
        return;
    pPed->ClearTasksImmediately();
}

void CActorPool::SetFacingAngle(uint16 wActorID, float fAngle)
{
    CPed* pPed = GetAt(wActorID);
    if (!pPed)
        return;
    pPed->SetActorRotation(fAngle);
}

void CActorPool::SetPos(uint16 wActorID, CVector vecPos)
{
    CPed* pPed = GetAt(wActorID);
    if (pPed)
        pPed->TeleportTo(vecPos);
}

void CActorPool::SetHealth(uint16 wActorID, float fHealth)
{
    NetActor* pNet = GetNetActor(wActorID);
    if (!pNet || !pNet->pPed)
        return;
    pNet->fHealth = fHealth;
    pNet->pPed->SetActorHealth(fHealth);
}
