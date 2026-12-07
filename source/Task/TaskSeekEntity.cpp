#include "TaskSeekEntity.h"

#include "../Collision/ColModel.h"
#include "../Control/Route.h"
#include "../Core/General.h"
#include "../Core/World.h"
#include "../Maths/Maths.h"
#include "../ModelInfo/BaseModelInfo.h"
#include "../ModelInfo/ModelInfo.h"
#include "../ModelInfo/VehicleModelInfo.h"
#include "../Peds/Ped.h"
#include "../Peds/PedGeometryAnalyser.h"
#include "../Peds/PedGroup.h"
#include "../Peds/PedIntelligence.h"
#include "../Vehicles/Vehicle.h"
#include "TaskAttack.h"
#include "TaskBasic.h"
#include "TaskCar.h"
#include "TaskCollisionResponse.h"
#include "TaskGoTo.h"

void CEntitySeekPosCalculatorXYOffset::ComputeEntitySeekPos(const CPed& ped, const CEntity& entity, CVector& vSeekPos) const
{
    CVector vTarget;
    vTarget.FromAdd(entity.GetPosition(), m_vOffset);

    CPedGeometryAnalyser::ComputeClearTarget(ped, vTarget, vSeekPos);
}

// vDir's components are set one by one: built with the constructor, cl loads cos before m_fRadius for y
void CEntitySeekPosCalculatorRadiusAngleOffset::ComputeEntitySeekPos(const CPed& ped, const CEntity& entity, CVector& vSeekPos) const
{
    const CVector& vForward = entity.GetForward();
    float fEntityHeading = CGeneral::GetRadianAngleBetweenPoints(vForward.x, vForward.y, 0.0f, 0.0f);
    fEntityHeading = CGeneral::LimitRadianAngle(fEntityHeading);
    float fTargetHeading = fEntityHeading + m_fAngle;
    fTargetHeading = CGeneral::LimitRadianAngle(fTargetHeading);

    CVector vDir;
    vDir.x = -CMaths::Sin(fTargetHeading);
    vDir.y = CMaths::Cos(fTargetHeading);
    vDir.z = 0.0f;
    vDir *= m_fRadius;

    CVector vTarget;
    vTarget.FromAdd(entity.GetPosition(), vDir);

    CPedGeometryAnalyser::ComputeClearTarget(ped, vTarget, vSeekPos);
}

void CEntitySeekPosCalculatorDriving::ComputeEntitySeekPos(const CPed& ped, const CEntity& entity, CVector& vSeekPos) const
{
    CPedGeometryAnalyser::ComputeClearTarget(ped, entity.GetPosition(), vSeekPos);
}

void CEntitySeekPosCalculatorVehicleId::ComputeEntitySeekPos(const CPed& ped, const CEntity& entity, CVector& vSeekPos) const
{
    CVector pos = entity.GetPosition();
    CVector forward = entity.GetForward();
    CVector right = entity.GetRight();

    CColModel* colModel = &CModelInfo::GetColModel(entity.GetModelIndex());
    CVector bBoxMin = colModel->GetBoundBoxMin();
    CVector bBoxMax = colModel->GetBoundBoxMax();

    // m_posId 0 to 2: beside the left side, at its front, middle and back; 3 to 5: the same beside the right side
    CVector vTarget;
    if (m_posId < 3)
    {
        vTarget.FromAdd(pos, right * (bBoxMin.x - 0.5f));

        if (m_posId == 0)
            vTarget.FromAdd(forward * (bBoxMax.y * 0.5f), vTarget);
        else if (m_posId == 2)
            vTarget.FromAdd(forward * (bBoxMin.y * 0.5f), vTarget);
    }
    else
    {
        vTarget.FromAdd(pos, right * (bBoxMax.x + 0.5f));

        if (m_posId == 3)
            vTarget.FromAdd(forward * (bBoxMax.y * 0.5f), vTarget);
        else if (m_posId == 5)
            vTarget.FromAdd(forward * (bBoxMin.y * 0.5f), vTarget);
    }

    vSeekPos = vTarget;
}

