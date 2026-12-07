#include "EventHandler.h"

#include "../Animation/AnimBlendAssociation.h"
#include "../Animation/AnimManager.h"
#include "../Animation/RpAnimBlend.h"
#include "../Audio/PC/GlobalSpeechContexts.h"
#include "../Buildings/Building.h"
#include "../Collision/ColModel.h"
#include "../Control/Route.h"
#include "../Core/Camera.h"
#include "../Core/General.h"
#include "../Core/Stats.h"
#include "../Core/Timer.h"
#include "../Core/Wanted.h"
#include "../Core/World.h"
#include "../Core/player.h"
#include "../Effects/fx.h"
#include "../Event/EventTypes.h"
#include "../Event/Events.h"
#include "../ModelInfo/ModelInfo.h"
#include "../ModelInfo/PedModelInfo.h"
#include "../ModelInfo/VehicleModelInfo.h"
#include "../Peds/Ped.h"
#include "../Peds/PedAttractor.h"
#include "../Peds/PedGeometryAnalyser.h"
#include "../Peds/PedGroup.h"
#include "../Peds/PedIntelligence.h"
#include "../Peds/PedTaskRecord.h"
#include "../Peds/PedType.h"
#include "../Peds/PlayerPed.h"
#include "../Ragdoll/IKChain.h"
#include "../Task/Task.h"
#include "../Task/TaskAnims.h"
#include "../Task/TaskAttack.h"
#include "../Task/TaskBasic.h"
#include "../Task/TaskCar.h"
#include "../Task/TaskCollisionResponse.h"
#include "../Task/TaskEmergencyServices.h"
#include "../Task/TaskFlee.h"
#include "../Task/TaskGangs.h"
#include "../Task/TaskGoTo.h"
#include "../Task/TaskJumpFall.h"
#include "../Task/TaskPartner.h"
#include "../Task/TaskPolice.h"
#include "../Task/TaskSecondary.h"
#include "../Task/TaskSeekEntity.h"
#include "../Task/TaskThreatResponse.h"
#include "../Task/TaskTypes.h"
#include "../Vehicles/Bike.h"
#include "../Vehicles/Vehicle.h"
#include "../Vehicles/handlingMgr.h"
#include "../Weapons/Weapon.h"

CEventHandlerHistory::~CEventHandlerHistory()
{
    Flush();
}

void CEventHandlerHistory::Flush()
{
    ClearAllEvents();

    if (m_pStoredEventActive)
    {
        delete m_pStoredEventActive;
        m_pStoredEventActive = NULL;
    }
}

bool CEventHandlerHistory::IsRespondingToEvent(const int iEventType) const
{
    bool b;
    if (iEventType == -1)
    {
        b = (m_pCurrentEventActive || m_pStoredEventActive);
    }
    else
    {
        b = false;
        if (m_pCurrentEventActive && m_pCurrentEventActive->GetEventType() == iEventType)
        {
            b = true;
        }
        if (m_pStoredEventActive && m_pStoredEventActive->GetEventType() == iEventType)
        {
            b = true;
        }
    }
    return b;
}

void CEventHandlerHistory::StoreActiveEvent()
{
    if (m_pStoredEventActive)
    {
        delete m_pStoredEventActive;
    }
    m_pStoredEventActive = m_pCurrentEventActive;
    m_storeTimer.Set(CTimer::GetTimeInMilliseconds(), 2000);
}

void CEventHandlerHistory::TickStoredEvent(CPed* pPed)
{
    if (m_pStoredEventActive)
    {
        if (m_pCurrentEventPassive == NULL)
        {
            m_pCurrentEventActive = m_pStoredEventActive;
            m_pStoredEventActive = NULL;
        }
    }
}

void CEventHandlerHistory::RecordCurrentEvent(CPed* pPed, const CEvent& rCurrentEvent)
{
    if (rCurrentEvent.GetEventType() == CEventTypes::EVENT_SCRIPT_COMMAND)
    {
        return;
    }

    if (!CEventHandler::IsTemporaryEvent(rCurrentEvent))
    {
        if (m_pCurrentEventActive)
        {
            delete m_pCurrentEventActive;
        }
        m_pCurrentEventActive = rCurrentEvent.Clone();
        if (m_pStoredEventActive)
        {
            delete m_pStoredEventActive;
        }
        m_pStoredEventActive = NULL;
        if (m_pCurrentEventPassive)
        {
            delete m_pCurrentEventPassive;
        }
        m_pCurrentEventPassive = NULL;
    }
    else
    {
        if (m_pCurrentEventActive)
        {
            StoreActiveEvent();
            m_pCurrentEventActive = NULL;
        }
        if (m_pCurrentEventPassive)
        {
            delete m_pCurrentEventPassive;
        }
        m_pCurrentEventPassive = rCurrentEvent.Clone();
    }
}

void CEventHandlerHistory::ClearAllEvents()
{
    ClearTempEvent();
    ClearNonTempEvent();
}

void CEventHandlerHistory::ClearTempEvent()
{
    if (m_pCurrentEventPassive)
        delete m_pCurrentEventPassive;
    m_pCurrentEventPassive = NULL;
}

void CEventHandlerHistory::ClearNonTempEvent()
{
    if (m_pCurrentEventActive)
        delete m_pCurrentEventActive;
    m_pCurrentEventActive = NULL;
}

CEvent* CEventHandlerHistory::GetCurrentEvent() const
{
    if (m_pCurrentEventPassive)
    {
        return m_pCurrentEventPassive;
    }
    else if (m_pCurrentEventActive)
    {
        return m_pCurrentEventActive;
    }
    return NULL;
}

bool CEventHandlerHistory::TakesPriorityOverCurrentEvent(const CEvent& newEvent)
{
    if (m_pCurrentEventActive)
    {
        return newEvent.TakesPriorityOver(*m_pCurrentEventActive);
    }
    else if (m_pCurrentEventPassive)
    {
        if (CEventHandler::IsTemporaryEvent(newEvent))
        {
            return newEvent.TakesPriorityOver(*m_pCurrentEventPassive);
        }
        else
        {
            return newEvent.TakesPriorityOver(*m_pCurrentEventPassive) && (!m_pStoredEventActive || newEvent.TakesPriorityOver(*m_pStoredEventActive));
        }
    }
    else
    {
        return true;
    }
}

CEventHandler::CEventHandler(CPed* pPed) : m_pPed(pPed)
{
    ResetResponse();
}

CEventHandler::~CEventHandler() {}

int CEventHandler::GetCurrentEventType() const
{
    int iCurrentEvent = -1;
    const CEvent* pEvent = m_history.GetCurrentEvent();
    if (pEvent)
    {
        iCurrentEvent = pEvent->GetEventType();
    }
    return iCurrentEvent;
}

void CEventHandler::SetEventResponseTask(const CEvent& event) const
{
    CPedIntelligence* pPedIntelligence = m_pPed->GetPedIntelligence();
    if (m_pTaskPhysResponse)
    {
        pPedIntelligence->AddTaskPhysResponse(m_pTaskPhysResponse, true);
    }
    if (m_pTaskEventResponse)
    {
        if (IsTemporaryEvent(event))
        {
            pPedIntelligence->AddTaskEventResponseTemp(m_pTaskEventResponse, false);
        }
        else
        {
            pPedIntelligence->AddTaskEventResponseTemp(NULL, false);
            pPedIntelligence->AddTaskEventResponseNonTemp(m_pTaskEventResponse, false);
        }
    }
    if (m_pTaskSecondaryAim)
    {
        if (pPedIntelligence->GetTaskSecondaryAttack())
        {
            pPedIntelligence->GetTaskSecondaryAttack()->MakeAbortable(m_pPed, CTask::ABORT_PRIORITY_URGENT, NULL);
        }
        pPedIntelligence->AddTaskSecondaryAttack(m_pTaskSecondaryAim);
    }
    if (m_pTaskSecondarySay)
    {
        pPedIntelligence->AddTaskSecondarySay(m_pTaskSecondarySay);
    }
    if (m_pTaskSecondaryPartialAnim)
    {
        pPedIntelligence->AddTaskSecondaryPartialAnim(m_pTaskSecondaryPartialAnim);
    }
}

void CEventHandler::HandleEvents()
{
    m_history.TickStoredEvent(m_pPed);

    CPedIntelligence* pPedIntelligence = m_pPed->GetPedIntelligence();
    CTask* pAbortedTaskEventResponse = m_history.GetAbortedTask();
    CTask* pTaskEventResponse = pPedIntelligence->GetTaskEventResponse();
    CTask* pTempTaskEventResponse = pPedIntelligence->GetTempTaskEventResponse();
    CTask* pNonTempTaskEventResponse = pPedIntelligence->GetNonTempTaskEventResponse();
    CEvent* pHighestPriorityEvent = pPedIntelligence->GetHighestPriorityEvent();
    pPedIntelligence->TickEvents();

    if (pAbortedTaskEventResponse)
    {
        if (pTaskEventResponse == NULL)
        {
            m_history.RecordAbortedTask(NULL);
        }
        else if (pAbortedTaskEventResponse == pTaskEventResponse)
        {
            m_history.RecordAbortedTask(pTaskEventResponse);
        }
        else
        {
            m_history.RecordAbortedTask(NULL);
        }
    }

    if (pTempTaskEventResponse == NULL && pNonTempTaskEventResponse == NULL)
    {
        m_history.RecordAbortedTask(NULL);
    }
    if (pTempTaskEventResponse == NULL)
    {
        m_history.ClearTempEvent();
    }
    if (pNonTempTaskEventResponse == NULL)
    {
        m_history.ClearNonTempEvent();
    }

    if (pHighestPriorityEvent && pHighestPriorityEvent->GetEventType() == CEventTypes::EVENT_DAMAGE)
    {
        m_pPed->SetIsStatic(false);
    }

    if (pHighestPriorityEvent == NULL)
    {
        if (pTaskEventResponse == NULL)
        {
            m_history.RecordAbortedTask(NULL);
            m_history.ClearAllEvents();
        }
    }
    else if (m_history.GetCurrentEvent() && !m_history.GetCurrentEvent()->CanBeInterruptedBySameEvent() &&
             m_history.GetCurrentEvent()->GetEventType() == pHighestPriorityEvent->GetEventType())
    {
        pPedIntelligence->RemoveEvent(pHighestPriorityEvent);
        pPedIntelligence->RemoveInvalidEvents(false);
        pPedIntelligence->ReorganiseEvents();
        pHighestPriorityEvent = NULL;
        if (pTaskEventResponse == NULL)
        {
            m_history.RecordAbortedTask(NULL);
            m_history.ClearAllEvents();
        }
    }
    else
    {
        if (m_history.TakesPriorityOverCurrentEvent(*pHighestPriorityEvent))
        {
            bool bReadyForNewTask = true;
            CTask* pTaskActive = pPedIntelligence->GetTaskActive();
            if (pTaskActive && pTaskActive->MakeAbortable(m_pPed, CTask::ABORT_PRIORITY_URGENT, pHighestPriorityEvent) == false)
            {
                bReadyForNewTask = false;
            }
            if (bReadyForNewTask == true)
            {
                pPedIntelligence->StopTimers(pHighestPriorityEvent);
            }

            if (pTaskEventResponse == NULL)
            {
                if (pAbortedTaskEventResponse == NULL)
                {
                    if (bReadyForNewTask == false)
                    {
                        pHighestPriorityEvent->UnTick();
                    }
                    else
                    {
                        ComputeEventResponseTask(pHighestPriorityEvent, NULL);
                        if (m_pTaskEventResponse)
                        {
                            m_history.RecordCurrentEvent(m_pPed, *pHighestPriorityEvent);
                        }
                        SetEventResponseTask(*pHighestPriorityEvent);
                        pPedIntelligence->RemoveEvent(pHighestPriorityEvent);
                    }
                }
                else
                {
                    ComputeEventResponseTask(pHighestPriorityEvent, pAbortedTaskEventResponse);
                    m_history.RecordAbortedTask(NULL);
                    if (m_pTaskEventResponse)
                    {
                        m_history.RecordCurrentEvent(m_pPed, *pHighestPriorityEvent);
                    }
                    SetEventResponseTask(*pHighestPriorityEvent);
                    pPedIntelligence->RemoveEvent(pHighestPriorityEvent);
                }
            }
            else
            {
                if (bReadyForNewTask)
                {
                    ComputeEventResponseTask(pHighestPriorityEvent, pAbortedTaskEventResponse);
                    m_history.RecordAbortedTask(NULL);
                    if (m_pTaskEventResponse)
                    {
                        m_history.RecordCurrentEvent(m_pPed, *pHighestPriorityEvent);
                    }
                    SetEventResponseTask(*pHighestPriorityEvent);
                    pPedIntelligence->RemoveEvent(pHighestPriorityEvent);
                }
                else
                {
                    pHighestPriorityEvent->UnTick();
                    pTaskActive->MakeAbortable(m_pPed, CTask::ABORT_PRIORITY_LEISURE, pHighestPriorityEvent);
                    m_history.RecordAbortedTask(pTaskEventResponse);
                }
            }
        }
        pPedIntelligence->RemoveInvalidEvents(false);
        pPedIntelligence->ReorganiseEvents();
    }
}

