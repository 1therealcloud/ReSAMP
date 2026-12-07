#include "carai.h"
// here, not with the other ../Core headers: UpdateCarAI (41da30) pairs its Sqrt distances' GetPosition() copies by
// FindPlayerCoors's symbol number, and under the real precompiled header it keeps its bytes with that number between
// 967 and 3862 above the empty header's (docs/symptoms/2026-11-20-0833-*). Android's carai.cpp lists its includes
// sorted by path, so its order says nothing of the original's
#include "../Core/Pools.h"
#include "../Core/Timer.h"
#include "../Core/player.h"
#include "../Event/Events.h"
#include "carctrl.h"
#include "trafficlights.h"
// General.h after Events.h: the original's layout places it there, as its carai.obj has CGeneral::GetRandomNumberInRange's
// copy (41bd90) after CEntity::SetStatus and CPhysical::GetMatrix (41bd60, 41bd80) and ahead of CVehicle's (41bdc0-41be10)
#include "../Core/General.h"
// after Events.h, which parses Placeable.h first: see Events.h's include of Object.h (#3751, aeh)
#include "../Maths/Maths.h"
#include "../ModelInfo/ModelInfo.h"
// PedIntelligence.h ahead of VehicleModelInfo.h, as the original has CPedIntelligence's copies (41be90-41bee0) ahead
// of CVehicleModelInfo::GetVehicleList (41bf00); Events.h doesn't bring it in (Events.cpp)
#include "../Peds/PedIntelligence.h"
#include "../Core/ModelIds.h"
#include "../ModelInfo/VehicleModelInfo.h"
#include "../Peds/Ped.h"
#include "../Peds/PlayerPed.h"
#include "../Peds/PopCycle.h"
#include "../Renderer/HierarchyIds.h"
#include "../Renderer/zonecull.h"
#include "../Task/TaskAttack.h"
#include "../Task/TaskBasic.h"
#include "../Task/TaskCar.h"
#include "../Task/TaskCarAccessories.h"
#include "../Task/TaskGoTo.h"
#include "../Task/TaskTypes.h"
#include "../Vehicles/Heli.h"
#include "../Vehicles/Vehicle.h"

// only UpdateCarAI (a draft, compiled in the matching build) uses these: FindSwitchDistanceClose is inlined everywhere
// it's called, and its out-of-line copy is 41bf50
const float CCarAI::ms_fAchievePointRadius = 3.0f;
const float CCarAI::ms_fAccurateAchievePointRadius = 1.0f;

float CCarAI::FindSwitchDistanceClose(CVehicle* pVehicle)
{
    return pVehicle->AutoPilot.AISwitchToStraightLineDistance;
}

// 0x41C050: here, before AddPoliceCarOccupants, where Android has it after TellCarToFollowOtherCar
void CCarAI::CarHasReasonToStop(CVehicle* pVehicle)
{
    pVehicle->AutoPilot.LastTimeNotStuck = CTimer::GetTimeInMilliseconds();
}

void CCarAI::TellOccupantsToLeaveCar(CVehicle* pVehicle)
{
    if (pVehicle->pDriver)
    {
        pVehicle->pDriver->GetPedIntelligence()->AddTaskPrimary(new CTaskComplexLeaveCar(pVehicle, 0, 0, true, false), false);
    }

    int iTime = CARAI_LEAVE_CAR_FIRST_DELAY;
    for (int i = 0; i < pVehicle->m_nMaxPassengers; i++)
    {
        if (pVehicle->pPassengers[i])
        {
            pVehicle->pPassengers[i]->GetPedIntelligence()->AddTaskPrimary(new CTaskComplexLeaveCar(pVehicle, 0, 0, true, false), false);
            iTime += CGeneral::GetRandomNumberInRange(CARAI_LEAVE_CAR_DELAY_MIN, CARAI_LEAVE_CAR_DELAY_MAX);
        }
    }
}

bool CCarAI::EntitiesGoHeadOn(CEntity* pEnt1, CEntity* pEnt2)
{
    CVector Diff = pEnt1->GetPosition() - pEnt2->GetPosition();
    Diff.Normalise();

    if (DotProduct(Diff, pEnt1->GetForward()) > -CARAI_HEADON_DOT)
        return false;
    if (DotProduct(Diff, pEnt2->GetForward()) < CARAI_HEADON_DOT)
        return false;

    return true;
}

