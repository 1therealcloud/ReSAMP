#include "TaskFlee.h"

#include "../Audio/PC/GlobalSpeechContexts.h"
#include "../Core/General.h"
#include "../Core/Timer.h"
#include "../Event/EventGroup.h"
#include "../Event/Events.h"
#include "../ModelInfo/ModelInfo.h"
#include "../Peds/Ped.h"
#include "../Peds/PedIntelligence.h"
#include "../Ragdoll/IKChain.h"
#include "../Vehicles/Vehicle.h"
#include "../Weapons/WeaponInfo.h"
#include "TaskAnims.h"
#include "TaskAttack.h"
#include "TaskBasic.h"
#include "TaskCar.h"
#include "TaskCarUtils.h"
#include "TaskManager.h"

CTaskComplexWanderFlee::CTaskComplexWanderFlee(const int iMoveState, const uint8 iDir) : CTaskComplexWander(iMoveState, iDir, false, CTaskComplexWander::ms_fTargetRadius) {}

CTaskComplexWanderFlee::~CTaskComplexWanderFlee() {}

CTask* CTaskComplexWanderFlee::ControlSubTask(CPed* pPed)
{
    return CTaskComplexWander::ControlSubTask(pPed);
}

const float CTaskComplexFleePoint::ms_fSafeDistance = 60.0f;
const int CTaskComplexFleePoint::ms_iFleeTime = 1000000;
const float CTaskComplexFleePoint::ms_fThetaRange = 0.33f;
const float CTaskComplexFleePoint::ms_fMinDist = 3.0f;
const float CTaskComplexFleePoint::ms_fMaxDist = 6.0f;
const int CTaskComplexFleePoint::ms_iRecoveryTime = 2000;

CTaskComplexFleePoint::CTaskComplexFleePoint(const CVector& vFleePos, const bool bScream, const float fSafeDistance, const int iFleeTime) :
    CTaskComplex(), m_vFleePos(vFleePos), m_bScream(bScream), m_fSafeDistance(fSafeDistance), m_timer(), m_iFleeTime(iFleeTime), m_bNewFleePoint(false)
{
    if (m_iFleeTime != -1)
        m_timer.Set(CTimer::GetTimeInMilliseconds(), m_iFleeTime);
}

CTaskComplexFleePoint::~CTaskComplexFleePoint() {}

bool CTaskComplexFleePoint::MakeAbortable(CPed* pPed, const int iPriority, const CEvent* pEvent)
{
    if (iPriority == ABORT_PRIORITY_LEISURE)
    {
        m_iFleeTime = -1;
        m_timer.Set(CTimer::GetTimeInMilliseconds(), m_iFleeTime);
    }
    return m_pSubTask->MakeAbortable(pPed, iPriority, pEvent);
}

CTask* CTaskComplexFleePoint::CreateFirstSubTask(CPed* pPed)
{
    if (pPed->m_nPedFlags.bInVehicle && pPed->m_pMyVehicle)
        return CreateSubTask(CTaskTypes::TASK_COMPLEX_LEAVE_ANY_CAR);
    ComputeTargetPoint(pPed);
    return CreateSubTask(CTaskTypes::TASK_SIMPLE_GO_TO_POINT);
}

CTask* CTaskComplexFleePoint::CreateNextSubTask(CPed* pPed)
{
    CTask* pSubTask = NULL;
    const int iType = m_pSubTask->GetTaskType();
    switch (m_pSubTask->GetTaskType())
    {
        case CTaskTypes::TASK_COMPLEX_LEAVE_ANY_CAR:
            ComputeTargetPoint(pPed);
            pSubTask = CreateSubTask(CTaskTypes::TASK_SIMPLE_GO_TO_POINT);
            break;
        case CTaskTypes::TASK_COMPLEX_SEQUENCE:
            pSubTask = CreateSubTask(CTaskTypes::TASK_FINISHED);
            break;
        case CTaskTypes::TASK_COMPLEX_GO_TO_POINT_AND_STAND_STILL:
            pSubTask = CreateSubTask(CTaskTypes::TASK_COMPLEX_SEQUENCE);
            break;
        case CTaskTypes::TASK_SIMPLE_GO_TO_POINT:
        {
            ComputeTargetPoint(pPed);
            CVector vDir;
            vDir.FromSubtract(m_vTargetPoint, m_vFleePos);
            if (vDir.MagnitudeSqr() > m_fSafeDistance * m_fSafeDistance)
                pSubTask = CreateSubTask(CTaskTypes::TASK_COMPLEX_GO_TO_POINT_AND_STAND_STILL);
            else
                pSubTask = CreateSubTask(CTaskTypes::TASK_SIMPLE_GO_TO_POINT);
            break;
        }
    }
    return pSubTask;
}