CTask* CEventHandler::ComputeEventResponseTask(const CPed& ped, const CEvent& rEvent)
{
    CTask* p = NULL;
    CEventHandler h((CPed*)&ped);
    h.ComputeEventResponseTask((CEvent*)&rEvent, NULL);
    if (h.m_pTaskEventResponse)
    {
        p = h.m_pTaskEventResponse;
        h.m_pTaskEventResponse = NULL;
    }
    h.Flush();
    return p;
}

void CEventHandler::Flush()
{
    if (m_pTaskPhysResponse)
        delete m_pTaskPhysResponse;
    m_pTaskPhysResponse = NULL;
    if (m_pTaskEventResponse)
        delete m_pTaskEventResponse;
    m_pTaskEventResponse = NULL;
    if (m_pTaskSecondaryAim)
        delete m_pTaskSecondaryAim;
    m_pTaskSecondaryAim = NULL;
    if (m_pTaskSecondarySay)
        delete m_pTaskSecondarySay;
    m_pTaskSecondarySay = NULL;
    if (m_pTaskSecondaryPartialAnim)
        delete m_pTaskSecondaryPartialAnim;
    m_pTaskSecondaryPartialAnim = NULL;
    m_history.Flush();
}

void CEventHandler::FlushImmediately()
{
    m_history.Flush();
}

void CEventHandler::ComputeEventResponseTask(CEvent* pEvent, CTask* pAbortedTaskEventResponse)
{
    ResetResponse();

    CTask* pTaskActive = m_pPed->GetPedIntelligence()->GetTaskActive();
    CTask* pTaskActiveSimplest = pTaskActive ? m_pPed->GetPedIntelligence()->GetTaskActiveSimplest() : NULL;

    int iEventType = pEvent->GetEventType();

    switch (pEvent->GetEventType())
    {
        case CEventTypes::EVENT_VEHICLE_COLLISION:
            ComputeVehicleCollisionResponse(pEvent, pTaskActive, pTaskActiveSimplest);
            break;
        case CEventTypes::EVENT_OBJECT_COLLISION:
            ComputeObjectCollisionResponse(pEvent, pTaskActive, pTaskActiveSimplest);
            break;
        case CEventTypes::EVENT_BUILDING_COLLISION:
            ComputeBuildingCollisionResponse(pEvent, pTaskActive, pTaskActiveSimplest);
            break;
        case CEventTypes::EVENT_DRAGGED_OUT_CAR:
            ComputeDraggedOutCarResponse(pEvent, pTaskActive, pTaskActiveSimplest);
            break;
        case CEventTypes::EVENT_DAMAGE:
            ComputeDamageResponse(pEvent, pTaskActive, pTaskActiveSimplest, pAbortedTaskEventResponse);
            break;
        case CEventTypes::EVENT_DEATH:
            ComputeDeathResponse(pEvent, pTaskActive, pTaskActiveSimplest);
            break;
        case CEventTypes::EVENT_ATTRACTOR:
        case CEventTypes::EVENT_SCRIPTED_ATTRACTOR:
            ComputeAttractorResponse(pEvent, pTaskActive, pTaskActiveSimplest);
            break;
        case CEventTypes::EVENT_PED_ENTERED_MY_VEHICLE:
            ComputePedEnteredVehicleResponse(pEvent, pTaskActive, pTaskActiveSimplest);
            break;
        case CEventTypes::EVENT_KNOCK_OFF_BIKE:
            ComputeKnockOffBikeResponse(pEvent, pTaskActive, pTaskActiveSimplest);
            break;
        case CEventTypes::EVENT_SCRIPT_COMMAND:
            ComputeScriptCommandResponse(pEvent, pTaskActive, pTaskActiveSimplest);
            break;
        case CEventTypes::EVENT_IN_AIR:
            if (!m_pPed->GetIsStanding())
                m_pTaskEventResponse = new CTaskComplexInAirAndLand(false, false);
            break;
        case CEventTypes::EVENT_STUCK_IN_AIR:
            m_pTaskEventResponse = new CTaskComplexStuckInAir();
            break;
        case CEventTypes::EVENT_VEHICLE_DIED:
            ComputeVehicleDiedResponse(pEvent, pTaskActive, pTaskActiveSimplest);
            break;
        case CEventTypes::EVENT_ON_FIRE:
            ComputeOnFireResponse(pEvent, pTaskActive, pTaskActiveSimplest);
            break;
        case CEventTypes::EVENT_HIT_BY_WATER_CANNON:
            ComputeWaterCannonResponse(pEvent, pTaskActive, pTaskActiveSimplest);
            break;
        case CEventTypes::EVENT_IN_WATER:
            ComputeInWaterResponse(pEvent, pTaskActive, pTaskActiveSimplest);
            break;
        case CEventTypes::EVENT_GOT_KNOCKED_OVER_BY_CAR:
            ComputeGotKnockedOverByCarResponse(pEvent, pTaskActive, pTaskActiveSimplest);
            break;
        case CEventTypes::EVENT_CAR_UPSIDE_DOWN:
            ComputeCarUpsideDownResponse(pEvent, pTaskActive, pTaskActiveSimplest);
            break;
        case CEventTypes::EVENT_ON_ESCALATOR:
            ComputeOnEscalatorResponse(pEvent, pTaskActive, pTaskActiveSimplest);
            break;
    }
}

void CEventHandler::ComputeDraggedOutCarResponse(CEvent* pEvent, CTask* pTaskActive, CTask* pTaskActiveSimplest)
{
    CEventDraggedOutCar* pEventDraggedOutCar = (CEventDraggedOutCar*)pEvent;
    CVehicle* pVehicle = pEventDraggedOutCar->GetVehicle();
    CPed* pDraggingPed = pEventDraggedOutCar->GetDraggingPed();
    const bool bWasDriver = pEventDraggedOutCar->GetWasDriver();

    if (!m_pPed->IsPlayer() && pVehicle)
    {
        if (pVehicle->pHandling->AnimGroup + ANIM_VEH_STD == ANIM_VEH_COACH)
        {
            m_pTaskEventResponse =
                new CTaskComplexSmartFleeEntity(pDraggingPed, false, CTaskComplexSmartFleeEntity::ms_fSafeDistance, CTaskComplexSmartFleeEntity::ms_iFleeTime,
                                                CTaskComplexSmartFleeEntity::ms_iEntityPosCheckPeriod, CTaskComplexSmartFleeEntity::ms_fEntityPosChangeThreshold);
            return;
        }
    }
    else
    {
        return;
    }

    const int iTaskType = pEventDraggedOutCar->GetResponseTaskType();

    CTaskComplexLeaveCar* pLeaveCar = NULL;
    if (pVehicle->pDriver == m_pPed || pVehicle->pPassengers[0] == m_pPed)
    {
        pLeaveCar = new CTaskComplexLeaveCar(pVehicle, 0, 0, false, true);
    }

    m_pTaskEventResponse = NULL;
    switch (iTaskType)
    {
        case CTaskTypes::TASK_NONE:
            m_pTaskEventResponse = NULL;
            break;
        case CTaskTypes::TASK_COMPLEX_KILL_PED_ON_FOOT:
            if (pDraggingPed)
            {
                if (!IsKillTaskAppropriate(m_pPed, pDraggingPed, *pEvent))
                {
                    m_pTaskEventResponse =
                        new CTaskComplexSmartFleeEntity(pDraggingPed, false, CTaskComplexSmartFleeEntity::ms_fSafeDistance, CTaskComplexSmartFleeEntity::ms_iFleeTime,
                                                        CTaskComplexSmartFleeEntity::ms_iEntityPosCheckPeriod, CTaskComplexSmartFleeEntity::ms_fEntityPosChangeThreshold);
                }
                else
                {
                    CTaskComplexSequence* pSeq = new CTaskComplexSequence();
                    m_pTaskEventResponse = pSeq;
                    if ((CGeneral::GetRandomNumber() & 1023) > 512)
                    {
                        float fHeading =
                            CGeneral::GetRadianAngleBetweenPoints(pDraggingPed->GetPosition().x, pDraggingPed->GetPosition().y, m_pPed->GetPosition().x, m_pPed->GetPosition().y);
                        fHeading = CGeneral::LimitRadianAngle(fHeading);
                        pSeq->AddTask(
                            new CTaskSimpleAchieveHeading(fHeading, CTaskSimpleAchieveHeading::ms_fHeadingChangeRateFrac, CTaskSimpleAchieveHeading::ms_fHeadingTolerance));
                        pSeq->AddTask(new CTaskSimpleShakeFist());
                    }
                    else
                    {
                        pSeq->AddTask(new CTaskSimplePause(CGeneral::GetRandomNumberInRange(500, 1500)));
                    }
                    pSeq->AddTask(new CTaskComplexKillPedOnFoot(pDraggingPed, -1, 0, 0, 0, true));
                    if (m_pPed)
                    {
                        m_pPed->Say(CONTEXT_GLOBAL_JACKED_ON_STREET, 0, 1.0f, false, false, false);
                    }
                    if (bWasDriver)
                    {
                        pSeq->AddTask(new CTaskComplexEnterCarAsDriver(pVehicle));
                    }
                    else
                    {
                        pSeq->AddTask(new CTaskComplexEnterCarAsPassenger(pVehicle, 0, false));
                    }
                }
            }
            else
            {
                // original bug: pDraggingPed is NULL on this branch, and both of its uses below read through it
                CTaskComplexSequence* pSeq = new CTaskComplexSequence();
                m_pTaskEventResponse = pSeq;
                if ((CGeneral::GetRandomNumber() & 1023) > 512)
                {
                    float fHeading =
                        CGeneral::GetRadianAngleBetweenPoints(pDraggingPed->GetPosition().x, pDraggingPed->GetPosition().y, m_pPed->GetPosition().x, m_pPed->GetPosition().y);
                    fHeading = CGeneral::LimitRadianAngle(fHeading);
                    pSeq->AddTask(new CTaskSimpleAchieveHeading(fHeading, CTaskSimpleAchieveHeading::ms_fHeadingChangeRateFrac, CTaskSimpleAchieveHeading::ms_fHeadingTolerance));
                    pSeq->AddTask(new CTaskSimpleShakeFist());
                }
                else
                {
                    pSeq->AddTask(new CTaskSimplePause(CGeneral::GetRandomNumberInRange(500, 1500)));
                }
                if (bWasDriver)
                {
                    pSeq->AddTask(new CTaskComplexStealCar(pVehicle));
                }
                else
                {
                    pSeq->AddTask(new CTaskComplexDragPedFromCar(pDraggingPed, 0));
                    pSeq->AddTask(new CTaskComplexEnterCarAsPassenger(pVehicle, 0, false));
                }
            }
            break;
        case CTaskTypes::TASK_COMPLEX_KILL_CRIMINAL:
            if (pDraggingPed)
            {
                if (pDraggingPed->IsPlayer())
                {
                    m_pTaskEventResponse = NULL;
                }
                else
                {
                    m_pTaskEventResponse = new CTaskComplexKillCriminal(pDraggingPed, false);
                }
            }
            break;
        case CTaskTypes::TASK_COMPLEX_STEAL_CAR:
        {
            CTaskComplexSequence* pSeq = new CTaskComplexSequence();
            m_pTaskEventResponse = pSeq;
            if ((CGeneral::GetRandomNumber() & 1023) > 512)
            {
                float fHeading =
                    CGeneral::GetRadianAngleBetweenPoints(pDraggingPed->GetPosition().x, pDraggingPed->GetPosition().y, m_pPed->GetPosition().x, m_pPed->GetPosition().y);
                fHeading = CGeneral::LimitRadianAngle(fHeading);
                pSeq->AddTask(new CTaskSimpleAchieveHeading(fHeading, CTaskSimpleAchieveHeading::ms_fHeadingChangeRateFrac, CTaskSimpleAchieveHeading::ms_fHeadingTolerance));
                pSeq->AddTask(new CTaskSimpleShakeFist());
            }
            else
            {
                pSeq->AddTask(new CTaskSimplePause(CGeneral::GetRandomNumberInRange(500, 1500)));
            }
            if (m_pPed)
            {
                m_pPed->Say(CONTEXT_GLOBAL_JACKED_ON_STREET, 0, 1.0f, false, false, false);
            }
            if (bWasDriver)
            {
                pSeq->AddTask(new CTaskComplexStealCar(pVehicle));
            }
            else
            {
                pSeq->AddTask(new CTaskComplexDragPedFromCar(pDraggingPed, 0));
                pSeq->AddTask(new CTaskComplexEnterCarAsPassenger(pVehicle, 0, false));
            }
            break;
        }
        case CTaskTypes::TASK_COMPLEX_SMART_FLEE_ENTITY:
            if (pDraggingPed)
            {
                m_pTaskEventResponse =
                    new CTaskComplexSmartFleeEntity(pDraggingPed, false, CTaskComplexSmartFleeEntity::ms_fSafeDistance, CTaskComplexSmartFleeEntity::ms_iFleeTime,
                                                    CTaskComplexSmartFleeEntity::ms_iEntityPosCheckPeriod, CTaskComplexSmartFleeEntity::ms_fEntityPosChangeThreshold);
            }
            else if (pVehicle->pDriver == NULL)
            {
                m_pTaskEventResponse = new CTaskComplexStealCar(pVehicle);
            }
            break;
        case CTaskTypes::TASK_COMPLEX_ENTER_CAR_AS_PASSENGER:
            if (bWasDriver)
            {
                m_pTaskEventResponse = new CTaskComplexEnterCarAsDriver(pVehicle);
            }
            else
            {
                m_pTaskEventResponse = new CTaskComplexEnterCarAsPassenger(pVehicle, 0, false);
            }
            break;
        case CTaskTypes::TASK_COMPLEX_DESTROY_CAR:
            m_pTaskEventResponse = new CTaskComplexDestroyCar(pVehicle, 0, 0, 0);
            break;
    }

    if (pLeaveCar)
    {
        CTaskComplexSequence* pSequence = new CTaskComplexSequence();
        pSequence->AddTask(pLeaveCar);
        pSequence->AddTask(m_pTaskEventResponse);
        m_pTaskEventResponse = pSequence;
    }
}

