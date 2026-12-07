// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"
#include "../Event/EventGroup.h"
#include "../EventHandler/EventHandler.h"
#include "../Maths/Vector.h"
#include "../Task/TaskManager.h"
#include "../Task/TaskTimer.h"
#include "../Task/TaskTypes.h"

#include <stddef.h>

class C2dEffect;
class CEntity;
class CObject;
class CPed;
class CPtrList;
class CTaskSimpleSwim;
class CVector;
class CVehicle;

class CEntityScanner
{
    friend class CPedIntelligence;

public:
    // ScanForEntitiesInRange's iScanType: which sector list it scans
    enum
    {
        VEHICLE_SCAN,
        PED_SCAN,
        OBJECT_SCAN,
    };
    enum
    {
        MAX_NUM_ENTITIES = 16
    };
    static const int ms_iScanPeriod;

protected:
    CTickCounter m_timer;                  // 0x04
    CEntity* m_entities[MAX_NUM_ENTITIES]; // 0x0c
    CEntity* m_pClosestEntity;             // 0x4c
public:
    CEntityScanner();
    ~CEntityScanner();
    CEntity** GetEntitiesInRange()
    {
        return m_entities;
    }
    CTickCounter* GetTimer()
    {
        return &m_timer;
    }

protected:
    virtual void ScanForEntitiesInRange(const int iScanType, const CPed& ped);
    CEntity* GetClosestEntity() const
    {
        return m_pClosestEntity;
    }

public:
    void Clear();
};

class CVehicleScanner : public CEntityScanner
{
public:
    static const float ms_fRadius;
    CVehicleScanner() {}
    ~CVehicleScanner() {}
    void ScanForVehiclesInRange(const CPed& ped);
    CVehicle* GetClosestVehicleInRange() const;
};

class CPedScanner : public CEntityScanner
{
public:
    CPedScanner() {}
    ~CPedScanner() {}
    void ScanForPedsInRange(const CPed& ped);
    CPed* GetClosestPedInRange() const;
};

class CObjectScanner : public CEntityScanner
{
public:
    CObjectScanner() {}
    ~CObjectScanner() {}
    void ScanForObjectsInRange(const CPed& ped);
    CObject* GetClosestObjectInRange() const;
};

class CPedPotentialCollisionScanner
{
public:
    static const float ms_fPedAvoidDistance;
    CPedPotentialCollisionScanner() {}
    ~CPedPotentialCollisionScanner() {}
};

class CBuildingPotentialCollisionScanner
{
public:
    static const float ms_fLookAheadDistanceWalking;
    static const float ms_fLookAheadDistanceRunning;
    static const float ms_fNormalZThreshold;
    static const int ms_iPeriod;

private:
    CTaskTimer m_timer;

public:
    CBuildingPotentialCollisionScanner();
    ~CBuildingPotentialCollisionScanner() {}
    void SetTimer(const int);
    CTaskTimer* GetTimer();
};

class CObjectPotentialCollisionScanner
{
public:
    static const float ms_fObjectAvoidDistance;
};

class CVehicleThreats
{
    int m_threats[4];

public:
    CVehicleThreats();
    ~CVehicleThreats() {}
    void Add(const int);
    bool IsThreat(const CVehicle&) const
    {
        return false;
    }
};

class CVehicleThreatScanner
{
public:
    CVehicleThreatScanner();
    ~CVehicleThreatScanner() {}
};

class CNearbyFireScanner
{
public:
    static const float ms_fNearbyFireRange;
};

// 0xd4 bytes, from 0x18c of CPedIntelligence
class CEventScanner
{
    friend class CPedIntelligence;

public:
private:
    int32 m_startTime; // 0x00
public:
    CEventScanner();
    ~CEventScanner();
    void ScanForEvents(CPed& ped);
    static uint32 m_sDeadPedWalkingTimer;
};

class CPedStuckChecker
{
    CVector m_vecPreviousPos; // 0x00
    uint16 m_nStuckCounter;   // 0x0c
    uint16 m_nStuck;          // 0x0e
public:
    CPedStuckChecker();
    bool TestPedStuck(CPed* pPed, CEventGroup* pEventGroup);
    uint16 IsPedStuck()
    {
        return m_nStuck;
    }
    void ClearPedStuck()
    {
        m_nStuckCounter = 0;
        m_nStuck = 0;
    }
    // m_nStuck's values
    enum
    {
        PED_NOT_STUCK,
        PED_STUCK_STAND_FOR_JUMP,
        PED_STUCK_JUMP_FALLOFF_SIDE,
    };
};