CTask* CTaskComplexFleePoint::CreateSubTask(const int iSubTaskType)
{
    CTask* pSubTask = NULL;
    switch (iSubTaskType)
    {
        case CTaskTypes::TASK_COMPLEX_LEAVE_ANY_CAR:
            pSubTask = new CTaskComplexLeaveAnyCar(0, true, false);
            break;
        case CTaskTypes::TASK_SIMPLE_GO_TO_POINT:
            pSubTask = new CTaskSimpleGoToPoint(PEDMOVE_SPRINT, m_vTargetPoint, CTaskSimpleGoTo::ms_fTargetRadius, false, false);
            break;
        case CTaskTypes::TASK_COMPLEX_GO_TO_POINT_AND_STAND_STILL:
            pSubTask = new CTaskComplexGoToPointAndStandStill(PEDMOVE_SPRINT, m_vTargetPoint, CTaskComplexGoToPointAndStandStill::ms_fTargetRadius,
                                                              CTaskComplexGoToPointAndStandStill::ms_fSlowDownDistance, false, false);
            break;
        case CTaskTypes::TASK_COMPLEX_SEQUENCE:
        {
            CTaskComplexSequence* pTaskSeq = new CTaskComplexSequence();
            pTaskSeq->AddTask(new CTaskSimpleRunAnim(ANIM_STD_PED, ANIM_STD_LOOK, 4.0f, false));
            pTaskSeq->AddTask(new CTaskSimpleTired(ms_iRecoveryTime));
            pSubTask = pTaskSeq;
            break;
        }
        case CTaskTypes::TASK_FINISHED:
            pSubTask = NULL;
            break;
    }
    return pSubTask;
}

CTask* CTaskComplexFleePoint::ControlSubTask(CPed* pPed)
{
    CTask* pReturnTask = m_pSubTask;
    if (m_pSubTask->GetTaskType() == CTaskTypes::TASK_SIMPLE_GO_TO_POINT || m_pSubTask->GetTaskType() == CTaskTypes::TASK_COMPLEX_GO_TO_POINT_AND_STAND_STILL)
    {
        if (m_bScream)
            pPed->Say(CONTEXT_GLOBAL_PAIN_PANIC, 0, 0.1f, false, false, false);
        if (m_bNewFleePoint)
        {
            m_bNewFleePoint = false;
            m_timer.Set(CTimer::GetTimeInMilliseconds(), m_iFleeTime);
            pReturnTask = CreateFirstSubTask(pPed);
        }
        else if (m_timer.IsSet() && m_timer.IsOutOfTime())
            pReturnTask = CreateSubTask(CTaskTypes::TASK_COMPLEX_SEQUENCE);
        if (!g_ikChainMan.IsLooking(pPed) && CGeneral::GetRandomNumberInRange(0, 100) <= FLEE_LOOK_BACK_CHANCE)
            g_ikChainMan.LookAt("TaskFleePoint", pPed, NULL, FLEE_LOOK_BACK_TIME, -1, &m_vFleePos, false, LOOK_AT_DEFAULT_SPEED, LOOK_AT_DEFAULT_BLEND_TIME,
                                LOOK_AT_DEFAULT_PRIORITY, false);
    }
    else
    {
        if (g_ikChainMan.IsLooking(pPed))
            g_ikChainMan.AbortLookAt(pPed);
        pReturnTask = m_pSubTask;
    }
    return pReturnTask;
}