void CEventHandler::ComputeVehicleCollisionResponse(CEvent* pEvent, CTask* pTaskActive, CTask* pTaskActiveSimplest)
{
    CEventVehicleCollision* pEventVehicleCollision = (CEventVehicleCollision*)pEvent;
    CVehicle* pVehicle = (CVehicle*)pEventVehicleCollision->GetVehicle();
    if (pVehicle == NULL)
    {
        return;
    }

    bool bWasHitByCarLastFrame = m_pPed->m_nPedFlags.bPushedAlongByCar;
    m_pPed->m_nPedFlags.bPushedAlongByCar = false;

    const float fVehicleSpeed = pVehicle->m_vecMoveSpeed.Magnitude();
    float fImpMag = pEventVehicleCollision->GetDamageImpulseMagnitude();

    if (pEventVehicleCollision->GetForceReaction() == 1)
    {
        m_pTaskEventResponse = new CTaskComplexEvasiveStep(pVehicle, CTaskComplexHitPedWithCar::ComputeEvasiveStepMoveDir(*m_pPed, pVehicle));
    }
    else if (fVehicleSpeed > CEventVehicleCollision::ms_fDamageThresholdSpeed)
    {
        if (m_pPed->IsPlayer() && m_pPed->GetIsStanding())
        {
            float fPedVelAlongCol = DotProduct(m_pPed->m_extractedVelocity.y * m_pPed->GetMatrix().GetForward(), pEventVehicleCollision->GetNormal());
            if (fPedVelAlongCol < 0.0f)
            {
                fImpMag = MAX(0.0f, fImpMag + fPedVelAlongCol * m_pPed->m_fMass);
            }
        }

        if (m_pPed->IsPlayer())
        {
            if (fImpMag > CEventVehicleCollision::ms_fMaxPlayerImpulse)
            {
                fImpMag = CEventVehicleCollision::ms_fMaxPlayerImpulse;
            }
            m_pTaskEventResponse = new CTaskComplexHitPedWithCar(pVehicle, fImpMag);
        }
        else
        {
            m_pTaskEventResponse = new CTaskComplexHitPedWithCar(pVehicle, pEventVehicleCollision->GetDamageImpulseMagnitude());
        }

        if (m_pPed->m_pNOCollisionVehicle != pVehicle)
        {
            m_pPed->m_nPedFlags.bPushedAlongByCar = true;
        }
    }
    else if (((m_pPed->IsPlayer() && m_pPed->GetPedIntelligence()->GetTaskPrimary()) || !m_pPed->IsPlayer()) && pTaskActiveSimplest && CTask::IsGoToTask(pTaskActiveSimplest))
    {
        CTaskSimpleGoTo* pTaskSimpleGoTo = (CTaskSimpleGoTo*)pTaskActiveSimplest;
        if (pVehicle == m_pPed->m_pGroundPhysical)
        {
            if (CMaths::Abs(m_pPed->m_fCurrentHeading - m_pPed->m_fDesiredHeading) < 0.01f && CPedGeometryAnalyser::CanPedJumpObstacle(*m_pPed, *pVehicle))
            {
                m_pTaskEventResponse = new CTaskComplexJump(0);
            }
        }
        else
        {
            const CVector& vTargetPos = pTaskSimpleGoTo->GetTarget();
            int iMoveState = pEventVehicleCollision->GetMoveState();
            if (iMoveState == PEDMOVE_STILL)
            {
                return;
            }
            if (CPedGroups::GetPedsGroup(m_pPed))
            {
                iMoveState = PEDMOVE_RUN;
            }
            bool bGoForDoor = m_pPed->GetPedIntelligence()->IsPedGoingForCarDoor();
            m_pTaskEventResponse = new CTaskComplexWalkRoundCar(iMoveState, vTargetPos, pVehicle, bGoForDoor, pEventVehicleCollision->GetDirectionToWalkRoundCar());
        }
    }
    else if (m_pPed->IsPlayer() && !m_pPed->m_nPedFlags.bIsInTheAir)
    {
        CPlayerPed* pPlayerPed = (CPlayerPed*)m_pPed;
        if (pPlayerPed->GetPlayerData()->m_moveBlendRatio == 0.0f && pVehicle->pDriver)
        {
            pPlayerPed->AnnoyPlayerPed(false);
            g_ikChainMan.LookAt("CompVehicleCollResp", m_pPed, pVehicle, 1300, -1, NULL, true, LOOK_AT_DEFAULT_SPEED, LOOK_AT_DEFAULT_BLEND_TIME, LOOK_AT_DEFAULT_PRIORITY, false);
            if (pPlayerPed->GetWeapon()->GetWeaponType() == WEAPONTYPE_UNARMED || pPlayerPed->GetWeaponSlot(pPlayerPed->GetWeapon()->GetWeaponType()) == WEAPONSLOT_TYPE_HANDGUN ||
                pPlayerPed->GetWeaponSlot(pPlayerPed->GetWeapon()->GetWeaponType()) == WEAPONSLOT_TYPE_SMG ||
                pPlayerPed->GetWeaponSlot(pPlayerPed->GetWeapon()->GetWeaponType()) == WEAPONSLOT_TYPE_MELEE)
            {
                m_pTaskSecondaryPartialAnim = new CTaskSimpleShakeFist();
            }
        }
        else
        {
            g_ikChainMan.LookAt("CompVehicleCollResp", m_pPed, pVehicle, 800, -1, NULL, true, LOOK_AT_DEFAULT_SPEED, LOOK_AT_DEFAULT_BLEND_TIME, LOOK_AT_DEFAULT_PRIORITY, false);
        }
    }
    else if (fVehicleSpeed > 0.001f)
    {
        m_pTaskEventResponse = new CTaskComplexHitPedWithCar(pVehicle, pEventVehicleCollision->GetDamageImpulseMagnitude());
    }
}