float CCarAI::GetCarToGoToCoors(CVehicle* pVehicle, CVector* pTargetCoors, const int iDrivingStyle, const bool bSetCruiseSpeed)
{
    switch (pVehicle->AutoPilot.Mission)
    {
        case CAutoPilot::MISSION_PARK_PERPENDICULAR:
        case CAutoPilot::MISSION_PARK_PARALLEL:
        case CAutoPilot::MISSION_PARK_PERPENDICULAR_2:
        case CAutoPilot::MISSION_PARK_PARALLEL_2:
            return CMaths::Sqrt((pVehicle->GetPosition().x - pTargetCoors->x) * (pVehicle->GetPosition().x - pTargetCoors->x) +
                                (pVehicle->GetPosition().y - pTargetCoors->y) * (pVehicle->GetPosition().y - pTargetCoors->y));
        default:
            if ((pVehicle->AutoPilot.Mission != CAutoPilot::MISSION_GOTOCOORDINATES && pVehicle->AutoPilot.Mission != CAutoPilot::MISSION_GOTOCOORDINATES_STRAIGHTLINE) ||
                ABS(pTargetCoors->x - pVehicle->AutoPilot.TargetCoors.x) > CARAI_GOTO_TARGET_MOVED_DIST ||
                ABS(pTargetCoors->y - pVehicle->AutoPilot.TargetCoors.y) > CARAI_GOTO_TARGET_MOVED_DIST)
            {
                pVehicle->AutoPilot.DrivingMode = iDrivingStyle;
                pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_NONE;
                if (bSetCruiseSpeed)
                    pVehicle->AutoPilot.CruiseSpeed = CARAI_GOTO_CRUISE_SPEED;
                pVehicle->AutoPilot.LastTimeNotStuck = CTimer::GetTimeInMilliseconds();
                if (pVehicle->GetStatus() != STATUS_GHOST)
                    pVehicle->SetStatus(STATUS_PHYSICS);
                pVehicle->AutoPilot.Mission = CCarCtrl::JoinCarWithRoadSystemGotoCoors(pVehicle, *pTargetCoors, false, false) ? CAutoPilot::MISSION_GOTOCOORDINATES_STRAIGHTLINE
                                                                                                                              : CAutoPilot::MISSION_GOTOCOORDINATES;
            }
            break;
    }
    return CMaths::Sqrt((pVehicle->GetPosition().x - pTargetCoors->x) * (pVehicle->GetPosition().x - pTargetCoors->x) +
                        (pVehicle->GetPosition().y - pTargetCoors->y) * (pVehicle->GetPosition().y - pTargetCoors->y));
}

float CCarAI::GetCarToGoToCoorsStraightLine(CVehicle* pVehicle, CVector* pTargetCoors, const int iDrivingStyle, const bool bSetCruiseSpeed)
{
    if (pVehicle->AutoPilot.Mission == CAutoPilot::MISSION_GOTOCOORDINATES_STRAIGHTLINE)
    {
        if (ABS(pTargetCoors->x - pVehicle->AutoPilot.TargetCoors.x) > CARAI_GOTO_STRAIGHTLINE_TARGET_MOVED_DIST ||
            ABS(pTargetCoors->y - pVehicle->AutoPilot.TargetCoors.y) > CARAI_GOTO_STRAIGHTLINE_TARGET_MOVED_DIST)
            pVehicle->AutoPilot.TargetCoors = *pTargetCoors;
    }
    else
    {
        pVehicle->AutoPilot.DrivingMode = iDrivingStyle;
        pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_NONE;
        if (bSetCruiseSpeed)
            pVehicle->AutoPilot.CruiseSpeed = CARAI_GOTO_CRUISE_SPEED;
        pVehicle->AutoPilot.LastTimeNotStuck = CTimer::GetTimeInMilliseconds();
        if (pVehicle->GetStatus() != STATUS_GHOST)
            pVehicle->SetStatus(STATUS_PHYSICS);
        pVehicle->AutoPilot.TargetCoors = *pTargetCoors;
        pVehicle->AutoPilot.Mission = CAutoPilot::MISSION_GOTOCOORDINATES_STRAIGHTLINE;
    }
    return CMaths::Sqrt((pVehicle->GetPosition().x - pTargetCoors->x) * (pVehicle->GetPosition().x - pTargetCoors->x) +
                        (pVehicle->GetPosition().y - pTargetCoors->y) * (pVehicle->GetPosition().y - pTargetCoors->y));
}