void CTaskComplexFleePoint::SetFleePosition(const CVector& vFleePos, const float fSafeDistance, const bool bScream)
{
    if (m_vFleePos != vFleePos || m_fSafeDistance != fSafeDistance)
    {
        m_vFleePos = vFleePos;
        m_fSafeDistance = fSafeDistance;
        m_bNewFleePoint = true;
    }
    m_bScream = bScream;
}

void CTaskComplexFleePoint::ComputeTargetPoint(const CPed* pPed)
{
    CVector w;
    w.FromSubtract(pPed->GetPosition(), m_vFleePos);
    w.z = 0.0f;
    w.Normalise();
    const float fTheta = CGeneral::GetRandomNumberInRange(-ms_fThetaRange, ms_fThetaRange);
    const float fCosTheta = CMaths::Cos(fTheta);
    const float fSinTheta = CMaths::Sin(fTheta);
    const float fDist = CGeneral::GetRandomNumberInRange(ms_fMinDist, ms_fMaxDist);
    CVector wprime;
    wprime.x = fDist * (fCosTheta * w.x + fSinTheta * w.y);
    wprime.y = fDist * (fCosTheta * w.x - fSinTheta * w.y);
    wprime.z = 0.0f;
    m_vTargetPoint.FromAdd(pPed->GetPosition(), wprime);
}


CTaskComplexSmartFleePoint::CTaskComplexSmartFleePoint(const CVector& vFleePos, const bool bScream, const float fSafeDistance, const int iFleeTime) :
    CTaskComplex(), m_vFleePos(vFleePos), m_bScream(bScream), m_fSafeDistance(fSafeDistance), m_timer(), m_iFleeTime(iFleeTime), m_iFleeDir(0), m_bNewFleePoint(false),
    m_iMoveState(PEDMOVE_SPRINT)
{
    if (m_iFleeTime != -1)
        m_timer.Set(CTimer::GetTimeInMilliseconds(), m_iFleeTime);
}

CTaskComplexSmartFleePoint::~CTaskComplexSmartFleePoint() {}

const float CTaskComplexSmartFleePoint::ms_fSafeDistance = CTaskComplexFleePoint::ms_fSafeDistance;
const int CTaskComplexSmartFleePoint::ms_iFleeTime = 1000000;
const int CTaskComplexSmartFleePoint::ms_iRecoveryTime = 2000;

bool CTaskComplexSmartFleePoint::MakeAbortable(CPed* pPed, const int iPriority, const CEvent* pEvent)
{
    if (iPriority == ABORT_PRIORITY_LEISURE)
    {
        m_iFleeTime = -1;
        m_timer.Set(CTimer::GetTimeInMilliseconds(), m_iFleeTime);
    }
    return m_pSubTask->MakeAbortable(pPed, iPriority, pEvent);
}

void CTaskComplexSmartFleePoint::SetDefaultTaskWanderDir(CPed* pPed) const
{
    CTask* pTaskDefault = pPed->GetPedIntelligence()->GetTaskDefault();
    if (pTaskDefault && pTaskDefault->GetTaskType() == CTaskTypes::TASK_COMPLEX_WANDER)
        ((CTaskComplexWander*)pTaskDefault)->ContinueFrom(*(CTaskComplexWander*)m_pSubTask);
}

uint8 CTaskComplexSmartFleePoint::ComputeFleeDir(CPed* pPed) const
{
    uint8 iFleeDir; // unused
    return CGeneral::GetNodeHeadingFromVector(pPed->GetPosition().x - m_vFleePos.x, pPed->GetPosition().y - m_vFleePos.y);
}