void CEventHandler::ComputeBuildingCollisionResponse(CEvent* pEvent, CTask* pTaskActive, CTask* pTaskActiveSimplest)
{
    if (pTaskActive == NULL)
    {
        return;
    }

    CEventBuildingCollision* pEventBuildingCollision = (CEventBuildingCollision*)pEvent;
    CBuilding* pBuilding = pEventBuildingCollision->GetBuilding();
    if (pBuilding == NULL)
    {
        return;
    }

    CEntity* pBuildingEntity = pBuilding;

    const CVector& vPedDir = m_pPed->GetMatrix().GetForward();
    const CVector& vNormal = pEventBuildingCollision->GetNormal();
    const CVector& vPos = pEventBuildingCollision->GetPosition();
    const bool bIsHeadOnCollision = pEventBuildingCollision->IsHeadOnCollision(*m_pPed);
    const int iMoveState = pEventBuildingCollision->GetMoveState();

    if (iMoveState == PEDMOVE_STILL)
    {
        return;
    }

    const CTask* killTask = m_pPed->GetPedIntelligence()->FindTaskByType(CTaskTypes::TASK_COMPLEX_KILL_PED_ON_FOOT);
    const CTask* seekTask = m_pPed->GetPedIntelligence()->FindTaskByType(CTaskTypes::TASK_COMPLEX_SEEK_ENTITY);
    const CTask* enterCarTask = m_pPed->GetPedIntelligence()->FindTaskByType(CTaskTypes::TASK_COMPLEX_ENTER_CAR_AS_PASSENGER_WAIT);

    const int iTaskType = pTaskActive->GetTaskType();
    const int iTaskCategory = CTaskCategories::ComputeTaskCategory(pTaskActive);

    if (CEventBuildingCollision::CanTreatBuildingAsObject(*pBuilding))
    {
        if (CTask::IsGoToTask(pTaskActiveSimplest))
        {
            CTaskSimpleGoTo* pTaskSimpleGoTo = (CTaskSimpleGoTo*)pTaskActiveSimplest;
            const CVector& vTargetPos = pTaskSimpleGoTo->GetTarget();
            m_pTaskEventResponse = new CTaskComplexWalkRoundObject(iMoveState, vTargetPos, pBuildingEntity);
        }
    }
    else
    {
        bool bTryToJump = (CGeneral::GetRandomNumberInRange(0, 1024) & 15) == 15;

        CTaskSimpleGoTo* gotoTask = CTask::IsGoToTask(pTaskActiveSimplest) ? (CTaskSimpleGoTo*)pTaskActiveSimplest : NULL;

        if (m_pPed->GetIsStanding() && vNormal.z > CBuildingPotentialCollisionScanner::ms_fNormalZThreshold)
        {
            m_pTaskEventResponse = NULL;
        }
        else if (gotoTask || (killTask && ((CTaskComplexKillPedOnFoot*)killTask)->GetTargetPed()))
        {
            CVector vTargetPos;

            if (killTask && ((CTaskComplexKillPedOnFoot*)killTask)->GetTargetPed())
            {
                vTargetPos = ((CTaskComplexKillPedOnFoot*)killTask)->GetTargetPed()->GetPosition();
            }
            else
            {
                vTargetPos = gotoTask->GetTarget();
            }

            if (bIsHeadOnCollision)
            {
                if (seekTask || killTask || enterCarTask || bTryToJump)
                {
                    bool can_jump = CPedGeometryAnalyser::CanPedJumpObstacle(*m_pPed, *pBuildingEntity, vNormal, vPos);
                    if (can_jump)
                    {
                        if (iMoveState > PEDMOVE_WALK)
                        {
                            m_pTaskEventResponse = new CTaskComplexMoveBackAndJump();
                        }
                        else
                        {
                            m_pTaskEventResponse = new CTaskComplexJump(0);
                        }
                    }
                    else if (killTask)
                    {
                        CTaskComplexKillPedOnFoot* killPedTask = (CTaskComplexKillPedOnFoot*)killTask;
                        CEntity* kill_entity = killPedTask->GetTargetPed();
                        if (kill_entity == NULL)
                        {
                            m_pTaskEventResponse = NULL;
                        }
                        else
                        {
                            bool can_target = CPedGeometryAnalyser::CanPedTargetPed(*m_pPed, *(CPed*)kill_entity, true);
                            if (can_target)
                            {
                                m_pTaskEventResponse = NULL;
                            }
                            else
                            {
                                CVector offset(0.0f, 0.0f, 0.0f);
                                m_pTaskEventResponse = new CTaskComplexWalkRoundBuildingAttempt(iMoveState, kill_entity, offset, vPos, vNormal, bIsHeadOnCollision);
                            }
                        }
                    }
                    else if (seekTask || enterCarTask)
                    {
                        CEntity* seek_entity = NULL;
                        if (seekTask)
                        {
                            TTaskComplexSeekEntityBase* seekEntityTask = (TTaskComplexSeekEntityBase*)seekTask;
                            seek_entity = seekEntityTask->GetSeekEntity();
                        }
                        else
                        {
                            CTaskComplexEnterCarAsPassengerWait* pTaskEnterCar = (CTaskComplexEnterCarAsPassengerWait*)enterCarTask;
                            seek_entity = pTaskEnterCar->GetTargetVehicle();
                            if (seek_entity)
                            {
                                seek_entity = pTaskEnterCar->GetTargetVehicle()->pDriver;
                            }
                        }

                        if (seek_entity)
                        {
                            if (CTaskComplexGangFollower::ms_nUseClimbing && CPedGroups::IsInPlayersGroup(m_pPed))
                            {
                                CVector vecTempEdge;
                                float fTempHeading;
                                uint8 nTempSurface;
                                CEntity* pTempEnt = CTaskSimpleClimb::TestForClimb(m_pPed, vecTempEdge, fTempHeading, nTempSurface, true);
                                if (pTempEnt)
                                {
                                    uint8 nHeight = CLIMB_GRAB;
                                    if (vecTempEdge.z - m_pPed->GetPosition().z < CTaskSimpleClimb::ms_fMinForStretchGrab)
                                    {
                                        nHeight = CLIMB_PULLUP;
                                    }
                                    m_pTaskEventResponse = new CTaskSimpleClimb(pTempEnt, vecTempEdge, fTempHeading, nTempSurface, nHeight, true);
                                    return;
                                }
                            }

                            if (seek_entity->GetType() == ENTITY_TYPE_PED)
                            {
                                if (!g_ikChainMan.IsLooking(m_pPed))
                                {
                                    g_ikChainMan.LookAt("CompBldgCollResp", m_pPed, seek_entity, 3000, BONETAG_HEAD, NULL, true, LOOK_AT_DEFAULT_SPEED, LOOK_AT_DEFAULT_BLEND_TIME,
                                                        LOOK_AT_DEFAULT_PRIORITY, false);
                                }
                                // the test is left with no body (a Say that was taken out?)
                                if (m_pPed->GetPedIntelligence()->GetTaskSecondarySay())
                                {
                                }
                            }

                            CVector offset(0.0f, 0.0f, 0.0f);
                            m_pTaskEventResponse = new CTaskComplexWalkRoundBuildingAttempt(iMoveState, seek_entity, offset, vPos, vNormal, bIsHeadOnCollision);
                        }
                    }
                    else
                    {
                        m_pTaskEventResponse = new CTaskComplexWalkRoundBuildingAttempt(iMoveState, vTargetPos, vPos, vNormal, bIsHeadOnCollision);
                    }
                }
                else
                {
                    m_pTaskEventResponse = new CTaskComplexWalkRoundBuildingAttempt(iMoveState, vTargetPos, vPos, vNormal, bIsHeadOnCollision);
                }
            }
            else
            {
                if (killTask)
                {
                    CTaskComplexKillPedOnFoot* killPedTask = (CTaskComplexKillPedOnFoot*)killTask;
                    CEntity* kill_entity = killPedTask->GetTargetPed();
                    if (kill_entity)
                    {
                        CVector offset(0.0f, 0.0f, 0.0f);
                        m_pTaskEventResponse = new CTaskComplexWalkRoundBuildingAttempt(iMoveState, kill_entity, offset, vPos, vNormal, bIsHeadOnCollision);
                    }
                    else
                    {
                        m_pTaskEventResponse = new CTaskComplexWalkRoundBuildingAttempt(iMoveState, vTargetPos, vPos, vNormal, bIsHeadOnCollision);
                    }
                }
                else if (seekTask)
                {
                    TTaskComplexSeekEntityBase* seekEntityTask = (TTaskComplexSeekEntityBase*)seekTask;
                    CEntity* seek_entity = seekEntityTask->GetSeekEntity();
                    if (seek_entity)
                    {
                        CVector offset(0.0f, 0.0f, 0.0f);
                        m_pTaskEventResponse = new CTaskComplexWalkRoundBuildingAttempt(iMoveState, seek_entity, offset, vPos, vNormal, bIsHeadOnCollision);
                    }
                    else
                    {
                        m_pTaskEventResponse = new CTaskComplexWalkRoundBuildingAttempt(iMoveState, vTargetPos, vPos, vNormal, bIsHeadOnCollision);
                    }
                }
                else
                {
                    m_pTaskEventResponse = new CTaskComplexWalkRoundBuildingAttempt(iMoveState, vTargetPos, vPos, vNormal, bIsHeadOnCollision);
                }
            }
        }
        else if (bIsHeadOnCollision)
        {
            bool can_jump = CPedGeometryAnalyser::CanPedJumpObstacle(*m_pPed, *pBuildingEntity, vNormal, vPos);
            if (!can_jump && iMoveState > PEDMOVE_WALK)
            {
                m_pTaskEventResponse = new CTaskSimpleHitHead();
            }
            else
            {
                m_pTaskEventResponse = NULL;
            }
        }
        else
        {
            m_pTaskEventResponse = NULL;
        }
    }
}

// IsHeadOnCollision's answer goes unused
void CEventHandler::ComputeObjectCollisionResponse(CEvent* pEvent, CTask* pTaskActive, CTask* pTaskActiveSimplest)
{
    if (pTaskActiveSimplest)
    {
        if (CTask::IsGoToTask(pTaskActiveSimplest))
        {
            CEventObjectCollision* pEventObjectCollision = (CEventObjectCollision*)pEvent;
            CTaskSimpleGoTo* pTaskSimpleGoTo = (CTaskSimpleGoTo*)pTaskActiveSimplest;
            const CVector& vTarget = pTaskSimpleGoTo->GetTarget();
            const int iMoveState = pEventObjectCollision->GetMoveState();
            if (iMoveState == PEDMOVE_STILL)
            {
                return;
            }
            CObject* pObject = pEventObjectCollision->GetObject();
            const bool bIsHeadOnCollision = pEventObjectCollision->IsHeadOnCollision(*m_pPed);
            if (pObject)
            {
                m_pTaskEventResponse = new CTaskComplexWalkRoundObject(iMoveState, vTarget, pObject);
            }
        }
    }
}