void CEntitySeekPosCalculatorEntitySurface::ComputeEntitySeekPos(const CPed& ped, const CEntity& entity, CVector& vSeekPos) const
{
    CPedGeometryAnalyser::ComputeClosestSurfacePoint(ped, (CEntity&)entity, vSeekPos);
}

void CEntitySeekPosCalculatorFixedPos::ComputeEntitySeekPos(const CPed& ped, const CEntity& entity, CVector& vSeekPos) const
{
    CPedGeometryAnalyser::ComputeClearTarget(ped, m_vecPos, vSeekPos);
}

CFollowLeaderOffSets::CFollowLeaderOffSets()
{
    m_fScale = 1.0f;
    float offset = 0.25f;

    // as the original: the slots GetOffSet calls CENTRE_FRONT and RIGHT_FRONT get the right and centre offsets
    m_offsets[LEFT_FRONT] = CVector2D(-m_fScale, m_fScale);
    m_offsets[CENTRE_FRONT] = CVector2D(m_fScale, m_fScale);
    m_offsets[RIGHT_FRONT] = CVector2D(0.0f, m_fScale);
    m_offsets[LEFT_CENTRE] = CVector2D(-m_fScale, 0.0f);
    m_offsets[RIGHT_CENTRE] = CVector2D(m_fScale, 0.0f);
    m_offsets[LEFT_REAR] = CVector2D(-m_fScale, -m_fScale);
    m_offsets[CENTRE_REAR] = CVector2D(0.0f, -m_fScale);
    m_offsets[RIGHT_REAR] = CVector2D(m_fScale, -m_fScale);

    m_movingOffsets[0] = CVector2D(-m_fScale, 0.0f);
    m_movingOffsets[1] = CVector2D(m_fScale, 0.0f);
    m_movingOffsets[2] = CVector2D(0.0f, -(m_fScale + offset));
    m_movingOffsets[3] = CVector2D(-(m_fScale + offset), -(m_fScale + offset));
    m_movingOffsets[4] = CVector2D(m_fScale + offset, -(m_fScale + offset));
    m_movingOffsets[5] = CVector2D(0.0f, -2.0f * (m_fScale + offset));
    m_movingOffsets[6] = CVector2D(-m_fScale, -2.0f * (m_fScale + offset));
    m_movingOffsets[7] = CVector2D(m_fScale, -2.0f * (m_fScale + offset));
}

CTaskComplexFollowLeaderInFormation::CTaskComplexFollowLeaderInFormation(CPedGroup* pPedGroup, CPed* pLeader, const int x, const int y, const float fMaxDistanceToLeader) :
    m_pPedGroup(pPedGroup), m_pLeader(pLeader), m_iMoveState(PEDMOVE_WALK), m_fMaxDistanceToLeader(fMaxDistanceToLeader)
{
    {
        const CVector2D& v = ms_offsets.GetOffSet(x, y);
        m_vOffset.x = v.x;
        m_vOffset.y = v.y;
        m_vOffset.z = 0;
    }

    if (m_pLeader)
    {
        REGISTER_REFERENCE(m_pLeader, (CEntity**)&m_pLeader);
    }
}

CTaskComplexFollowLeaderInFormation::CTaskComplexFollowLeaderInFormation(CPedGroup* pPedGroup, CPed* pLeader, const CVector& vOffset, const float fMaxDistanceToLeader) :
    m_pPedGroup(pPedGroup), m_pLeader(pLeader), m_iMoveState(PEDMOVE_WALK), m_vOffset(vOffset), m_fMaxDistanceToLeader(fMaxDistanceToLeader)
{
    if (m_pLeader)
    {
        REGISTER_REFERENCE(m_pLeader, (CEntity**)&m_pLeader);
    }
}