CTask* CTaskComplexSmartFleePoint::CreateSubTask(const int iSubTaskType, CPed* pPed)
{
    CTask* pSubTask = NULL;
    switch (iSubTaskType)
    {
        case CTaskTypes::TASK_COMPLEX_LEAVE_ANY_CAR:
            pSubTask = new CTaskComplexLeaveAnyCar(0, false, true);
            break;
        case CTaskTypes::TASK_COMPLEX_WANDER:
            pSubTask = new CTaskComplexWanderFlee(m_iMoveState, m_iFleeDir);
            break;
        case CTaskTypes::TASK_SIMPLE_STAND_STILL:
            SetDefaultTaskWanderDir(pPed);
            pSubTask = new CTaskSimpleStandStill(0, false, false, 8.0f);
            break;
        case CTaskTypes::TASK_COMPLEX_SEQUENCE:
            if (m_iMoveState == PEDMOVE_RUN)
            {
                CTaskComplexSequence* pTaskSeq = new CTaskComplexSequence();
                pTaskSeq->AddTask(new CTaskSimpleRunAnim(ANIM_STD_PED, ANIM_STD_LOOK, 4.0f, false));
                pTaskSeq->AddTask(new CTaskSimpleTired(ms_iRecoveryTime));
                pSubTask = pTaskSeq;
            }
            else
                pSubTask = NULL;
            break;
        case CTaskTypes::TASK_FINISHED:
            pSubTask = NULL;
            break;
    }
    return pSubTask;
}

CTask* CTaskComplexSmartFleePoint::CreateNextSubTask(CPed* pPed)
{
    CTask* pNextSubTask = NULL;
    switch (m_pSubTask->GetTaskType())
    {
        case CTaskTypes::TASK_COMPLEX_LEAVE_ANY_CAR:
            m_iFleeDir = ComputeFleeDir(pPed);
            pNextSubTask = CreateSubTask(CTaskTypes::TASK_COMPLEX_WANDER, pPed);
            break;
        case CTaskTypes::TASK_SIMPLE_STAND_STILL:
            pNextSubTask = CreateSubTask(CTaskTypes::TASK_COMPLEX_SEQUENCE, pPed);
            break;
        case CTaskTypes::TASK_COMPLEX_SEQUENCE:
            pNextSubTask = CreateSubTask(CTaskTypes::TASK_FINISHED, pPed);
            break;
    }
    return pNextSubTask;
}

CTask* CTaskComplexSmartFleePoint::CreateFirstSubTask(CPed* pPed)
{
    m_vStartPos = pPed->GetPosition();
    if (pPed->m_nPedFlags.bInVehicle && pPed->m_pMyVehicle)
        return CreateSubTask(CTaskTypes::TASK_COMPLEX_LEAVE_ANY_CAR, pPed);
    m_iFleeDir = ComputeFleeDir(pPed);
    return CreateSubTask(CTaskTypes::TASK_COMPLEX_WANDER, pPed);
}

CTask* CTaskComplexSmartFleePoint::ControlSubTask(CPed* pPed)
{
    CTask* pReturnTask = m_pSubTask;
    if (m_pSubTask->GetTaskType() == CTaskTypes::TASK_COMPLEX_WANDER)
    {
        if (m_bScream)
            pPed->Say(CONTEXT_GLOBAL_PAIN_PANIC, 0, 0.1f, false, false, false);
        CTaskComplexWander* pTaskWander = (CTaskComplexWander*)m_pSubTask;
        pTaskWander->SetMoveState(m_iMoveState);
        if (m_bNewFleePoint)
        {
            m_bNewFleePoint = false;
            if (m_timer.IsSet())
                m_timer.AddTime(m_iFleeTime);
            const uint8 iNewFleeDir = ComputeFleeDir(pPed);
            if (m_iFleeDir != iNewFleeDir)
            {
                m_iFleeDir = iNewFleeDir;
                pTaskWander->SetDir(iNewFleeDir);
                pReturnTask = m_pSubTask;
            }
            else
                pReturnTask = m_pSubTask;
        }
        else if (m_timer.IsSet() && m_timer.IsOutOfTime())
            pReturnTask = CreateSubTask(CTaskTypes::TASK_SIMPLE_STAND_STILL, pPed);
        else
        {
            CVector vDiff;
            vDiff.FromSubtract(m_vFleePos, pPed->GetPosition());
            if (vDiff.MagnitudeSqr() > m_fSafeDistance * m_fSafeDistance)
            {
                vDiff.FromSubtract(m_vStartPos, pPed->GetPosition());
                if (vDiff.MagnitudeSqr() > m_fSafeDistance * m_fSafeDistance)
                    pReturnTask = CreateSubTask(CTaskTypes::TASK_SIMPLE_STAND_STILL, pPed);
            }
            else
                pReturnTask = m_pSubTask;
        }
        if (m_iMoveState == PEDMOVE_RUN && !g_ikChainMan.IsLooking(pPed) && CGeneral::GetRandomNumberInRange(0, 100) <= FLEE_LOOK_BACK_CHANCE)
            g_ikChainMan.LookAt("TaskSmartFleePoint", pPed, NULL, FLEE_LOOK_BACK_TIME, -1, &m_vFleePos, false, LOOK_AT_DEFAULT_SPEED, LOOK_AT_DEFAULT_BLEND_TIME,
                                LOOK_AT_DEFAULT_PRIORITY, false);
    }
    else
    {
        if (g_ikChainMan.IsLooking(pPed))
            g_ikChainMan.AbortLookAt(pPed);
        pReturnTask = m_pSubTask;
    }
    return pReturnTask;
}

