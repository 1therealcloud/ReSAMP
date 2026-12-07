// Partial: declarations are added as decompiled units need them.
#pragma once

// GlobalSpeechContexts.h, TaskGoTo.h, PlayerPed.h and pedplacement.h are four of Android's includes here: the
// CTaskComplexSeekEntity members below need them
#include "../Audio/PC/GlobalSpeechContexts.h"
#include "../Core/Entity.h"
#include "../Core/Timer.h"
#include "../Core/dma.h"
#include "../Maths/Vector.h"
#include "../Maths/Vector2D.h"
#include "../ModelInfo/VehicleModelInfo.h"
#include "../Peds/PlayerPed.h"
#include "../Peds/pedplacement.h"
#include "../Vehicles/Vehicle.h"
#include "Task.h"
#include "TaskBasic.h"
#include "TaskCar.h"
#include "TaskGoTo.h"
#include "TaskTimer.h"
#include "TaskTypes.h"

class CPed;
class CPedGroup;
class CPointRoute;

// the seek position calculators' types, as their GetSeekType()s return them: the DWARF's anonymous enum
// (TaskSeekEntity.h:18)
enum
{
    eCEntitySeekPosCalculator,
    eCEntitySeekPosCalculatorStandard,
    eCEntitySeekPosCalculatorRadiusAngleOffset,
    eCEntitySeekPosCalculatorXYOffset,
    eCEntitySeekPosCalculatorEntitySurface,
    eCEntitySeekPosCalculatorVehicleId,
    eCEntitySeekPosCalculatorDriving,
    eCEntitySeekPosCalculatorFixedPos,
};

// the seeks TaskSeekEntity.cpp's tasks start (iMaxSeekTime and iPeriod, ms), and their stand stills, pauses and drives
// (ms). Real names unknown: Android has the literals
#define SEEK_ENTITY_MAX_SEEK_TIME 50000
#define SEEK_ENTITY_PERIOD 1000
#define SEEK_ENTITY_AIMING_STAND_STILL_TIME 2000
#define FOLLOW_LEADER_STAND_STILL_TIME 500
#define FOLLOW_LEADER_PAUSE_TIME 2000
#define FOLLOW_LEADER_CAR_DRIVE_TIME 2000
#define FOLLOW_LEADER_STAND_STILL_TIME_ANY_MEANS 2000
#define FOLLOW_FOOTSTEPS_STAND_STILL_TIME 10000
// CTaskComplexFollowPedFootsteps: a footstep in this direction (a dot product) or nearer continues the route. Real name
// unknown: Android has the literal
#define FOLLOW_FOOTSTEPS_SAME_DIR_DOT 0.95f

class CEntitySeekPosCalculator
{
public:
    CEntitySeekPosCalculator() {}
    ~CEntitySeekPosCalculator() {}
    virtual void ComputeEntitySeekPos(const CPed& ped, const CEntity& entity, CVector& vSeekPos) const {}
    static int GetSeekType()
    {
        return eCEntitySeekPosCalculator;
    }
};

class CEntitySeekPosCalculatorStandard : public CEntitySeekPosCalculator
{
public:
    CEntitySeekPosCalculatorStandard() {}
    ~CEntitySeekPosCalculatorStandard() {}
    virtual void ComputeEntitySeekPos(const CPed& ped, const CEntity& entity, CVector& vSeekPos) const
    {
        vSeekPos = entity.GetPosition();
    }
    static int GetSeekType()
    {
        return eCEntitySeekPosCalculatorStandard;
    }
};

class CEntitySeekPosCalculatorRadiusAngleOffset : public CEntitySeekPosCalculator
{
    float m_fRadius;
    float m_fAngle;

public:
    // inline: CTaskComplexSeekCoverUntilTargetDead::CreateFirstSubTask inlines both constructors
    CEntitySeekPosCalculatorRadiusAngleOffset() : m_fRadius(0.0f), m_fAngle(0.0f) {}
    CEntitySeekPosCalculatorRadiusAngleOffset(const float fRadius, const float fAngle) : m_fRadius(fRadius), m_fAngle(fAngle) {}
    ~CEntitySeekPosCalculatorRadiusAngleOffset() {}
    virtual void ComputeEntitySeekPos(const CPed& ped, const CEntity& entity, CVector& vSeekPos) const;
    static int GetSeekType()
    {
        return eCEntitySeekPosCalculatorRadiusAngleOffset;
    }
};

