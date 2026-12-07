// Ped.h, TaskGoTo.h and Events.h ahead of TaskGangs.h's bodies, placed by the original's layout, not Android's list
// (which has TaskGangs.h first): the original's copies run CPhysical::ApplyTurnForce (65da70),
// CTaskSimpleGoTo::GetTargetRadius (65dae0), CEventLeanOnVehicle's and CEventPassObject's (65daf0-65de20), then
// CTaskComplexProstituteSolicit::SetHadEnough (65de30)
#include "TaskGangs.h"

#include "../Animation/AnimBlendAssociation.h"
#include "../Animation/AnimManager.h"
#include "../Animation/RpAnimBlend.h"
#include "../Audio/AEPedSpeechAudioEntity.h"
#include "../Audio/PC/GameAudioEvents.h"
#include "../Audio/PC/GlobalSpeechContexts.h"
#include "../Collision/ColModel.h"
#include "../Collision/ColPoint.h"
#include "../Collision/Collision.h"
#include "../Control/gamelogic.h"
#include "../Core/Camera.h"
#include "../Core/Entity.h"
#include "../Core/General.h"
#include "../Core/ModelIds.h"
#include "../Core/ModelIndices.h"
#include "../Core/Pad.h"
#include "../Core/Physical.h"
#include "../Core/Placeable.h"
#include "../Core/Stats.h"
#include "../Core/Timer.h"
#include "../Core/Wanted.h"
#include "../Core/World.h"
#include "../Core/player.h"
#include "../Effects/fxManager.h"
#include "../Effects/fxSystem.h"
#include "../Event/Events.h"
#include "../Maths/Maths.h"
#include "../ModelInfo/ModelInfo.h"
#include "../ModelInfo/VehicleModelInfo.h"
#include "../Peds/Ped.h"
#include "../Peds/PedIntelligence.h"
#include "../Peds/PedType.h"
#include "../Peds/PlayerPed.h"
#include "../Peds/pedplacement.h"
#include "../Ragdoll/IKChain.h"
#include "../Renderer/HierarchyIds.h"
#include "../Renderer/Streaming.h"
#include "../Text/messages.h"
#include "../Text/text.h"
#include "../Vehicles/Vehicle.h"
#include "TaskAnims.h"
#include "TaskAttack.h"
#include "TaskBasic.h"
#include "TaskCar.h"
#include "TaskCarUtils.h"
#include "TaskFlee.h"
#include "TaskGoTo.h"
#include "TaskManager.h"
#include "TaskPartner.h"
#include "TaskSecondary.h"
#include "TaskSeekEntity.h"

// 0x2c bytes

///////////////////////////////////////////////////////////////////////////////
// CTaskComplexGangFollower


///////////////////////////////////////////////////////////////////////////////
// CTaskComplexProstituteSolicit


///////////////////////////////////////////////////////////////////////////////
// CTaskComplexGangLeader

///////////////////////////////////////////////////////////////////////////////
// CTaskSimpleGoToPointFine

CTaskSimpleGoToPointFine::CTaskSimpleGoToPointFine(float moveBlendRatio, CVector targetPos, float targetRadius, CEntity* pEntityWhichMayObscureWaypoint) :
    CTaskSimpleGoTo(PEDMOVE_WALK, targetPos, targetRadius)
{
    m_moveBlendRatio = moveBlendRatio;
}

CTaskSimpleGoToPointFine::~CTaskSimpleGoToPointFine() {}

bool CTaskSimpleGoToPointFine::MakeAbortable(CPed* pPed, const int iPriority, const CEvent* pEvent)
{
    QuitIK(pPed);
    Finish(pPed);
    return true;
}

void CTaskSimpleGoToPointFine::Finish(CPed* pPed)
{
    pPed->SetMoveState(PEDMOVE_STILL);
    pPed->SetMoveAnim();
    pPed->SetMoveState((eMoveState)m_iMoveState);
    pPed->SetMoveAnim();
}