const CFollowLeaderOffSets CTaskComplexFollowLeaderInFormation::ms_offsets;
const float CTaskComplexFollowLeaderInFormation::ms_fMaxDistanceToLeader = -1.0f;

CTaskComplexFollowLeaderInFormation::~CTaskComplexFollowLeaderInFormation()
{
    if (m_pLeader)
    {
        CLEAN_UP_REFERENCE(m_pLeader, (CEntity**)&m_pLeader);
    }
}

CTask* CTaskComplexFollowLeaderInFormation::CreateNextSubTask(CPed* pPed)
{
    const eMoveState eLeaderMoveState = m_pLeader->GetMoveState();
    CTask* pNextSubTask = NULL;
    switch (m_pSubTask->GetTaskType())
    {
        case CTaskTypes::TASK_COMPLEX_SEEK_ENTITY:
            if (eLeaderMoveState == PEDMOVE_STILL || eLeaderMoveState == PEDMOVE_NONE)
                pNextSubTask = CreateSubTask(CTaskTypes::TASK_SIMPLE_STAND_STILL, pPed);
            else
                pNextSubTask = CreateSubTask(CTaskTypes::TASK_COMPLEX_SEEK_ENTITY, pPed);
            break;
        case CTaskTypes::TASK_COMPLEX_ENTER_CAR_AS_PASSENGER:
            pNextSubTask = CreateFirstSubTask(pPed);
            break;
        case CTaskTypes::TASK_SIMPLE_STAND_STILL:
            pNextSubTask = CreateSubTask(CTaskTypes::TASK_COMPLEX_SEEK_ENTITY, pPed);
            break;
        case CTaskTypes::TASK_COMPLEX_LEAVE_CAR:
            pNextSubTask = CreateSubTask(CTaskTypes::TASK_COMPLEX_SEEK_ENTITY, pPed);
            break;
        case CTaskTypes::TASK_SIMPLE_PAUSE:
            pNextSubTask = CreateSubTask(CTaskTypes::TASK_SIMPLE_PAUSE, pPed);
            break;
        case CTaskTypes::TASK_SIMPLE_CAR_DRIVE:
            pNextSubTask = CreateSubTask(CTaskTypes::TASK_COMPLEX_SEEK_ENTITY, pPed);
            break;
        default:
            break;
    }
    return pNextSubTask;
}

CTask* CTaskComplexFollowLeaderInFormation::CreateFirstSubTask(CPed* pPed)
{
    if (pPed->m_nPedFlags.bInVehicle && pPed->m_pMyVehicle)
    {
        if (m_pLeader->m_nPedFlags.bInVehicle && m_pLeader->m_pMyVehicle == pPed->m_pMyVehicle)
            return CreateSubTask(CTaskTypes::TASK_SIMPLE_CAR_DRIVE, pPed);
        else
            return CreateSubTask(CTaskTypes::TASK_COMPLEX_LEAVE_CAR, pPed);
    }
    return CreateSubTask(CTaskTypes::TASK_COMPLEX_SEEK_ENTITY, pPed);
}