class CEntitySeekPosCalculatorXYOffset : public CEntitySeekPosCalculator
{
    CVector m_vOffset;

public:
    CEntitySeekPosCalculatorXYOffset() : m_vOffset(0.0f, 0.0f, 0.0f) {}
    CEntitySeekPosCalculatorXYOffset(const CVector& vOffset) : m_vOffset(vOffset) {}
    ~CEntitySeekPosCalculatorXYOffset() {}
    void SetOffset(CVector offset)
    {
        m_vOffset = offset;
    }
    virtual void ComputeEntitySeekPos(const CPed& ped, const CEntity& entity, CVector& vSeekPos) const;
    static int GetSeekType()
    {
        return eCEntitySeekPosCalculatorXYOffset;
    }
};

class CEntitySeekPosCalculatorEntitySurface : public CEntitySeekPosCalculator
{
public:
    CEntitySeekPosCalculatorEntitySurface() {}
    ~CEntitySeekPosCalculatorEntitySurface() {}
    virtual void ComputeEntitySeekPos(const CPed& ped, const CEntity& entity, CVector& vSeekPos) const;
    static int GetSeekType()
    {
        return eCEntitySeekPosCalculatorEntitySurface;
    }
};

class CEntitySeekPosCalculatorVehicleId : public CEntitySeekPosCalculator
{
    int32 m_posId;

public:
    CEntitySeekPosCalculatorVehicleId() : m_posId(0) {}
    // Android and libGTASA's DWARF (TaskSeekEntity.h:122) also declare a constructor from an int32 that no unit
    // defines and PC has no copy of: left out, which pays 2 of what the members below cost EventHandler.cpp's
    // count-fragile 4c2610 (#3750)
    ~CEntitySeekPosCalculatorVehicleId() {}
    virtual void ComputeEntitySeekPos(const CPed& ped, const CEntity& entity, CVector& vSeekPos) const;
    static int GetSeekType()
    {
        return eCEntitySeekPosCalculatorVehicleId;
    }
};

class CEntitySeekPosCalculatorDriving : public CEntitySeekPosCalculator
{
    CVector m_vOffset;

public:
    CEntitySeekPosCalculatorDriving() : m_vOffset(0.0f, 0.0f, 0.0f) {}
    ~CEntitySeekPosCalculatorDriving() {}
    virtual void ComputeEntitySeekPos(const CPed& ped, const CEntity& entity, CVector& vSeekPos) const;
    static int GetSeekType()
    {
        return eCEntitySeekPosCalculatorDriving;
    }
};

class CEntitySeekPosCalculatorFixedPos : public CEntitySeekPosCalculator
{
    CVector m_vecPos;

public:
    CEntitySeekPosCalculatorFixedPos() : m_vecPos(0.0f, 0.0f, 0.0f) {}
    CEntitySeekPosCalculatorFixedPos(const CVector& vecPos) : m_vecPos(vecPos) {}
    ~CEntitySeekPosCalculatorFixedPos() {}
    virtual void ComputeEntitySeekPos(const CPed& ped, const CEntity& entity, CVector& vSeekPos) const;
    static int GetSeekType()
    {
        return eCEntitySeekPosCalculatorFixedPos;
    }
};