class CCollisionEventScanner
{
public:
    bool m_bAlreadyHitByCar; // 0x00
    static const float ms_fMinVelToDamagePedSqr;
    static const float ms_fTrailerMinVelToDamagePedSqr;
    CCollisionEventScanner()
    {
        m_bAlreadyHitByCar = false;
    }
    ~CCollisionEventScanner() {}
    void SetHitByCar()
    {
        m_bAlreadyHitByCar = true;
    }
    void ScanForCollisionEvents(CPed& ped, CEventGroup* pEventGroup);
};

class CPedIntelligence
{
    friend class CRunningScript;
    CPed* m_pPed;
    CTaskManager m_taskManager;
    CEventHandler m_eventHandler;                   // 0x34
    CEventGroup m_eventGroup;                       // 0x68
    float m_fHearingRange;                          // 0xB4
    float m_fSeeingRange;                           // 0xB8
    float m_fFollowNodeThresholdDistance;           // 0xBC
    int8 m_iNextEventResponseSequence;              // 0xC0
    uint8 m_iHighestPriorityEventType;              // 0xC1
    uint8 m_iHighestPriorityEventPriority;          // 0xC2
    CVehicleScanner m_vehicleScanner;               // 0xC4
    CPedScanner m_pedScanner;                       // 0x114
    CEventScanner m_eventScanner;                   // 0x17C
    CCollisionEventScanner m_collisionEventScanner; // 0x250
    CPedStuckChecker m_stuckChecker;                // 0x254
    int m_iStaticCounter;                           // 0x264
    uint32 m_iNumFramesWithoutCollision;            // 0x268
    CVector m_vPedPositionAtFirstCollision;         // 0x26C
    CEntity* m_pInterestingEntities[3];             // 0x278
public:
    CPedIntelligence(CPed* pPed);
    ~CPedIntelligence();
    static void* operator new(size_t nSize);
    static void* operator new(size_t nSize, int32 index);
    static void operator delete(void* pVoid);
    static void operator delete(void* pVoid, int32 index);
    float CanSeeEntityWithLights(const CEntity* pTargetEnt, bool bHasSeenEnt) const;
    void ProcessFirst();
    static const int ms_iStaticCounterStuckCount;
    static const float ms_fSenseRange;
    static const float ms_fSenseRangeOfMissionPeds;
    static const float ms_fSenseRangeOfGangPeds;
    static const float ms_fFollowNodeThresholdDistance;
    static int ms_iDesiredMoveState;
    int GetCurrentEventType() const
    {
        return m_eventHandler.GetCurrentEventType();
    }
    CEvent* GetCurrentEvent() const
    {
        return m_eventHandler.GetCurrentEvent();
    }
    int GetNumEventsInQueue() const
    {
        return m_eventGroup.GetNumEventsInQueue();
    }
    int GetStaticCounter() const
    {
        return m_iStaticCounter;
    }
    CEventScanner* GetEventScanner()
    {
        return &m_eventScanner;
    }
    float GetSenseRange() const
    {
        return MAX(m_fHearingRange, m_fSeeingRange);
    }
    void FlushIntelligence();
    int CountTasks(SArray<CTask*>&) const;
    int CountEvents() const;
    class CEntity** GetNearbyPeds()
    {
        return m_pedScanner.GetEntitiesInRange();
    }
    void AddTaskPrimary(CTask* pTask, const bool bForce)
    {
        m_taskManager.SetTask(pTask, TASK_PRIORITY_PRIMARY, bForce);
    }
    CTask* GetTaskSecondaryFacialComplex() const
    {
        return m_taskManager.GetTaskSecondary(TASK_SECONDARY_FACIAL_COMPLEX);
    }
    float GetFollowNodeThresholdDistance() const
    {
        return m_fFollowNodeThresholdDistance;
    }
    class CEntity** GetNearbyVehicles()
    {
        return m_vehicleScanner.GetEntitiesInRange();
    }
    int GetMaxNumVehiclesInRange() const
    {
        return CEntityScanner::MAX_NUM_ENTITIES;
    }
    CTaskManager& GetTaskManager()
    {
        return m_taskManager;
    }
    void AddTaskDefault(CTask* pTask, const bool bForce)
    {
        m_taskManager.SetTask(pTask, TASK_PRIORITY_DEFAULT, bForce);
    }
    void AddTaskSecondarySay(CTask* pTask)
    {
        m_taskManager.SetTaskSecondary(pTask, TASK_SECONDARY_SAY);
    }
    void AddTaskSecondaryAttack(CTask* pTask)
    {
        m_taskManager.SetTaskSecondary(pTask, TASK_SECONDARY_ATTACK);
    }
    void AddTaskSecondaryFacialComplex(CTask* pTask)
    {
        m_taskManager.SetTaskSecondary(pTask, TASK_SECONDARY_FACIAL_COMPLEX);
    }
    void AddTaskSecondaryPartialAnim(CTask* pTask)
    {
        m_taskManager.SetTaskSecondary(pTask, TASK_SECONDARY_PARTIAL_ANIM);
    }
    void AddTaskSecondaryIK(CTask* pTask)
    {
        m_taskManager.SetTaskSecondary(pTask, TASK_SECONDARY_IK);
    }
    void AddTaskSecondary(CTask* pTask, const int iType)
    {
        m_taskManager.SetTaskSecondary(pTask, iType);
    }
    int GetNextEventResponseSequence() const
    {
        return m_iNextEventResponseSequence;
    }
    void StopTimers(const CEvent* pEvent)
    {
        m_taskManager.StopTimers(pEvent);
    }
    CTask* GetTaskPhysResponse() const
    {
        return m_taskManager.GetTask(TASK_PRIORITY_PHYSICAL_RESPONSE);
    }
    CTask* GetTaskEventResponse() const
    {
        CTask* p = m_taskManager.GetTask(TASK_PRIORITY_PHYSICAL_RESPONSE);
        if (p == NULL)
            p = m_taskManager.GetTask(TASK_PRIORITY_EVENT_RESPONSE_TEMP);
        if (p == NULL)
            p = m_taskManager.GetTask(TASK_PRIORITY_EVENT_RESPONSE_NONTEMP);
        return p;
    }
    CTask* GetTempTaskEventResponse() const
    {
        return m_taskManager.GetTask(TASK_PRIORITY_EVENT_RESPONSE_TEMP);
    }
    CTask* GetNonTempTaskEventResponse() const
    {
        CTask* p = m_taskManager.GetTask(TASK_PRIORITY_PHYSICAL_RESPONSE);
        if (p == NULL)
            p = m_taskManager.GetTask(TASK_PRIORITY_EVENT_RESPONSE_NONTEMP);
        return p;
    }
    CTask* GetTaskPrimary() const
    {
        return m_taskManager.GetTask(TASK_PRIORITY_PRIMARY);
    }
    CTask* GetTaskDefault() const
    {
        return m_taskManager.GetTask(TASK_PRIORITY_DEFAULT);
    }
    CTask* GetTaskSecondaryDuck() const
    {
        return m_taskManager.GetTaskSecondary(TASK_SECONDARY_DUCK);
    }
    CTask* GetTaskSecondarySay() const
    {
        return m_taskManager.GetTaskSecondary(TASK_SECONDARY_SAY);
    }
    void ClearTaskEventResponse()
    {
        m_taskManager.ClearTaskEventResponse();
    }
    CTask* GetTaskSecondaryAttack() const
    {
        return m_taskManager.GetTaskSecondary(TASK_SECONDARY_ATTACK);
    }
    uint16 IsPedStuckInAir()
    {
        return m_stuckChecker.IsPedStuck();
    }
    CTask* GetTaskSecondaryPartialAnim() const
    {
        return m_taskManager.GetTaskSecondary(TASK_SECONDARY_PARTIAL_ANIM);
    }
    CTask* GetTaskSecondaryIK() const
    {
        return m_taskManager.GetTaskSecondary(TASK_SECONDARY_IK);
    }
    CTask* GetTaskSecondary(const int iType) const
    {
        return m_taskManager.GetTaskSecondary(iType);
    }
    CTask* GetTaskActive() const
    {
        return m_taskManager.GetActiveTask();
    }
    CTask* GetTaskActiveSimplest() const
    {
        return m_taskManager.GetSimplestActiveTask();
    }
    bool HasTaskSecondary(const CTask* pTask) const
    {
        return m_taskManager.HasTaskSecondary(pTask);
    }
    void ClearTasks(const bool bClearMainTask, const bool bClearSecondaryTask);
    void FlushImmediately(const bool bRestartDefaultTasks);
    CEvent* AddEvent(CEvent& rEvent, const bool bForcePersistence)
    {
        return m_eventGroup.Add(rEvent, bForcePersistence);
    }
    void RemoveEvent(CEvent* pEvent)
    {
        m_eventGroup.Remove(pEvent);
    }
    CEvent* GetEventOfType(const int iEventType) const
    {
        return m_eventGroup.GetEventOfType(iEventType);
    }
    bool HasEvent(const CEvent* pEvent) const
    {
        return m_eventGroup.HasEvent(pEvent);
    }
    void TickEvents()
    {
        m_eventGroup.TickEvents();
    }
    void RemoveInvalidEvents(bool bEverythingButScriptEvents)
    {
        m_eventGroup.RemoveInvalidEvents(bEverythingButScriptEvents);
    }
    void ReorganiseEvents()
    {
        m_eventGroup.Reorganise();
    }
    CEvent* GetHighestPriorityEvent() const
    {
        return m_eventGroup.GetHighestPriorityEvent();
    }
    bool IsFriendlyWith(const CPed& otherPed) const;
    bool IsThreatenedBy(const CPed& otherPed) const;
    CPed* GetClosestPedInRange() const
    {
        return m_pedScanner.GetClosestPedInRange();
    }
    CVehicle* GetClosestVehicleInRange() const
    {
        return m_vehicleScanner.GetClosestVehicleInRange();
    }
    void Process();
    void ProcessAfterPreRender();
    void RecordEventForScript(const int iEventType, const int iEventPriority);
    void ClearPedStuckInAir()
    {
        m_stuckChecker.ClearPedStuck();
    }
    bool IsPedGoingForCarDoor();
    class CTaskSimpleFight* GetTaskFighting() const;
    void AddTaskSecondaryDuck(CTask* pTask)
    {
        m_taskManager.SetTaskSecondary(pTask, TASK_SECONDARY_DUCK);
    }
    CTask* FindTaskEventResponseByType(const int iType) const
    {
        CTask* p = m_taskManager.FindTaskByType(TASK_PRIORITY_EVENT_RESPONSE_TEMP, iType);
        if (!p)
            p = m_taskManager.FindTaskByType(TASK_PRIORITY_EVENT_RESPONSE_NONTEMP, iType);
        return p;
    }
    CTask* FindTaskPrimaryByType(const int iType) const
    {
        return m_taskManager.FindTaskByType(TASK_PRIORITY_PRIMARY, iType);
    }
    CTask* FindTaskDefaultByType(const int iType) const
    {
        return m_taskManager.FindTaskByType(TASK_PRIORITY_DEFAULT, iType);
    }
    CTask* FindTaskByType(const int iType) const;
    int GetMoveStateFromGoToTask() const;
    CVehicle* IsInACarOrEnteringOne();
    class CTaskSimpleUseGun* GetTaskUseGun() const;
    CTask* FindTaskActiveByType(const int iType) const
    {
        return m_taskManager.FindActiveTaskByType(iType);
    }
    CTaskSimpleSwim* GetTaskSwim() const;
    void SetTaskDuckSecondary(uint16 nTime);
    class CTaskSimpleHoldEntity* GetTaskHold(const bool bOnlyReturnSecondaryTask) const;
    class CTaskSimpleJetPack* GetTaskJetPack() const;
    class CTaskSimpleInAir* GetTaskInAir() const;
    class CTaskSimpleClimb* GetTaskClimb() const;
    void AddTaskPhysResponse(CTask* pTask, const bool bForce);
    void AddTaskEventResponseTemp(CTask* pTask, const bool bForce);
    void AddTaskEventResponseNonTemp(CTask* pTask, const bool bForce);
    void AddTaskPrimaryMaybeInGroup(CTask* pTask, const bool bAcceptWhenDead);
    int GetMaxNumPedsInRange() const
    {
        return CEntityScanner::MAX_NUM_ENTITIES;
    }
    bool IsRespondingToEvent(const int iEventType) const;
    CCollisionEventScanner* GetCollisionScanner()
    {
        return &m_collisionEventScanner;
    }
    void SetHearingRange(const float fRange);
    void SetSeeingRange(const float fRange);
    bool IsInSeeingRange(const CVector& vTarget) const;
    class CTaskSimpleThrowProjectile* GetTaskThrow() const;
    bool GetUsingParachute() const;
    void ClearTaskDuckSecondary();
    void ActivateEffectScanner();
    void DeActivateEffectScanner();
    class CTaskSimpleDuck* GetTaskDuck(bool bSecondaryVersionOnly) const;
    static bool AreFriends(const CPed& ped1, const CPed& ped2);
    bool Respects(const CPed& otherPed) const;
    bool IsInSeeingRange(CEntity* entity) const;
    void ProcessAfterProcCol();
    bool TestForStealthKill(CPed* pTargetPed, bool bAboutToDoKill);
    bool HasInterestingEntites();
    bool IsInterestingEntity(CEntity* pEntity);
    void LookAtInterestingEntities();

private:
    static const uint32 ms_iNumCollisionFramesTolerance;
    static const float ms_iStaticCountColPosToleranceSqr;

private:
    void ProcessStaticCounter();

public:
    bool HasEventOfType(const CEvent* pEvent) const
    {
        return m_eventGroup.HasEventOfType(pEvent);
    }
};
