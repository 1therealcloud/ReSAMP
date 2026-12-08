#include "autopilot.h"

#include "../Core/General.h"
#include "../Core/ModelIds.h"
#include "../Core/Timer.h"
#include "../Maths/Maths.h"
#include "../ModelInfo/VehicleModelInfo.h"
#include "../Vehicles/Automobile.h"
#include "../Vehicles/Heli.h"
#include "../Vehicles/Planes.h"
#include "../Vehicles/Vehicle.h"
#include "pathfind.h"

// was CCarAI::UpdateCarAI: the stuck cars' reverse moves, the upside down wait and the siren horn
void CAutoPilot::UpdateStuckAndHorn(CVehicle* pVehicle)
{
    CAutoPilot& AutoPilot = pVehicle->AutoPilot;
    float Vel = pVehicle->GetMoveSpeed().x * pVehicle->GetMoveSpeed().x + pVehicle->GetMoveSpeed().y * pVehicle->GetMoveSpeed().y;

    if (Vel > CARAI_MOVING_SPEED * CARAI_MOVING_SPEED)
        AutoPilot.LastTimeNotStuck = CTimer::GetTimeInMilliseconds();

    // sa-mp: only a crashing plane has a mission
    if (AutoPilot.TempAction == TEMPACT_NONE && AutoPilot.Mission != MISSION_NONE && AutoPilot.CruiseSpeed != 0)
    {
        if (CTimer::GetTimeInMilliseconds() - pVehicle->m_LastCollisionTime > CARAI_RECENT_COLLISION_TIME)
            AutoPilot.LastTimeNotStuck = CTimer::GetTimeInMilliseconds();

        if (Vel < CARAI_STUCK_SPEED * CARAI_STUCK_SPEED)
        {
            int32 StuckDur = (pVehicle->RandomSeed & CARAI_STUCK_TIME_SEED_MASK) * CARAI_STUCK_TIME_SEED_STEP + CARAI_STUCK_TIME_STOPFORCARS;

            if ((int32)(CTimer::GetTimeInMilliseconds() - AutoPilot.LastTimeNotStuck) > StuckDur)
            {
                if (CTimer::GetTimeInMilliseconds() < AutoPilot.LastTimeWeStartedTempActReverse + CARAI_REVERSE_RETRY_TIME)
                    AutoPilot.WhatToTryForReverse = (AutoPilot.WhatToTryForReverse + 1) % CARAI_NUM_REVERSE_TRIES;
                else
                    AutoPilot.WhatToTryForReverse = 0;

                AutoPilot.LastTimeWeStartedTempActReverse = CTimer::GetTimeInMilliseconds();

                switch (AutoPilot.WhatToTryForReverse)
                {
                    case 0:
                        AutoPilot.TempActionFinish = CTimer::GetTimeInMilliseconds() + CARAI_STUCK_REVERSE_TIME_SHORT;
                        AutoPilot.TempAction = TEMPACT_REVERSE;
                        break;
                    case 1:
                        AutoPilot.TempActionFinish = CTimer::GetTimeInMilliseconds() + CARAI_STUCK_REVERSE_TIME_LONG;
                        AutoPilot.TempAction = TEMPACT_REVERSE;
                        break;
                    case 2:
                        AutoPilot.TempActionFinish = CTimer::GetTimeInMilliseconds() + CARAI_STUCK_REVERSE_TIME_TURN;
                        AutoPilot.TempAction = TEMPACT_REVERSE_LEFT;
                        break;
                    case 3:
                        AutoPilot.TempActionFinish = CTimer::GetTimeInMilliseconds() + CARAI_STUCK_REVERSE_TIME_TURN;
                        AutoPilot.TempAction = TEMPACT_REVERSE_RIGHT;
                        break;
                }
                AutoPilot.LastTimeNotStuck = CTimer::GetTimeInMilliseconds();

                pVehicle->PlayCarHorn();
            }
        }
    }

    if (pVehicle->GetMatrix().zz < -CARAI_UPSIDE_DOWN_UP_Z)
    {
        AutoPilot.TempAction = TEMPACT_WAIT;
        AutoPilot.TempActionFinish = CTimer::GetTimeInMilliseconds() + CARAI_UPSIDE_DOWN_WAIT_TIME;
    }
    if (pVehicle->m_nVehicleFlags.bSirenOrAlarm)
    {
        if (((CGeneral::GetRandomNumber() ^ pVehicle->RandomSeed) & CARAI_SIREN_HORN_MASK) == CARAI_SIREN_HORN_VALUE)
            pVehicle->m_cHorn = CARAI_SIREN_HORN_TIME;
    }
}

