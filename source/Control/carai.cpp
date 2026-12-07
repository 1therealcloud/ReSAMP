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

    if (pVehicle->AutoPilot.TempAction == CAutoPilot::TEMPACT_NONE && pVehicle->AutoPilot.Mission != CAutoPilot::MISSION_NONE && pVehicle->AutoPilot.CruiseSpeed != 0)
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

                pVehicle->PlayCarHorn();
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
    if (pVehicle->m_nVehicleFlags.bSirenOrAlarm)
    {
        if (((CGeneral::GetRandomNumber() ^ pVehicle->RandomSeed) & CARAI_SIREN_HORN_MASK) == CARAI_SIREN_HORN_VALUE)
            pVehicle->m_cHorn = CARAI_SIREN_HORN_TIME;
    }

    // sa-mp: nothing cruises, so no node speed multiplier
    float DesiredMultiplier = 1.0f, MaxChange;

    MaxChange = CTimer::GetTimeStep() * CARAI_SPEED_MULT_CHANGE_RATE;
    if (ABS(pVehicle->AutoPilot.SpeedMultiplier - DesiredMultiplier) < MaxChange)
        pVehicle->AutoPilot.SpeedMultiplier = DesiredMultiplier;
    else if (pVehicle->AutoPilot.SpeedMultiplier > DesiredMultiplier)
        pVehicle->AutoPilot.SpeedMultiplier -= MaxChange;
    else
        pVehicle->AutoPilot.SpeedMultiplier += MaxChange;
}