void CEventHandler::ComputePersonalityResponseToDamage(CEventDamage* pEventDamage, CEntity* pInflictor)
{
    const int iTaskType = pEventDamage->GetResponseTaskType();
    switch (iTaskType)
    {
        case CTaskTypes::TASK_NONE:
        case CTaskTypes::TASK_SIMPLE_BE_DAMAGED:
            m_pTaskEventResponse = NULL;
            break;
        case CTaskTypes::TASK_COMPLEX_KILL_PED_ON_FOOT:
            if (IsKillTaskAppropriate(m_pPed, (CPed*)pInflictor, *pEventDamage))
            {
                m_pTaskEventResponse = new CTaskComplexKillPedOnFoot((CPed*)pInflictor, -1, 0, 0, 0, true);
            }
            else if (m_pPed->m_nPedFlags.bWantedByPolice && ((CPed*)pInflictor)->GetPedType() == PEDTYPE_COP)
            {
                m_pTaskEventResponse = new CTaskComplexFleeAnyMeans(pInflictor, true, CTaskComplexSmartFleeEntity::ms_fSafeDistance, CTaskComplexSmartFleeEntity::ms_iFleeTime,
                                                                    CTaskComplexFleeAnyMeans::ms_iShootTime, CTaskComplexFleeAnyMeans::ms_iShootRecoverTime,
                                                                    CTaskComplexFleeAnyMeans::ms_fStealCarDist, CTaskComplexSmartFleeEntity::ms_iEntityPosCheckPeriod);
            }
            else if (m_pPed->m_nPedFlags.bInVehicle && m_pPed->m_pMyVehicle && m_pPed->m_pMyVehicle->IsDriver(m_pPed))
            {
                m_pTaskEventResponse = new CTaskComplexCarDriveMissionFleeScene(m_pPed->m_pMyVehicle);
            }
            else
            {
                m_pTaskEventResponse =
                    new CTaskComplexSmartFleeEntity(pInflictor, false, CTaskComplexSmartFleeEntity::ms_fSafeDistance, CTaskComplexSmartFleeEntity::ms_iFleeTime,
                                                    CTaskComplexSmartFleeEntity::ms_iEntityPosCheckPeriod, CTaskComplexSmartFleeEntity::ms_fEntityPosChangeThreshold);
            }
            break;
        case CTaskTypes::TASK_COMPLEX_KILL_CRIMINAL:
            if (((CPed*)pInflictor)->IsPlayer())
            {
                m_pTaskEventResponse = NULL;
            }
            else if (IsKillTaskAppropriate(m_pPed, (CPed*)pInflictor, *pEventDamage))
            {
                m_pTaskEventResponse = new CTaskComplexKillCriminal((CPed*)pInflictor, false);
            }
            else
            {
                m_pTaskEventResponse =
                    new CTaskComplexSmartFleeEntity(pInflictor, false, CTaskComplexSmartFleeEntity::ms_fSafeDistance, CTaskComplexSmartFleeEntity::ms_iFleeTime,
                                                    CTaskComplexSmartFleeEntity::ms_iEntityPosCheckPeriod, CTaskComplexSmartFleeEntity::ms_fEntityPosChangeThreshold);
            }
            break;
        case CTaskTypes::TASK_COMPLEX_SMART_FLEE_ENTITY:
            if (m_pPed->m_nPedFlags.bWantedByPolice && ((CPed*)pInflictor)->GetPedType() == PEDTYPE_COP)
            {
                m_pTaskEventResponse = new CTaskComplexFleeAnyMeans(pInflictor, true, CTaskComplexSmartFleeEntity::ms_fSafeDistance, CTaskComplexSmartFleeEntity::ms_iFleeTime,
                                                                    CTaskComplexFleeAnyMeans::ms_iShootTime, CTaskComplexFleeAnyMeans::ms_iShootRecoverTime,
                                                                    CTaskComplexFleeAnyMeans::ms_fStealCarDist, CTaskComplexSmartFleeEntity::ms_iEntityPosCheckPeriod);
            }
            else
            {
                m_pTaskEventResponse =
                    new CTaskComplexSmartFleeEntity(pInflictor, false, CTaskComplexSmartFleeEntity::ms_fSafeDistance, CTaskComplexSmartFleeEntity::ms_iFleeTime,
                                                    CTaskComplexSmartFleeEntity::ms_iEntityPosCheckPeriod, CTaskComplexSmartFleeEntity::ms_fEntityPosChangeThreshold);
            }
            m_pPed->Say(CONTEXT_GLOBAL_RUN_FROM_FIGHT, 0, 1.0f, false, false, false);
            break;
        case CTaskTypes::TASK_COMPLEX_FLEE_ENTITY:
            if (m_pPed->m_nPedFlags.bWantedByPolice)
            {
                m_pTaskEventResponse = new CTaskComplexFleeAnyMeans(pInflictor, true, CTaskComplexSmartFleeEntity::ms_fSafeDistance, CTaskComplexSmartFleeEntity::ms_iFleeTime,
                                                                    CTaskComplexFleeAnyMeans::ms_iShootTime, CTaskComplexFleeAnyMeans::ms_iShootRecoverTime,
                                                                    CTaskComplexFleeAnyMeans::ms_fStealCarDist, CTaskComplexSmartFleeEntity::ms_iEntityPosCheckPeriod);
            }
            else
            {
                m_pTaskEventResponse = new CTaskComplexFleeEntity(pInflictor, false, CTaskComplexFleeEntity::ms_fSafeDistance, CTaskComplexFleeEntity::ms_iFleeTime,
                                                                  CTaskComplexFleeEntity::ms_iEntityPosCheckPeriod, CTaskComplexFleeEntity::ms_fEntityPosChangeThreshold);
            }
            m_pPed->Say(CONTEXT_GLOBAL_RUN_FROM_FIGHT, 0, 1.0f, false, false, false);
            break;
        case CTaskTypes::TASK_COMPLEX_DIVE_FROM_ATTACHED_ENTITY_AND_GET_UP:
            m_pTaskEventResponse = new CTaskComplexDiveFromAttachedEntityAndGetUp(0);
            break;
        case CTaskTypes::TASK_SIMPLE_DUCK:
            if (m_pPed->GetPedIntelligence()->GetTaskDuck(true) == NULL)
            {
                m_pTaskEventResponse = new CTaskSimpleDuck(DUCK_STANDALONE, CGeneral::GetRandomNumberInRange(2000, 5000), -1);
            }
            break;
        case CTaskTypes::TASK_COMPLEX_USE_CLOSEST_FREE_SCRIPTED_ATTRACTOR:
            m_pTaskEventResponse = new CTaskComplexUseClosestFreeScriptedAttractor(false);
            break;
        case CTaskTypes::TASK_COMPLEX_USE_CLOSEST_FREE_SCRIPTED_ATTRACTOR_RUN:
            m_pTaskEventResponse = new CTaskComplexUseClosestFreeScriptedAttractorRun();
            break;
        case CTaskTypes::TASK_COMPLEX_USE_CLOSEST_FREE_SCRIPTED_ATTRACTOR_SPRINT:
            m_pTaskEventResponse = new CTaskComplexUseClosestFreeScriptedAttractorSprint();
            break;
        case CTaskTypes::TASK_COMPLEX_FLEE_ANY_MEANS:
            m_pTaskEventResponse = new CTaskComplexFleeAnyMeans(pInflictor, true, CTaskComplexSmartFleeEntity::ms_fSafeDistance, CTaskComplexSmartFleeEntity::ms_iFleeTime,
                                                                CTaskComplexFleeAnyMeans::ms_iShootTime, CTaskComplexFleeAnyMeans::ms_iShootRecoverTime,
                                                                CTaskComplexFleeAnyMeans::ms_fStealCarDist, CTaskComplexSmartFleeEntity::ms_iEntityPosCheckPeriod);
            m_pPed->Say(CONTEXT_GLOBAL_RUN_FROM_FIGHT, 0, 1.0f, false, false, false);
            break;
        case CTaskTypes::TASK_COMPLEX_CAR_DRIVE_MISSION_FLEE_SCENE:
            if (m_pPed->m_pMyVehicle && m_pPed->m_pMyVehicle->IsDriver(m_pPed))
            {
                m_pTaskEventResponse = new CTaskComplexCarDriveMissionFleeScene(m_pPed->m_pMyVehicle);
            }
            else if (m_pPed->m_nPedFlags.bWantedByPolice && ((CPed*)pInflictor)->GetPedType() == PEDTYPE_COP)
            {
                m_pTaskEventResponse = new CTaskComplexFleeAnyMeans(pInflictor, true, CTaskComplexSmartFleeEntity::ms_fSafeDistance, CTaskComplexSmartFleeEntity::ms_iFleeTime,
                                                                    CTaskComplexFleeAnyMeans::ms_iShootTime, CTaskComplexFleeAnyMeans::ms_iShootRecoverTime,
                                                                    CTaskComplexFleeAnyMeans::ms_fStealCarDist, CTaskComplexSmartFleeEntity::ms_iEntityPosCheckPeriod);
            }
            else
            {
                m_pTaskEventResponse =
                    new CTaskComplexSmartFleeEntity(pInflictor, false, CTaskComplexSmartFleeEntity::ms_fSafeDistance, CTaskComplexSmartFleeEntity::ms_iFleeTime,
                                                    CTaskComplexSmartFleeEntity::ms_iEntityPosCheckPeriod, CTaskComplexSmartFleeEntity::ms_fEntityPosChangeThreshold);
            }
            break;
        case CTaskTypes::TASK_COMPLEX_CAR_DRIVE_MISSION_KILL_PED:
            if (m_pPed->m_nPedFlags.bInVehicle && m_pPed->m_pMyVehicle)
            {
                m_pTaskEventResponse = new CTaskComplexCarDriveMissionKillPed(m_pPed->m_pMyVehicle, pInflictor);
            }
            else
            {
                m_pTaskEventResponse = new CTaskComplexKillPedOnFoot((CPed*)pInflictor, -1, 0, 0, 0, true);
            }
            break;
        case CTaskTypes::TASK_COMPLEX_KILL_PED_ON_FOOT_STEALTH:
            m_pTaskEventResponse = new CTaskComplexKillPedOnFootStealth((CPed*)pInflictor);
            break;
        case CTaskTypes::TASK_SIMPLE_DUCK_FOREVER:
            m_pTaskEventResponse = new CTaskSimpleDuck(DUCK_STANDALONE, 0xe0ff, -1);
            break;
    }
}