CTask* CTaskComplexFollowLeaderInFormation::ControlSubTask(CPed* pPed)
{
    CTask* pReturnTask = m_pSubTask;
    if (m_pLeader == NULL)
    {
        pReturnTask = CreateSubTask(CTaskTypes::TASK_FINISHED, pPed);
    }
    else if (m_pSubTask->GetTaskType() == CTaskTypes::TASK_SIMPLE_CAR_DRIVE)
    {
    }
    else if (m_pLeader->m_nPedFlags.bInVehicle && m_pLeader->m_pMyVehicle)
    {
        if (m_pSubTask->GetTaskType() == CTaskTypes::TASK_COMPLEX_SEEK_ENTITY)
        {
            TTaskComplexSeekEntityXYOffset* task = (TTaskComplexSeekEntityXYOffset*)m_pSubTask;
            task->SetTargetRadius(m_pLeader->m_pMyVehicle->GetBoundRadius());
            if (m_fMaxDistanceToLeader > 0)
            {
                CVector vDiff;
                vDiff.FromSubtract(pPed->GetPosition(), m_pLeader->GetPosition());
                if (vDiff.MagnitudeSqr() > m_fMaxDistanceToLeader * m_fMaxDistanceToLeader)
                {
                    if (m_pSubTask->MakeAbortable(pPed, ABORT_PRIORITY_LEISURE, NULL))
                    {
                        CTaskSimpleStandStill taskStandStill(0, false, false, 8.0f);
                        taskStandStill.ProcessPed(pPed);
                        pReturnTask = CreateSubTask(CTaskTypes::TASK_SIMPLE_PAUSE, pPed);
                    }
                }
            }
        }
        else if (m_pSubTask->GetTaskType() == CTaskTypes::TASK_SIMPLE_STAND_STILL)
        {
            if (CPedGroups::GetPedsGroup(pPed) == NULL)
            {
                CVector vDiff;
                float d2 = m_pLeader->m_pMyVehicle->GetBoundRadius() * m_pLeader->m_pMyVehicle->GetBoundRadius();
                vDiff.FromSubtract(pPed->GetPosition(), m_pLeader->GetPosition());
                float diff2 = vDiff.MagnitudeSqr();
                if (diff2 < d2)
                {
                    if (m_pLeader->m_pMyVehicle->m_nNumPassengers < m_pLeader->m_pMyVehicle->m_nMaxPassengers)
                    {
                        if (m_pSubTask->MakeAbortable(pPed, ABORT_PRIORITY_LEISURE, NULL))
                            pReturnTask = CreateSubTask(CTaskTypes::TASK_COMPLEX_ENTER_CAR_AS_PASSENGER, pPed);
                    }
                }
                else if (diff2 < m_fMaxDistanceToLeader * m_fMaxDistanceToLeader)
                {
                    if (m_pSubTask->MakeAbortable(pPed, ABORT_PRIORITY_LEISURE, NULL))
                        pReturnTask = CreateSubTask(CTaskTypes::TASK_COMPLEX_SEEK_ENTITY, pPed);
                }
            }
        }
    }
    else
    {
        if (m_pSubTask->GetTaskType() == CTaskTypes::TASK_COMPLEX_ENTER_CAR_AS_PASSENGER)
        {
            if (m_pSubTask->MakeAbortable(pPed, ABORT_PRIORITY_LEISURE, NULL))
                pReturnTask = CreateFirstSubTask(pPed);
        }
        else if (m_pSubTask->GetTaskType() == CTaskTypes::TASK_SIMPLE_PAUSE || m_pSubTask->GetTaskType() == CTaskTypes::TASK_SIMPLE_STAND_STILL)
        {
            CVector vDiff;
            vDiff.FromSubtract(pPed->GetPosition(), m_pLeader->GetPosition());
            if (vDiff.MagnitudeSqr() < m_fMaxDistanceToLeader * m_fMaxDistanceToLeader)
                pReturnTask = CreateSubTask(CTaskTypes::TASK_COMPLEX_SEEK_ENTITY, pPed);
        }
    }
    return pReturnTask;
}