bool CTaskSimpleGoToPointFine::ProcessPed(CPed* pPed)
{
    CVector pedToTarget = m_vTarget - pPed->GetPosition();
    pedToTarget.z = 0.0f;
    float distToTargetSq = pedToTarget.MagnitudeSqr();
    if (distToTargetSq <= m_fTargetRadius * m_fTargetRadius)
    {
        QuitIK(pPed);
        Finish(pPed);
        return true;
    }
    if (HasCircledTarget(pPed))
    {
        QuitIK(pPed);
        Finish(pPed);
        return true;
    }

    SetBlendedMoveAnim(pPed);
    float heading = CGeneral::GetRadianAngleBetweenPoints(pedToTarget.x, pedToTarget.y, 0.0f, 0.0f);
    heading = CGeneral::LimitRadianAngle(heading);
    pPed->SetDesiredHeading(heading);
    SetUpIK(pPed);
    return false;
}

float CTaskSimpleGoToPointFine::BaseRatio(eMoveState movestate)
{
    switch (movestate)
    {
        case PEDMOVE_NONE:
            return 0.0f;
        case PEDMOVE_WALK:
            return 1.0f;
        case PEDMOVE_RUN:
            return 2.0f;
        case PEDMOVE_SPRINT:
            return 3.0f;
        default:
            return 0.0f;
    }
}