void CEventHandler::ComputeDamageResponse(CEvent* pEvent, CTask* pTaskActive, CTask* pTaskActiveSimplest, CTask* pAbortedTaskEventResponse)
{
    if (!m_pPed->IsAlive())
    {
        return;
    }

    CEventDamage* pEventDamage = (CEventDamage*)pEvent;

    CEntity* pInflictor = pEventDamage->GetInflictor();
    const eWeaponType eWeaponUsed = pEventDamage->GetWeaponUsed();

    // damage done to someone else, passed on by the group or a friend (InformGroup, InformRespectedFriends): no
    // physical response, at most a personality one
    if (!pEventDamage->m_bWitnessedFirstHand)
    {
        bool bAlreadyReacting = false;
        if (m_history.GetCurrentEvent() && m_history.GetCurrentEvent()->GetEventType() == CEventTypes::EVENT_DAMAGE)
        {
            if (pEventDamage->IsSameEventForAI((CEventDamage*)m_history.GetCurrentEvent()))
            {
                bAlreadyReacting = true;
            }
        }

        if (m_pPed->GetPedIntelligence()->FindTaskActiveByType(CTaskTypes::TASK_COMPLEX_REACT_TO_ATTACK) == NULL && !m_pPed->IsPlayer() && !bAlreadyReacting && pInflictor &&
            pInflictor->GetIsTypePed())
        {
            ComputePersonalityResponseToDamage(pEventDamage, pInflictor);
        }
        return;
    }

    pEventDamage->ProcessDamage(m_pPed);

    bool bFallToDeath = false;
    bool bOverRailing = false;
    bool bTumble = false;
    int iFallDir = 0;

    if (m_pPed->m_nPedFlags.bInVehicle && m_pPed->m_pMyVehicle &&
        (m_pPed->m_pMyVehicle->GetBaseVehicleType() == VEHICLE_TYPE_BIKE || m_pPed->m_pMyVehicle->GetVehicleType() == VEHICLE_TYPE_QUADBIKE))
    {
        if (pEventDamage->GetFallDown() || pEventDamage->HasKilledPed())
        {
            ComputeKnockOffBikeResponse(pEvent, pTaskActive, pTaskActiveSimplest);
        }
        else
        {
            if (pInflictor && pInflictor->GetIsTypePed())
            {
                ComputePersonalityResponseToDamage(pEventDamage, pInflictor);
            }
        }
    }
    // killed (or knocked down inside a vehicle): a die task, with its death anim, a fall over a railing for a gun kill
    // by the player or a mission ped, and the kill registered
    else if (pEventDamage->HasKilledPed() || m_pPed->m_nHealth < 1.0f || (m_pPed->m_nPedFlags.bInVehicle && pEventDamage->GetFallDown()))
    {
        if (m_pPed->m_nPedFlags.bInVehicle && m_pPed->m_pMyVehicle &&
            (m_pPed->m_pMyVehicle->GetBaseVehicleType() == VEHICLE_TYPE_BIKE || m_pPed->m_pMyVehicle->GetVehicleType() == VEHICLE_TYPE_QUADBIKE))
        {
            ComputeKnockOffBikeResponse(pEvent, pTaskActive, pTaskActiveSimplest);
            return;
        }

        // 192: one past ANIM_STD_NUM, no name in the headers
        if (pEventDamage->GetAnimId() == ANIM_STD_NUM || pEventDamage->GetAnimId() == (AnimationId)(ANIM_STD_NUM + 1))
        {
            if (pTaskActiveSimplest && pTaskActiveSimplest->GetTaskType() == CTaskTypes::TASK_SIMPLE_FALL)
            {
                if (pEventDamage->GetWeaponUsed() == WEAPONTYPE_FALL && pEventDamage->GetDamageApplied() > 20.0f)
                {
                    CVector vel(0.0f, 0.0f, 2.0f);
                    for (int32 i = 0; i < 10; i++)
                    {
                        CVector pos = m_pPed->GetPosition();
                        pos.x += CGeneral::GetRandomNumberInRange(-0.5f, 0.5f);
                        pos.y += CGeneral::GetRandomNumberInRange(-0.5f, 0.5f);
                        g_fx.AddBlood(pos, vel, 10, m_pPed->m_lightingFromCollision);
                    }
                }

                CAnimBlendAssociation* pAnim = ((CTaskSimpleFall*)pTaskActiveSimplest)->GetAnim();
                if (pAnim && pAnim->GetBlendAmount() > 0.5f && pAnim->GetBlendDelta() >= 0.0f && pAnim->GetCurrentTime() < pAnim->GetTotalTime())
                {
                    pEventDamage->SetAnimInfo((AssocGroupId)pAnim->GetAnimGrp(), (AnimationId)pAnim->GetAnimId(), 4.0f, 1.0f);
                }
                else if (((CTaskSimpleFall*)pTaskActiveSimplest)->GetIsFinished())
                {
                    if (RpAnimBlendClumpGetFirstAssociation((rw::Clump*)m_pPed->m_pRwObject, ABA_FLAG_USER4))
                    {
                        pEventDamage->SetAnimInfo(ANIM_STD_PED, ANIM_STD_HIT_FLOOR_FRONT, 4.0f, 1.0f);
                    }
                    else
                    {
                        pEventDamage->SetAnimInfo(ANIM_STD_PED, ANIM_STD_HIT_FLOOR, 4.0f, 1.0f);
                    }
                }
            }
            else if (pTaskActiveSimplest && pTaskActiveSimplest->GetTaskType() == CTaskTypes::TASK_SIMPLE_GET_UP)
            {
                CAnimBlendAssociation* pAnim = ((CTaskSimpleGetUp*)pTaskActiveSimplest)->GetAnim();
                if (pAnim && pAnim->GetCurrentTime() / pAnim->GetTotalTime() < 0.5f)
                {
                    if (pAnim->GetAnimId() == ANIM_STD_GET_UP_FRONT)
                    {
                        pEventDamage->SetAnimInfo(ANIM_STD_PED, ANIM_STD_HIT_FLOOR_FRONT, 4.0f, 1.0f);
                    }
                    else
                    {
                        pEventDamage->SetAnimInfo(ANIM_STD_PED, ANIM_STD_HIT_FLOOR, 4.0f, 1.0f);
                    }
                }
                else if (!((CTaskSimpleGetUp*)pTaskActiveSimplest)->HasPedGotUp())
                {
                    if (RpAnimBlendClumpGetFirstAssociation((rw::Clump*)m_pPed->m_pRwObject, ABA_FLAG_USER4))
                    {
                        pEventDamage->SetAnimInfo(ANIM_STD_PED, ANIM_STD_HIT_FLOOR_FRONT, 4.0f, 1.0f);
                    }
                    else
                    {
                        pEventDamage->SetAnimInfo(ANIM_STD_PED, ANIM_STD_HIT_FLOOR, 4.0f, 1.0f);
                    }
                }
            }

            if (pEventDamage->GetAnimId() == ANIM_STD_NUM || pEventDamage->GetAnimId() == (AnimationId)(ANIM_STD_NUM + 1))
            {
                pEventDamage->ComputeDeathAnim(m_pPed, false);
            }

            eWeaponType weapon = pEventDamage->GetWeaponUsed();
            bool bKilledByGun = (weapon >= WEAPONTYPE_PISTOL && weapon <= WEAPONTYPE_COUNTRYRIFLE) || weapon == WEAPONTYPE_MINIGUN;
            if (!m_pPed->IsPlayer() && pInflictor && bKilledByGun && pInflictor->GetType() == ENTITY_TYPE_PED &&
                (((CPed*)pInflictor)->IsPlayer() || ((CPed*)pInflictor)->GetCharCreatedBy() == MISSION_CHAR))
            {
                bFallToDeath = CTaskComplexFallToDeath::CalcFall(m_pPed, iFallDir, bOverRailing);
            }
        }

        bool bBeingKilledByStealth = false;
        if (pTaskActive && pTaskActive->GetTaskType() == CTaskTypes::TASK_SIMPLE_STEALTH_KILL)
        {
            CTaskSimpleStealthKill* pTaskStealthKill = (CTaskSimpleStealthKill*)pTaskActive;
            bBeingKilledByStealth = !pTaskStealthKill->GetIsAttacker();
        }

        m_pTaskEventResponse = new CTaskComplexDie(eWeaponUsed, pEventDamage->GetAnimGroup(), pEventDamage->GetAnimId(), pEventDamage->GetAnimBlend(), pEventDamage->GetAnimSpeed(),
                                                   bBeingKilledByStealth, bFallToDeath, iFallDir, bOverRailing);

        if (m_pPed->GetPedIntelligence()->GetTaskPhysResponse())
        {
            if (m_pPed->GetPedIntelligence()->GetTaskPhysResponse()->GetTaskType() != CTaskTypes::TASK_SIMPLE_CHOKING ||
                !(eWeaponUsed == WEAPONTYPE_SPRAYCAN || eWeaponUsed == WEAPONTYPE_EXTINGUISHER || eWeaponUsed == WEAPONTYPE_TEARGAS))
            {
                m_pPed->GetPedIntelligence()->AddTaskPhysResponse(NULL, false);
            }
        }

        bool bHeadShot = false;
        pEventDamage->ComputeHeadShot(bHeadShot);
        if (pInflictor)
        {
            RegisterKill(m_pPed, pInflictor, eWeaponUsed, bHeadShot);
        }
    }
    // hurt by a real weapon: on foot, the physical response (stealth-killed, choking on gas, knocked down, a hit anim);
    // then the personality response to the attacker
    else if (pInflictor && eWeaponUsed < WEAPONTYPE_LAST_WEAPONTYPE)
    {
        if (!m_pPed->m_nPedFlags.bInVehicle)
        {
            CPed* pInflictorPed = NULL;
            if (pInflictor->GetIsTypePed())
            {
                pInflictorPed = (CPed*)pInflictor;
            }
            if (pInflictorPed && pInflictorPed->GetPedIntelligence()->GetTaskActive() &&
                pInflictorPed->GetPedIntelligence()->GetTaskActive()->GetTaskType() == CTaskTypes::TASK_SIMPLE_STEALTH_KILL)
            {
                m_pTaskPhysResponse =
                    new CTaskSimpleStealthKill(false, pInflictorPed, ((CTaskSimpleStealthKill*)pInflictorPed->GetPedIntelligence()->GetTaskActive())->GetAnimGroup());
                m_pPed->SetPedState(PED_DIE_BY_STEALTH);
                return;
            }

            if (pEventDamage->GetAnimId() == ANIM_STD_NUM)
            {
                pEventDamage->ComputeDamageAnim(m_pPed, false);
            }

            // original bug: pInflictorPed is NULL if the gas didn't come from a ped
            if ((eWeaponUsed == WEAPONTYPE_SPRAYCAN || eWeaponUsed == WEAPONTYPE_EXTINGUISHER || eWeaponUsed == WEAPONTYPE_TEARGAS) &&
                (!pInflictorPed->GetPedIntelligence()->GetTaskUseGun() || pInflictorPed->GetPedIntelligence()->GetTaskUseGun()->GetCurrentCommand() != GCOMMAND_PISTOLWHIP))
            {
                if (m_pPed->GetPedIntelligence()->GetTaskPhysResponse() && m_pPed->GetPedIntelligence()->GetTaskPhysResponse()->GetTaskType() == CTaskTypes::TASK_SIMPLE_CHOKING)
                {
                    ((CTaskSimpleChoking*)m_pPed->GetPedIntelligence()->GetTaskPhysResponse())->UpdateChoke(m_pPed, pInflictorPed, eWeaponUsed == WEAPONTYPE_TEARGAS);
                }
                else
                {
                    m_pTaskPhysResponse = new CTaskSimpleChoking(pInflictorPed, eWeaponUsed == WEAPONTYPE_TEARGAS);
                }
            }
            else if (pEventDamage->GetFallDown())
            {
                m_pTaskPhysResponse = new CTaskComplexFallAndGetUp(pEventDamage->GetAnimId(), pEventDamage->GetAnimGroup(), (int)(1000.0f / (m_pPed->m_nShootRate / 40.0f)));
            }
            else if (pEventDamage->GetAnimId() != ANIM_STD_NUM && pEventDamage->GetAnimId() != (AnimationId)(ANIM_STD_NUM + 1))
            {
                CAnimBlendStaticAssociation* pAssoc = CAnimManager::GetAnimAssociation(pEventDamage->GetAnimGroup(), pEventDamage->GetAnimId());
                // a hit anim flagged USER3 is just blended over what the ped is doing; the others play in a be-hit task
                if (pAssoc->IsFlagSet(ABA_FLAG_USER3))
                {
                    if (!pEventDamage->GetAnimAdded())
                    {
                        CAnimBlendAssociation* pNewAnim;
                        if (pEventDamage->GetAnimId() >= ANIM_STD_HITBYGUN_FRONT && pEventDamage->GetAnimId() <= ANIM_STD_HITBYGUN_RIGHT)
                        {
                            pNewAnim = RpAnimBlendClumpGetAssociation((rw::Clump*)m_pPed->m_pRwObject, pEventDamage->GetAnimId());
                            if (pNewAnim == NULL)
                            {
                                pNewAnim = CAnimManager::AddAnimation((rw::Clump*)m_pPed->m_pRwObject, pEventDamage->GetAnimGroup(), pEventDamage->GetAnimId());
                            }
                            pNewAnim->SetBlendAmount(0.0f);
                            pNewAnim->SetBlendDelta(pEventDamage->GetAnimBlend());
                            pNewAnim->SetSpeed(pEventDamage->GetAnimSpeed());
                            pNewAnim->SetCurrentTime(0.0f);
                            pEventDamage->SetAnimAdded();
                        }
                        else
                        {
                            pNewAnim =
                                CAnimManager::BlendAnimation((rw::Clump*)m_pPed->m_pRwObject, pEventDamage->GetAnimGroup(), pEventDamage->GetAnimId(), pEventDamage->GetAnimBlend());
                            pNewAnim->SetSpeed(pEventDamage->GetAnimSpeed());
                            pNewAnim->SetCurrentTime(0.0f);
                            pEventDamage->SetAnimAdded();
                        }
                    }
                }
                else
                {
                    m_pTaskPhysResponse = new CTaskSimpleBeHit(pInflictorPed, pEventDamage->GetHitZone(), pEventDamage->GetPedHitDir(), (int)pEventDamage->GetDamageApplied());
                    ((CTaskSimpleBeHit*)m_pTaskPhysResponse)->AnimAdded(pEventDamage->GetAnimId(), pEventDamage->GetAnimGroup(), pEventDamage->GetAnimAdded());
                }
            }
        }

        bool bAlreadyReacting = false;
        if (m_history.GetCurrentEvent() && m_history.GetCurrentEvent()->GetEventType() == CEventTypes::EVENT_DAMAGE)
        {
            if (pEventDamage->IsSameEventForAI((CEventDamage*)m_history.GetCurrentEvent()))
            {
                bAlreadyReacting = true;
            }
        }

        if (m_pPed->GetPedIntelligence()->FindTaskActiveByType(CTaskTypes::TASK_COMPLEX_REACT_TO_ATTACK) == NULL && !m_pPed->IsPlayer() && !bAlreadyReacting)
        {
            if (pEventDamage->GetSourceEntity() && pEventDamage->GetSourceEntity()->GetIsTypePed())
            {
                ComputePersonalityResponseToDamage(pEventDamage, pEventDamage->GetSourceEntity());
            }
        }
    }
    // hurt by a car or a fall (the pseudo weapons after WEAPONTYPE_PARACHUTE): knocked over, and told which car did it
    else if (pInflictor && !m_pPed->m_nPedFlags.bInVehicle)
    {
        if (pEventDamage->GetAnimId() != ANIM_STD_NUM && pEventDamage->GetAnimId() != (AnimationId)(ANIM_STD_NUM + 1) &&
            (eWeaponUsed == WEAPONTYPE_RAMMEDBYCAR || eWeaponUsed == WEAPONTYPE_RUNOVERBYCAR || eWeaponUsed == WEAPONTYPE_FALL))
        {
            m_pTaskPhysResponse = new CTaskComplexFallAndGetUp(pEventDamage->GetAnimId(), pEventDamage->GetAnimGroup(), m_pPed->GetPlayerData() ? 500 : 1000);

            CVehicle* pVehicleInflictor = NULL;
            if (pInflictor->GetType() == ENTITY_TYPE_VEHICLE)
            {
                pVehicleInflictor = (CVehicle*)pInflictor;
            }
            else if (pInflictor->GetType() == ENTITY_TYPE_PED)
            {
                CPed* pPedInflictor = (CPed*)pInflictor;
                if (pPedInflictor->m_nPedFlags.bInVehicle && pPedInflictor->m_pMyVehicle)
                {
                    pVehicleInflictor = pPedInflictor->m_pMyVehicle;
                }
            }

            if (pVehicleInflictor)
            {
                CEventGotKnockedOverByCar event(pVehicleInflictor);
                m_pPed->GetPedIntelligence()->AddEvent(event, false);
            }
        }
    }
}

void CEventHandler::RegisterKill(const CPed* pPed, const CEntity* pInflictor, const eWeaponType eWeaponUsed, const bool bHeadShot)
{
    if (pPed)
    {
        if (pInflictor && pInflictor->GetIsTypePed() && ((CPed*)pInflictor)->IsPlayer() && pInflictor != pPed)
        {
            CWorld::Players[CWorld::PlayerInFocus].HavocCaused += 10;
            CWorld::Players[CWorld::PlayerInFocus].CurrentChaseValue += 5.0f;
        }
    }
}

void CEventHandler::ComputeDeathResponse(CEvent* pEvent, CTask* pTaskActive, CTask* pTaskActiveSimplest)
{
    CEventDeath* pEventDeath = (CEventDeath*)pEvent;
    const int iTimeOfDeath = pEventDeath->GetTimeOfDeath();
    const bool bHasDrowned = pEventDeath->HasDrowned();
    m_pTaskEventResponse = new CTaskSimpleDead(iTimeOfDeath, bHasDrowned);
}