float CCarAI::GetCarToGoToCoorsAccurate(CVehicle* pVehicle, CVector* pTargetCoors, const int iDrivingStyle, const bool bSetCruiseSpeed)
{
    if (pVehicle->AutoPilot.Mission == CAutoPilot::MISSION_GOTOCOORDINATES_ACCURATE || pVehicle->AutoPilot.Mission == CAutoPilot::MISSION_GOTOCOORDINATES_STRAIGHTLINE_ACCURATE)
    {
        if (ABS(pTargetCoors->x - pVehicle->AutoPilot.TargetCoors.x) > CARAI_GOTO_STRAIGHTLINE_TARGET_MOVED_DIST ||
            ABS(pTargetCoors->y - pVehicle->AutoPilot.TargetCoors.y) > CARAI_GOTO_STRAIGHTLINE_TARGET_MOVED_DIST)
            pVehicle->AutoPilot.TargetCoors = *pTargetCoors;
    }
    else
    {
        pVehicle->AutoPilot.DrivingMode = iDrivingStyle;
        pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_NONE;
        if (bSetCruiseSpeed)
            pVehicle->AutoPilot.CruiseSpeed = CARAI_GOTO_CRUISE_SPEED;
        pVehicle->AutoPilot.LastTimeNotStuck = CTimer::GetTimeInMilliseconds();
        if (pVehicle->GetStatus() != STATUS_GHOST)
            pVehicle->SetStatus(STATUS_PHYSICS);
        pVehicle->AutoPilot.Mission = CCarCtrl::JoinCarWithRoadSystemGotoCoors(pVehicle, *pTargetCoors, false, false) ? CAutoPilot::MISSION_GOTOCOORDINATES_STRAIGHTLINE_ACCURATE
                                                                                                                      : CAutoPilot::MISSION_GOTOCOORDINATES_ACCURATE;
    }
    return CMaths::Sqrt((pVehicle->GetPosition().x - pTargetCoors->x) * (pVehicle->GetPosition().x - pTargetCoors->x) +
                        (pVehicle->GetPosition().y - pTargetCoors->y) * (pVehicle->GetPosition().y - pTargetCoors->y));
}

float CCarAI::GetCarToGoToCoorsRacing(CVehicle* pVehicle, CVector* pTargetCoors, const int iDrivingStyle, const bool bSetCruiseSpeed)
{
    if (pVehicle->AutoPilot.Mission == CAutoPilot::MISSION_GOTOCOORDINATES_RACING || pVehicle->AutoPilot.Mission == CAutoPilot::MISSION_GOTOCOORDINATES_STRAIGHTLINE)
    {
        if (ABS(pTargetCoors->x - pVehicle->AutoPilot.TargetCoors.x) > CARAI_GOTO_STRAIGHTLINE_TARGET_MOVED_DIST ||
            ABS(pTargetCoors->y - pVehicle->AutoPilot.TargetCoors.y) > CARAI_GOTO_STRAIGHTLINE_TARGET_MOVED_DIST)
            pVehicle->AutoPilot.TargetCoors = *pTargetCoors;
    }
    else
    {
        pVehicle->AutoPilot.DrivingMode = iDrivingStyle;
        pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_NONE;
        if (bSetCruiseSpeed)
            pVehicle->AutoPilot.CruiseSpeed = CARAI_GOTO_CRUISE_SPEED;
        pVehicle->AutoPilot.LastTimeNotStuck = CTimer::GetTimeInMilliseconds();
        if (pVehicle->GetStatus() != STATUS_GHOST)
            pVehicle->SetStatus(STATUS_PHYSICS);
        pVehicle->AutoPilot.TargetCoors = *pTargetCoors;
        pVehicle->AutoPilot.Mission = CAutoPilot::MISSION_GOTOCOORDINATES_RACING;
        CCarCtrl::JoinCarWithRoadSystemGotoCoors(pVehicle, *pTargetCoors, false, false);
    }
    return CMaths::Sqrt((pVehicle->GetPosition().x - pTargetCoors->x) * (pVehicle->GetPosition().x - pTargetCoors->x) +
                        (pVehicle->GetPosition().y - pTargetCoors->y) * (pVehicle->GetPosition().y - pTargetCoors->y));
}

float CCarAI::GetCarToParkAtCoors(CVehicle* pVehicle, CVector* pTargetCoors)
{
    GetCarToGoToCoors(pVehicle, pTargetCoors, CAutoPilot::DRIVINGMODE_STOPFORCARS, true);
    pVehicle->m_nVehicleFlags.bParking = true;
    pVehicle->AutoPilot.CruiseSpeed = CARAI_PARK_CRUISE_SPEED;
    return CMaths::Sqrt((pVehicle->GetPosition().x - pTargetCoors->x) * (pVehicle->GetPosition().x - pTargetCoors->x) +
                        (pVehicle->GetPosition().y - pTargetCoors->y) * (pVehicle->GetPosition().y - pTargetCoors->y));
}

void CCarAI::MellowOutChaseSpeed(CVehicle* pVehicle)
{
    if (!FindPlayerVehicle() && FindPlayerPed()->m_vecMoveSpeed.Magnitude() < CARAI_CHASE_PLAYER_STILL_SPEED)
    {
        if ((FindPlayerCoors() - pVehicle->GetPosition()).Magnitude() < CARAI_CHASE_PLAYER_STILL_DIST)
            pVehicle->AutoPilot.CruiseSpeed = MIN(pVehicle->AutoPilot.CruiseSpeed, CARAI_CHASE_PLAYER_STILL_CRUISE_SPEED);
    }
}

int32 CCarAI::FindPoliceCarSpeedForWantedLevel(CVehicle* pVehicle)
{
    return CGeneral::GetRandomNumberInRange(CARAI_POLICE_SPEED_CLEAN_MIN, CARAI_POLICE_SPEED_CLEAN_MAX);
}