// The members are defined after the class and its static constants, in libGTASA's order (its DWARF has the
// constructor at TaskSeekEntity.h:287, then the destructor, Clone, MakeAbortable, CreateNextSubTask,
// CreateFirstSubTask, ControlSubTask, CreateSubTask and ComputeSeekPos at 316 to 800, and GetTaskType in the class;
// Android has the constructor in the class too). Every unit that instantiates one compiles its own copies, as the
// original did, and LINK keeps the first unit's in link order (see the constants below): what the units' own
// functions wait for depends on it (TaskSeekEntity.cpp's and TaskAttack.cpp's come out in the original's order with
// them, #3750)
template <typename T>
class CTaskComplexSeekEntity : public CTaskComplex
{
public:
    static const float ms_fTargetRadius;
    static const float ms_fSlowDownDistance;
    static const float ms_fFollowNodeThresholdHeightChange;
    CTaskComplexSeekEntity(CEntity* pEntity, const int iMaxSeekTime, const int iPeriod, const float fTargetRadius, const float fSlowDownDistance,
                           const float fFollowNodeThresholdHeightChange, const bool bPlayTiredAnim, const bool bFaceEntityWhenDone = true);
    virtual ~CTaskComplexSeekEntity();
    virtual CTask* Clone() const;
    virtual int GetTaskType() const
    {
        return CTaskTypes::TASK_COMPLEX_SEEK_ENTITY;
    }
    virtual bool MakeAbortable(CPed* pPed, const int iPriority, const CEvent* pEvent);
    virtual CTask* CreateNextSubTask(CPed* pPed);
    virtual CTask* CreateFirstSubTask(CPed* pPed);
    virtual CTask* ControlSubTask(CPed* pPed);
    // The accessors in libGTASA's DWARF order (TaskSeekEntity.h:208-238). cl 13 writes a class template's members out
    // in declaration order, and TaskGangs.cpp's copies (661d70-661db0) run GetEntitySeekPosCalculator,
    // SetTrackingEntity, SetMaximumMoveState, SetGoToPointDistance (#3750)
    CEntity* GetSeekEntity() const
    {
        return m_pEntity;
    }
    void SetEntitySeekPosCalculator(const T& seekPosCalculator)
    {
        m_entitySeekPosCalculator = seekPosCalculator;
    }
    T* GetEntitySeekPosCalculator()
    {
        return &m_entitySeekPosCalculator;
    }
    void SetTargetRadius(const float fTargetRadius)
    {
        if (fTargetRadius != m_fTargetRadius)
        {
            m_fTargetRadius = fTargetRadius;
            m_scanTimer.Set(CTimer::GetTimeInMilliseconds(), 0);
        }
    }
    void SetMoveState(const int iMoveState)
    {
        m_iMoveState = iMoveState;
    }
    bool AchievedSeekEntity() const
    {
        return m_bAchievedSeekEntity;
    }
    float GetSlowDownDistance() const
    {
        return m_fSlowDownDistance;
    }
    void SetTrackingEntity(bool bTrackingEntity)
    {
        m_bTrackingEntity = bTrackingEntity;
    }
    void SetMaximumMoveState(int m)
    {
        m_iMoveState = m;
    }
    void SetGoToPointDistance(float fDistance)
    {
        m_fGoToPointDistance = fDistance;
    }

protected:
    CEntity* m_pEntity;
    int m_iMaxSeekTime;
    int m_iPeriod;
    float m_fTargetRadius;
    float m_fSlowDownDistance;
    float m_fGoToPointDistance;
    float m_fFollowNodeThresholdHeightChange;
    CTaskTimer m_scanTimer;
    CTaskTimer m_seekTimer;
    T m_entitySeekPosCalculator;
    int m_iMoveState;
    uint8 m_bPlayTiredAnim : 1;
    uint8 m_bFaceEntityWhenDone : 1;
    uint8 m_bAchievedSeekEntity : 1;
    uint8 m_bTrackingEntity : 1;
    CTask* CreateSubTask(const int iSubTaskType, CPed* pPed) const;
    CVector ComputeSeekPos(const CPed* pPed) const;
};

// libGTASA has a definition of these for each instance in every unit that uses it (script8/9/10, EventHandler,
// PedGroup, TaskAttack, TaskGangs, TaskGoTo, TaskPartner, TaskPolice, TaskSeekEntity, train), so they're the
// header's. Its clang folded them away; the values are PC's (each instance's copy sits in the first unit in link order
// that uses it: Standard's in script10.cpp and EventHandler.cpp, RadiusAngleOffset's in script9.cpp, XYOffset's in
// TaskGangs.cpp, FixedPos' in TaskGoTo.cpp)
template <typename T>
const float CTaskComplexSeekEntity<T>::ms_fTargetRadius = 1.0f;
template <typename T>
const float CTaskComplexSeekEntity<T>::ms_fSlowDownDistance = 2.0f;
template <typename T>
const float CTaskComplexSeekEntity<T>::ms_fFollowNodeThresholdHeightChange = 2.0f;