void CEventHandler::ComputePedEnteredVehicleResponse(CEvent* pEvent, CTask* pTaskActive, CTask* pTaskActiveSimplest)
{
    CEventPedEnteredMyVehicle* pEventPedEnteredVehicle = (CEventPedEnteredMyVehicle*)pEvent;

    CVehicle* pVehicle = pEventPedEnteredVehicle->GetVehicle();
    if (pVehicle == NULL)
    {
        return;
    }

    CPed* pPedThatEnteredVehicle = pEventPedEnteredVehicle->GetPedThatEnteredVehicle();
    if (pPedThatEnteredVehicle == NULL)
    {
        return;
    }

    if (!m_pPed->m_nPedFlags.bInVehicle)
    {
        return;
    }

    m_pPed->m_pMyVehicle->IsDriver(m_pPed); // the result goes unused

    // the vehicle anim group (15), offset by the groups' base
    if (pVehicle->pHandling->AnimGroup + ANIM_VEH_STD == ANIM_VEH_COACH)
    {
        m_pTaskEventResponse =
            new CTaskComplexSmartFleeEntity(pPedThatEnteredVehicle, false, CTaskComplexSmartFleeEntity::ms_fSafeDistance, CTaskComplexSmartFleeEntity::ms_iFleeTime,
                                            CTaskComplexSmartFleeEntity::ms_iEntityPosCheckPeriod, CTaskComplexSmartFleeEntity::ms_fEntityPosChangeThreshold);
        return;
    }

    const int iTargetDoor = pEventPedEnteredVehicle->GetTargetDoor();
    const int iDelayTime = CGeneral::GetRandomNumberInRange(300, 600);

    const int iTaskType = pEventPedEnteredVehicle->GetResponseTaskType();
    switch (iTaskType)
    {
        case CTaskTypes::TASK_NONE:
            m_pTaskEventResponse = NULL;
            return;
        case CTaskTypes::TASK_COMPLEX_LEAVE_CAR:
            m_pTaskEventResponse = new CTaskComplexLeaveCar(pVehicle, iTargetDoor, iDelayTime, false, true);
            return;
        case CTaskTypes::TASK_COMPLEX_LEAVE_CAR_AND_FLEE:
            m_pTaskEventResponse = new CTaskComplexLeaveCarAndFlee(pVehicle, pVehicle->GetPosition(), iTargetDoor, iDelayTime, false);
            return;
        case CTaskTypes::TASK_COMPLEX_LEAVE_CAR_AND_WANDER:
            m_pTaskEventResponse = new CTaskComplexLeaveCarAndWander(pVehicle, iTargetDoor, iDelayTime, false);
            return;
        case CTaskTypes::TASK_COMPLEX_SCREAM_IN_CAR_THEN_LEAVE:
            m_pTaskEventResponse = new CTaskComplexScreamInCarThenLeave(pVehicle, iTargetDoor);
            return;
        case CTaskTypes::TASK_COMPLEX_DESTROY_CAR:
            m_pTaskEventResponse = new CTaskComplexDestroyCar(pVehicle, 0, 0, 0);
            return;
        case CTaskTypes::TASK_COMPLEX_KILL_PED_ON_FOOT:
            if (IsKillTaskAppropriate(m_pPed, pPedThatEnteredVehicle, *pEvent))
            {
                m_pTaskEventResponse = new CTaskComplexKillPedOnFoot(pPedThatEnteredVehicle, -1, 0, 0, 0, true);
            }
            else
            {
                m_pTaskEventResponse = new CTaskComplexLeaveCarAndFlee(pVehicle, pVehicle->GetPosition(), iTargetDoor, iDelayTime, false);
            }
            return;
        case CTaskTypes::TASK_COMPLEX_KILL_CRIMINAL:
            if (pPedThatEnteredVehicle->IsPlayer())
            {
                m_pTaskEventResponse = NULL;
            }
            else
            {
                m_pTaskEventResponse = new CTaskComplexKillCriminal(pPedThatEnteredVehicle, false);
            }
            return;
    }
}

void CEventHandler::ComputeAttractorResponse(CEvent* pEvent, CTask* pTaskActive, CTask* pTaskActiveSimplest)
{
    const CEventAttractor* pEventAttractor = (const CEventAttractor*)pEvent;
    C2dEffect* pEffect = pEventAttractor->GetEffect();
    CEntity* pEntity = pEventAttractor->GetEntity();
    if (pEvent->GetEventType() == CEventTypes::EVENT_ATTRACTOR && pEntity == NULL)
    {
        return;
    }
    const int iTaskType = pEventAttractor->GetResponseTaskType();
    switch (iTaskType)
    {
        case CTaskTypes::TASK_NONE:
            m_pTaskEventResponse = NULL;
            break;
        case CTaskTypes::TASK_COMPLEX_USE_EFFECT:
            if (GetPedAttractorManager()->HasEmptySlot(pEffect, pEntity))
            {
                m_pTaskEventResponse = new CTaskComplexUseEffect(pEffect, pEntity);
            }
            else
            {
                m_pTaskEventResponse = NULL;
            }
            break;
    }
}

void CEventHandler::ComputeKnockOffBikeResponse(CEvent* pEvent, CTask* pTaskActive, CTask* pTaskActiveSimplest)
{
    CEventKnockOffBike* pEventKnockOffBike = NULL;

    CEventKnockOffBike event;
    if (pEvent->GetEventType() == CEventTypes::EVENT_KNOCK_OFF_BIKE)
    {
        pEventKnockOffBike = (CEventKnockOffBike*)pEvent;
        CEventDamage event((CEntity*)pEventKnockOffBike->GetVehicle(), CTimer::GetTimeInMilliseconds(), WEAPONTYPE_FALL, PED_SPHERE_CHEST, 2, true, false);
        if (event.AffectsPed(m_pPed))
        {
            CPedDamageResponseCalculator damageResponseCalculator(pEventKnockOffBike->GetVehicle(), pEventKnockOffBike->m_fPedDamage, WEAPONTYPE_FALL, PED_SPHERE_CHEST, true);
            damageResponseCalculator.ComputeDamageResponse(m_pPed, event.GetDamageResponseData(), true);
        }
    }
    else if (pEvent->GetEventType() == CEventTypes::EVENT_DAMAGE)
    {
        CEventDamage* pEventDamage = (CEventDamage*)pEvent;
        CVector vecSpeed = m_pPed->m_pMyVehicle->m_vecMoveSpeed * 0.75f;
        CVector vecNorm;
        // the hit directions (0-3) pick the normal
        if (pEventDamage->GetPedHitDir() == 0)
            vecNorm = -1.0f * m_pPed->GetMatrix().GetForward();
        else if (pEventDamage->GetPedHitDir() == 1)
            vecNorm = m_pPed->GetMatrix().GetRight();
        else if (pEventDamage->GetPedHitDir() == 2)
            vecNorm = m_pPed->GetMatrix().GetForward();
        else
            vecNorm = -1.0f * m_pPed->GetMatrix().GetRight();

        event = CEventKnockOffBike(m_pPed->m_pMyVehicle, vecSpeed, vecNorm, 50.0f, 0.0f, pEventDamage->GetWeaponUsed(), pEventDamage->GetPedHitDir(), 0, NULL, false, false);
        pEventKnockOffBike = &event;
    }
    else if (pEvent->GetEventType() == CEventTypes::EVENT_VEHICLE_DIED)
    {
        CVector vecSpeed = m_pPed->m_pMyVehicle->m_vecMoveSpeed * 0.75f;
        CVector vecNorm;
        const int iDir = CGeneral::GetRandomNumberInRange(0, 4);
        if (iDir == 0)
            vecNorm = -1.0f * m_pPed->GetMatrix().GetForward();
        else if (iDir == 1)
            vecNorm = m_pPed->GetMatrix().GetRight();
        else if (iDir == 2)
            vecNorm = m_pPed->GetMatrix().GetForward();
        else
            vecNorm = -1.0f * m_pPed->GetMatrix().GetRight();

        event = CEventKnockOffBike(m_pPed->m_pMyVehicle, vecSpeed, vecNorm, 50.0f, 0.0f, WEAPONTYPE_EXPLOSION, iDir, 0, NULL, false, false);
        pEventKnockOffBike = &event;
    }

    CVehicle* pVehicle = (CVehicle*)pEventKnockOffBike->GetVehicle();
    const int iDownTime = pEventKnockOffBike->GetDownTime();
    if (pVehicle == NULL)
    {
        return;
    }

    if (pVehicle->pDriver != m_pPed && pVehicle->pPassengers[0] != m_pPed && pVehicle->pPassengers[1] != m_pPed && pVehicle->pPassengers[2] != m_pPed)
    {
        return;
    }

    if (pEventKnockOffBike->SetPedSafePosition(m_pPed))
    {
        pEventKnockOffBike->SetPedOutCar(m_pPed);
    }
    else
    {
        if (m_pPed->m_nPedFlags.bInVehicle)
        {
            m_pPed->SetUsesCollision(false);
        }
        return;
    }

    AnimationId nAnim = pEventKnockOffBike->CalcForcesAndAnims(m_pPed);

    bool bAddEventDraggedOutCar = true;

    if (pEventKnockOffBike->GetWeaponUsed() == WEAPONTYPE_DROWNING)
    {
        m_pPed->SetIsStanding(false);
        m_pPed->SetWasStanding(false);
        m_pPed->m_nPedFlags.bIsInTheAir = true;
        m_pPed->m_nPhysicalFlags.bIsInWater = true;
        m_pPed->m_nPhysicalFlags.bForceFullWaterCheck = true;

        if (m_pPed->m_nHealth > 0.0f)
        {
            m_pTaskEventResponse = new CTaskComplexInAirAndLand(false, false);
        }
        else
        {
            m_pTaskEventResponse = new CTaskComplexDie(pEventKnockOffBike->GetWeaponUsed(), ANIM_STD_PED, nAnim, 4.0f, 0.0f, false, false, 0, false);
        }
    }
    else if (m_pPed->m_nHealth <= 0.0f)
    {
        if (nAnim == ANIM_STD_NUM)
        {
            switch (pEventKnockOffBike->m_nDirn)
            {
                case 0:
                    nAnim = ANIM_STD_BIKE_FALLBACK;
                    break;
                case 1:
                    nAnim = ANIM_STD_HIGHIMPACT_LEFT;
                    break;
                case 2:
                    nAnim = ANIM_STD_HIGHIMPACT_LEFT;
                    break;
                case 3:
                    nAnim = ANIM_STD_HIGHIMPACT_RIGHT;
                    break;
            }
        }
        m_pTaskEventResponse = new CTaskComplexDie(pEventKnockOffBike->GetWeaponUsed(), ANIM_STD_PED, nAnim, 4.0f, 0.0f, false, false, 0, false);
        bAddEventDraggedOutCar = false;
        m_pPed->SetIsStanding(false);
    }
    else
    {
        if (pEventKnockOffBike->GetWeaponUsed() != WEAPONTYPE_UNARMED)
        {
            m_pTaskEventResponse = new CTaskComplexFallAndGetUp(nAnim, ANIM_STD_PED, iDownTime);

            CPedGroup* pPedGroup = CPedGroups::GetPedsGroup(m_pPed);
            if (pPedGroup)
            {
                if (!pPedGroup->GetGroupMembership()->IsLeader(m_pPed) && !pEventKnockOffBike->GetWasDriver())
                {
                    CPed* pLeader = pPedGroup->GetGroupMembership()->GetLeader();
                    if (pLeader && pLeader->m_nPedFlags.bInVehicle && pLeader->GetPedIntelligence()->GetEventOfType(CEventTypes::EVENT_KNOCK_OFF_BIKE) == NULL)
                    {
                        CTaskComplexSequence* pSeq = new CTaskComplexSequence();
                        pSeq->AddTask(m_pTaskEventResponse);
                        pSeq->AddTask(new CTaskComplexEnterCarAsPassenger(pVehicle, 0, true));
                        m_pTaskEventResponse = pSeq;
                    }
                }
                else if (pPedGroup->GetGroupMembership()->IsLeader(m_pPed))
                {
                    CEventLeaderExitedCarAsDriver* pEventExit = new CEventLeaderExitedCarAsDriver();
                    CEventGroupEvent eventGroupEvent(m_pPed, pEventExit);
                    pPedGroup->GetGroupIntelligence()->AddEvent(eventGroupEvent);
                }
            }

            m_pPed->SetIsStanding(false);
        }
    }

    if (bAddEventDraggedOutCar && pEventKnockOffBike->GetDraggingPed())
    {
        CEventDraggedOutCar event(pVehicle, pEventKnockOffBike->GetDraggingPed(), pEventKnockOffBike->GetWasDriver());
        m_pPed->GetPedIntelligence()->AddEvent(event, true);
        if (pVehicle->GetBaseVehicleType() == VEHICLE_TYPE_BIKE)
        {
            ((CBike*)pVehicle)->m_nBikeFlags.bOnSideStand = true;
        }
    }
    else
    {
        if (pVehicle->GetBaseVehicleType() == VEHICLE_TYPE_BIKE)
        {
            ((CBike*)pVehicle)->m_nBikeFlags.bOnSideStand = false;
        }
    }
}