void CCarAI::MellowOutChaseSpeedBoat(CVehicle* pVehicle)
{
    pVehicle->AutoPilot.CruiseSpeed = CARAI_POLICE_BOAT_SPEED_CLEAN;
}

void CCarAI::MakeWayForCarWithSiren(CVehicle* pVehicleWithSiren)
{
    CVehiclePool& VehiclePool = CPools::GetVehiclePool();
    CVehicle* pVehicle;
    int32 i = VehiclePool.GetSize();
    float Distance, SirenCarSpeed, DotProd, DotProd2;
    float SirenCarForwardX, SirenCarForwardY;
    float DeltaX, DeltaY, CarSpeedX, CarSpeedY, CarSpeed;

    SirenCarSpeed =
        CMaths::Sqrt(pVehicleWithSiren->m_vecMoveSpeed.x * pVehicleWithSiren->m_vecMoveSpeed.x + pVehicleWithSiren->m_vecMoveSpeed.y * pVehicleWithSiren->m_vecMoveSpeed.y);

    if (SirenCarSpeed < CARAI_SIREN_MIN_SPEED)
        return;

    SirenCarForwardX = pVehicleWithSiren->m_vecMoveSpeed.x / SirenCarSpeed;
    SirenCarForwardY = pVehicleWithSiren->m_vecMoveSpeed.y / SirenCarSpeed;

    while (i--)
    {
        pVehicle = VehiclePool.GetSlot(i);
        if (pVehicle && (pVehicle->GetBaseVehicleType() == VEHICLE_TYPE_CAR || pVehicle->GetBaseVehicleType() == VEHICLE_TYPE_BIKE) &&
            (pVehicle->GetStatus() == STATUS_SIMPLE || pVehicle->GetStatus() == STATUS_PHYSICS) && pVehicle->GetVehicleCreatedBy() == RANDOM_VEHICLE &&
            !pVehicle->GetIsLawEnforcer() && (!pVehicle->pDriver || pVehicle->pDriver->GetCharCreatedBy() == RANDOM_CHAR) && pVehicle != pVehicleWithSiren &&
            !pVehicle->m_nVehicleFlags.bIsAmbulanceOnDuty && !pVehicle->m_nVehicleFlags.bIsFireTruckOnDuty && !pVehicle->m_nVehicleFlags.bMadDriver &&
            ((CVehicleModelInfo*)CModelInfo::GetModelInfo(pVehicle->GetModelIndex()))->GetVehicleList() != CARRATING_BIG)
        {
            if (ABS(pVehicleWithSiren->GetPosition().z - pVehicle->GetPosition().z) < CARAI_SIREN_MAX_HEIGHT_DIFF)
            {
                DeltaX = pVehicle->GetPosition().x - pVehicleWithSiren->GetPosition().x;
                DeltaY = pVehicle->GetPosition().y - pVehicleWithSiren->GetPosition().y;

                Distance = CMaths::Sqrt(DeltaX * DeltaX + DeltaY * DeltaY);

                if (Distance < SirenCarSpeed * CARAI_SIREN_REACH_PER_SPEED + CARAI_SIREN_REACH)
                {
                    CarSpeedX = pVehicle->m_vecMoveSpeed.x;
                    CarSpeedY = pVehicle->m_vecMoveSpeed.y;
                    CarSpeed = CMaths::Sqrt(CarSpeedX * CarSpeedX + CarSpeedY * CarSpeedY);

                    if (CarSpeed > CARAI_SIREN_CAR_MIN_SPEED)
                    {
                        DotProd = (SirenCarForwardX * DeltaX + SirenCarForwardY * DeltaY) / Distance;
                        if (DotProd > CARAI_SIREN_AHEAD_DOT)
                        {
                            DotProd2 = SirenCarForwardX * pVehicle->m_pMat->GetForward().x + SirenCarForwardY * pVehicle->m_pMat->GetForward().y;
                            if (DotProd2 > CARAI_SIREN_SAME_DIR_DOT || DotProd2 < -CARAI_SIREN_OPPOSITE_DIR_DOT)
                            {
                                if (pVehicle->AutoPilot.TempAction != CAutoPilot::TEMPACT_SWIRVELEFT_STOP && pVehicle->AutoPilot.TempAction != CAutoPilot::TEMPACT_SWIRVERIGHT_STOP)
                                {
                                    if (SirenCarForwardY * DeltaX - SirenCarForwardX * DeltaY > 0.0f)
                                        pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_SWIRVELEFT_STOP;
                                    else
                                        pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_SWIRVERIGHT_STOP;

                                    if (DotProd2 < 0.0f)
                                    {
                                        if (pVehicle->AutoPilot.TempAction == CAutoPilot::TEMPACT_SWIRVELEFT_STOP)
                                            pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_SWIRVERIGHT_STOP;
                                        else
                                            pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_SWIRVELEFT_STOP;
                                    }

                                    if (pVehicle->AutoPilot.TempAction == CAutoPilot::TEMPACT_SWIRVERIGHT_STOP)
                                        pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_WAIT;

                                    pVehicle->AutoPilot.TempActionFinish = CTimer::GetTimeInMilliseconds() + CARAI_SIREN_SWERVE_TIME;
                                }
                                if (pVehicle->GetStatus() != STATUS_GHOST)
                                    pVehicle->SetStatus(STATUS_PHYSICS);
                            }
                            else if (DeltaX * pVehicle->m_vecMoveSpeed.x + DeltaY * pVehicle->m_vecMoveSpeed.y < 0.0f)
                            {
                                if (pVehicle->AutoPilot.TempAction != CAutoPilot::TEMPACT_WAIT && pVehicle->AutoPilot.TempAction != CAutoPilot::TEMPACT_BRAKE)
                                {
                                    pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_WAIT;
                                    pVehicle->AutoPilot.TempActionFinish = CTimer::GetTimeInMilliseconds() + CARAI_SIREN_WAIT_TIME_AHEAD;
                                }
                            }
                        }
                        else if (DeltaX * pVehicle->m_vecMoveSpeed.x + DeltaY * pVehicle->m_vecMoveSpeed.y < 0.0f)
                        {
                            if (pVehicle->AutoPilot.TempAction != CAutoPilot::TEMPACT_WAIT && pVehicle->AutoPilot.TempAction != CAutoPilot::TEMPACT_BRAKE)
                            {
                                pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_WAIT;
                                pVehicle->AutoPilot.TempActionFinish = CTimer::GetTimeInMilliseconds() + CARAI_SIREN_WAIT_TIME_ASIDE;
                            }
                        }
                    }
                }
            }
        }
    }
}