template <typename T>
CTaskComplexSeekEntity<T>::CTaskComplexSeekEntity(CEntity* pEntity, const int iMaxSeekTime, const int iPeriod, const float fTargetRadius, const float fSlowDownDistance,
                                                  const float fFollowNodeThresholdHeightChange, const bool bPlayTiredAnim, const bool bFaceEntityWhenDone) :
    m_pEntity(pEntity), m_iMaxSeekTime(iMaxSeekTime), m_iPeriod(iPeriod), m_fTargetRadius(fTargetRadius), m_fSlowDownDistance(fSlowDownDistance), m_fGoToPointDistance(0.0f),
    m_fFollowNodeThresholdHeightChange(fFollowNodeThresholdHeightChange), m_bPlayTiredAnim(bPlayTiredAnim), m_bFaceEntityWhenDone(bFaceEntityWhenDone),
    m_bAchievedSeekEntity(false), m_bTrackingEntity(false)
{
    m_iMoveState = PEDMOVE_RUN;
    if (m_pEntity)
    {
        REGISTER_REFERENCE(m_pEntity, &m_pEntity);
    }
}

template <typename T>
CTaskComplexSeekEntity<T>::~CTaskComplexSeekEntity()
{
    if (m_pEntity)
    {
        CLEAN_UP_REFERENCE(m_pEntity, &m_pEntity);
    }
}

template <typename T>
CTask* CTaskComplexSeekEntity<T>::Clone() const
{
    CTask* p = new CTaskComplexSeekEntity<T>(m_pEntity, m_iMaxSeekTime, m_iPeriod, m_fTargetRadius, m_fSlowDownDistance, m_fFollowNodeThresholdHeightChange, m_bPlayTiredAnim);
    ((CTaskComplexSeekEntity<T>*)p)->m_entitySeekPosCalculator = m_entitySeekPosCalculator;
    ((CTaskComplexSeekEntity<T>*)p)->m_iMoveState = m_iMoveState;
    ((CTaskComplexSeekEntity<T>*)p)->SetTrackingEntity(m_bTrackingEntity);
    ((CTaskComplexSeekEntity<T>*)p)->SetGoToPointDistance(m_fGoToPointDistance);
    ((CTaskComplexSeekEntity<T>*)p)->SetMaximumMoveState(m_iMoveState);
    return p;
}

template <typename T>
bool CTaskComplexSeekEntity<T>::MakeAbortable(CPed* pPed, const int iPriority, const CEvent* pEvent)
{
    if (iPriority == ABORT_PRIORITY_LEISURE)
    {
        m_iMaxSeekTime = -1;
        m_seekTimer.Set(CTimer::GetTimeInMilliseconds(), m_iMaxSeekTime);
    }
    bool bAbort = m_pSubTask->MakeAbortable(pPed, iPriority, pEvent);
    if (bAbort)
    {
        m_scanTimer.Set(CTimer::GetTimeInMilliseconds(), 0);
    }
    return bAbort;
}