void CTaskComplexSmartFleePoint::SetFleePosition(const CVector& vFleePos, const float fSafeDistance, const bool bScream)
{
    if (m_vFleePos != vFleePos || m_fSafeDistance != fSafeDistance)
    {
        m_vFleePos = vFleePos;
        m_fSafeDistance = fSafeDistance;
        m_bNewFleePoint = true;
    }
    m_bScream = bScream;
}

CTaskComplexSmartFleeEntity::CTaskComplexSmartFleeEntity(CEntity* pFleeEntity, const bool bScream, const float fSafeDistance, const int iFleeTime, const int iEntityPosCheckPeriod,
                                                         const float fEntityPosChangeThreshold) :
    CTaskComplex(), m_pFleeEntity(pFleeEntity), m_bScream(bScream), m_fSafeDistance(fSafeDistance), m_timer(), m_iFleeTime(iFleeTime),
    m_iEntityPosCheckPeriod(iEntityPosCheckPeriod), m_fEntityPosChangeThreshold(fEntityPosChangeThreshold), m_iMoveState(PEDMOVE_SPRINT)
{
    if (m_pFleeEntity)
        REGISTER_REFERENCE(m_pFleeEntity, &m_pFleeEntity);
}

CTaskComplexSmartFleeEntity::~CTaskComplexSmartFleeEntity()
{
    if (m_pFleeEntity)
        m_pFleeEntity->CleanUpOldReference(&m_pFleeEntity);
}

const float CTaskComplexSmartFleeEntity::ms_fSafeDistance = CTaskComplexFleePoint::ms_fSafeDistance;
const int CTaskComplexSmartFleeEntity::ms_iFleeTime = 1000000;
const int CTaskComplexSmartFleeEntity::ms_iEntityPosCheckPeriod = 1000;
const float CTaskComplexSmartFleeEntity::ms_fEntityPosChangeThreshold = 1.0f;

CTask* CTaskComplexSmartFleeEntity::CreateSubTask(const int iSubTaskType)
{
    CTask* pSubTask = NULL;
    switch (iSubTaskType)
    {
        case CTaskTypes::TASK_SIMPLE_STAND_STILL:
            pSubTask = new CTaskSimpleStandStill(CGeneral::GetRandomNumberInRange(0, 50), false, false, 8.0f);
            break;
        case CTaskTypes::TASK_COMPLEX_SMART_FLEE_POINT:
            m_timer.Set(CTimer::GetTimeInMilliseconds(), m_iEntityPosCheckPeriod);
            m_vFleePos = m_pFleeEntity->GetPosition();
            pSubTask = new CTaskComplexSmartFleePoint(m_vFleePos, m_bScream, m_fSafeDistance, m_iFleeTime);
            break;
        case CTaskTypes::TASK_FINISHED:
            pSubTask = NULL;
            break;
    }
    return pSubTask;
}