CTask* CTaskComplexFollowLeaderInFormation::CreateSubTask(const int iSubTaskType, const CPed* pPed)
{
    CTask* pSubTask = NULL;
    switch (iSubTaskType)
    {
        case CTaskTypes::TASK_COMPLEX_SEEK_ENTITY:
        {
            pSubTask = new TTaskComplexSeekEntityXYOffset(m_pLeader, SEEK_ENTITY_MAX_SEEK_TIME, SEEK_ENTITY_PERIOD, TTaskComplexSeekEntityXYOffset::ms_fTargetRadius, 2.0f,
                                                          TTaskComplexSeekEntityXYOffset::ms_fFollowNodeThresholdHeightChange, false, true);
            CEntitySeekPosCalculatorXYOffset seekPosCalculator(m_vOffset);
            ((TTaskComplexSeekEntityXYOffset*)pSubTask)->SetEntitySeekPosCalculator(seekPosCalculator);
            ((TTaskComplexSeekEntityXYOffset*)pSubTask)->SetMaximumMoveState(PEDMOVE_SPRINT);
            break;
        }
        case CTaskTypes::TASK_SIMPLE_STAND_STILL:
            pSubTask = new CTaskSimpleStandStill(FOLLOW_LEADER_STAND_STILL_TIME, false, false, 8.0f);
            break;
        case CTaskTypes::TASK_COMPLEX_ENTER_CAR_AS_PASSENGER:
            pSubTask = new CTaskComplexEnterCarAsPassenger(m_pLeader->m_pMyVehicle, 0, false);
            break;
        case CTaskTypes::TASK_SIMPLE_ACHIEVE_HEADING:
        {
            int32 id = CGeneral::GetRandomNumberInRange(0, m_pPedGroup->GetGroupMembership()->CountMembers());
            CPed* pMember = m_pPedGroup->GetGroupMembership()->GetMember(id);
            if (pMember == pPed)
                pMember = m_pPedGroup->GetGroupMembership()->GetLeader();
            if (pMember && CGeneral::GetRandomNumberInRange(0, 50) == 20)
            {
                CVector pos = pMember->GetPosition();
                CVector dir = pos - pPed->GetPosition();
                dir.Normalise();
                float heading = CGeneral::GetRadianAngleBetweenPoints(dir.x, dir.y, 0.0f, 0.0f);
                pSubTask = new CTaskSimpleAchieveHeading(CGeneral::LimitRadianAngle(heading), CTaskSimpleAchieveHeading::ms_fHeadingChangeRateFrac,
                                                         CTaskSimpleAchieveHeading::ms_fHeadingTolerance);
            }
            else
            {
                pSubTask =
                    new CTaskSimpleAchieveHeading(pPed->GetCurrentHeading(), CTaskSimpleAchieveHeading::ms_fHeadingChangeRateFrac, CTaskSimpleAchieveHeading::ms_fHeadingTolerance);
            }
            break;
        }
        case CTaskTypes::TASK_COMPLEX_LEAVE_CAR:
            pSubTask = new CTaskComplexLeaveCar(pPed->m_pMyVehicle, 0, 0, true, false);
            break;
        case CTaskTypes::TASK_SIMPLE_PAUSE:
            pSubTask = new CTaskSimplePause(FOLLOW_LEADER_PAUSE_TIME);
            break;
        case CTaskTypes::TASK_SIMPLE_CAR_DRIVE:
            pSubTask = new CTaskSimpleCarDrive(pPed->m_pMyVehicle, NULL, false);
            break;
        case CTaskTypes::TASK_FINISHED:
            pSubTask = NULL;
            break;
        default:
            break;
    }
    return pSubTask;
}

CTaskComplexFollowLeaderAnyMeans::CTaskComplexFollowLeaderAnyMeans(CPedGroup* pPedGroup, CPed* pLeader, const CVector& vOffset) :
    CTaskComplex(), m_pPedGroup(pPedGroup), m_pLeader(pLeader), m_vOffset(vOffset)
{
    if (m_pLeader)
    {
        REGISTER_REFERENCE(m_pLeader, (CEntity**)&m_pLeader);
    }
}

CTaskComplexFollowLeaderAnyMeans::~CTaskComplexFollowLeaderAnyMeans()
{
    if (m_pLeader)
    {
        CLEAN_UP_REFERENCE(m_pLeader, (CEntity**)&m_pLeader);
    }
}