// Android's text, with no probes (carai, 2026-11-20, #2674). Its Sqrt distances pair their GetPosition() copies by
// commute ranks whose low 16 bits add FindPlayerCoors's symbol number, so in the FindPlayerCoors cases (41ebc3,
// 41f137, 41f788) the order depends on how many symbols the unit has ahead of player.h's declaration: this text keeps
// its bytes with 967 to 3862 more than the empty precompiled header gave, except 1594 to 1660. Under the empty header
// it took #2674's five KeepIt probes; under the real one it has 2254 more with player.h right after carai.h, and none
// of them (docs/symptoms/2026-11-20-0833-*). Earlier notes, from the empty header:
// (top9, 2026-11-14) The x term's two `(sub ...)` trees are ranked by their GetPosition() return temporaries' C2
// numbers mod 4 (the top two bits of the commute rank), so the higher rank goes first unless the pair wraps.
// (ddiff, 2026-11-13) Android declares the same locals (it only leaves StuckDur and DesiredMultiplier uninitialised,
// the same code for scalars). `CVector TargetCoors; TargetCoors = ...;` gives 42 but more stack offsets (95 -> 182).
// A draft, compiled outside NONMATCHING as it is what emits this file's copies at 41bd20-41bf50 and 41cc30.
// (clangcol, 2026-11-14) The original's columns show the Sqrt distances written out as here, one column per operator,
// in our operand order: line 167 has FindPlayerCoors() at :32, its .x at :50, the `-` at :52, GetPosition().x at :78
// and the `*` at :81 (the y terms on 168).
// (steamw, 2026-11-14) Steam's VC10 build (41ea40, certain): fStaticTimeToGetOut is set to 2500 and then to 20000 in
// an `if` (both exes store the default first; VC10 if-converts a ternary either way round, cl 13 doesn't care).
// (dead, 2026-11-18) Android's `?:` for fStaticTimeToGetOut (libGTASA's columns at 786 are its text's, not this if)
// moves another site, so it isn't kept. Android's MAX(Sqrt(...), 0.001f) in BLOCKPLAYER_FORWARDANDBACK changes the
// code (4483 bytes under the real header, carai).