// PC creates TASK_FINISHED's (NULL) subtask where Android leaves NULL
template <typename T>
CTask* CTaskComplexSeekEntity<T>::CreateNextSubTask(CPed* pPed)
{
    CTask* pNextSubTask = NULL;
    if (m_pEntity == NULL)
    {
        pNextSubTask = CreateSubTask(CTaskTypes::TASK_FINISHED, pPed);
    }
    else
    {
        switch (m_pSubTask->GetTaskType())
        {
            case CTaskTypes::TASK_COMPLEX_LEAVE_CAR:
                if (pPed->m_nPedFlags.bInVehicle)
                    pNextSubTask = CreateSubTask(CTaskTypes::TASK_FINISHED, pPed);
                else
                    pNextSubTask = CreateSubTask(CTaskTypes::TASK_SIMPLE_CAR_DRIVE_TIMED, pPed);
                break;
            case CTaskTypes::TASK_COMPLEX_FOLLOW_NODE_ROUTE:
            case CTaskTypes::TASK_COMPLEX_GO_TO_POINT_AND_STAND_STILL:
            {
                CVector vSeekPos = ComputeSeekPos(pPed);
                CVector vDiff;
                vDiff.FromSubtract(pPed->GetPosition(), vSeekPos);
                vDiff.z = 0.0f;
                const float fDistSqr = vDiff.MagnitudeSqr();
                if (fDistSqr > m_fTargetRadius * m_fTargetRadius)
                {
                    if (m_fGoToPointDistance != 0.0f)
                    {
                        if (fDistSqr > m_fGoToPointDistance * m_fGoToPointDistance)
                            pNextSubTask = CreateSubTask(CTaskTypes::TASK_COMPLEX_FOLLOW_NODE_ROUTE, pPed);
                        else
                            pNextSubTask = CreateSubTask(CTaskTypes::TASK_COMPLEX_GO_TO_POINT_AND_STAND_STILL, pPed);
                    }
                    else
                        pNextSubTask = CreateSubTask(CTaskTypes::TASK_COMPLEX_FOLLOW_NODE_ROUTE, pPed);
                }
                else
                {
                    if (m_bFaceEntityWhenDone)
                    {
                        m_bAchievedSeekEntity = true;
                        pNextSubTask = CreateSubTask(CTaskTypes::TASK_COMPLEX_TURN_TO_FACE_ENTITY, pPed);
                    }
                    else
                    {
                        m_bAchievedSeekEntity = true;
                        pNextSubTask = CreateSubTask(CTaskTypes::TASK_FINISHED, pPed);
                    }
                }
                break;
            }
            case CTaskTypes::TASK_COMPLEX_TURN_TO_FACE_ENTITY:
                pNextSubTask = CreateSubTask(CTaskTypes::TASK_FINISHED, pPed);
                break;
            case CTaskTypes::TASK_COMPLEX_SEQUENCE:
                pNextSubTask = CreateSubTask(CTaskTypes::TASK_FINISHED, pPed);
                break;
            case CTaskTypes::TASK_SIMPLE_TIRED:
            {
                {
                    CTaskSimpleStandStill standStill(-1, false, false, 8.0f);
                    standStill.ProcessPed(pPed);
                }
                pNextSubTask = CreateSubTask(CTaskTypes::TASK_FINISHED, pPed);
                break;
            }
            case CTaskTypes::TASK_SIMPLE_STAND_STILL:
                if (pPed->m_pAttachToEntity)
                {
                    pNextSubTask = CreateSubTask(CTaskTypes::TASK_SIMPLE_STAND_STILL, pPed);
                }
                else
                {
                    pNextSubTask = CreateFirstSubTask(pPed);
                }
                break;
            case CTaskTypes::TASK_SIMPLE_CAR_DRIVE_TIMED:
                pNextSubTask = CreateFirstSubTask(pPed);
                break;
        }
    }
    return pNextSubTask;
}

template <typename T>
CTask* CTaskComplexSeekEntity<T>::CreateFirstSubTask(CPed* pPed)
{
    CTask* pFirstSubTask;
    m_scanTimer.Set(CTimer::GetTimeInMilliseconds(), m_iPeriod);
    if (m_iMaxSeekTime != -1)
        m_seekTimer.Set(CTimer::GetTimeInMilliseconds(), m_iMaxSeekTime);
    if (m_pEntity == NULL)
    {
        pFirstSubTask = CreateSubTask(CTaskTypes::TASK_SIMPLE_TIRED, pPed);
    }
    else if (pPed->m_nPedFlags.bInVehicle && pPed->m_pMyVehicle)
    {
        pFirstSubTask = CreateSubTask(CTaskTypes::TASK_COMPLEX_LEAVE_CAR, pPed);
    }
    else
    {
        CVector vSeekPos = ComputeSeekPos(pPed);
        CVector vecDiff;
        vecDiff.FromSubtract(pPed->GetPosition(), vSeekPos);
        vecDiff.z = 0.0f;
        const float f2 = vecDiff.MagnitudeSqr();
        if (f2 < m_fTargetRadius * m_fTargetRadius)
        {
            m_bAchievedSeekEntity = true;
            pPed->SetMoveState(PEDMOVE_STILL);
            pFirstSubTask = CreateSubTask(CTaskTypes::TASK_COMPLEX_SEQUENCE, pPed);
        }
        else if (m_fGoToPointDistance != 0.0f)
        {
            if (f2 > m_fGoToPointDistance * m_fGoToPointDistance)
                pFirstSubTask = CreateSubTask(CTaskTypes::TASK_COMPLEX_FOLLOW_NODE_ROUTE, pPed);
            else
                pFirstSubTask = CreateSubTask(CTaskTypes::TASK_COMPLEX_GO_TO_POINT_AND_STAND_STILL, pPed);
        }
        else
            pFirstSubTask = CreateSubTask(CTaskTypes::TASK_COMPLEX_FOLLOW_NODE_ROUTE, pPed);
    }
    return pFirstSubTask;
}