CTask* CTaskComplexFollowLeaderAnyMeans::CreateNextSubTask(CPed* pPed)
{
    CTask* pNextSubTask = NULL;
    switch (m_pSubTask->GetTaskType())
    {
        case CTaskTypes::TASK_COMPLEX_SEEK_ENTITY_ANY_MEANS:
            if (pPed->m_nPedFlags.bInVehicle)
                pNextSubTask = CreateSubTask(CTaskTypes::TASK_SIMPLE_CAR_DRIVE_TIMED, pPed);
            else
                pNextSubTask = CreateSubTask(CTaskTypes::TASK_SIMPLE_STAND_STILL, pPed);
            break;
        case CTaskTypes::TASK_SIMPLE_CAR_DRIVE_TIMED:
        case CTaskTypes::TASK_SIMPLE_STAND_STILL:
            if (m_pLeader->m_nPedFlags.bInVehicle)
                pNextSubTask = CreateSubTask(CTaskTypes::TASK_COMPLEX_SEEK_ENTITY_ANY_MEANS, pPed);
            else
                pNextSubTask = CreateSubTask(CTaskTypes::TASK_COMPLEX_FOLLOW_LEADER_IN_FORMATION, pPed);
            break;
        case CTaskTypes::TASK_COMPLEX_FOLLOW_LEADER_IN_FORMATION:
            pNextSubTask = CreateSubTask(CTaskTypes::TASK_FINISHED, pPed);
            break;
        default:
            break;
    }
    return pNextSubTask;
}

CTask* CTaskComplexFollowLeaderAnyMeans::CreateFirstSubTask(CPed* pPed)
{
    return CreateSubTask(CTaskTypes::TASK_COMPLEX_FOLLOW_LEADER_IN_FORMATION, pPed);
}

CTask* CTaskComplexFollowLeaderAnyMeans::ControlSubTask(CPed* pPed)
{
    if (m_pLeader == NULL)
        return NULL;

    CTask* pReturnTask = m_pSubTask;
    if (pReturnTask->GetTaskType() == CTaskTypes::TASK_COMPLEX_FOLLOW_LEADER_IN_FORMATION && m_pLeader->m_nPedFlags.bInVehicle)
        pReturnTask = CreateSubTask(CTaskTypes::TASK_COMPLEX_SEEK_ENTITY_ANY_MEANS, pPed);
    return pReturnTask;
}

CTask* CTaskComplexFollowLeaderAnyMeans::CreateSubTask(const int iSubTaskType, const CPed* pPed) const
{
    CTask* pSubTask = NULL;
    switch (iSubTaskType)
    {
        case CTaskTypes::TASK_COMPLEX_SEEK_ENTITY_ANY_MEANS:
        {
            pSubTask = new TTaskComplexSeekEntityAnyMeansXYOffset(m_pLeader);
            CEntitySeekPosCalculatorXYOffset entitySeekPosCalculator(m_vOffset);
            ((TTaskComplexSeekEntityAnyMeansXYOffset*)pSubTask)->SetEntitySeekPosCalculator(entitySeekPosCalculator);
            ((TTaskComplexSeekEntityXYOffset*)pSubTask)->SetMaximumMoveState(PEDMOVE_SPRINT);
            break;
        }
        case CTaskTypes::TASK_SIMPLE_CAR_DRIVE_TIMED:
            pSubTask = new CTaskSimpleCarDriveTimed(pPed->m_pMyVehicle, FOLLOW_LEADER_CAR_DRIVE_TIME);
            break;
        case CTaskTypes::TASK_SIMPLE_STAND_STILL:
            pSubTask = new CTaskSimpleStandStill(FOLLOW_LEADER_STAND_STILL_TIME_ANY_MEANS, false, false, 8.0f);
            break;
        case CTaskTypes::TASK_COMPLEX_FOLLOW_LEADER_IN_FORMATION:
            pSubTask = new CTaskComplexFollowLeaderInFormation(m_pPedGroup, m_pLeader, m_vOffset, CTaskComplexFollowLeaderInFormation::ms_fMaxDistanceToLeader);
            break;
        case CTaskTypes::TASK_FINISHED:
            pSubTask = NULL;
            break;
        default:
            break;
    }
    return pSubTask;
}