void CCarAI::UpdateCarAI(CVehicle* pVehicle)
{
    float Distance, Vel;
    float dX1, dY1, dX2, dY2, Length1, Length2;
    float DeltaX, DeltaY, Length;

    if (pVehicle->GetVehicleType() == VEHICLE_TYPE_HELI)
        return;

    // sa-mp: no driving missions, they only came from ai drivers
    if (pVehicle->GetStatus() == STATUS_ABANDONED || pVehicle->GetStatus() == STATUS_WRECKED)
    {
        pVehicle->AutoPilot.Mission = CAutoPilot::MISSION_NONE;
        pVehicle->AutoPilot.CruiseSpeed = 0;
    }

    Vel = pVehicle->GetMoveSpeed().x * pVehicle->GetMoveSpeed().x + pVehicle->GetMoveSpeed().y * pVehicle->GetMoveSpeed().y;

    if (Vel > CARAI_MOVING_SPEED * CARAI_MOVING_SPEED)
    {
        pVehicle->AutoPilot.LastTimeMoving = CTimer::GetTimeInMilliseconds();
        pVehicle->AutoPilot.LastTimeNotStuck = CTimer::GetTimeInMilliseconds();
    }

    if (pVehicle->AutoPilot.TempAction == CAutoPilot::TEMPACT_NONE && pVehicle->AutoPilot.Mission != CAutoPilot::MISSION_NONE &&
        pVehicle->AutoPilot.Mission != CAutoPilot::MISSION_STOP_FOREVER && pVehicle->AutoPilot.Mission != CAutoPilot::MISSION_BLOCKPLAYER_HANDBRAKESTOP &&
        pVehicle->AutoPilot.CruiseSpeed != 0 && pVehicle->AutoPilot.Mission != CAutoPilot::MISSION_PROTECTION_REAR &&
        pVehicle->AutoPilot.Mission != CAutoPilot::MISSION_PROTECTION_FRONT && pVehicle->AutoPilot.Mission != CAutoPilot::MISSION_ESCORT_LEFT &&
        pVehicle->AutoPilot.Mission != CAutoPilot::MISSION_ESCORT_RIGHT && pVehicle->AutoPilot.Mission != CAutoPilot::MISSION_ESCORT_REAR &&
        pVehicle->AutoPilot.Mission != CAutoPilot::MISSION_ESCORT_FRONT && pVehicle->AutoPilot.Mission != CAutoPilot::MISSION_FOLLOWCAR_CLOSE)
    {
        if (CTimer::GetTimeInMilliseconds() - pVehicle->m_LastCollisionTime > CARAI_RECENT_COLLISION_TIME)
            pVehicle->AutoPilot.LastTimeNotStuck = CTimer::GetTimeInMilliseconds();

        if (Vel < CARAI_STUCK_SPEED * CARAI_STUCK_SPEED)
        {
            int32 StuckDur = CARAI_STUCK_TIME;
            if (pVehicle->AutoPilot.DrivingMode == CAutoPilot::DRIVINGMODE_STOPFORCARS || pVehicle->AutoPilot.DrivingMode == CAutoPilot::DRIVINGMODE_STOPFORCARS_IGNORELIGHTS)
                StuckDur = (pVehicle->RandomSeed & CARAI_STUCK_TIME_SEED_MASK) * CARAI_STUCK_TIME_SEED_STEP + CARAI_STUCK_TIME_STOPFORCARS;

            if ((int32)(CTimer::GetTimeInMilliseconds() - pVehicle->AutoPilot.LastTimeNotStuck) > StuckDur)
            {
                if (CTimer::GetTimeInMilliseconds() < pVehicle->AutoPilot.LastTimeWeStartedTempActReverse + CARAI_REVERSE_RETRY_TIME)
                    pVehicle->AutoPilot.WhatToTryForReverse = (pVehicle->AutoPilot.WhatToTryForReverse + 1) % CARAI_NUM_REVERSE_TRIES;
                else
                    pVehicle->AutoPilot.WhatToTryForReverse = 0;

                pVehicle->AutoPilot.LastTimeWeStartedTempActReverse = CTimer::GetTimeInMilliseconds();

                if ((pVehicle->AutoPilot.Mission == CAutoPilot::MISSION_NONE || pVehicle->AutoPilot.Mission == CAutoPilot::MISSION_CRUISE) &&
                    pVehicle->GetVehicleCreatedBy() != MISSION_VEHICLE && !pVehicle->m_nVehicleFlags.bMadDriver)
                {
                    pVehicle->AutoPilot.TempActionFinish = CTimer::GetTimeInMilliseconds() + CARAI_STUCK_REVERSE_TIME_RANDOM_CAR;
                    pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_REVERSE;
                }
                else
                {
                    switch (pVehicle->AutoPilot.WhatToTryForReverse)
                    {
                        case 0:
                            pVehicle->AutoPilot.TempActionFinish = CTimer::GetTimeInMilliseconds() + CARAI_STUCK_REVERSE_TIME_SHORT;
                            pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_REVERSE;
                            break;
                        case 1:
                            pVehicle->AutoPilot.TempActionFinish = CTimer::GetTimeInMilliseconds() + CARAI_STUCK_REVERSE_TIME_LONG;
                            pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_REVERSE;
                            break;
                        case 2:
                            pVehicle->AutoPilot.TempActionFinish = CTimer::GetTimeInMilliseconds() + CARAI_STUCK_REVERSE_TIME_TURN;
                            pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_REVERSE_LEFT;
                            break;
                        case 3:
                            pVehicle->AutoPilot.TempActionFinish = CTimer::GetTimeInMilliseconds() + CARAI_STUCK_REVERSE_TIME_TURN;
                            pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_REVERSE_RIGHT;
                            break;
                    }
                }
                pVehicle->AutoPilot.LastTimeNotStuck = CTimer::GetTimeInMilliseconds();

                if (pVehicle->GetVehicleCreatedBy() == RANDOM_VEHICLE)
                {
                    switch (pVehicle->AutoPilot.DrivingMode)
                    {
                        case CAutoPilot::DRIVINGMODE_STOPFORCARS:
                        case CAutoPilot::DRIVINGMODE_SLOWDOWNFORCARS:
                        case CAutoPilot::DRIVINGMODE_STOPFORCARS_IGNORELIGHTS:
                        case CAutoPilot::DRIVINGMODE_AVOIDCARS_STOPFORPEDS_OBEYLIGHTS:
                            pVehicle->AutoPilot.DrivingMode = CAutoPilot::DRIVINGMODE_AVOIDCARS;
                            break;
                    }
                }

                if (pVehicle->GetStatus() == STATUS_SIMPLE)
                    pVehicle->SetStatus(STATUS_PHYSICS);

                pVehicle->PlayCarHorn();
            }
        }
    }

    if (!(pVehicle->RandomSeed & CARAI_NOT_MOVING_SEED_MASK) && CTimer::GetTimeInMilliseconds() - pVehicle->AutoPilot.LastTimeMoving > CARAI_NOT_MOVING_TIME &&
        CTimer::GetPreviousTimeInMilliseconds() - pVehicle->AutoPilot.LastTimeMoving <= CARAI_NOT_MOVING_TIME)
    {
        if (pVehicle->AutoPilot.Mission == CAutoPilot::MISSION_CRUISE)
        {
            if (!CTrafficLights::ShouldCarStopForBridge(pVehicle))
            {
                CCarCtrl::SwitchVehicleToRealPhysics(pVehicle);
                pVehicle->AutoPilot.DrivingMode = CAutoPilot::DRIVINGMODE_AVOIDCARS;
                pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_REVERSE;
                pVehicle->AutoPilot.TempActionFinish = CTimer::GetTimeInMilliseconds() + CARAI_NOT_MOVING_REVERSE_TIME;
            }
        }
    }

    // the up vector's z read in place, where Android has GetUp().z: carai.cpp's run of copies has no
    // CMatrix::GetUp (the original's first is carctrl.cpp's, 420880), so the original's didn't call it (#3751)
    if (pVehicle->GetMatrix().zz < -CARAI_UPSIDE_DOWN_UP_Z)
    {
        pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_WAIT;
        pVehicle->AutoPilot.TempActionFinish = CTimer::GetTimeInMilliseconds() + CARAI_UPSIDE_DOWN_WAIT_TIME;
    }
    if (pVehicle->AutoPilot.TempAction == CAutoPilot::TEMPACT_NONE || pVehicle->AutoPilot.TempAction == CAutoPilot::TEMPACT_BOOST_USE_STEERING_ANGLE)
    {
        switch (pVehicle->AutoPilot.Mission)
        {
            case CAutoPilot::MISSION_RAMPLAYER_FARAWAY:
            case CAutoPilot::MISSION_RAMPLAYER_CLOSE:
            case CAutoPilot::MISSION_BLOCKPLAYER_FARAWAY:
            case CAutoPilot::MISSION_BLOCKPLAYER_CLOSE:
            case CAutoPilot::MISSION_APPROACHPLAYER_FARAWAY:
            case CAutoPilot::MISSION_APPROACHPLAYER_CLOSE:
                if (FindPlayerVehicle())
                {
                    CVector FrontPlayer = FindPlayerVehicle()->GetMatrix().GetForward();
                    FrontPlayer.z = 0.0f;
                    FrontPlayer.Normalise();
                    CVector FrontCar = pVehicle->GetForward();
                    FrontCar.z = 0.0f;
                    FrontCar.Normalise();

                    if (FindPlayerSpeed().Magnitude() > pVehicle->GetMoveSpeed().Magnitude() && FindPlayerSpeed().Magnitude() > CARAI_OVERTAKE_PLAYER_MIN_SPEED &&
                        FindPlayerVehicle()->GetMatrix().GetForward().x * pVehicle->GetMatrix().GetForward().x +
                                FindPlayerVehicle()->GetMatrix().GetForward().y * pVehicle->GetMatrix().GetForward().y >
                            0.0f)
                    {
                        dX1 = pVehicle->GetPosition().x - FindPlayerCoors().x;
                        dY1 = pVehicle->GetPosition().y - FindPlayerCoors().y;
                        Length1 = CMaths::Sqrt(dX1 * dX1 + dY1 * dY1);
                        dX2 = FindPlayerSpeed().x;
                        dY2 = FindPlayerSpeed().y;
                        Length2 = CMaths::Sqrt(dX2 * dX2 + dY2 * dY2);

                        if (dX1 * dX2 + dY1 * dY2 > Length1 * CARAI_OVERTAKE_BEHIND_COS * Length2)
                        {
                            if ((FindPlayerCoors() - pVehicle->GetPosition()).Magnitude() > CARAI_OVERTAKE_WAIT_DIST)
                            {
                                pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_WAIT;
                                pVehicle->AutoPilot.TempActionFinish = CTimer::GetTimeInMilliseconds() + CARAI_OVERTAKE_TIME;
                            }

                            if ((FindPlayerCoors() - pVehicle->GetPosition()).Magnitude() < CARAI_OVERTAKE_BOOST_DIST &&
                                DotProduct(FrontPlayer, FrontCar) > CARAI_OVERTAKE_BOOST_DOT && FindPlayerSpeed().Magnitude() > CARAI_OVERTAKE_BOOST_PLAYER_SPEED &&
                                pVehicle->GetMoveSpeed().Magnitude() < FindPlayerSpeed().Magnitude() - CARAI_OVERTAKE_BOOST_SPEED_MARGIN)
                            {
                                pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_BOOST_USE_STEERING_ANGLE;
                                pVehicle->AutoPilot.TempActionFinish = CTimer::GetTimeInMilliseconds() + CARAI_OVERTAKE_TIME;

                                CVector TargetCoors = FindPlayerCoors() + FindPlayerSpeed() * CARAI_OVERTAKE_AIM_AHEAD;
                                float TargetOrientation = CGeneral::GetATanOfXY(TargetCoors.x - pVehicle->GetPosition().x, TargetCoors.y - pVehicle->GetPosition().y);
                                float CarOrientation = CGeneral::GetATanOfXY(pVehicle->GetMatrix().GetForward().x, pVehicle->GetMatrix().GetForward().y);
                                float AngleDiff = TargetOrientation - CarOrientation;

                                while (AngleDiff < -PI)
                                    AngleDiff += TWOPI;
                                while (AngleDiff > PI)
                                    AngleDiff -= TWOPI;

                                float MaxSteerAngle = CCarCtrl::FindMaxSteerAngle(pVehicle);
                                if (AngleDiff < -MaxSteerAngle)
                                    AngleDiff = -MaxSteerAngle;
                                if (AngleDiff > MaxSteerAngle)
                                    AngleDiff = MaxSteerAngle;
                                pVehicle->SetSteerAngle(AngleDiff);
                            }
                        }
                    }

                    if (DotProduct(FrontPlayer, FrontCar) < -CARAI_HEADON_TURN_DOT && FindPlayerSpeed().Magnitude() > CARAI_HEADON_TURN_PLAYER_SPEED &&
                        (FindPlayerCoors() - pVehicle->GetPosition()).Magnitude() < CARAI_HEADON_TURN_DIST)
                    {
                        float Side = DotProduct(FindPlayerCoors() - pVehicle->GetPosition(), pVehicle->GetRight());

                        if (pVehicle->GetMoveSpeed().Magnitude() > CARAI_HEADON_TURN_MIN_SPEED)
                        {
                            if (CMaths::Abs(Side) < CARAI_HEADON_TURN_MAX_SIDE)
                            {
                                if (Side < 0.0f)
                                    pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_HANDBRAKETURNLEFT;
                                else
                                    pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_HANDBRAKETURNRIGHT;
                            }
                            pVehicle->AutoPilot.TempActionFinish = CTimer::GetTimeInMilliseconds() + CARAI_HEADON_TURN_TIME;
                        }
                    }
                }
                break;
        }
    }

    if (pVehicle->m_nVehicleFlags.bSirenOrAlarm)
    {
        if (((CGeneral::GetRandomNumber() ^ pVehicle->RandomSeed) & CARAI_SIREN_HORN_MASK) == CARAI_SIREN_HORN_VALUE)
            pVehicle->m_cHorn = CARAI_SIREN_HORN_TIME;
    }

    float DesiredMultiplier = 1.0f, MaxChange;
    if (pVehicle->AutoPilot.Mission == CAutoPilot::MISSION_CRUISE)
        DesiredMultiplier = CCarCtrl::FindSpeedMultiplierWithSpeedFromNodes(pVehicle->AutoPilot.SpeedFromNodes);

    MaxChange = CTimer::GetTimeStep() * CARAI_SPEED_MULT_CHANGE_RATE;
    if (ABS(pVehicle->AutoPilot.SpeedMultiplier - DesiredMultiplier) < MaxChange)
        pVehicle->AutoPilot.SpeedMultiplier = DesiredMultiplier;
    else if (pVehicle->AutoPilot.SpeedMultiplier > DesiredMultiplier)
        pVehicle->AutoPilot.SpeedMultiplier -= MaxChange;
    else
        pVehicle->AutoPilot.SpeedMultiplier += MaxChange;
}