void CEventHandler::ComputeScriptCommandResponse(CEvent* pEvent, CTask* pTaskActive, CTask* pTaskActiveSimplest)
{
    CEventScriptCommand* pEventScriptCommand = (CEventScriptCommand*)pEvent;
    const int iPriority = pEventScriptCommand->GetTaskPriority();

    if (iPriority == TASK_PRIORITY_PRIMARY)
    {
        CTask* pTaskPrimary = m_pPed->GetPedIntelligence()->GetTaskPrimary();
        if (pTaskPrimary && !pTaskPrimary->MakeAbortable(m_pPed, CTask::ABORT_PRIORITY_URGENT, pEvent))
        {
            pTaskPrimary->MakeAbortable(m_pPed, CTask::ABORT_PRIORITY_LEISURE, pEvent);
            CEventScriptCommand* pClonedEvent = (CEventScriptCommand*)m_pPed->GetPedIntelligence()->AddEvent(*pEvent, false);
            CPedScriptedTaskRecordData* pTaskRecordData = CPedScriptedTaskRecord::GetRecordAssociatedWithEvent(pEventScriptCommand);
            if (pTaskRecordData)
            {
                pTaskRecordData->AssociateWithEvent(pClonedEvent);
            }
        }
        else
        {
            CTask* pScriptTask = pEventScriptCommand->CloneScriptTask();
            m_pPed->GetPedIntelligence()->ClearTaskEventResponse();
            m_pPed->GetPedIntelligence()->AddTaskPrimary(pScriptTask, true);
            CPedScriptedTaskRecordData* pTaskRecordData = CPedScriptedTaskRecord::GetRecordAssociatedWithEvent(pEventScriptCommand);
            if (pTaskRecordData)
            {
                pTaskRecordData->AssociateWithTask(pScriptTask);
            }
        }
    }
    else
    {
        CTask* pTaskDefault = m_pPed->GetPedIntelligence()->GetTaskDefault();
        if (pTaskDefault && !pTaskDefault->MakeAbortable(m_pPed, CTask::ABORT_PRIORITY_URGENT, pEvent))
        {
            pTaskDefault->MakeAbortable(m_pPed, CTask::ABORT_PRIORITY_LEISURE, pEvent);
            CEventScriptCommand* pClonedEvent = (CEventScriptCommand*)m_pPed->GetPedIntelligence()->AddEvent(*pEvent, false);
            CPedScriptedTaskRecordData* pTaskRecordData = CPedScriptedTaskRecord::GetRecordAssociatedWithEvent(pEventScriptCommand);
            if (pTaskRecordData)
            {
                pTaskRecordData->AssociateWithEvent(pClonedEvent);
            }
        }
        else
        {
            CTask* pScriptTask = pEventScriptCommand->CloneScriptTask();
            m_pPed->GetPedIntelligence()->ClearTaskEventResponse();
            m_pPed->GetPedIntelligence()->AddTaskDefault(pScriptTask, true);
            CPedScriptedTaskRecordData* pTaskRecordData = CPedScriptedTaskRecord::GetRecordAssociatedWithEvent(pEventScriptCommand);
            if (pTaskRecordData)
            {
                pTaskRecordData->AssociateWithTask(pScriptTask);
            }
        }
    }
}

void CEventHandler::ComputeVehicleDiedResponse(CEvent* pEvent, CTask* pTaskActive, CTask* pTaskActiveSimplest)
{
    CEventVehicleDied* pEventVehicleDie = (CEventVehicleDied*)pEvent;
    CVehicle* pDeadVehicle = pEventVehicleDie->GetDeadVehicle();
    if (pDeadVehicle)
    {
        m_pPed->m_nPhysicalFlags.bRenderScorched = true;
        m_pPed->m_nHealth = 0.0f;
        if (m_pPed->m_nPedFlags.bInVehicle && m_pPed->m_pMyVehicle &&
            (m_pPed->m_pMyVehicle->GetBaseVehicleType() == VEHICLE_TYPE_BIKE || m_pPed->m_pMyVehicle->GetVehicleType() == VEHICLE_TYPE_QUADBIKE))
        {
            ComputeKnockOffBikeResponse(pEvent, pTaskActive, pTaskActiveSimplest);
        }
        else
        {
            m_pTaskEventResponse = new CTaskComplexDie(WEAPONTYPE_EXPLOSION, ANIM_STD_PED, ANIM_STD_KO_FRONT, 4.0f, 0.0f, false, false, 0, false);
        }
    }
}

void CEventHandler::ComputeOnFireResponse(CEvent* pEvent, CTask* pTaskActive, CTask* pTaskActiveSimplest)
{
    if (m_pPed->IsPlayer())
    {
        if (m_pPed->GetPedIntelligence()->GetTaskSecondaryPartialAnim() == NULL)
        {
            m_pTaskSecondaryPartialAnim = new CTaskSimplePlayerOnFire();
        }
    }
    else
    {
        m_pTaskEventResponse = new CTaskComplexOnFire();
    }
}

void CEventHandler::ComputeWaterCannonResponse(CEvent* pEvent, CTask* pTaskActive, CTask* pTaskActiveSimplest)
{
    CEventHitByWaterCannon* pEventWaterCannon = (CEventHitByWaterCannon*)pEvent;
    const CVector& vPos = pEventWaterCannon->GetPosition();
    const CVector& vVel = pEventWaterCannon->GetVelocity();

    m_pPed->Say(CONTEXT_GLOBAL_PAIN_HIGH, 0, 1.0f, false, false, false);

    const int iPedHitDir = CPedGeometryAnalyser::ComputePedHitSide(*m_pPed, vVel);
    m_pTaskEventResponse = new CTaskComplexFallAndGetUp(iPedHitDir, 0);

    m_pPed->ApplyMoveForce(CVector(0.0f, 0.0f, 2.0f * CTimer::GetTimeStep()));

    m_pPed->m_vecMoveSpeed.x = (m_pPed->m_vecMoveSpeed.x + (vVel.x * 0.6f)) * 0.5f;
    m_pPed->m_vecMoveSpeed.y = (m_pPed->m_vecMoveSpeed.y + (vVel.y * 0.6f)) * 0.5f;

    const float fTempMag2d = m_pPed->m_vecMoveSpeed.Magnitude2D();
    if (fTempMag2d > 0.2f)
    {
        m_pPed->m_vecMoveSpeed.x *= 0.2f / fTempMag2d;
        m_pPed->m_vecMoveSpeed.y *= 0.2f / fTempMag2d;
    }
}

void CEventHandler::ComputeInWaterResponse(CEvent* pEvent, CTask* pTaskActive, CTask* pTaskActiveSimplest)
{
    m_pTaskEventResponse = new CTaskComplexInWater();
}

// Knocks the ped off a bike. The event is a real knock-off (the damage is applied here), or one is built on the stack
// from a damage event (the hit direction) or a dying or burning vehicle (a random direction). The ped is then put off
// the vehicle if there's a safe position, and gets a fall or a die task; a group's follower gets back on, a leader

void CEventHandler::ComputeGotKnockedOverByCarResponse(CEvent* pEvent, CTask* pTaskActive, CTask* pTaskActiveSimplest)
{
    CEventGotKnockedOverByCar* pEventKnockedOver = (CEventGotKnockedOverByCar*)pEvent;
    if (pEventKnockedOver->GetVehicle() == NULL)
        return;

    CVehicle* pVehicle = pEventKnockedOver->GetVehicle();
    CPed* pDriver = pVehicle->pDriver;
    const int iTaskType = pEventKnockedOver->GetResponseTaskType();
    switch (iTaskType)
    {
        case CTaskTypes::TASK_NONE:
            m_pTaskEventResponse = NULL;
            break;
        case CTaskTypes::TASK_COMPLEX_KILL_PED_ON_FOOT:
            if (pDriver)
            {
                if (IsKillTaskAppropriate(m_pPed, pDriver, *pEvent))
                {
                    m_pTaskEventResponse = new CTaskComplexKillPedOnFoot(pDriver, -1, 0, 0, 0, true);
                }
                else
                {
                    m_pTaskEventResponse =
                        new CTaskComplexSmartFleeEntity(pDriver, false, CTaskComplexSmartFleeEntity::ms_fSafeDistance, CTaskComplexSmartFleeEntity::ms_iFleeTime,
                                                        CTaskComplexSmartFleeEntity::ms_iEntityPosCheckPeriod, CTaskComplexSmartFleeEntity::ms_fEntityPosChangeThreshold);
                }
            }
            break;
        case CTaskTypes::TASK_COMPLEX_KILL_CRIMINAL:
            if (pDriver)
            {
                if (pDriver->IsPlayer())
                {
                    m_pTaskEventResponse = NULL;
                }
                else
                {
                    m_pTaskEventResponse = new CTaskComplexKillCriminal(pDriver, false);
                }
            }
            break;
        case CTaskTypes::TASK_COMPLEX_SMART_FLEE_ENTITY:
            if (pDriver)
            {
                m_pTaskEventResponse =
                    new CTaskComplexSmartFleeEntity(pDriver, false, CTaskComplexSmartFleeEntity::ms_fSafeDistance, CTaskComplexSmartFleeEntity::ms_iFleeTime,
                                                    CTaskComplexSmartFleeEntity::ms_iEntityPosCheckPeriod, CTaskComplexSmartFleeEntity::ms_fEntityPosChangeThreshold);
            }
            else
            {
                m_pTaskEventResponse =
                    new CTaskComplexSmartFleeEntity(pVehicle, false, CTaskComplexSmartFleeEntity::ms_fSafeDistance, CTaskComplexSmartFleeEntity::ms_iFleeTime,
                                                    CTaskComplexSmartFleeEntity::ms_iEntityPosCheckPeriod, CTaskComplexSmartFleeEntity::ms_fEntityPosChangeThreshold);
            }
            break;
    }
}

void CEventHandler::ComputeCarUpsideDownResponse(CEvent* pEvent, CTask* pTaskActive, CTask* pTaskActiveSimplest)
{
    CEventCarUpsideDown* pEventCarUpsideDown = (CEventCarUpsideDown*)pEvent;
    CVehicle* pVehicle = pEventCarUpsideDown->GetVehicle();
    if (m_pPed->m_nPedFlags.bInVehicle && m_pPed->m_pMyVehicle && m_pPed->m_pMyVehicle == pVehicle)
    {
        m_pTaskEventResponse = new CTaskComplexLeaveCar(m_pPed->m_pMyVehicle, 0, CGeneral::GetRandomNumberInRange(100, 400), true, false);
    }
}

void CEventHandler::ComputeOnEscalatorResponse(CEvent* pEvent, CTask* pTaskActive, CTask* pTaskActiveSimplest)
{
    m_pTaskEventResponse = new CTaskSimpleOnEscalator();
}

bool CEventHandler::IsTemporaryEvent(const CEvent& event)
{
    const int iEventType = event.GetEventType();
    return iEventType == CEventTypes::EVENT_VEHICLE_COLLISION || iEventType == CEventTypes::EVENT_OBJECT_COLLISION || iEventType == CEventTypes::EVENT_BUILDING_COLLISION ||
           iEventType == CEventTypes::EVENT_IN_AIR || iEventType == CEventTypes::EVENT_AREA_CODES || iEventType == CEventTypes::EVENT_STUCK_IN_AIR ||
           iEventType == CEventTypes::EVENT_ON_ESCALATOR;
}

bool CEventHandler::IsKillTaskAppropriate(CPed* pPed, CPed* pOtherPed, const CEvent& event)
{
    if (pPed->GetCharCreatedBy() == MISSION_CHAR)
    {
        return true;
    }
    const CWeapon* pWeapon = pPed->GetWeapon();
    const CWeapon* pWeaponOther = pOtherPed->GetWeapon();
    if (pWeaponOther)
    {
        if (!pWeapon)
            return false;
        if (pWeapon->IsTypeMelee() && !pWeaponOther->IsTypeMelee())
            return false;
    }
    return true;
}