// The in-water test sets pBoatStandingOn to NULL again rather than skipping the search (du4), and the tired branch's
// else creates TASK_FINISHED's (NULL) subtask where Android leaves NULL: that inlined CreateSubTask gives the
// original's unwind states. PC tests the attached entity before the boat, and its DettachPedFromEntity call goes to
// 5e7ec0, labelled CPed__RemoveFromTurretMode. Its call is also what makes cl emit ComputeSeekPos's out-of-line copy
template <typename T>
CTask* CTaskComplexSeekEntity<T>::ControlSubTask(CPed* pPed)
{
    CTask* pReturnTask = m_pSubTask;
    if (m_pSubTask->GetTaskType() == CTaskTypes::TASK_COMPLEX_FOLLOW_NODE_ROUTE || m_pSubTask->GetTaskType() == CTaskTypes::TASK_COMPLEX_GO_TO_POINT_AND_STAND_STILL)
    {
        if (m_pEntity == NULL)
        {
            if (m_pSubTask->MakeAbortable(pPed, ABORT_PRIORITY_URGENT, NULL))
                pReturnTask = CreateSubTask(CTaskTypes::TASK_FINISHED, pPed);
        }
        else if (m_seekTimer.IsSet() && m_seekTimer.IsOutOfTime())
        {
            if (m_pSubTask->MakeAbortable(pPed, ABORT_PRIORITY_URGENT, NULL))
            {
                if (m_bPlayTiredAnim)
                    pReturnTask = CreateSubTask(CTaskTypes::TASK_SIMPLE_TIRED, pPed);
                else
                    pReturnTask = CreateSubTask(CTaskTypes::TASK_FINISHED, pPed);
            }
        }
        else if (m_scanTimer.IsOutOfTime())
        {
            m_scanTimer.Set(CTimer::GetTimeInMilliseconds(), m_iPeriod);
            CVector vSeekPos = ComputeSeekPos(pPed);
            CVector vecDiff;
            vecDiff.FromSubtract(pPed->GetPosition(), vSeekPos);
            vecDiff.z = 0.0f;
            const float f2 = vecDiff.MagnitudeSqr();
            if (m_pSubTask->GetTaskType() == CTaskTypes::TASK_COMPLEX_FOLLOW_NODE_ROUTE)
            {
                if (m_fGoToPointDistance != 0.0f && f2 < (m_fGoToPointDistance - 1.0f) * (m_fGoToPointDistance - 1.0f))
                {
                    if (m_pSubTask->MakeAbortable(pPed, ABORT_PRIORITY_URGENT, NULL))
                        return CreateSubTask(CTaskTypes::TASK_COMPLEX_GO_TO_POINT_AND_STAND_STILL, pPed);
                }
                else
                {
                    CTaskComplexFollowNodeRoute* p = (CTaskComplexFollowNodeRoute*)m_pSubTask;
                    p->SetTarget(pPed, vSeekPos, m_fTargetRadius, m_fSlowDownDistance, m_fFollowNodeThresholdHeightChange, false);
                }
            }
            else if (!((CTaskComplexGoToPointAndStandStill*)m_pSubTask)->WasTaskSuccessful())
            {
                if (m_fGoToPointDistance != 0.0f && f2 > (m_fGoToPointDistance + 1.0f) * (m_fGoToPointDistance + 1.0f))
                {
                    if (m_pSubTask->MakeAbortable(pPed, ABORT_PRIORITY_URGENT, NULL))
                        return CreateSubTask(CTaskTypes::TASK_COMPLEX_FOLLOW_NODE_ROUTE, pPed);
                }
                else
                {
                    CTaskComplexGoToPointAndStandStill* p = (CTaskComplexGoToPointAndStandStill*)m_pSubTask;
                    p->SetTarget(vSeekPos, m_fTargetRadius, m_fSlowDownDistance);
                }
            }
            pReturnTask = m_pSubTask;
        }
    }

    return pReturnTask;
}