// was CCarCtrl::SteerAICarWithPhysics: the STATUS_PHYSICS vehicles' controls
// deviation: parked cars no longer wait or brake for peds in front of them (ScanForPedDanger), they keep the handbrake
void CAutoPilot::Process(CVehicle* pVehicle)
{
    CAutoPilot& AutoPilot = pVehicle->AutoPilot;
    float SteerAngle = 0.0f, GasPedal = 0.0f, BrakePedal = 0.0f;
    bool HandBrake = false;

    if (pVehicle->GetVehicleType() != VEHICLE_TYPE_HELI)
        UpdateStuckAndHorn(pVehicle);

    if (AutoPilot.bWaitForValidNodes)
    {
        // wait for the nodes around the car to be loaded
        BrakePedal = 0.2f;

        if (ThePaths.AreNodesLoadedForArea(pVehicle->GetPosition().x - NODES_LOADED_CHECK_RANGE, pVehicle->GetPosition().x + NODES_LOADED_CHECK_RANGE,
                                           pVehicle->GetPosition().y - NODES_LOADED_CHECK_RANGE, pVehicle->GetPosition().y + NODES_LOADED_CHECK_RANGE))
            AutoPilot.bWaitForValidNodes = false;
    }
    else
    {
        switch (AutoPilot.TempAction)
        {
            case TEMPACT_WAIT:
                BrakePedal = 0.2f;
                if (CTimer::GetTimeInMilliseconds() > AutoPilot.TempActionFinish)
                {
                    AutoPilot.TempAction = TEMPACT_NONE;
                    AutoPilot.LastTimeNotStuck = CTimer::GetTimeInMilliseconds();
                }
                break;
            case TEMPACT_REVERSE:
                SteerForMission(pVehicle, &SteerAngle, &GasPedal, &BrakePedal, &HandBrake);
                HandBrake = false;
                SteerAngle = -SteerAngle;

                // reverse, braking first if still going forwards
                if (DotProduct(pVehicle->GetMoveSpeed(), pVehicle->GetMatrix().GetForward()) > 0.04f)
                {
                    GasPedal = 0.0f;
                    BrakePedal = 0.5f;
                }
                else
                {
                    GasPedal = -0.5f;
                    BrakePedal = 0.0f;
                }
                if (CTimer::GetTimeInMilliseconds() > AutoPilot.TempActionFinish)
                {
                    AutoPilot.TempAction = TEMPACT_NONE;
                    AutoPilot.LastTimeNotStuck = CTimer::GetTimeInMilliseconds();
                }
                break;
            case TEMPACT_REVERSE_LEFT:
            case TEMPACT_REVERSE_RIGHT:
                GasPedal = -0.75f;
                SteerAngle = AutoPilot.TempAction == TEMPACT_REVERSE_LEFT ? FindMaxSteerAngle(pVehicle) : -FindMaxSteerAngle(pVehicle);
                if (CTimer::GetTimeInMilliseconds() > AutoPilot.TempActionFinish)
                {
                    AutoPilot.TempAction = TEMPACT_NONE;
                    AutoPilot.LastTimeNotStuck = CTimer::GetTimeInMilliseconds();
                }
                break;
            case TEMPACT_HANDBRAKESTRAIGHT:
                HandBrake = true;
                if (CTimer::GetTimeInMilliseconds() > AutoPilot.TempActionFinish)
                    AutoPilot.TempAction = TEMPACT_NONE;
                break;
            default:
                SteerForMission(pVehicle, &SteerAngle, &GasPedal, &BrakePedal, &HandBrake);
                break;
        }
    }

    pVehicle->SetSteerAngle(SteerAngle);
    pVehicle->SetIsHandbrakeOn(HandBrake);
    pVehicle->SetGasPedal(GasPedal);
    pVehicle->SetBrakePedal(BrakePedal);

    if (pVehicle->GetModelIndex() == MODEL_VORTEX)
    {
        ((CPlane*)pVehicle)->m_fThrottleControl = GasPedal;
        ((CPlane*)pVehicle)->m_fYawControl = SteerAngle;
    }
}

// a parked car holds the handbrake; a blown up plane or heli spins down
void CAutoPilot::SteerForMission(CVehicle* pVehicle, float* pSteerAngle, float* pGasPedal, float* pBrakePedal, bool* pHandBrake)
{
    switch (pVehicle->AutoPilot.Mission)
    {
        case MISSION_NONE:
            *pSteerAngle = 0.0f;
            *pGasPedal = 0.0f;
            *pHandBrake = true;
            *pBrakePedal = 0.5f;
            break;
        case MISSION_PLANE_CRASH_AND_BURN:
        {
            CPlane* pPlane = (CPlane*)pVehicle;
            pPlane->m_fPitchControl = -0.3f;
            pPlane->m_fYawControl = (pPlane->RandomSeed & 1) ? 1.0f : -1.0f;
            pPlane->m_fRollControl = (pPlane->RandomSeed & 1) ? 1.0f : -1.0f;
            pPlane->m_fThrottleControl = 0.0f;
            break;
        }
        case MISSION_HELI_CRASH_AND_BURN:
        {
            CHeli* pHeli = (CHeli*)pVehicle;
            pHeli->m_fPitchControl = -0.3f;
            pHeli->m_fYawControl = (pHeli->RandomSeed & 1) ? pHeli->m_crashAndBurnTurnSpeed : -pHeli->m_crashAndBurnTurnSpeed;
            pHeli->m_fRollControl = (pHeli->RandomSeed & 1) ? 1.0f : -1.0f;
            pHeli->m_fThrottleControl = -0.5f;
            break;
        }
    }
}

float CAutoPilot::FindMaxSteerAngle(CVehicle* pVehicle)
{
    float Speed = pVehicle->GetMoveSpeed().Magnitude();
    float MaxForSpeed;

    if (Speed > 0.7f)
        MaxForSpeed = 0.2f;
    else
        MaxForSpeed = 0.9f - Speed;

    return MIN(0.7f, MaxForSpeed);
}