CTask* CTaskComplexSmartFleeEntity::CreateNextSubTask(CPed* pPed)
{
    CTask* pNextSubTask = NULL;
    if (m_pFleeEntity == NULL)
    {
        const int iSubTaskType = m_pSubTask->GetTaskType();
        switch (m_pSubTask->GetTaskType())
        {
            case CTaskTypes::TASK_COMPLEX_SMART_FLEE_POINT:
            case CTaskTypes::TASK_SIMPLE_STAND_STILL:
                pNextSubTask = CreateSubTask(CTaskTypes::TASK_FINISHED);
                break;
        }
    }
    else
    {
        const int iSubTaskType = m_pSubTask->GetTaskType();
        switch (m_pSubTask->GetTaskType())
        {
            case CTaskTypes::TASK_SIMPLE_STAND_STILL:
                pNextSubTask = CreateSubTask(CTaskTypes::TASK_COMPLEX_SMART_FLEE_POINT);
                break;
            case CTaskTypes::TASK_COMPLEX_SMART_FLEE_POINT:
                pNextSubTask = CreateSubTask(CTaskTypes::TASK_FINISHED);
                break;
        }
    }
    return pNextSubTask;
}

CTask* CTaskComplexSmartFleeEntity::CreateFirstSubTask(CPed* pPed)
{
    CTask* pTask; // unused
    if (m_pFleeEntity == NULL)
        return NULL;
    if (!pPed->m_nPedFlags.bInVehicle)
    {
        if (!g_ikChainMan.IsLooking(pPed))
        {
            if (m_pFleeEntity->GetIsTypePed())
                g_ikChainMan.LookAt("TaskSmartFleeEntity", pPed, m_pFleeEntity, FLEE_ENTITY_LOOK_TIME, BONETAG_HEAD, NULL, true, LOOK_AT_DEFAULT_SPEED, LOOK_AT_DEFAULT_BLEND_TIME,
                                    LOOK_AT_DEFAULT_PRIORITY, false);
            else
                g_ikChainMan.LookAt("TaskSmartFleeEntity", pPed, m_pFleeEntity, FLEE_ENTITY_LOOK_TIME, -1, NULL, true, LOOK_AT_DEFAULT_SPEED, LOOK_AT_DEFAULT_BLEND_TIME,
                                    LOOK_AT_DEFAULT_PRIORITY, false);
            return CreateSubTask(CTaskTypes::TASK_COMPLEX_SMART_FLEE_POINT);
        }
    }
    return CreateSubTask(CTaskTypes::TASK_COMPLEX_SMART_FLEE_POINT);
}

CTask* CTaskComplexSmartFleeEntity::ControlSubTask(CPed* pPed)
{
    if (m_pFleeEntity == NULL)
    {
        m_pSubTask->MakeAbortable(pPed, ABORT_PRIORITY_LEISURE, NULL);
        return m_pSubTask;
    }
    if (m_pSubTask->GetTaskType() == CTaskTypes::TASK_COMPLEX_SMART_FLEE_POINT)
    {
        CTaskComplexSmartFleePoint* pTaskComplexSmartFleePoint = (CTaskComplexSmartFleePoint*)m_pSubTask;
        pTaskComplexSmartFleePoint->SetMoveState(m_iMoveState);
        if (m_timer.IsOutOfTime())
        {
            CVector vDiff;
            vDiff.FromSubtract(m_vFleePos, m_pFleeEntity->GetPosition());
            if (vDiff.MagnitudeSqr() > m_fEntityPosChangeThreshold * m_fEntityPosChangeThreshold)
            {
                m_timer.Set(CTimer::GetTimeInMilliseconds(), m_iEntityPosCheckPeriod);
                m_vFleePos = m_pFleeEntity->GetPosition();
                pTaskComplexSmartFleePoint->SetFleePosition(m_vFleePos, m_fSafeDistance, m_bScream);
            }
        }
    }
    return m_pSubTask;
}