void CTaskSimpleGoToPointFine::SetBlendedMoveAnim(CPed* pPed)
{
    CAnimBlendAssociation* pIdle = RpAnimBlendClumpGetAssociation((rw::Clump*)pPed->m_pRwObject, ANIM_STD_IDLE);
    CAnimBlendAssociation* pWalk = RpAnimBlendClumpGetAssociation((rw::Clump*)pPed->m_pRwObject, ANIM_STD_WALK);
    CAnimBlendAssociation* pRun = RpAnimBlendClumpGetAssociation((rw::Clump*)pPed->m_pRwObject, ANIM_STD_RUN);
    CAnimBlendAssociation* pSprint = RpAnimBlendClumpGetAssociation((rw::Clump*)pPed->m_pRwObject, ANIM_STD_RUNFAST);
    CAnimBlendAssociation* pIdleTired = RpAnimBlendClumpGetAssociation((rw::Clump*)pPed->m_pRwObject, ANIM_STD_IDLE_TIRED);

    if (pPed->m_nPedFlags.bIsDucking)
    {
        if (pPed->GetPedIntelligence()->GetTaskDuck(false))
        {
            float fSpeed = m_moveBlendRatio * 0.5f;
            if (fSpeed > 1.0f)
                fSpeed = 1.0f;
            pPed->GetPedIntelligence()->GetTaskDuck(false)->ControlDuckMove(CVector2D(0.0f, -fSpeed));
            return;
        }
    }

    if (pPed->m_nPedFlags.bResetWalkAnims)
    {
        if (pWalk)
            pWalk->SetCurrentTime(0.0f);
        if (pRun)
            pRun->SetCurrentTime(0.0f);
        if (pSprint)
            pSprint->SetCurrentTime(0.0f);
        pPed->m_nPedFlags.bResetWalkAnims = false;
    }

    if (m_moveBlendRatio == 0.0f)
    {
        if (!pIdle)
            pIdle = CAnimManager::BlendAnimation((rw::Clump*)pPed->m_pRwObject, pPed->m_motionAnimGroup, ANIM_STD_IDLE, 4.0f);
        if (pWalk)
            delete pWalk;
        if (pRun)
            delete pRun;
        if (pSprint)
            delete pSprint;
        pPed->m_eMoveState = PEDMOVE_STILL;
        m_iMoveState = PEDMOVE_STILL;
    }
    else
    {
        if (pIdle)
        {
            if (pWalk)
                pWalk->SetCurrentTime(0.0f);
            if (pRun)
                pRun->SetCurrentTime(0.0f);
            delete pIdle;
        }

        if (pIdleTired)
        {
            pIdleTired->SetBlendDelta(-4.0f);
            delete pIdleTired;
        }

        if (m_moveBlendRatio <= 1.0)
        {
            if (!pWalk)
            {
                pWalk = CAnimManager::AddAnimation((rw::Clump*)pPed->m_pRwObject, pPed->m_motionAnimGroup, ANIM_STD_WALK);
                pWalk->SetBlendAmount(0.0f);
                pWalk->SetSpeed(1.0f);
            }
            pWalk->SetFlag(ABA_FLAG_ISPLAYING);
            pWalk->SetBlendAmount(1.0f);
            pWalk->SetBlendDelta(0.0f);
            if (pRun)
                delete pRun;
            if (pSprint)
                delete pSprint;
            pPed->SetMoveState(PEDMOVE_WALK);
            pPed->m_eMoveStateAnim = PEDMOVE_WALK;
            m_iMoveState = PEDMOVE_WALK;
        }
        else if (m_moveBlendRatio <= 2.0)
        {
            if (!pWalk)
            {
                pWalk = CAnimManager::AddAnimation((rw::Clump*)pPed->m_pRwObject, pPed->m_motionAnimGroup, ANIM_STD_WALK);
                pWalk->SetBlendAmount(0.0f);
                pWalk->SetSpeed(1.0f);
            }
            pWalk->SetFlag(ABA_FLAG_ISPLAYING);
            pWalk->SetBlendAmount(2.0f - m_moveBlendRatio);
            pWalk->SetBlendDelta(0.0f);
            if (!pRun)
            {
                pRun = CAnimManager::AddAnimation((rw::Clump*)pPed->m_pRwObject, pPed->m_motionAnimGroup, ANIM_STD_RUN);
                pRun->SetBlendAmount(0.0f);
                pRun->SetSpeed(1.0f);
            }
            pRun->SetFlag(ABA_FLAG_ISPLAYING);
            pRun->SetBlendAmount(m_moveBlendRatio - 1.0f);
            pRun->SetBlendDelta(0.0f);
            if (pSprint)
                delete pSprint;
            pPed->SetMoveState(PEDMOVE_RUN);
            pPed->m_eMoveStateAnim = PEDMOVE_RUN;
            m_iMoveState = PEDMOVE_RUN;
        }
        else if (m_moveBlendRatio <= 3.0)
        {
            if (pWalk)
                delete pWalk;
            if (!pRun)
            {
                pRun = CAnimManager::AddAnimation((rw::Clump*)pPed->m_pRwObject, pPed->m_motionAnimGroup, ANIM_STD_RUN);
                pRun->SetBlendAmount(0.0f);
                pRun->SetSpeed(1.0f);
            }
            pRun->SetFlag(ABA_FLAG_ISPLAYING);
            pRun->SetBlendAmount(3.0f - m_moveBlendRatio);
            pRun->SetBlendDelta(0.0f);
            if (!pSprint)
            {
                pSprint = CAnimManager::AddAnimation((rw::Clump*)pPed->m_pRwObject, pPed->m_motionAnimGroup, ANIM_STD_RUNFAST);
                pSprint->SetBlendAmount(0.0f);
                pSprint->SetSpeed(1.0f);
            }
            pSprint->SetFlag(ABA_FLAG_ISPLAYING);
            pSprint->SetBlendAmount(m_moveBlendRatio - 2.0f);
            pSprint->SetBlendDelta(0.0f);
            pPed->SetMoveState(PEDMOVE_SPRINT);
            pPed->m_eMoveStateAnim = PEDMOVE_SPRINT;
            m_iMoveState = PEDMOVE_SPRINT;
        }
    }
}

void CTaskSimpleGoToPointFine::SetTargetPos(CVector targetPos)
{
    SetTarget(targetPos, CTaskSimpleGoTo::ms_fTargetRadius, false);
}

void CTaskSimpleGoToPointFine::SetMoveRatio(float moveRatio)
{
    m_moveBlendRatio = moveRatio;
}

///////////////////////////////////////////////////////////////////////////////
// CTaskComplexTrackEntity

///////////////////////////////////////////////////////////////////////////////
// CTaskGangHassleVehicle

///////////////////////////////////////////////////////////////////////////////
// CTaskGangHasslePed

///////////////////////////////////////////////////////////////////////////////
// CTaskComplexStareAtPed

///////////////////////////////////////////////////////////////////////////////
// CTaskSimpleDoHandSignal

///////////////////////////////////////////////////////////////////////////////
// CTaskComplexSignalAtPed

///////////////////////////////////////////////////////////////////////////////
// CTaskGoToVehicleAndLean

///////////////////////////////////////////////////////////////////////////////
// CTaskLeanOnVehicle

///////////////////////////////////////////////////////////////////////////////
// CTaskComplexPassObject