template <typename T>
CTask* CTaskComplexSeekEntity<T>::CreateSubTask(const int iSubTaskType, CPed* pPed) const
{
    CTask* pSubTask = NULL;
    switch (iSubTaskType)
    {
        case CTaskTypes::TASK_COMPLEX_LEAVE_CAR:
            pSubTask = new CTaskComplexLeaveCar(pPed->m_pMyVehicle, 0, 0, true, false);
            break;
        case CTaskTypes::TASK_COMPLEX_FOLLOW_NODE_ROUTE:
            pSubTask =
                new CTaskComplexFollowNodeRoute(m_iMoveState, ComputeSeekPos(pPed), m_fTargetRadius, m_fSlowDownDistance, m_fFollowNodeThresholdHeightChange, false, -1, true);
            break;
        case CTaskTypes::TASK_COMPLEX_GO_TO_POINT_AND_STAND_STILL:
            pSubTask = new CTaskComplexGoToPointAndStandStill(m_iMoveState, ComputeSeekPos(pPed), m_fTargetRadius, m_fSlowDownDistance, false, false);
            ((CTaskComplexGoToPointAndStandStill*)pSubTask)->SetTrackingEntity(m_bTrackingEntity);
            break;
        case CTaskTypes::TASK_COMPLEX_TURN_TO_FACE_ENTITY:
            pSubTask = new CTaskComplexTurnToFaceEntityOrCoord(m_pEntity, CTaskSimpleAchieveHeading::ms_fHeadingChangeRateFrac, CTaskSimpleAchieveHeading::ms_fHeadingTolerance);
            break;
        case CTaskTypes::TASK_SIMPLE_STAND_STILL:
            pSubTask = new CTaskSimpleStandStill(2000, false, false, 8.0f);
            break;
        case CTaskTypes::TASK_COMPLEX_SEQUENCE:
            pSubTask = new CTaskComplexSequence();
            if (m_bFaceEntityWhenDone)
            {
                ((CTaskComplexSequence*)pSubTask)
                    ->AddTask(
                        new CTaskComplexTurnToFaceEntityOrCoord(m_pEntity, CTaskSimpleAchieveHeading::ms_fHeadingChangeRateFrac, CTaskSimpleAchieveHeading::ms_fHeadingTolerance));
            }
            ((CTaskComplexSequence*)pSubTask)->AddTask(new CTaskSimpleStandStill(100, false, false, 8.0f));
            break;
        case CTaskTypes::TASK_SIMPLE_TIRED:
            pSubTask = new CTaskSimpleTired(1000);
            break;
        case CTaskTypes::TASK_SIMPLE_CAR_DRIVE_TIMED:
            pSubTask = new CTaskSimpleCarDriveTimed(pPed->m_pMyVehicle, 2000);
            break;
        case CTaskTypes::TASK_FINISHED:
            pSubTask = NULL;
            break;
    }
    return pSubTask;
}

template <typename T>
CVector CTaskComplexSeekEntity<T>::ComputeSeekPos(const CPed* pPed) const
{
    CVector vSeekPos;
    m_entitySeekPosCalculator.ComputeEntitySeekPos(*pPed, *m_pEntity, vSeekPos);
    return vSeekPos;
}

typedef class CTaskComplexSeekEntity<CEntitySeekPosCalculator> TTaskComplexSeekEntityBase;
typedef class CTaskComplexSeekEntity<CEntitySeekPosCalculatorStandard> TTaskComplexSeekEntityStandard;
typedef class CTaskComplexSeekEntity<CEntitySeekPosCalculatorXYOffset> TTaskComplexSeekEntityXYOffset;
typedef class CTaskComplexSeekEntity<CEntitySeekPosCalculatorRadiusAngleOffset> TTaskComplexSeekEntityRadiusAngleOffset;
typedef class CTaskComplexSeekEntity<CEntitySeekPosCalculatorFixedPos> TTaskComplexSeekEntityFixedPos;
