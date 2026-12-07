// The original's layout places these first: its carctrl.obj opens with math.h's asinf, atanf and atan2f copies
// (4207a0-4207c0), then Debug.h's CDebug::DebugLog (4207d0), then Maths.h's, Vector.h's and Vector2D.h's (4207e0-420860),
// matrix.h's CMatrix::GetUp (420880), ColModel.h's CBoundingBox::GetBoundBoxMin and GetBoundBoxMax (420890, 4208a0) and
// player.h's CPlayerInfo::GetLastTargetVehicle (4208b0), ahead of pathfind.h's run (4208c0-420ac0). Each header has to
// come in ahead of the next: Debug.h alone first puts DebugLog ahead of math.h's copies, and matrix.h brings Vector.h but
// not Vector2D.h, whose copies would then come after GetUp. player.h was first for FindPlayerCoors's symbol number
// (#1328); with these ahead of it GetAIHeliToAttackPlayer keeps its bytes. Android's include list is sorted by path, so
// its order isn't evidence
#include "carctrl.h"

#include "../Animation/AnimManager.h"
#include "../Audio/PC/GlobalSpeechContexts.h"
#include "../Collision/ColModel.h"
#include "../Collision/ColPoint.h"
#include "../Collision/ColStore.h"
#include "../Collision/Collision.h"
#include "../Core/Debug.h"
#include "../Core/Pools.h"
#include "../Core/player.h"
#include "../Maths/Vector2D.h"
#include "../Maths/matrix.h"
#include "carai.h"
#include "curves.h"
#include "gamelogic.h"
#include "garages.h"
#include "trafficlights.h"

#include <math.h>
// General.h ahead of Camera.h: the original's layout places it there, as its carctrl.obj has CGeneral's SetRandomSeed and
// GetRandomTrueFalse copies (420ae0, 420af0) after pathfind.h's run (4208c0-420ac0) and ahead of Placeable.h's, Draw.h's
// and Camera.h's (420b10-420d40)
#include "../Core/General.h"
// Timer.h right after it, for the same reason: CTimer::GetTimeStepInSeconds's copy (420b00) sits between CGeneral's and
// Placeable.h's
#include "../Core/Accident.h"
#include "../Core/Camera.h"
#include "../Core/Fire.h"
#include "../Core/Game.h"
#include "../Core/ModelIndices.h"
#include "../Core/Sector.h"
#include "../Core/Timer.h"
#include "../Core/Wanted.h"
#include "../Core/zones.h"
// Vehicle.h, then TaskTimer.h, ahead of Events.h: the original's layout places them there, as its carctrl.obj has
// CVehicle's SetIsHandbrakeOn to SetBrakePedal copies (420dc0-420e00), then CTaskTimer's Set and IsOutOfTime (420e10,
// 420e30), then Events.h's run (420e60-420fd0). Events.h brings Vehicle.h in, so TaskTimer.h alone lands ahead of
// CVehicle's copies
#include "../Core/World.h"
#include "../Event/Events.h"
#include "../Maths/Maths.h"
#include "../ModelInfo/ModelInfo.h"
#include "../Task/TaskTimer.h"
#include "../Vehicles/Vehicle.h"
// TaskGoTo.h after Events.h: the original's layout places it there, as its carctrl.obj has
// CTaskComplexWander::SetMoveState's copy (420fe0) after Events.h's run (420e60-420fd0) and ahead of PedIntelligence.h's
// (420ff0-4210c0). It stood first while carctrl.cpp compiled under the full precompiled header, before #4346
#include "../Task/TaskGoTo.h"
// PedIntelligence.h ahead of VehicleModelInfo.h, as the original has its copies (420ff0-4210c0) ahead of
// CVehicleModelInfo's (421110-421120); Events.h doesn't bring it in (Events.cpp)
#include "../ModelInfo/VehicleModelInfo.h"
#include "../Peds/Ped.h"
#include "../Peds/PedIntelligence.h"
#include "../Peds/PlayerPed.h"
#include "../Peds/PopCycle.h"
#include "../Peds/population.h"
#include "../Renderer/Streaming.h"
#include "../Renderer/weather.h"
#include "../Renderer/zonecull.h"
#include "../RwStuff/VisibilityPlugins.h"
#include "../Task/TaskCar.h"
// AtomicModelInfo.h after TaskCar.h: the original's copies of CAtomicModelInfo's tree tests (421280-4212c0) come after
// TaskCar.h's CTaskComplexLeaveAnyCar ones (421150-421270)
#include "../Core/ModelIds.h"
#include "../ModelInfo/AtomicModelInfo.h"
#include "../Vehicles/Automobile.h"
#include "../Vehicles/Bike.h"
#include "../Vehicles/Bmx.h"
#include "../Vehicles/Boat.h"
#include "../Vehicles/Heli.h"
#include "../Vehicles/MonsterTruck.h"
#include "../Vehicles/Planes.h"
#include "../Vehicles/QuadBike.h"
#include "../Vehicles/Trailer.h"
#include "../Vehicles/WaterLevel.h"
#include "../Vehicles/train.h"
#include "../Weapons/ProjectileInfo.h"

int32 CCarCtrl::NumRandomCars = 0;
int32 CCarCtrl::NumLawEnforcerCars = 0;
int32 CCarCtrl::NumMissionCars = 0;
int32 CCarCtrl::NumParkedCars = 0;
int32 CCarCtrl::NumPermanentVehicles = 0;
bool CCarCtrl::bCarIsBeingCreated = false;

CVehicle* apCarsToKeep[NUM_CARS_TO_KEEP];
uint32 aCarsToKeepTime[NUM_CARS_TO_KEEP];

int32 SequenceElements;
int32 SequenceRandomOffset;
bool bSequenceOtherWay;

// The vehicle pool's out-of-line GetIndex. The original reads the flags as [index + flags] (movzx eax, byte ptr
// [edx + ecx]), where cl puts the flags first; the protection rewrote this function (the cracked exe has jumps
// throughout it), so the swapped base and index may be its doing
template int32 CPool<CVehicle, CHeli>::GetIndex(CVehicle* pT);

void CCarCtrl::Init()
{
    int32 C;

    NumLawEnforcerCars = NumRandomCars = 0;
    NumMissionCars = 0;
    NumParkedCars = 0;
    NumPermanentVehicles = 0;

    for (C = 0; C < NUM_CARS_TO_KEEP; C++)
    {
        apCarsToKeep[C] = NULL;
    }

    CPopulation::m_AppropriateLoadedCars.Clear();
    CPopulation::m_InAppropriateLoadedCars.Clear();
    CPopulation::m_LoadedBoats.Clear();
}

void CCarCtrl::ReInit()
{
    int32 C;

    NumLawEnforcerCars = NumRandomCars = 0;
    NumMissionCars = 0;
    NumParkedCars = 0;
    NumPermanentVehicles = 0;

    for (C = 0; C < NUM_CARS_TO_KEEP; C++)
    {
        apCarsToKeep[C] = NULL;
    }

    CPopulation::m_AppropriateLoadedCars.Clear();
    CPopulation::m_InAppropriateLoadedCars.Clear();
    CPopulation::m_LoadedBoats.Clear();
}

CVehicle* CCarCtrl::GetNewVehicleDependingOnCarModel(int32 CarModel, uint8 CreatedBy)
{
    CVehicle* pNewVehicle;

    switch (((CVehicleModelInfo*)CModelInfo::GetModelInfo(CarModel))->GetVehicleClass())
    {
        case VEHICLE_TYPE_BOAT:
            pNewVehicle = new CBoat(CarModel, CreatedBy);
            break;
        case VEHICLE_TYPE_TRAIN:
            pNewVehicle = new CTrain(CarModel, CreatedBy);
            break;
        case VEHICLE_TYPE_BIKE:
            pNewVehicle = new CBike(CarModel, CreatedBy);
            ((CBike*)pNewVehicle)->m_nBikeFlags.bOnSideStand = true;
            break;
        case VEHICLE_TYPE_BMX:
            pNewVehicle = new CBmx(CarModel, CreatedBy);
            ((CBike*)pNewVehicle)->m_nBikeFlags.bOnSideStand = true;
            break;
        case VEHICLE_TYPE_MONSTERTRUCK:
            pNewVehicle = new CMonsterTruck(CarModel, CreatedBy);
            break;
        case VEHICLE_TYPE_QUADBIKE:
            pNewVehicle = new CQuadBike(CarModel, CreatedBy);
            break;
        case VEHICLE_TYPE_HELI:
            pNewVehicle = new CHeli(CarModel, CreatedBy);
            break;
        case VEHICLE_TYPE_PLANE:
            pNewVehicle = new CPlane(CarModel, CreatedBy);
            break;
        case VEHICLE_TYPE_TRAILER:
            pNewVehicle = new CTrailer(CarModel, CreatedBy);
            break;
        default:
            pNewVehicle = new CAutomobile(CarModel, CreatedBy, true);
            break;
    }
    return pNewVehicle;
}

// Written from the asm where it differs from Android: the inverted CarRating tests, `> 1` lanes, the MIN/MAX argument
// order and the float `CruiseSpeed += 10.0f` are what the original compiles from. As Steam's VC10 build (431fb0) has
// them: ClosestZ = 1.0e9f stored before `if (bIsBoat)`, the water test's delete-and-return arm first, the bound radius
// from GetBoundRadius(), the three bools in that order, `DirX = DirY = 0.707f;` as one chain and the
// FractionBetweenLinks clamp in each arm of the `Fraction < FractionOfLinkBetweenNodes` test (that gives the 0x12c
// frame). The ClosestZ lines read `TestColPoint.m_vecPosition.z` (Android's text). The Dist test is bracketed with
// the cast, the Density test is `MIN(From, To)` and SetCoors.z's last product `To.z * Fraction`, as libGTASA's
// columns show. The pull-back length is named (`DiffLength`): libGTASA has Magnitude() on a line of its own (1454),
// though its DWARF names no local there, and Android's `PullBackDistance / Diff.Magnitude()` compiles to an fdivr.
// (simsched, 2026-11-14) The last two differences, both found with libGTASA's columns:
// - Interp's numerator is `((float)(Now - TimeToLeaveLink))`: libGTASA's row 1440 has its conversion, `-` and `/` at
//   24/57/100, which only this text fits at one offset (Android's misses the `/` by one, `(float)(...)` alone too).
//   Its brackets are one more scheduler node (#615) in the block that starts at Interp's fdiv, so the block's first
//   81-instruction region ends one instruction earlier: SetCoors.z's `mov ecx, ebp` falls into the next region and
//   issues after the first product's `fmul; fstp`, as in the original (the #2528 simulator gives the whole region's
//   order with the cut one node earlier, no other change).
// - TotalCarsOnMap sums the counts in Android's order (Random + LawEnforcer + Mission + Ambulances + FireTrucks): cl
//   loads them in reverse, which the masked diff hid (try-func's `data at 10 of .bss is at both` line).
// - DirF is the 3D direction and Dir its 2D unit copy: libGTASA's DWARF gives DirF the vector's location (sp+0xd0)
//   and Dir none. This text with these names, spliced into Android's file, gives libGTASA's code under r15c and the
//   location lists of Dir, DirF, NewDirX and NewDirY (Android's NewDirX/NewDirY form doesn't).
// - pPlayer is the DWARF's unused local (749, no location, listed with FromNode/ToNode/Dir's no-location group, so a
//   plain local, not a static) and Android's. Its TempVec (753, the same group) isn't declared: as a CVector it changes
//   this function's code (1960 bytes from +68; rmt, 2026-11-21).

CVehicle* CCarCtrl::CreateCarForScript(int32 ModelIndex, CVector vecPosition, bool bAddToMissionCleanup)
{
    CBoat* pNewBoat;
    CVehicle* pNewVehicle;

    if (CModelInfo::IsBoatModel(ModelIndex))
    {
        pNewBoat = new CBoat(ModelIndex, MISSION_VEHICLE);

        if (vecPosition.z <= SCRIPT_FIND_GROUND_Z)
        {
            vecPosition.z = CWorld::FindGroundZForCoord(vecPosition.x, vecPosition.y);
        }

        vecPosition.z += pNewBoat->GetDistanceFromCentreOfMassToBaseOfModel();

        pNewBoat->SetPosition(vecPosition);

        CWorld::ClearSpaceForMissionEntity(vecPosition, pNewBoat);

        pNewBoat->SetStatus(STATUS_ABANDONED);
        pNewBoat->m_nVehicleFlags.bIsLocked = true;
        pNewBoat->m_nVehicleFlags.bEngineOn = false;
        JoinCarWithRoadSystem(pNewBoat);
        pNewBoat->AutoPilot.Mission = CAutoPilot::MISSION_NONE;
        pNewBoat->AutoPilot.TempAction = CAutoPilot::TEMPACT_NONE;
        pNewBoat->AutoPilot.CruiseSpeed = pNewBoat->AutoPilot.ActualSpeed = SCRIPT_BOAT_CRUISE_SPEED;

        if (bAddToMissionCleanup)
        {
            pNewBoat->m_nFlags.bIsStaticWaitingForCollision = true;
        }

        pNewBoat->AutoPilot.bWaitForValidNodes = true;

        CWorld::Add(pNewBoat);

        return pNewBoat;
    }
    else
    {
        pNewVehicle = GetNewVehicleDependingOnCarModel(ModelIndex, MISSION_VEHICLE);

        if (vecPosition.z <= SCRIPT_FIND_GROUND_Z)
        {
            vecPosition.z = CWorld::FindGroundZForCoord(vecPosition.x, vecPosition.y);
        }

        vecPosition.z += pNewVehicle->GetDistanceFromCentreOfMassToBaseOfModel();

        pNewVehicle->SetPosition(vecPosition);

        if (!bAddToMissionCleanup)
        {
            switch (pNewVehicle->GetBaseVehicleType())
            {
                case VEHICLE_TYPE_CAR:
                    ((CAutomobile*)pNewVehicle)->PlaceOnRoadProperly();
                    break;
                case VEHICLE_TYPE_BIKE:
                    ((CBike*)pNewVehicle)->PlaceOnRoadProperly();
                    break;
                default:
                    break;
            }
        }

        if (pNewVehicle->GetBaseVehicleType() == VEHICLE_TYPE_TRAIN)
        {
            ((CTrain*)pNewVehicle)->m_nTrainFlags.bDerailed = true;
        }

        CWorld::ClearSpaceForMissionEntity(vecPosition, pNewVehicle);

        pNewVehicle->SetStatus(STATUS_ABANDONED);
        pNewVehicle->m_nVehicleFlags.bIsLocked = true;
        JoinCarWithRoadSystem(pNewVehicle);

        pNewVehicle->AutoPilot.Mission = CAutoPilot::MISSION_NONE;
        pNewVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_NONE;
        pNewVehicle->AutoPilot.DrivingMode = CAutoPilot::DRIVINGMODE_STOPFORCARS;
        pNewVehicle->AutoPilot.CruiseSpeed = pNewVehicle->AutoPilot.ActualSpeed = SCRIPT_CAR_CRUISE_SPEED;
        pNewVehicle->AutoPilot.NewLane = pNewVehicle->AutoPilot.OldLane = 0;

        pNewVehicle->m_nVehicleFlags.bEngineOn = false;
        pNewVehicle->m_nVehicleFlags.bHasBeenOwnedByPlayer = true;

        if (bAddToMissionCleanup)
        {
            pNewVehicle->m_nFlags.bIsStaticWaitingForCollision = true;
        }

        CWorld::Add(pNewVehicle);

        if (pNewVehicle->GetVehicleType() != VEHICLE_TYPE_HELI && pNewVehicle->GetVehicleType() != VEHICLE_TYPE_PLANE && pNewVehicle->GetVehicleType() != VEHICLE_TYPE_TRAIN)
        {
            pNewVehicle->AutoPilot.bWaitForValidNodes = true;
        }

        return pNewVehicle;
    }
}

void CCarCtrl::SetCoordsOfScriptCar(CVehicle* pVehicle, float NewX, float NewY, float NewZ, bool bClearCarOrientation, bool bAddOffset)
{
    if (NewZ <= SCRIPT_FIND_GROUND_Z)
    {
        NewZ = CWorld::FindGroundZForCoord(NewX, NewY);
    }

    if (bAddOffset)
    {
        NewZ += pVehicle->GetDistanceFromCentreOfMassToBaseOfModel();
    }

    pVehicle->SetIsStatic(false);

    if (pVehicle->GetBaseVehicleType() == VEHICLE_TYPE_BOAT)
    {
        pVehicle->Teleport(CVector(NewX, NewY, NewZ), bClearCarOrientation);

        CWorld::ClearSpaceForMissionEntity(CVector(NewX, NewY, NewZ), pVehicle);
    }
    else
    {
        pVehicle->Teleport(CVector(NewX, NewY, NewZ), bClearCarOrientation);

        switch (pVehicle->GetBaseVehicleType())
        {
            case VEHICLE_TYPE_CAR:
                ((CAutomobile*)pVehicle)->PlaceOnRoadProperly();
                break;

            case VEHICLE_TYPE_BIKE:
                ((CBike*)pVehicle)->PlaceOnRoadProperly();
                break;

            case VEHICLE_TYPE_TRAILER:
                ((CAutomobile*)pVehicle)->PlaceOnRoadProperly();
                break;
        }

        CWorld::ClearSpaceForMissionEntity(CVector(NewX, NewY, NewZ), pVehicle);

        JoinCarWithRoadAccordingToMission(pVehicle);
    }
    pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_NONE;
}

void CCarCtrl::RemoveDistantCars()
{
    CVehiclePool& pool = CPools::GetVehiclePool();
    CVehicle* pVehicle;
    int32 i = pool.GetSize();

    while (i--)
    {
        pVehicle = pool.GetSlot(i);
        if (pVehicle)
        {
            PossiblyRemoveVehicle(pVehicle);
        }
    }
}

void CCarCtrl::RemoveCarsIfThePoolGetsFull()
{
    if ((CTimer::m_FrameCounter & 7) == 3)
    {
        CVehiclePool& pool = CPools::GetVehiclePool();

        if (pool.GetNoOfFreeSpaces() < CAR_POOL_MIN_FREE_SLOTS)
        {
            int32 i;
            CVehicle* pVehicle;
            float NearestDist = 10000000.0f, Dist;
            CVehicle* pNearestVehicle = NULL;

            for (i = pool.GetSize(); i--;)
            {
                pVehicle = pool.GetSlot(i);
                if (pVehicle)
                {
                    if (!IsThisVehicleInteresting(pVehicle) && !pVehicle->m_nVehicleFlags.bIsLocked && pVehicle->CanBeDeleted())
                    {
                        Dist = (TheCamera.GetPosition() - pVehicle->GetPosition()).Magnitude();
                        if (Dist < NearestDist)
                        {
                            NearestDist = Dist;
                            pNearestVehicle = pVehicle;
                        }
                    }
                }
            }

            if (pNearestVehicle)
            {
                CWorld::Remove(pNearestVehicle);
                delete pNearestVehicle;
            }
        }
    }
}

// The last removal has its own `return`, as the five before it do (Android's has none): with it cl keeps the later copy
// of each pair of identical removals (the upside-down test's for the fade-out's, the stuck aircraft's for the
// off-screen one's) and the earlier one jumps forward, as in the original; without it both pairs keep the earlier copy
// (docs/symptoms/2026-11-13-0452-a-return-at-the-functions-end-turns-round-which-copies-the-tail-merges-keep.md)
void CCarCtrl::PossiblyRemoveVehicle(CVehicle* pVehicle)
{
    CVector Player;
    float VehicleBoxDeleteSize;
    float DiffX, DiffY, Dist;

    if (pVehicle->m_nNumGettingIn > 0)
    {
        return;
    }

    if (pVehicle->m_nVehicleFlags.bPartOfConvoy && pVehicle->AutoPilot.pTargetEntity)
    {
        return;
    }

    if (!pVehicle->m_nVehicleFlags.bIsLocked && pVehicle->CanBeDeleted())
    {
        if (pVehicle->m_nVehicleFlags.bFadeOut && CVisibilityPlugins::GetClumpAlpha((rw::Clump*)pVehicle->GetRwObject()) == 0)
        {
            CWorld::Remove(pVehicle);
            delete pVehicle;
            return;
        }

        Player = FindPlayerCentreOfWorld(CWorld::PlayerInFocus);

        DiffX = pVehicle->GetPosition().x - Player.x;
        DiffY = pVehicle->GetPosition().y - Player.y;
        Dist = CMaths::Sqrt(DiffX * DiffX + DiffY * DiffY);
        if (pVehicle->GetIsOnScreen() || TheCamera.Cams[TheCamera.ActiveCam].LookingLeft || TheCamera.Cams[TheCamera.ActiveCam].LookingRight ||
            TheCamera.Cams[TheCamera.ActiveCam].LookingBehind || TheCamera.GetLookDirection() == LOOKING_BEHIND || pVehicle->GetVehicleCreatedBy() == PARKED_VEHICLE ||
            pVehicle->GetModelIndex() == MODEL_AMBULAN /* ambulance */ || pVehicle->GetModelIndex() == MODEL_FIRETRUK /* fire truck */ || pVehicle->GetIsLawEnforcer() ||
            pVehicle->m_nVehicleFlags.bIsCarParkVehicle || CTimer::GetTimeInMilliseconds() < pVehicle->DontUseSmallerRemovalRange ||
            pVehicle->m_nVehicleFlags.bNeverUseSmallerRemovalRange)
        {
            VehicleBoxDeleteSize = CAR_REMOVAL_DIST * TheCamera.GenerationDistMultiplier;
        }
        else
        {
            VehicleBoxDeleteSize = CAR_REMOVAL_DIST_SMALL;
        }

        if (TheCamera.GetMatrix().GetForward().z < -TOP_DOWN_CAM_FORWARD_Z)
        {
            VehicleBoxDeleteSize = CAR_REMOVAL_DIST_TOP_DOWN;
        }

        VehicleBoxDeleteSize = VehicleBoxDeleteSize * CMaths::Max(pVehicle->ExtendedRemovalRange, CAR_REMOVAL_DIST) / CAR_REMOVAL_DIST;

        if (Dist > VehicleBoxDeleteSize)
        {
            if (IsThisVehicleInteresting(pVehicle))
            {
                pVehicle->m_nNoOfStaticFrames = PHYSICAL_MAX_STATIC_FRAMES;
            }
            else if (pVehicle->GetIsOnScreen())
            {
                pVehicle->m_nVehicleFlags.bFadeOut = true;
            }
            else
            {
                CWorld::Remove(pVehicle);
                delete pVehicle;
            }
            return;
        }

        if (pVehicle->GetStatus() == STATUS_PHYSICS || pVehicle->GetStatus() == STATUS_WRECKED)
        {
            if (pVehicle->GetVehicleType() == VEHICLE_TYPE_PLANE || pVehicle->GetVehicleType() == VEHICLE_TYPE_HELI)
            {
                if (pVehicle->GetIsStuck())
                {
                    CWorld::Remove(pVehicle);
                    delete pVehicle;
                    return;
                }
            }
        }
    }

    if (pVehicle->GetVehicleType() != VEHICLE_TYPE_HELI && pVehicle->GetVehicleType() != VEHICLE_TYPE_PLANE)
    {
        if (pVehicle->AutoPilot.TempAction != CAutoPilot::TEMPACT_STUCKINTRAFFIC &&
            pVehicle->GetStatus() == STATUS_PHYSICS &&
            (pVehicle->AutoPilot.DrivingMode == CAutoPilot::DRIVINGMODE_STOPFORCARS || pVehicle->AutoPilot.DrivingMode == CAutoPilot::DRIVINGMODE_STOPFORCARS_IGNORELIGHTS) &&
            CTimer::GetTimeInMilliseconds() - pVehicle->AutoPilot.LastTimeMoving > CAR_REMOVAL_STUCK_TIME && !pVehicle->DontUseSmallerRemovalRange &&
            CTimer::GetTimeInMilliseconds() > pVehicle->DontUseSmallerRemovalRange && !pVehicle->GetIsOnScreen() &&
            (pVehicle->GetPosition() - Player).Magnitude2D() > CAR_REMOVAL_STUCK_MIN_DIST && !IsThisVehicleInteresting(pVehicle) && !pVehicle->m_nVehicleFlags.bIsLocked &&
            pVehicle->CanBeDeleted() && !CTrafficLights::ShouldCarStopForLight(pVehicle, true) && !CTrafficLights::ShouldCarStopForBridge(pVehicle))
        {
            CWorld::Remove(pVehicle);
            delete pVehicle;
            return;
        }
    }

    if (pVehicle->GetStatus() == STATUS_WRECKED && pVehicle->m_nTimeOfDeath && CTimer::GetTimeInMilliseconds() > pVehicle->m_nTimeOfDeath + WRECK_REMOVAL_TIME &&
        CTimer::GetTimeInMilliseconds() > pVehicle->DontUseSmallerRemovalRange && !pVehicle->GetIsOnScreen() &&
        (pVehicle->GetPosition() - Player).MagnitudeSqr() > WRECK_REMOVAL_MIN_DIST * WRECK_REMOVAL_MIN_DIST)
    {
        CWorld::Remove(pVehicle);
        delete pVehicle;
        return;
    }
}

void CCarCtrl::ScanForPedDanger(CVehicle* pVehicle)
{
    float MinX, MinY, MaxX, MaxY, MaxSpeed;
    int32 nLeft, nTop, nRight, nBottom;
    int32 LoopX, LoopY;

    float fAvoidBlockSize = (pVehicle == FindPlayerVehicle()) ? PED_DANGER_SCAN_RANGE_PLAYER : PED_DANGER_SCAN_RANGE;

    bool bSlowFlag = pVehicle->AutoPilot.SlowingDownForPed;

    MinX = pVehicle->GetPosition().x - fAvoidBlockSize;
    MaxX = pVehicle->GetPosition().x + fAvoidBlockSize;
    MinY = pVehicle->GetPosition().y - fAvoidBlockSize;
    MaxY = pVehicle->GetPosition().y + fAvoidBlockSize;

    nLeft = MAX((int32)SECTOR_FROM_COORD(MinX), 0);
    nBottom = MAX((int32)SECTOR_FROM_COORD(MinY), 0);
    nRight = MIN((int32)SECTOR_FROM_COORD(MaxX), NUM_SECTORS_X - 1);
    nTop = MIN((int32)SECTOR_FROM_COORD(MaxY), NUM_SECTORS_Y - 1);

    CWorld::AdvanceCurrentScanCode();

    MaxSpeed = pVehicle->AutoPilot.CruiseSpeed;
    for (LoopY = nBottom; LoopY <= nTop; LoopY++)
    {
        for (LoopX = nLeft; LoopX <= nRight; LoopX++)
        {
            CRepeatSector& rsector = CWorld::GetRepeatSector(LoopX, LoopY);

            SlowCarDownForPedsSectorList(rsector.GetOverlapPedPtrList(), pVehicle, MinX, MinY, MaxX, MaxY, &MaxSpeed, pVehicle->AutoPilot.CruiseSpeed);
        }
    }

    pVehicle->m_nVehicleFlags.bWarnedPeds = true;
    pVehicle->AutoPilot.SlowingDownForPed = bSlowFlag;
}

void CCarCtrl::SlowCarDownForPedsSectorList(CPtrList& list, CVehicle* pVehicle, float MinX, float MinY, float MaxX, float MaxY, float* pMaxSpeed, float OriginalMaxSpeed)
{
    float CarFrontSize, CarRightSize, DotFront, DotSide, VelFront;
    CVector Delta;

    CarRightSize = CModelInfo::GetColModel(pVehicle->GetModelIndex()).GetBoundBoxMax().x;
    VelFront = DotProduct(pVehicle->GetMatrix().GetForward(), pVehicle->m_vecMoveSpeed);

    float fBrakingMinDist = VelFront * 50.0f * 4.0f;

    CPtrNode* pNode = list.GetHeadPtr();

    CarFrontSize = CModelInfo::GetColModel(pVehicle->GetModelIndex()).GetBoundBoxMax().y;

    while (pNode)
    {
        CEntity* pEntity = (CEntity*)pNode->GetPtr();
        pNode = pNode->GetNextPtr();

        if (pEntity->GetScanCode() != CWorld::GetCurrentScanCode() && pEntity->GetUsesCollision())
        {
            pEntity->SetScanCode(CWorld::GetCurrentScanCode());

            CVector centre = pEntity->GetPosition();

            if (centre.x > MinX && centre.x < MaxX && centre.y > MinY && centre.y < MaxY && ABS(centre.z - pVehicle->GetPosition().z) < PED_SLOW_MAX_Z_DIFF)
            {
                float DistAhead = CCollision::DistAlongLine2D(pVehicle->GetPosition().x, pVehicle->GetPosition().y, pVehicle->m_pMat->GetForward().x,
                                                              pVehicle->m_pMat->GetForward().y, centre.x, centre.y);
                float OurHeight = pVehicle->GetPosition().z + DistAhead * pVehicle->GetForward().z;

                if (ABS(centre.z - OurHeight) < CARCTRL_SAME_LEVEL_HEIGHT)
                {
                    Delta = centre - pVehicle->GetPosition();
                    DotFront = DotProduct(Delta, pVehicle->GetMatrix().GetForward());

                    if (pVehicle->AutoPilot.DrivingMode == CAutoPilot::DRIVINGMODE_STOPFORCARS ||
                        pVehicle->AutoPilot.DrivingMode == CAutoPilot::DRIVINGMODE_STOPFORCARS_IGNORELIGHTS ||
                        pVehicle->AutoPilot.DrivingMode == CAutoPilot::DRIVINGMODE_SLOWDOWNFORCARS ||
                        pVehicle->AutoPilot.DrivingMode == CAutoPilot::DRIVINGMODE_AVOIDCARS_STOPFORPEDS_OBEYLIGHTS)
                    {
                        if (pEntity != FindPlayerPed() || CWorld::Players[CWorld::PlayerInFocus].GetLastTargetVehicle() != pVehicle)
                        {
                            if (DotFront > CarFrontSize && DotFront - CarFrontSize < fBrakingMinDist)
                            {
                                DotSide = CMaths::Abs(DotProduct(pVehicle->GetMatrix().GetRight(), Delta));
                                if (pVehicle->GetBaseVehicleType() == VEHICLE_TYPE_BIKE)
                                {
                                    CarRightSize *= BIKE_PED_AVOID_WIDTH_MULT;
                                }
                                if (DotSide <= CarRightSize + 0.5f && DotFront - CarFrontSize < PED_SLOW_DOWN_DIST)
                                {
                                    *pMaxSpeed = MIN(*pMaxSpeed, MAX(1.0f, (MAX(0.0f, DotFront - CarFrontSize - 1.0f) / PED_SLOW_DOWN_DIST) * OriginalMaxSpeed));
                                    pVehicle->AutoPilot.SlowingDownForPed = true;

                                    if (DotFront - CarFrontSize < PED_WAIT_DIST)
                                    {
                                        pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_WAIT;
                                        pVehicle->AutoPilot.TempActionFinish = CTimer::GetTimeInMilliseconds() + PED_STOP_TIME;
                                    }
                                    if (DotFront - CarFrontSize < PED_BRAKE_DIST)
                                    {
                                        pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_BRAKE;
                                        pVehicle->AutoPilot.TempActionFinish = CTimer::GetTimeInMilliseconds() + PED_STOP_TIME;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}

float CCarCtrl::FindAngleToWeaveThroughTraffic(CVehicle* pVehicle, CPhysical* pException, float Direction, float CarOrientation, float CheckDistMult)
{
    float MinX, MinY, MaxX, MaxY;
    int32 nLeft, nTop, nRight, nBottom;
    int32 LoopX, LoopY;
    float LeftAngle, RightAngle, OrientationDiff, Diff1, Diff2;
    float LeftAngleOld, RightAngleOld;
    float Speed, SpeedMult;

    Speed = CMaths::Sqrt(pVehicle->m_vecMoveSpeed.x * pVehicle->m_vecMoveSpeed.x + pVehicle->m_vecMoveSpeed.y * pVehicle->m_vecMoveSpeed.y);
    SpeedMult = 1.0f + Speed / 0.4f;
    SpeedMult = MIN(SpeedMult, 2.0f);

    MinX = pVehicle->GetPosition().x - SpeedMult * WEAVE_SCAN_RANGE * CheckDistMult;
    MaxX = pVehicle->GetPosition().x + SpeedMult * WEAVE_SCAN_RANGE * CheckDistMult;
    MinY = pVehicle->GetPosition().y - SpeedMult * WEAVE_SCAN_RANGE * CheckDistMult;
    MaxY = pVehicle->GetPosition().y + SpeedMult * WEAVE_SCAN_RANGE * CheckDistMult;

    nLeft = MAX((int32)SECTOR_FROM_COORD(MinX), 0);
    nBottom = MAX((int32)SECTOR_FROM_COORD(MinY), 0);
    nRight = MIN((int32)SECTOR_FROM_COORD(MaxX), NUM_SECTORS_X - 1);
    nTop = MIN((int32)SECTOR_FROM_COORD(MaxY), NUM_SECTORS_Y - 1);

    LeftAngle = RightAngle = Direction;

    CWorld::AdvanceCurrentScanCode();

    // Each obstacle in the way pushes the free angles to the left and right of the wanted direction outwards; repeat
    // until a whole pass moves neither
    LeftAngleOld = RightAngleOld = -9999.9f;
    while (LeftAngleOld != LeftAngle || RightAngleOld != RightAngle)
    {
        LeftAngleOld = LeftAngle;
        RightAngleOld = RightAngle;

        for (LoopY = nBottom; LoopY <= nTop; LoopY++)
        {
            for (LoopX = nLeft; LoopX <= nRight; LoopX++)
            {
                CRepeatSector& rsector = CWorld::GetRepeatSector(LoopX, LoopY);
                WeaveThroughCarsSectorList(rsector.GetOverlapVehiclePtrList(), pVehicle, pException, MinX, MinY, MaxX, MaxY, &LeftAngle, &RightAngle);
                if (pVehicle->AutoPilot.DrivingMode != CAutoPilot::DRIVINGMODE_AVOIDCARS_STOPFORPEDS_OBEYLIGHTS)
                {
                    WeaveThroughPedsSectorList(rsector.GetOverlapPedPtrList(), pVehicle, pException, MinX, MinY, MaxX, MaxY, &LeftAngle, &RightAngle);
                }
                WeaveThroughObjectsSectorList(rsector.GetOverlapObjectPtrList(), pVehicle, MinX, MinY, MaxX, MaxY, &LeftAngle, &RightAngle);
                WeaveThroughCarsSectorList(rsector.GetOverlapVehiclePtrList(), pVehicle, pException, MinX, MinY, MaxX, MaxY, &LeftAngle, &RightAngle);
            }
        }
    }

    // Take whichever free angle is nearer the car's heading halfway to the wanted direction (the right one when they're
    // about as near), or that heading if both are more than 90 degrees off
    OrientationDiff = CarOrientation - Direction;
    while (OrientationDiff < -PI)
        OrientationDiff += TWOPI;
    while (OrientationDiff > PI)
        OrientationDiff -= TWOPI;
    Direction += OrientationDiff * 0.5f;
    while (Direction < -PI)
        Direction += TWOPI;
    while (Direction > PI)
        Direction -= TWOPI;

    Diff1 = LeftAngle - Direction;
    Diff2 = RightAngle - Direction;
    while (Diff1 < -PI)
        Diff1 += TWOPI;
    while (Diff1 > PI)
        Diff1 -= TWOPI;
    Diff1 = ABS(Diff1);
    while (Diff2 < -PI)
        Diff2 += TWOPI;
    while (Diff2 > PI)
        Diff2 -= TWOPI;
    Diff2 = ABS(Diff2);

    if (Diff1 > HALFPI && Diff2 > HALFPI)
    {
        return Direction;
    }

    if (ABS(Diff1 - Diff2) < 0.08f)
    {
        return RightAngle;
    }

    if (Diff1 < Diff2)
    {
        return LeftAngle;
    }
    else
    {
        return RightAngle;
    }
}

void CCarCtrl::WeaveThroughCarsSectorList(CPtrList& list, CVehicle* pVehicle, CPhysical* pException, float MinX, float MinY, float MaxX, float MaxY, float* pLeftAngle,
                                          float* pRightAngle)
{
    CPtrNode* pNode = list.GetHeadPtr();

    while (pNode)
    {
        CEntity* pEntity = (CEntity*)pNode->GetPtr();
        pNode = pNode->GetNextPtr();

        if (pEntity->GetScanCode() != CWorld::GetCurrentScanCode() && pEntity->GetUsesCollision() && pEntity != pException)
        {
            pEntity->SetScanCode(CWorld::GetCurrentScanCode());

            CVector centre = pEntity->GetBoundCentre();
            if (centre.x > MinX && centre.x < MaxX && centre.y > MinY && centre.y < MaxY && ABS(pEntity->GetPosition().z - pVehicle->GetPosition().z) < WEAVE_MAX_Z_DIFF &&
                pEntity != pVehicle)
            {
                if (!(pVehicle->m_nVehicleFlags.bPartOfConvoy && ((CVehicle*)pEntity)->m_nVehicleFlags.bPartOfConvoy))
                {
                    WeaveForOtherCar(pEntity, pVehicle, pLeftAngle, pRightAngle);
                }
            }
        }
    }
}

// Unlike Android's: one if per test (the return true follows the first test), Coors3 from Coors1, and DeltaVec negated
// after the pointer swaps, as the stores to the swapped arguments come first
bool TestForThisAngle(float Angle, CVector* pLine1Start, CVector* pLine1Delta, CVector* pLine2Start, CVector* pLine2Delta, CVector* pLine1Start_Other, CVector* pLine1Delta_Other,
                      CVector* pLine2Start_Other, CVector* pLine2Delta_Other, float OtherCarMoveSpeedX, float OtherCarMoveSpeedY, float OurMoveSpeed, bool bSwapRound)
{
    CVector Coors1, Coors2, Coors3, Coors4;

    float OurSpeedX = CMaths::Cos(Angle) * OurMoveSpeed;
    float OurSpeedY = CMaths::Sin(Angle) * OurMoveSpeed;

    // Sweep the other car's two sides along the relative speed (100 frames ahead) and test our two sides against the
    // edges of each swept rectangle
    float SpeedX_Combined = OtherCarMoveSpeedX - OurSpeedX;
    float SpeedY_Combined = OtherCarMoveSpeedY - OurSpeedY;

    CVector DeltaVec = CVector(SpeedX_Combined, SpeedY_Combined, 0.0f) * 100.0f;

    if (bSwapRound)
    {
        CVector* pTemp;
        pTemp = pLine1Start;
        pLine1Start = pLine1Start_Other;
        pLine1Start_Other = pTemp;
        pTemp = pLine1Delta;
        pLine1Delta = pLine1Delta_Other;
        pLine1Delta_Other = pTemp;
        pTemp = pLine2Start;
        pLine2Start = pLine2Start_Other;
        pLine2Start_Other = pTemp;
        pTemp = pLine2Delta;
        pLine2Delta = pLine2Delta_Other;
        pLine2Delta_Other = pTemp;
        DeltaVec = -DeltaVec;
    }

    Coors1 = *pLine1Start_Other;
    Coors2 = *pLine1Start_Other + *pLine1Delta_Other;
    Coors3 = DeltaVec + Coors1;
    Coors4 = DeltaVec + Coors2;

    if (CCollision::Test2DLineAgainst2DLine(pLine1Start->x, pLine1Start->y, pLine1Delta->x, pLine1Delta->y, Coors1.x, Coors1.y, Coors2.x - Coors1.x, Coors2.y - Coors1.y))
    {
        return true;
    }

    if (CCollision::Test2DLineAgainst2DLine(pLine1Start->x, pLine1Start->y, pLine1Delta->x, pLine1Delta->y, Coors2.x, Coors2.y, Coors3.x - Coors2.x, Coors3.y - Coors2.y))
    {
        return true;
    }

    if (CCollision::Test2DLineAgainst2DLine(pLine1Start->x, pLine1Start->y, pLine1Delta->x, pLine1Delta->y, Coors3.x, Coors3.y, Coors4.x - Coors3.x, Coors4.y - Coors3.y))
    {
        return true;
    }

    if (CCollision::Test2DLineAgainst2DLine(pLine1Start->x, pLine1Start->y, pLine1Delta->x, pLine1Delta->y, Coors4.x, Coors4.y, Coors1.x - Coors4.x, Coors1.y - Coors4.y))
    {
        return true;
    }

    if (CCollision::Test2DLineAgainst2DLine(pLine2Start->x, pLine2Start->y, pLine2Delta->x, pLine2Delta->y, Coors1.x, Coors1.y, Coors2.x - Coors1.x, Coors2.y - Coors1.y))
    {
        return true;
    }

    if (CCollision::Test2DLineAgainst2DLine(pLine2Start->x, pLine2Start->y, pLine2Delta->x, pLine2Delta->y, Coors2.x, Coors2.y, Coors3.x - Coors2.x, Coors3.y - Coors2.y))
    {
        return true;
    }

    if (CCollision::Test2DLineAgainst2DLine(pLine2Start->x, pLine2Start->y, pLine2Delta->x, pLine2Delta->y, Coors3.x, Coors3.y, Coors4.x - Coors3.x, Coors4.y - Coors3.y))
    {
        return true;
    }

    if (CCollision::Test2DLineAgainst2DLine(pLine2Start->x, pLine2Start->y, pLine2Delta->x, pLine2Delta->y, Coors4.x, Coors4.y, Coors1.x - Coors4.x, Coors1.y - Coors4.y))
    {
        return true;
    }

    Coors1 = *pLine2Start_Other;
    Coors2 = *pLine2Start_Other + *pLine2Delta_Other;
    Coors3 = DeltaVec + Coors1;
    Coors4 = DeltaVec + Coors2;

    if (CCollision::Test2DLineAgainst2DLine(pLine1Start->x, pLine1Start->y, pLine1Delta->x, pLine1Delta->y, Coors1.x, Coors1.y, Coors2.x - Coors1.x, Coors2.y - Coors1.y))
    {
        return true;
    }

    if (CCollision::Test2DLineAgainst2DLine(pLine1Start->x, pLine1Start->y, pLine1Delta->x, pLine1Delta->y, Coors2.x, Coors2.y, Coors3.x - Coors2.x, Coors3.y - Coors2.y))
    {
        return true;
    }

    if (CCollision::Test2DLineAgainst2DLine(pLine1Start->x, pLine1Start->y, pLine1Delta->x, pLine1Delta->y, Coors3.x, Coors3.y, Coors4.x - Coors3.x, Coors4.y - Coors3.y))
    {
        return true;
    }

    if (CCollision::Test2DLineAgainst2DLine(pLine1Start->x, pLine1Start->y, pLine1Delta->x, pLine1Delta->y, Coors4.x, Coors4.y, Coors1.x - Coors4.x, Coors1.y - Coors4.y))
    {
        return true;
    }

    if (CCollision::Test2DLineAgainst2DLine(pLine2Start->x, pLine2Start->y, pLine2Delta->x, pLine2Delta->y, Coors1.x, Coors1.y, Coors2.x - Coors1.x, Coors2.y - Coors1.y))
    {
        return true;
    }

    if (CCollision::Test2DLineAgainst2DLine(pLine2Start->x, pLine2Start->y, pLine2Delta->x, pLine2Delta->y, Coors2.x, Coors2.y, Coors3.x - Coors2.x, Coors3.y - Coors2.y))
    {
        return true;
    }

    if (CCollision::Test2DLineAgainst2DLine(pLine2Start->x, pLine2Start->y, pLine2Delta->x, pLine2Delta->y, Coors3.x, Coors3.y, Coors4.x - Coors3.x, Coors4.y - Coors3.y))
    {
        return true;
    }

    if (CCollision::Test2DLineAgainst2DLine(pLine2Start->x, pLine2Start->y, pLine2Delta->x, pLine2Delta->y, Coors4.x, Coors4.y, Coors1.x - Coors4.x, Coors1.y - Coors4.y))
    {
        return true;
    }

    return false;
}

void CCarCtrl::WeaveForOtherCar(CEntity* pEntity, CVehicle* pVehicle, float* pLeftAngle, float* pRightAngle)
{
    CVehicle* pOtherCar;

    pOtherCar = (CVehicle*)pEntity;

    float DiffX = pOtherCar->GetPosition().x - pVehicle->GetPosition().x;
    float DiffY = pOtherCar->GetPosition().y - pVehicle->GetPosition().y;

    // Only cars ahead of us matter
    if (DiffX * pVehicle->GetMatrix().xy + DiffY * pVehicle->GetMatrix().yy < 0.0f)
        return;

    // Our front or back edge (Line1) and right or left side (Line2), whichever faces the other car, and the other car's
    // edges facing us, each grown by 0.2 m
    CVector Line1Start, Line2Start, Line1Delta, Line2Delta;
    float DotProd1 = DiffX * pVehicle->GetMatrix().xy + DiffY * pVehicle->GetMatrix().yy;
    float DotProd2 = DiffX * pVehicle->GetMatrix().xx + DiffY * pVehicle->GetMatrix().yx;

    if (DotProd1 > 0.0f)
    {
        Line1Start = pVehicle->GetMatrix() * CVector(CModelInfo::GetColModel(pVehicle->GetModelIndex()).GetBoundBoxMin().x - WEAVE_CAR_BOX_MARGIN,
                                                     CModelInfo::GetColModel(pVehicle->GetModelIndex()).GetBoundBoxMax().y + WEAVE_CAR_BOX_MARGIN, 0.0f);
    }
    else
    {
        Line1Start = pVehicle->GetMatrix() * CVector(CModelInfo::GetColModel(pVehicle->GetModelIndex()).GetBoundBoxMin().x - WEAVE_CAR_BOX_MARGIN,
                                                     CModelInfo::GetColModel(pVehicle->GetModelIndex()).GetBoundBoxMin().y - WEAVE_CAR_BOX_MARGIN, 0.0f);
    }
    Line1Delta = Multiply3x3(pVehicle->GetMatrix(), CVector(CModelInfo::GetColModel(pVehicle->GetModelIndex()).GetBoundBoxMax().x + WEAVE_CAR_BOX_MARGIN -
                                                                CModelInfo::GetColModel(pVehicle->GetModelIndex()).GetBoundBoxMin().x - WEAVE_CAR_BOX_MARGIN,
                                                            0.0f, 0.0f));

    if (DotProd2 > 0.0f)
    {
        Line2Start = pVehicle->GetMatrix() * CVector(CModelInfo::GetColModel(pVehicle->GetModelIndex()).GetBoundBoxMax().x + WEAVE_CAR_BOX_MARGIN,
                                                     CModelInfo::GetColModel(pVehicle->GetModelIndex()).GetBoundBoxMin().y - WEAVE_CAR_BOX_MARGIN, 0.0f);
    }
    else
    {
        Line2Start = pVehicle->GetMatrix() * CVector(CModelInfo::GetColModel(pVehicle->GetModelIndex()).GetBoundBoxMin().x - WEAVE_CAR_BOX_MARGIN,
                                                     CModelInfo::GetColModel(pVehicle->GetModelIndex()).GetBoundBoxMin().y - WEAVE_CAR_BOX_MARGIN, 0.0f);
    }
    Line2Delta = Multiply3x3(pVehicle->GetMatrix(), CVector(0.0f,
                                                            CModelInfo::GetColModel(pVehicle->GetModelIndex()).GetBoundBoxMax().y + WEAVE_CAR_BOX_MARGIN -
                                                                CModelInfo::GetColModel(pVehicle->GetModelIndex()).GetBoundBoxMin().y - WEAVE_CAR_BOX_MARGIN,
                                                            0.0f));

    CVector Line1Start_Other, Line2Start_Other, Line1Delta_Other, Line2Delta_Other;
    DotProd1 = DiffX * pOtherCar->GetMatrix().xy + DiffY * pOtherCar->GetMatrix().yy;
    DotProd2 = DiffX * pOtherCar->GetMatrix().xx + DiffY * pOtherCar->GetMatrix().yx;

    if (DotProd1 < 0.0f)
    {
        Line1Start_Other = pOtherCar->GetMatrix() * CVector(CModelInfo::GetColModel(pOtherCar->GetModelIndex()).GetBoundBoxMin().x - WEAVE_CAR_BOX_MARGIN,
                                                            CModelInfo::GetColModel(pOtherCar->GetModelIndex()).GetBoundBoxMax().y + WEAVE_CAR_BOX_MARGIN, 0.0f);
    }
    else
    {
        Line1Start_Other = pOtherCar->GetMatrix() * CVector(CModelInfo::GetColModel(pOtherCar->GetModelIndex()).GetBoundBoxMin().x - WEAVE_CAR_BOX_MARGIN,
                                                            CModelInfo::GetColModel(pOtherCar->GetModelIndex()).GetBoundBoxMin().y - WEAVE_CAR_BOX_MARGIN, 0.0f);
    }
    Line1Delta_Other = Multiply3x3(pOtherCar->GetMatrix(), CVector(CModelInfo::GetColModel(pOtherCar->GetModelIndex()).GetBoundBoxMax().x + WEAVE_CAR_BOX_MARGIN -
                                                                       CModelInfo::GetColModel(pOtherCar->GetModelIndex()).GetBoundBoxMin().x - WEAVE_CAR_BOX_MARGIN,
                                                                   0.0f, 0.0f));

    if (DotProd2 < 0.0f)
    {
        Line2Start_Other = pOtherCar->GetMatrix() * CVector(CModelInfo::GetColModel(pOtherCar->GetModelIndex()).GetBoundBoxMax().x + WEAVE_CAR_BOX_MARGIN,
                                                            CModelInfo::GetColModel(pOtherCar->GetModelIndex()).GetBoundBoxMin().y - WEAVE_CAR_BOX_MARGIN, 0.0f);
    }
    else
    {
        Line2Start_Other = pOtherCar->GetMatrix() * CVector(CModelInfo::GetColModel(pOtherCar->GetModelIndex()).GetBoundBoxMin().x - WEAVE_CAR_BOX_MARGIN,
                                                            CModelInfo::GetColModel(pOtherCar->GetModelIndex()).GetBoundBoxMin().y - WEAVE_CAR_BOX_MARGIN, 0.0f);
    }
    Line2Delta_Other = Multiply3x3(pOtherCar->GetMatrix(), CVector(0.0f,
                                                                   CModelInfo::GetColModel(pOtherCar->GetModelIndex()).GetBoundBoxMax().y + WEAVE_CAR_BOX_MARGIN -
                                                                       CModelInfo::GetColModel(pOtherCar->GetModelIndex()).GetBoundBoxMin().y - WEAVE_CAR_BOX_MARGIN,
                                                                   0.0f));

    bool bSwapRound = false;
    if (CModelInfo::GetColModel(pVehicle->GetModelIndex()).GetBoundBoxMax().x < CModelInfo::GetColModel(pOtherCar->GetModelIndex()).GetBoundBoxMax().x)
    {
        bSwapRound = true;
    }

    float OurMoveSpeed = CMaths::Sqrt(pVehicle->m_vecMoveSpeed.x * pVehicle->m_vecMoveSpeed.x + pVehicle->m_vecMoveSpeed.y * pVehicle->m_vecMoveSpeed.y);

    // Turn each free angle outwards 6 degrees at a time (at most 8 times) until we'd miss the other car
    int32 Tests;
    Tests = 0;
    while (Tests < WEAVE_MAX_ANGLE_STEPS &&
           TestForThisAngle(*pLeftAngle, &Line1Start, &Line1Delta, &Line2Start, &Line2Delta, &Line1Start_Other, &Line1Delta_Other, &Line2Start_Other, &Line2Delta_Other,
                            pOtherCar->m_vecMoveSpeed.x, pOtherCar->m_vecMoveSpeed.y, OurMoveSpeed, bSwapRound))
    {
        Tests++;
        *pLeftAngle -= WEAVE_ANGLE_STEP;
        if (*pLeftAngle < 0.0f)
            *pLeftAngle += TWOPI;
    }

    Tests = 0;
    while (Tests < WEAVE_MAX_ANGLE_STEPS &&
           TestForThisAngle(*pRightAngle, &Line1Start, &Line1Delta, &Line2Start, &Line2Delta, &Line1Start_Other, &Line1Delta_Other, &Line2Start_Other, &Line2Delta_Other,
                            pOtherCar->m_vecMoveSpeed.x, pOtherCar->m_vecMoveSpeed.y, OurMoveSpeed, bSwapRound))
    {
        Tests++;
        *pRightAngle += WEAVE_ANGLE_STEP;
        if (*pRightAngle > TWOPI)
            *pRightAngle -= TWOPI;
    }
}

void CCarCtrl::WeaveThroughPedsSectorList(CPtrList& list, CVehicle* pVehicle, CPhysical* pException, float MinX, float MinY, float MaxX, float MaxY, float* pLeftAngle,
                                          float* pRightAngle)
{
    CPtrNode* pNode = list.GetHeadPtr();

    while (pNode)
    {
        CEntity* pEntity = (CEntity*)pNode->GetPtr();
        pNode = pNode->GetNextPtr();

        if (pEntity->GetScanCode() != CWorld::GetCurrentScanCode() && pEntity->GetUsesCollision() && pEntity != pException)
        {
            pEntity->SetScanCode(CWorld::GetCurrentScanCode());

            if (pEntity->GetPosition().x > MinX && pEntity->GetPosition().x < MaxX && pEntity->GetPosition().y > MinY && pEntity->GetPosition().y < MaxY &&
                ABS(pEntity->GetPosition().z - pVehicle->GetPosition().z) < WEAVE_PED_MAX_Z_DIFF)
            {
                if (((CPed*)pEntity)->m_pEntityStandingOn != pVehicle && ((CPed*)pEntity)->m_pAttachToEntity != pVehicle)
                {
                    WeaveForPed(pEntity, pVehicle, pLeftAngle, pRightAngle);
                }
            }
        }
    }
}

void CCarCtrl::WeaveForPed(CEntity* pEntity, CVehicle* pVehicle, float* pLeftAngle, float* pRightAngle)
{
    float DiffX, DiffY, Distance, Orientation;
    float BlockedRange;
    float AngleDiff;
    float ProjectedSize;

    DiffX = pEntity->GetPosition().x - pVehicle->GetPosition().x;
    DiffY = pEntity->GetPosition().y - pVehicle->GetPosition().y;

    Orientation = CGeneral::GetATanOfXY(DiffX, DiffY);

    Distance = CMaths::Sqrt(DiffX * DiffX + DiffY * DiffY);

    if (Distance < 1.0f)
        return;

    ProjectedSize = WEAVE_PED_SIZE;
    ProjectedSize += CModelInfo::GetColModel(pVehicle->GetModelIndex()).GetBoundBoxMax().x * WEAVE_CAR_WIDTH_MULT;

    // the angle (roughly, in radians) the ped blocks at this distance: push the free angles out of it
    BlockedRange = ProjectedSize / Distance;

    AngleDiff = Orientation - *pLeftAngle;
    while (AngleDiff < -PI)
        AngleDiff += TWOPI;
    while (AngleDiff > PI)
        AngleDiff -= TWOPI;
    if (ABS(AngleDiff) < BlockedRange * 0.5f)
    {
        *pLeftAngle = Orientation - BlockedRange * 0.5f;
        while (*pLeftAngle < -PI)
        {
            *pLeftAngle += TWOPI;
        }
    }

    AngleDiff = Orientation - *pRightAngle;
    while (AngleDiff < -PI)
        AngleDiff += TWOPI;
    while (AngleDiff > PI)
        AngleDiff -= TWOPI;
    if (ABS(AngleDiff) < BlockedRange * 0.5f)
    {
        *pRightAngle = Orientation + BlockedRange * 0.5f;
        while (*pRightAngle > PI)
        {
            *pRightAngle -= TWOPI;
        }
    }
}

void CCarCtrl::WeaveThroughObjectsSectorList(CPtrList& list, CVehicle* pVehicle, float MinX, float MinY, float MaxX, float MaxY, float* pLeftAngle, float* pRightAngle)
{
    CPtrNode* pNode = list.GetHeadPtr();

    while (pNode)
    {
        CEntity* pEntity = (CEntity*)pNode->GetPtr();
        pNode = pNode->GetNextPtr();

        if (pEntity->GetScanCode() != CWorld::GetCurrentScanCode() && pEntity->GetUsesCollision())
        {
            pEntity->SetScanCode(CWorld::GetCurrentScanCode());

            if (pEntity->GetPosition().x > MinX && pEntity->GetPosition().x < MaxX && pEntity->GetPosition().y > MinY && pEntity->GetPosition().y < MaxY &&
                ABS(pEntity->GetPosition().z - pVehicle->GetPosition().z) < WEAVE_MAX_Z_DIFF && pEntity->GetMatrix().GetUp().z > WEAVE_OBJECT_MIN_UP_Z)
            {
                WeaveForObject(pEntity, pVehicle, pLeftAngle, pRightAngle);
            }
        }
    }
}

void CCarCtrl::WeaveForObject(CEntity* pEntity, CVehicle* pVehicle, float* pLeftAngle, float* pRightAngle)
{
    float DiffX, DiffY, Distance, Orientation;
    float BlockedRange;
    float AngleDiff;
    float ProjectedSize;
    CVector CenterPoint;
    CVector CollPoint;

    // Cars only weave round traffic lights, street lights and trees: where each one's pole stands in its model
    if (pEntity->GetModelIndex() == MI_TRAFFICLIGHTS)
    {
        CenterPoint.x = TRAFFICLIGHTS_POLE_X;
        CenterPoint.y = TRAFFICLIGHTS_POLE_Y;
    }
    else if (pEntity->GetModelIndex() == miLamppost1)
    {
        CenterPoint.x = LAMPPOST1_POLE_X;
        CenterPoint.y = 0.0f;
    }
    else if (pEntity->GetModelIndex() == miLamppost2)
    {
        CenterPoint.x = LAMPPOST2_POLE_X;
        CenterPoint.y = 0.0f;
    }
    else if (pEntity->GetModelIndex() == miLamppost3)
    {
        CenterPoint.x = LAMPPOST3_POLE_X;
        CenterPoint.y = LAMPPOST3_POLE_Y;
    }
    else if (pEntity->GetModelIndex() == miDoublestreetlight1)
    {
        CenterPoint.x = 0.0f;
        CenterPoint.y = -DOUBLESTREETLIGHT1_POLE_Y;
    }
    else if (((CAtomicModelInfo*)CModelInfo::GetModelInfo(pEntity->GetModelIndex()))->GetIsAnyTree())
    {
        CenterPoint.x = 0.0f;
        CenterPoint.y = 0.0f;
    }
    else
    {
        return;
    }

    CollPoint = pEntity->GetPosition();
    CollPoint.x += CenterPoint.y * pEntity->GetMatrix().GetForward().x + CenterPoint.x * pEntity->GetMatrix().GetRight().x;
    CollPoint.y += CenterPoint.y * pEntity->GetMatrix().GetForward().y + CenterPoint.x * pEntity->GetMatrix().GetRight().y;

    DiffX = CollPoint.x - pVehicle->GetPosition().x;
    DiffY = CollPoint.y - pVehicle->GetPosition().y;

    Orientation = CGeneral::GetATanOfXY(DiffX, DiffY);

    Distance = CMaths::Sqrt(DiffX * DiffX + DiffY * DiffY);

    ProjectedSize = WEAVE_OBJECT_SIZE;
    ProjectedSize += CModelInfo::GetColModel(pVehicle->GetModelIndex()).GetBoundBoxMax().x * WEAVE_CAR_WIDTH_MULT;

    BlockedRange = ProjectedSize / Distance;

    AngleDiff = Orientation - *pLeftAngle;
    while (AngleDiff < -PI)
        AngleDiff += TWOPI;
    while (AngleDiff > PI)
        AngleDiff -= TWOPI;
    if (ABS(AngleDiff) < BlockedRange * 0.5f)
    {
        *pLeftAngle = Orientation - BlockedRange * 0.5f;
        while (*pLeftAngle < -PI)
        {
            *pLeftAngle += TWOPI;
        }
    }

    AngleDiff = Orientation - *pRightAngle;
    while (AngleDiff < -PI)
        AngleDiff += TWOPI;
    while (AngleDiff > PI)
        AngleDiff -= TWOPI;
    if (ABS(AngleDiff) < BlockedRange * 0.5f)
    {
        *pRightAngle = Orientation + BlockedRange * 0.5f;
        while (*pRightAngle > PI)
        {
            *pRightAngle -= TWOPI;
        }
    }
}

bool CCarCtrl::IsThisAnAppropriateNode(CVehicle* pVehicle, CNodeAddress VeryOldNode, CNodeAddress OldNode, CNodeAddress CandidateNode, bool bGoingAgainstTraffic,
                                       bool bGoingDownOneWayStreet)
{
    int16 Num;

    if (!ThePaths.IsRegionLoaded(CandidateNode))
        return false;

    if (VeryOldNode == CandidateNode)
        return false;

    CPathNode* pOldNode = ThePaths.FindNodePointer(OldNode);
    CPathNode* pCandidateNode;

    pCandidateNode = ThePaths.FindNodePointer(CandidateNode);
    if (pOldNode->WaterNode != pCandidateNode->WaterNode)
    {
        if (pVehicle->GetModelIndex() != MODEL_VORTEX) // MI_VORTEX, the hovercraft, crosses between land and water
            return false;
    }

    switch (pCandidateNode->SpecialFunction)
    {
        case CPathNode::SPECIAL_PARKING_PARALLEL:
            if (pVehicle->GetVehicleCreatedBy() == MISSION_VEHICLE)
                return false;
            if (pVehicle->pDriver && pVehicle->pDriver->GetCharCreatedBy() == MISSION_CHAR)
                return false;
            if (((CVehicleModelInfo*)CModelInfo::GetModelInfo(pVehicle->GetModelIndex()))->GetVehicleList() == CARRATING_BIG)
                return false;

            if (!bGoingAgainstTraffic)
            {
                if (CrossProduct(pCandidateNode->GetCoors() - pOldNode->GetCoors(), pCandidateNode->GetCoors() - pVehicle->GetPosition()).z < 0.0f)
                    return false;
            }

            if (pVehicle->IsLawEnforcementVehicle())
                return false;
            if (((CVehicleModelInfo*)CModelInfo::GetModelInfo(pVehicle->GetModelIndex()))->GetVehicleList() == CARRATING_BIG)
                return false;
            if (pVehicle->pDriver && pVehicle->pDriver->GetPedType() == PEDTYPE_CRIMINAL)
                return false;

            CWorld::FindObjectsKindaColliding(pCandidateNode->GetCoors(), PARKING_CLEAR_RADIUS, true, &Num, 2, NULL, false, true, false, false, false);
            if (Num)
                return false;
            return true;

        case CPathNode::SPECIAL_PARKING_PERPENDICULAR:
            if (pVehicle->GetVehicleCreatedBy() == MISSION_VEHICLE)
                return false;
            if (pVehicle->pDriver && pVehicle->pDriver->GetCharCreatedBy() == MISSION_CHAR)
                return false;

            if (!bGoingAgainstTraffic)
            {
                if (DotProduct(pVehicle->GetRight(), pCandidateNode->GetCoors() - pVehicle->GetPosition()) < 0.0f)
                    return false;
            }

            if (pVehicle->IsLawEnforcementVehicle())
                return false;
            if (((CVehicleModelInfo*)CModelInfo::GetModelInfo(pVehicle->GetModelIndex()))->GetVehicleList() == CARRATING_BIG)
                return false;
            if (pVehicle->pDriver && pVehicle->pDriver->GetPedType() == PEDTYPE_CRIMINAL)
                return false;

            CWorld::FindObjectsKindaColliding(pCandidateNode->GetCoors(), PARKING_CLEAR_RADIUS, true, &Num, 2, NULL, false, true, false, false, false);
            if (Num)
                return false;
            return true;

        case CPathNode::SPECIAL_DRIVE_THROUGH:
        case CPathNode::SPECIAL_DRIVE_THROUGH_WINDOW:
            if (bGoingAgainstTraffic)
                return false;
            if (CModelInfo::GetColModel(pVehicle->GetModelIndex()).GetBoundBoxMax().z > DRIVE_THROUGH_MAX_HEIGHT ||
                CModelInfo::GetColModel(pVehicle->GetModelIndex()).GetBoundBoxMax().x > DRIVE_THROUGH_MAX_WIDTH ||
                CModelInfo::GetColModel(pVehicle->GetModelIndex()).GetBoundBoxMax().y > DRIVE_THROUGH_MAX_LENGTH)
            {
                return false;
            }
            break;

        case CPathNode::SPECIAL_DELIVERIES:
        case CPathNode::SPECIAL_DELIVERIES_UNLOAD:
            if (bGoingAgainstTraffic)
                return false;
            if (CModelInfo::GetColModel(pVehicle->GetModelIndex()).GetBoundBoxMax().z < 2.0f)
                return false;
            break;
    }

    if (pCandidateNode->OnDeadEnd && !pOldNode->OnDeadEnd)
        return false;
    if (pCandidateNode->SwitchedOff && !pOldNode->SwitchedOff)
        return false;
    return !bGoingAgainstTraffic;
}

void CCarCtrl::SwitchBetweenPhysicsAndGhost(CVehicle* pVehicle)
{
    if (!pVehicle->m_nPhysicalFlags.bDontLoadCollision || pVehicle->GetVehicleCreatedBy() != MISSION_VEHICLE)
        return;

    if (pVehicle->GetVehicleType() == VEHICLE_TYPE_BOAT || pVehicle->GetVehicleType() == VEHICLE_TYPE_PLANE || pVehicle->GetVehicleType() == VEHICLE_TYPE_HELI)
        return;

    if (pVehicle->GetStatus() == STATUS_PHYSICS)
    {
        if (!CColStore::HasCollisionLoaded(pVehicle->GetPosition(), 0))
        {
            pVehicle->SetStatus(STATUS_GHOST);
            if (pVehicle->GetVehicleType() == VEHICLE_TYPE_CAR)
            {
                for (int32 C = 0; C <= REAR_RIGHT_WHEEL; C++)
                    ((CAutomobile*)pVehicle)->Damage.SetWheelStatus(C, DT_WHEEL_INTACT);
            }
        }
    }
    else if (pVehicle->GetStatus() == STATUS_GHOST)
    {
        if (CColStore::HasCollisionLoaded(pVehicle->GetPosition(), 0))
        {
            pVehicle->SetStatus(STATUS_PHYSICS);
            switch (pVehicle->GetBaseVehicleType())
            {
                case VEHICLE_TYPE_BIKE:
                    ((CBike*)pVehicle)->PlaceOnRoadProperly();
                    break;
                case VEHICLE_TYPE_CAR:
                    ((CAutomobile*)pVehicle)->PlaceOnRoadProperly();
                    break;
            }
        }
    }
}

float CCarCtrl::FindGhostRoadHeight(CVehicle* pVehicle)
{
    float OldNodeDist, NewNodeDist, NewNodeHeight, OldNodeHeight, ReqHeight;

    if (pVehicle->AutoPilot.OldNode.IsEmpty())
        return 0.0f;
    if (pVehicle->AutoPilot.NewNode.IsEmpty())
        return 0.0f;

    if (!ThePaths.IsRegionLoaded(pVehicle->AutoPilot.OldNode))
        return 0.0f;
    if (!ThePaths.IsRegionLoaded(pVehicle->AutoPilot.NewNode))
        return 0.0f;

    OldNodeHeight = ThePaths.FindNodePointer(pVehicle->AutoPilot.OldNode)->GetCoors().z;
    NewNodeHeight = ThePaths.FindNodePointer(pVehicle->AutoPilot.NewNode)->GetCoors().z;

    OldNodeDist = (ThePaths.FindNodePointer(pVehicle->AutoPilot.OldNode)->GetCoors() - pVehicle->GetPosition()).Magnitude2D();
    NewNodeDist = (ThePaths.FindNodePointer(pVehicle->AutoPilot.NewNode)->GetCoors() - pVehicle->GetPosition()).Magnitude2D();

    ReqHeight = (OldNodeHeight * NewNodeDist + NewNodeHeight * OldNodeDist) / (NewNodeDist + OldNodeDist);

    return ReqHeight;
}

float CCarCtrl::FindSpeedMultiplier(float Angle, float MaxAngle, float MinAngle, float MinSpeed)
{
    float Result;

    while (Angle < -PI)
        Angle += TWOPI;
    while (Angle > PI)
        Angle -= TWOPI;

    Angle = ABS(Angle);
    Angle = MAX(0.0f, Angle - MaxAngle);
    Result = 1.0f - (Angle / (MinAngle - MaxAngle)) * (1.0f - MinSpeed);
    if (Angle > MinAngle - MaxAngle)
        Result = MinSpeed;

    return Result;
}

void CCarCtrl::JoinCarWithRoadAccordingToMission(CVehicle* pVehicle)
{
    // sa-mp: a crashing heli or plane has no road to join
    if (pVehicle->AutoPilot.Mission == CAutoPilot::MISSION_NONE)
        CCarCtrl::JoinCarWithRoadSystem(pVehicle);
}

// Unlike Android's: the reverse-first test compares the mission with MISSION_STOP_FOREVER before MISSION_NONE, the
// wait branch clears the steering and gas in one statement, and the steer angle is set before the handbrake
void CCarCtrl::SteerAICarWithPhysics(CVehicle* pVehicle)
{
    float SteerAngle = 0.0f, GasPedal = 0.0f, BrakePedal = 0.0f;
    bool HandBrake = false;

    SwitchBetweenPhysicsAndGhost(pVehicle);
    pVehicle->AutoPilot.pObstructingEntity = NULL;

    if (pVehicle->AutoPilot.bWaitForValidNodes)
    {
        // wait for the nodes around the car to be loaded
        HandBrake = false;
        SteerAngle = GasPedal = 0.0f;
        BrakePedal = 0.2f;

        if (ThePaths.AreNodesLoadedForArea(pVehicle->GetPosition().x - NODES_LOADED_CHECK_RANGE, pVehicle->GetPosition().x + NODES_LOADED_CHECK_RANGE,
                                           pVehicle->GetPosition().y - NODES_LOADED_CHECK_RANGE, pVehicle->GetPosition().y + NODES_LOADED_CHECK_RANGE))
        {
            pVehicle->AutoPilot.bWaitForValidNodes = false;

            JoinCarWithRoadAccordingToMission(pVehicle);
        }
    }
    else
    {
        if (pVehicle->AutoPilot.bCarHasToReverseFirst && pVehicle->AutoPilot.Mission != CAutoPilot::MISSION_STOP_FOREVER && pVehicle->AutoPilot.Mission != CAutoPilot::MISSION_NONE)
        {
            pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_REVERSE_STRAIGHT;
            pVehicle->AutoPilot.TempActionFinish = CTimer::GetTimeInMilliseconds() + REVERSE_FIRST_TIME;
            pVehicle->AutoPilot.bCarHasToReverseFirst = false;

            CNodeAddress Temp1 = pVehicle->AutoPilot.NewNode;
            CNodeAddress Temp2 = pVehicle->AutoPilot.OldNode;
            pVehicle->AutoPilot.NewNode = Temp2;
            pVehicle->AutoPilot.OldNode = Temp1;
            pVehicle->AutoPilot.VeryOldNode = Temp2;
        }

        switch (pVehicle->AutoPilot.TempAction)
        {
            case CAutoPilot::TEMPACT_WAIT:
                HandBrake = false;
                SteerAngle = GasPedal = 0.0f;
                BrakePedal = 0.2f;
                if (CTimer::GetTimeInMilliseconds() > pVehicle->AutoPilot.TempActionFinish)
                {
                    pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_NONE;
                    pVehicle->AutoPilot.LastTimeNotStuck = CTimer::GetTimeInMilliseconds();
                    pVehicle->AutoPilot.LastTimeMoving = CTimer::GetTimeInMilliseconds();
                }
                break;
            case CAutoPilot::TEMPACT_BRAKE:
                HandBrake = false;
                SteerAngle = GasPedal = 0.0f;
                BrakePedal = 1.0f;
                if (CTimer::GetTimeInMilliseconds() > pVehicle->AutoPilot.TempActionFinish)
                {
                    pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_NONE;
                    pVehicle->AutoPilot.LastTimeNotStuck = CTimer::GetTimeInMilliseconds();
                    pVehicle->AutoPilot.LastTimeMoving = CTimer::GetTimeInMilliseconds();
                }
                break;
            case CAutoPilot::TEMPACT_REVERSE:
                SteerAICarWithPhysics_OnlyMission(pVehicle, &SteerAngle, &GasPedal, &BrakePedal, &HandBrake);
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
                if (CTimer::GetTimeInMilliseconds() > pVehicle->AutoPilot.TempActionFinish)
                {
                    pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_NONE;
                    pVehicle->AutoPilot.LastTimeNotStuck = CTimer::GetTimeInMilliseconds();
                }
                break;
            case CAutoPilot::TEMPACT_REVERSE_LEFT:
                GasPedal = -0.75f;
                BrakePedal = 0.0f;
                HandBrake = false;
                SteerAngle = FindMaxSteerAngle(pVehicle);
                if (CTimer::GetTimeInMilliseconds() > pVehicle->AutoPilot.TempActionFinish)
                {
                    pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_NONE;
                    pVehicle->AutoPilot.LastTimeNotStuck = CTimer::GetTimeInMilliseconds();
                }
                break;
            case CAutoPilot::TEMPACT_REVERSE_RIGHT:
                GasPedal = -0.75f;
                BrakePedal = 0.0f;
                HandBrake = false;
                SteerAngle = -FindMaxSteerAngle(pVehicle);
                if (CTimer::GetTimeInMilliseconds() > pVehicle->AutoPilot.TempActionFinish)
                {
                    pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_NONE;
                    pVehicle->AutoPilot.LastTimeNotStuck = CTimer::GetTimeInMilliseconds();
                }
                break;
            case CAutoPilot::TEMPACT_HANDBRAKETURNLEFT:
                HandBrake = true;
                SteerAngle = 1.0f;
                GasPedal = 0.0f;
                BrakePedal = 0.0f;
                if (CTimer::GetTimeInMilliseconds() > pVehicle->AutoPilot.TempActionFinish)
                {
                    pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_NONE;
                }
                break;
            case CAutoPilot::TEMPACT_HANDBRAKETURNRIGHT:
                HandBrake = true;
                SteerAngle = -1.0f;
                GasPedal = 0.0f;
                BrakePedal = 0.0f;
                if (CTimer::GetTimeInMilliseconds() > pVehicle->AutoPilot.TempActionFinish)
                {
                    pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_NONE;
                }
                break;
            case CAutoPilot::TEMPACT_HANDBRAKESTRAIGHT:
                HandBrake = true;
                SteerAngle = 0.0f;
                GasPedal = 0.0f;
                BrakePedal = 0.0f;
                if (CTimer::GetTimeInMilliseconds() > pVehicle->AutoPilot.TempActionFinish)
                {
                    pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_NONE;
                }
                break;
            case CAutoPilot::TEMPACT_TURNLEFT:
                HandBrake = false;
                SteerAngle = 1.0f;
                GasPedal = 1.0f;
                BrakePedal = 0.0f;
                if (CTimer::GetTimeInMilliseconds() > pVehicle->AutoPilot.TempActionFinish)
                {
                    pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_NONE;
                }
                break;
            case CAutoPilot::TEMPACT_TURNRIGHT:
                HandBrake = false;
                SteerAngle = -1.0f;
                GasPedal = 1.0f;
                BrakePedal = 0.0f;
                if (CTimer::GetTimeInMilliseconds() > pVehicle->AutoPilot.TempActionFinish)
                {
                    pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_NONE;
                }
                break;
            case CAutoPilot::TEMPACT_GOFORWARD:
                HandBrake = false;
                SteerAngle = 0.0f;
                GasPedal = 0.5f;
                BrakePedal = 0.0f;
                if (CTimer::GetTimeInMilliseconds() > pVehicle->AutoPilot.TempActionFinish)
                {
                    pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_NONE;
                }
                break;
            case CAutoPilot::TEMPACT_SWIRVELEFT:
            case CAutoPilot::TEMPACT_SWIRVERIGHT:
            case CAutoPilot::TEMPACT_SWIRVELEFT_STOP:
            case CAutoPilot::TEMPACT_SWIRVERIGHT_STOP:
                HandBrake = false;
                SteerAngle = -SWERVE_STEER_ANGLE;
                if (pVehicle->AutoPilot.TempAction == CAutoPilot::TEMPACT_SWIRVERIGHT || pVehicle->AutoPilot.TempAction == CAutoPilot::TEMPACT_SWIRVERIGHT_STOP)
                    SteerAngle = SWERVE_STEER_ANGLE;
                GasPedal = 0.0f;
                BrakePedal = 0.001f;
                if (CTimer::GetTimeInMilliseconds() > pVehicle->AutoPilot.TempActionFinish - SWERVE_BACK_TIME)
                {
                    SteerAngle = -SteerAngle;
                }
                if (CTimer::GetTimeInMilliseconds() > pVehicle->AutoPilot.TempActionFinish)
                {
                    if (pVehicle->AutoPilot.TempAction == CAutoPilot::TEMPACT_SWIRVELEFT_STOP || pVehicle->AutoPilot.TempAction == CAutoPilot::TEMPACT_SWIRVERIGHT_STOP)
                    {
                        pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_WAIT;
                        pVehicle->AutoPilot.TempActionFinish = CTimer::GetTimeInMilliseconds() + SWERVE_STOP_WAIT_TIME;
                    }
                    else
                    {
                        pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_NONE;
                    }
                }
                break;
            case CAutoPilot::TEMPACT_HEADON_COLLISION:
                HandBrake = false;
                GasPedal = 0.0f;
                if (CTimer::GetTimeInMilliseconds() > pVehicle->AutoPilot.TempActionFinish)
                    BrakePedal = 1.0f;
                else
                    BrakePedal = 0.0f;

                if (pVehicle->GetSteerAngle() > 0.0f)
                    SteerAngle = MIN(0.5, pVehicle->GetSteerAngle() + CTimer::GetTimeStep() * 0.05);
                else
                    SteerAngle = MAX(-0.5, pVehicle->GetSteerAngle() - CTimer::GetTimeStep() * 0.05);

                if (CTimer::GetTimeInMilliseconds() > pVehicle->AutoPilot.TempActionFinish)
                {
                    pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_NONE;
                }
                break;
            case CAutoPilot::TEMPACT_REVERSE_STRAIGHT:
                HandBrake = false;
                SteerAngle = 0.0f;

                if (DotProduct(pVehicle->GetMoveSpeed(), pVehicle->GetMatrix().GetForward()) > 0.1f)
                {
                    GasPedal = 0.0f;
                    BrakePedal = 0.5f;
                }
                else
                {
                    GasPedal = -0.5f;
                    BrakePedal = 0.0f;
                }
                if (CTimer::GetTimeInMilliseconds() > pVehicle->AutoPilot.TempActionFinish)
                {
                    pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_NONE;
                }
                break;
            case CAutoPilot::TEMPACT_BOOST_USE_STEERING_ANGLE:
                HandBrake = false;
                SteerAngle = pVehicle->GetSteerAngle();
                GasPedal = 1.0f;
                BrakePedal = 0.0f;

                pVehicle->SetMoveSpeed(pVehicle->GetMoveSpeed() + pVehicle->GetForward() * (CTimer::GetTimeStep() * BOOST_ACCELERATION));

                if (CTimer::GetTimeInMilliseconds() > pVehicle->AutoPilot.TempActionFinish)
                {
                    pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_NONE;
                }
                break;
            case CAutoPilot::TEMPACT_PLANE_FLY_UP:
            case CAutoPilot::TEMPACT_PLANE_FLY_STRAIGHT:
            case CAutoPilot::TEMPACT_PLANE_SHARP_LEFT:
            case CAutoPilot::TEMPACT_PLANE_SHARP_RIGHT:
                if (CTimer::GetTimeInMilliseconds() > pVehicle->AutoPilot.TempActionFinish)
                {
                    pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_NONE;
                }
                // fall through: the plane manoeuvres only time out here; the mission still steers
            default:
                SteerAICarWithPhysics_OnlyMission(pVehicle, &SteerAngle, &GasPedal, &BrakePedal, &HandBrake);
                break;
        }
    }

    pVehicle->SetSteerAngle(SteerAngle);
    pVehicle->SetIsHandbrakeOn(HandBrake);
    pVehicle->SetGasPedal(GasPedal);
    pVehicle->SetBrakePedal(BrakePedal);

    if (pVehicle->GetModelIndex() == MODEL_VORTEX) // MI_VORTEX
    {
        ((CPlane*)pVehicle)->m_fThrottleControl = GasPedal;
        ((CPlane*)pVehicle)->m_fYawControl = SteerAngle;
    }
}

// sa-mp: only parked cars (no mission) and helis and planes crashing after they blew up are steered
void CCarCtrl::SteerAICarWithPhysics_OnlyMission(CVehicle* pVehicle, float* pSteerAngle, float* pGasPedal, float* pBrakePedal, bool* pHandBrake)
{
    switch (pVehicle->AutoPilot.Mission)
    {
        case CAutoPilot::MISSION_NONE:
            *pSteerAngle = 0.0f;
            *pGasPedal = 0.0f;
            *pHandBrake = true;
            *pBrakePedal = 0.5f;
            break;
        case CAutoPilot::MISSION_PLANE_CRASH_AND_BURN:
            SteerAIPlaneToCrashAndBurn((CAutomobile*)pVehicle);
            break;
        case CAutoPilot::MISSION_HELI_CRASH_AND_BURN:
            SteerAIHeliToCrashAndBurn((CAutomobile*)pVehicle);
            break;
    }
}

float CCarCtrl::FindMaxSteerAngle(CVehicle* pVehicle)
{
    float Speed = pVehicle->GetMoveSpeed().Magnitude();
    float MaxForSpeed, BaseVal;

    if (Speed > 0.7f)
        MaxForSpeed = 0.2f;
    else
        MaxForSpeed = 0.9f - Speed;

    BaseVal = 0.7f;
    return MIN(BaseVal, MaxForSpeed);
}

// Unlike Android: the angles are `n * PI / 180.0f` (their last bit differs from Android's literals), each IsEmpty() test
// returns on its own (the first one before the registers are saved), the direction products are bracketed, and
// SteerInForBend isn't a local: the original computes `2 * OrientationDiff / PI` again at each use.
bool CCarCtrl::DealWithBend_Racing(CVehicle* pVehicle, CLinkAddress Link1, CLinkAddress Link2, CLinkAddress Link3, CLinkAddress Link4, int8 InvertDirLink1, int8 InvertDirLink2,
                                   int8 InvertDirLink3, int8 InvertDirLink4, float Speed, float* pTargetOrientation, float* pSpeedMultiplierBend, float* pBendAngle,
                                   float* pDistToBend, CVector* pInPoint)
{
    float MinimumTurn, MinimumTurn_WideRoad, SlowdownForBend;

    if (Link1.IsEmpty())
        return false;
    if (Link2.IsEmpty())
        return false;

    if (pVehicle->GetVehicleType() == VEHICLE_TYPE_BMX)
    {
        MinimumTurn = RACING_BMX_MIN_TURN_DEG * PI / 180.0f;
        MinimumTurn_WideRoad = RACING_BMX_MIN_TURN_WIDE_DEG * PI / 180.0f;
        SlowdownForBend = RACING_BMX_BEND_SLOWDOWN_DIST;
    }
    else
    {
        MinimumTurn = RACING_MIN_TURN_DEG * PI / 180.0f;
        MinimumTurn_WideRoad = RACING_MIN_TURN_WIDE_DEG * PI / 180.0f;
        SlowdownForBend = RACING_BEND_SLOWDOWN_DIST;
    }

    *pSpeedMultiplierBend = 1.0f;

    if (!ThePaths.IsRegionLoaded(Link1))
        return false;
    if (!ThePaths.IsRegionLoaded(Link2))
        return false;

    CCarPathLink* pLink1 = ThePaths.FindLinkPointer(Link1);
    CCarPathLink* pLink2 = ThePaths.FindLinkPointer(Link2);

    // how far away is the bend?
    float Link1X = pLink1->GetCoorsX();
    float Link1Y = pLink1->GetCoorsY();
    *pDistToBend =
        CMaths::Sqrt((Link1X - pVehicle->GetPosition().x) * (Link1X - pVehicle->GetPosition().x) + (Link1Y - pVehicle->GetPosition().y) * (Link1Y - pVehicle->GetPosition().y));

    if (*pDistToBend > RACING_MAX_BEND_DIST)
        return false;

    // skip very short links
    if (!Link3.IsEmpty())
    {
        CCarPathLink* pLink3 = ThePaths.FindLinkPointer(Link3);
        if ((pLink2->GetCoorsX() - pLink3->GetCoorsX()) * (pLink2->GetCoorsX() - pLink3->GetCoorsX()) +
                (pLink2->GetCoorsY() - pLink3->GetCoorsY()) * (pLink2->GetCoorsY() - pLink3->GetCoorsY()) <
            RACING_SHORT_LINK_LENGTH * RACING_SHORT_LINK_LENGTH)
        {
            pLink2 = pLink3;
            InvertDirLink2 = InvertDirLink3;
        }

        if (!Link4.IsEmpty())
        {
            CCarPathLink* pLink4 = ThePaths.FindLinkPointer(Link4);
            if ((pLink2->GetCoorsX() - pLink4->GetCoorsX()) * (pLink2->GetCoorsX() - pLink4->GetCoorsX()) +
                    (pLink2->GetCoorsY() - pLink4->GetCoorsY()) * (pLink2->GetCoorsY() - pLink4->GetCoorsY()) <
                RACING_SHORT_LINK_LENGTH * RACING_SHORT_LINK_LENGTH)
            {
                pLink2 = pLink4;
                InvertDirLink2 = InvertDirLink4;
            }
        }
    }

    float Link2X = pLink2->GetCoorsX();
    float Link2Y = pLink2->GetCoorsY();

    float Dir1X = DIRB_TO_FLT(pLink1->DirXb) * InvertDirLink1;
    float Dir1Y = DIRB_TO_FLT(pLink1->DirYb) * InvertDirLink1;
    float Dir2X = DIRB_TO_FLT(pLink2->DirXb) * InvertDirLink2;
    float Dir2Y = DIRB_TO_FLT(pLink2->DirYb) * InvertDirLink2;

    // how sharp is the bend?
    float Orientation1 = CGeneral::GetATanOfXY(pVehicle->GetMatrix().GetForward().x, pVehicle->GetMatrix().GetForward().y);
    float Orientation2 = CGeneral::GetATanOfXY(Dir2X, Dir2Y);

    float OrientationDiff = Orientation1 - Orientation2;

    while (OrientationDiff > PI)
        OrientationDiff -= TWOPI;
    while (OrientationDiff < -PI)
        OrientationDiff += TWOPI;

    if (ABS(OrientationDiff) < MinimumTurn)
        return false;

    if (pLink2->LanesTo + pLink2->LanesFro >= 4 && pLink1->LanesTo + pLink1->LanesFro >= 4 && ABS(OrientationDiff) < MinimumTurn_WideRoad)
        return false;

    *pBendAngle = OrientationDiff;

    // the outermost lanes of the first link: the one nearest the second link is where we cut the corner from
    float CandidateA_X = Link1X + Dir1Y * (pLink1->LanesTo - 1.0f + pLink1->OneWayLaneOffset()) * LANE_WIDTH;
    float CandidateA_Y = Link1Y - Dir1X * (pLink1->LanesTo - 1.0f + pLink1->OneWayLaneOffset()) * LANE_WIDTH;
    float CandidateB_X = Link1X - Dir1Y * (pLink1->LanesFro - 1.0f + pLink1->OneWayLaneOffset()) * LANE_WIDTH;
    float CandidateB_Y = Link1Y + Dir1X * (pLink1->LanesFro - 1.0f + pLink1->OneWayLaneOffset()) * LANE_WIDTH;
    float ClosestPoint1X, ClosestPoint1Y;
    float ClosestPoint2X, ClosestPoint2Y;
    float OutSidePointX, OutSidePointY;

    if ((CandidateA_X - Link2X) * (CandidateA_X - Link2X) + (CandidateA_Y - Link2Y) * (CandidateA_Y - Link2Y) <
        (CandidateB_X - Link2X) * (CandidateB_X - Link2X) + (CandidateB_Y - Link2Y) * (CandidateB_Y - Link2Y))
    {
        ClosestPoint1X = CandidateA_X;
        ClosestPoint1Y = CandidateA_Y;
        OutSidePointX = CandidateB_X;
        OutSidePointY = CandidateB_Y;
    }
    else
    {
        ClosestPoint1X = CandidateB_X;
        ClosestPoint1Y = CandidateB_Y;
        OutSidePointX = CandidateA_X;
        OutSidePointY = CandidateA_Y;
    }

    // don't swing out too far
    CVector2D Diff(OutSidePointX - ClosestPoint1X, OutSidePointY - ClosestPoint1Y);
    float DiffLength = Diff.Magnitude();
    if (DiffLength > 11.0f)
    {
        OutSidePointX = ClosestPoint1X + Diff.x * (11.0f / DiffLength);
        OutSidePointY = ClosestPoint1Y + Diff.y * (11.0f / DiffLength);
    }

    // the lane of the second link nearest the first link
    CandidateA_X = Link2X + Dir2Y * (pLink2->LanesTo - 1.0f + pLink2->OneWayLaneOffset()) * LANE_WIDTH;
    CandidateA_Y = Link2Y - Dir2X * (pLink2->LanesTo - 1.0f + pLink2->OneWayLaneOffset()) * LANE_WIDTH;
    CandidateB_X = Link2X - Dir2Y * (pLink2->LanesFro - 1.0f + pLink2->OneWayLaneOffset()) * LANE_WIDTH;
    CandidateB_Y = Link2Y + Dir2X * (pLink2->LanesFro - 1.0f + pLink2->OneWayLaneOffset()) * LANE_WIDTH;

    if ((CandidateA_X - Link1X) * (CandidateA_X - Link1X) + (CandidateA_Y - Link1Y) * (CandidateA_Y - Link1Y) <
        (CandidateB_X - Link1X) * (CandidateB_X - Link1X) + (CandidateB_Y - Link1Y) * (CandidateB_Y - Link1Y))
    {
        ClosestPoint2X = CandidateA_X;
        ClosestPoint2Y = CandidateA_Y;
    }
    else
    {
        ClosestPoint2X = CandidateB_X;
        ClosestPoint2Y = CandidateB_Y;
    }

    // where the two lanes cross is the point to aim for (the corner itself when the links are about parallel)
    // original bug: the y test lacks its `< 0.1f`, so it holds whenever the y directions differ at all
    if (ABS(Dir1X - Dir2X) < 0.1f && ABS(Dir1Y - Dir2Y))
    {
        pInPoint->x = ClosestPoint1X;
        pInPoint->y = ClosestPoint1Y;
    }
    else
    {
        FindIntersection2Lines(ClosestPoint1X, ClosestPoint1Y, Dir1X, Dir1Y, ClosestPoint2X, ClosestPoint2Y, Dir2X, Dir2Y, &pInPoint->x, &pInPoint->y);
    }

    if (*pDistToBend < SlowdownForBend)
    {
        *pSpeedMultiplierBend = 1.0f - 0.6f * MIN(1.0f, ABS(2.0f * OrientationDiff / PI)) * (SlowdownForBend - *pDistToBend) / SlowdownForBend;
    }

    // the distance before the bend at which to steer for the inside point: the DWARF's SteerIn (line 8823), the
    // compare on 8824
    float SteerIn = MIN(1.0f, ABS(2.0f * OrientationDiff / PI)) * 20.0f * CLAMP(Speed / 30.0f, 0.2f, 1.0f);
    if (*pDistToBend < SteerIn)
    {
        *pTargetOrientation = CGeneral::GetATanOfXY(pInPoint->x - pVehicle->GetPosition().x, pInPoint->y - pVehicle->GetPosition().y);
    }
    else
    {
        *pTargetOrientation = CGeneral::GetATanOfXY(OutSidePointX - pVehicle->GetPosition().x, OutSidePointY - pVehicle->GetPosition().y);
    }
    return true;
}

// Where the line through Center1 along Dir1 crosses the one through Center2 along Dir2 (Center1 when they're parallel)
void CCarCtrl::FindIntersection2Lines(float Center1X, float Center1Y, float Dir1X, float Dir1Y, float Center2X, float Center2Y, float Dir2X, float Dir2Y, float* pResultX,
                                      float* pResultY)
{
    float Dist = (Center2X - Center1X) * Dir2Y - (Center2Y - Center1Y) * Dir2X;
    float Change = Dir1X * Dir2Y - Dir1Y * Dir2X;
    float AlongLine;
    if (Change != 0.0f)
        AlongLine = Dist / Change;
    else
        AlongLine = 0.0f;

    *pResultX = Center1X + Dir1X * AlongLine;
    *pResultY = Center1Y + Dir1Y * AlongLine;
}

// Unlike Android's: the BMX's vehicle type is tested before the speed difference
void CCarCtrl::SteerAICarWithPhysicsHeadingForTarget(CVehicle* pVehicle, CPhysical* pException, float TargetX, float TargetY, float* pSteerAngle, float* pGasPedal,
                                                     float* pBrakePedal, bool* pHandBrake)
{
    float TargetOrientation, CarOrientation, AngleDiff, Speed, SpeedDiff;
    float CarDirX, CarDirY, Length, CarToTarget, SpeedMultiplier, ReqSpeed;
    float MaxSteerAngle;
    CVector SpeedVector;

    *pHandBrake = false;

    CarDirX = pVehicle->GetMatrix().GetForward().x;
    CarDirY = pVehicle->GetMatrix().GetForward().y;
    Length = CMaths::Sqrt(CarDirX * CarDirX + CarDirY * CarDirY);
    if (Length != 0.0f)
    {
        CarDirX /= Length;
        CarDirY /= Length;
    }
    else
    {
        CarDirX = 1.0f;
    }

    TargetOrientation = CGeneral::GetATanOfXY(TargetX - pVehicle->GetPosition().x, TargetY - pVehicle->GetPosition().y);
    CarOrientation = CGeneral::GetATanOfXY(CarDirX, CarDirY);

    if (pVehicle->AutoPilot.DrivingMode == CAutoPilot::DRIVINGMODE_AVOIDCARS || pVehicle->AutoPilot.DrivingMode == CAutoPilot::DRIVINGMODE_AVOIDCARS_OBEYLIGHTS ||
        pVehicle->AutoPilot.DrivingMode == CAutoPilot::DRIVINGMODE_AVOIDCARS_STOPFORPEDS_OBEYLIGHTS)
    {
        TargetOrientation = FindAngleToWeaveThroughTraffic(pVehicle, pException, TargetOrientation, CarOrientation, 1.0f);
    }

    AngleDiff = TargetOrientation - CarOrientation;

    while (AngleDiff < -PI)
        AngleDiff += TWOPI;
    while (AngleDiff > PI)
        AngleDiff -= TWOPI;

    if (pVehicle->GetMoveSpeed().Magnitude() > 0.3f && ABS(AngleDiff) > 0.7f)
    {
        *pHandBrake = true;
    }

    MaxSteerAngle = FindMaxSteerAngle(pVehicle);
    if (AngleDiff < -MaxSteerAngle)
        AngleDiff = -MaxSteerAngle;
    if (AngleDiff > MaxSteerAngle)
        AngleDiff = MaxSteerAngle;

    CarToTarget = CGeneral::GetATanOfXY(TargetX - pVehicle->GetPosition().x, TargetY - pVehicle->GetPosition().y);

    SpeedMultiplier = FindSpeedMultiplier(CarToTarget - CarOrientation, 0.4f, 1.2f, 0.4f);

    ReqSpeed = pVehicle->AutoPilot.CruiseSpeed * SpeedMultiplier;

    SpeedVector = pVehicle->GetMoveSpeed();

    Speed = SpeedVector.Magnitude();
    Speed *= CARCTRL_SPEED_SCALE;

    SpeedDiff = ReqSpeed - Speed;

    *pBrakePedal = 0.0f;
    if (SpeedDiff > 0.0f)
    {
        if (Speed < 25.0f)
        {
            *pGasPedal = MIN(1.0f, SpeedDiff / 10.0f);
        }
        else
        {
            *pGasPedal = 1.0f;
        }

        if (pVehicle->GetVehicleType() == VEHICLE_TYPE_BMX)
        {
            if (SpeedDiff > 3.0f)
            {
                CBmx* pBmx = (CBmx*)pVehicle;
                if (pBmx->m_fControlPedaling <= 0.0f)
                {
                    pBmx->m_fControlPedaling = 10.0f;
                }
            }
        }
    }
    else
    {
        *pGasPedal = 0.0f;
        *pBrakePedal = MIN(0.5f, SpeedDiff / -20.0f);
    }

    *pSteerAngle = AngleDiff;
}

void CCarCtrl::SteerAICarTowardsPointInEscort(CVehicle* pCar, CVehicle* pTargetCar, float OffsetX, float OffsetY, float* pSteerAngle, float* pGasPedal, float* pBrakePedal,
                                              bool* pHandBrake)
{
    float CarOrientation, TargetOrientation, AngleDiff, Speed, SpeedDiff;
    float CarDirX, CarDirY, Length, ReqSpeed, CarToTarget;
    float DistToTarget, PastTarget, TargetSpeed, MaxSteerAngle;
    CVector SpeedVector;
    CVector Side, PlayerSpeed, Front, TargetPoint, TargetPoint_Ahead;

    TargetPoint = pTargetCar->GetMatrix() * CVector(OffsetX, OffsetY, 0.0f);
    TargetPoint += pTargetCar->GetMoveSpeed() * 1.0f;

    *pHandBrake = false;

    CarDirX = pCar->GetMatrix().GetForward().x;
    CarDirY = pCar->GetMatrix().GetForward().y;
    Length = CMaths::Sqrt(CarDirX * CarDirX + CarDirY * CarDirY);
    if (Length != 0.0f)
    {
        CarDirX /= Length;
        CarDirY /= Length;
    }
    else
    {
        CarDirX = 1.0f;
    }

    TargetPoint_Ahead = TargetPoint + pTargetCar->GetMatrix().GetForward() * 3.0f;

    TargetOrientation = CGeneral::GetATanOfXY(TargetPoint_Ahead.x - pCar->GetPosition().x, TargetPoint_Ahead.y - pCar->GetPosition().y);
    CarOrientation = CGeneral::GetATanOfXY(CarDirX, CarDirY);

    TargetOrientation = FindAngleToWeaveThroughTraffic(pCar, NULL, TargetOrientation, CarOrientation, 1.0f);

    AngleDiff = TargetOrientation - CarOrientation;

    while (AngleDiff < -PI)
        AngleDiff += TWOPI;
    while (AngleDiff > PI)
        AngleDiff -= TWOPI;

    MaxSteerAngle = FindMaxSteerAngle(pCar);
    if (AngleDiff < -MaxSteerAngle)
        AngleDiff = -MaxSteerAngle;
    if (AngleDiff > MaxSteerAngle)
        AngleDiff = MaxSteerAngle;

    CarToTarget = CGeneral::GetATanOfXY(TargetPoint.x - pCar->GetPosition().x, TargetPoint.y - pCar->GetPosition().y);

    PastTarget = (TargetPoint.x - pCar->GetPosition().x) * CarDirX + (TargetPoint.y - pCar->GetPosition().y) * CarDirY;
    DistToTarget = CMaths::Sqrt((TargetPoint.x - pCar->GetPosition().x) * (TargetPoint.x - pCar->GetPosition().x) +
                                (TargetPoint.y - pCar->GetPosition().y) * (TargetPoint.y - pCar->GetPosition().y));

    if (PastTarget > 0.5f)
    {
        TargetSpeed = pTargetCar->GetMoveSpeed().Magnitude() * CARCTRL_SPEED_SCALE;
        if (DistToTarget < 15.0f)
        {
            ReqSpeed = MAX(TargetSpeed + MIN(4.0f, PastTarget - 0.5f - 0.1f), DistToTarget * 3.5f);
        }
        else
        {
            ReqSpeed = 300.0f;
        }
        ReqSpeed = MIN(ReqSpeed, TargetSpeed + 10.0f);
    }
    else
    {
        if (DistToTarget < 15.0f)
        {
            *pSteerAngle = 0.0f;
            *pGasPedal = 0.0f;
            if (PastTarget < -3.0f)
                *pBrakePedal = 1.0f;
            else
                *pBrakePedal = 0.1f;
            return;
        }
        else
        {
            ReqSpeed = 8.0f;
        }
    }

    SpeedVector = pCar->GetMoveSpeed();
    Speed = SpeedVector.Magnitude();
    Speed *= CARCTRL_SPEED_SCALE;
    SpeedDiff = ReqSpeed - Speed;

    *pBrakePedal = 0.0f;
    if (SpeedDiff > 0.0f)
    {
        if (Speed < 25.0f)
        {
            *pGasPedal = MIN(1.0f, SpeedDiff / 10.0f);
        }
        else
        {
            *pGasPedal = 1.0f;
        }
    }
    else
    {
        *pGasPedal = 0.0f;
        *pBrakePedal = MIN(0.5f, SpeedDiff / -20.0f);
    }

    *pSteerAngle = AngleDiff;
}

bool FindHeightForVerticalAngle(CPlane* pPlane, float Angle, float Orientation, float* pResult)
{
    CColPoint colPoint;
    CEntity* pHitEntity;

    CVector Pos = pPlane->GetPosition() + 50.0f * pPlane->m_vecMoveSpeed;
    CVector Forward(CMaths::Cos(Orientation), CMaths::Sin(Orientation), 0.0f);
    Forward.z = 0.0f;
    Forward.Normalise();
    CVector Dir = Forward * CMaths::Cos(Angle) + CVector(0.0f, 0.0f, 1.0f) * CMaths::Sin(Angle);
    CVector TargetPos = Pos + 200.0f * Dir;
    if (CWorld::ProcessLineOfSight(Pos, TargetPos, colPoint, pHitEntity, true, false, false, false, false, false, false, true))
    {
        *pResult = colPoint.GetPosition().z;
        return true;
    }

    return false;
}

float FindFlightHeight(CPlane* pPlane, float Orientation)
{
    float HighestHeight = 0.0f;
    float Result;

    static float AnglesToTest[PLANE_NUM_TERRAIN_ANGLES] = {6.0f * PI / 180.0f, 3.0f * PI / 180.0f, 0.0f, -20.0f * PI / 180.0f, -40.0f * PI / 180.0f, -60.0f * PI / 180.0f};

    for (int32 C = 0; C < PLANE_NUM_TERRAIN_ANGLES; C++)
    {
        if (FindHeightForVerticalAngle(pPlane, AnglesToTest[C], Orientation, &Result))
        {
            if (C == 0)
            {
                // something above even the climbing ray: no height clears it
                return 100000.0f;
            }
            HighestHeight = MAX(HighestHeight, Result);
        }
    }

    return HighestHeight;
}

void CCarCtrl::SteerAIPlaneToCrashAndBurn(CAutomobile* pVeh)
{
    CPlane* pPlane = (CPlane*)pVeh;

    pPlane->m_fPitchControl = -0.3f;
    if (pPlane->RandomSeed & 1)
    {
        pPlane->m_fYawControl = 1.0f;
    }
    else
    {
        pPlane->m_fYawControl = -1.0f;
    }
    if (pPlane->RandomSeed & 1)
    {
        pPlane->m_fRollControl = 1.0f;
    }
    else
    {
        pPlane->m_fRollControl = -1.0f;
    }

    pPlane->m_fThrottleControl = 0.0f;
}

void CCarCtrl::SteerAIHeliToCrashAndBurn(CAutomobile* pVeh)
{
    CHeli* pHeli = (CHeli*)pVeh;

    pHeli->m_fPitchControl = -0.3f;
    if (pHeli->RandomSeed & 1)
    {
        pHeli->m_fYawControl = pHeli->m_crashAndBurnTurnSpeed;
    }
    else
    {
        pHeli->m_fYawControl = -pHeli->m_crashAndBurnTurnSpeed;
    }
    if (pHeli->RandomSeed & 1)
    {
        pHeli->m_fRollControl = 1.0f;
    }
    else
    {
        pHeli->m_fRollControl = -1.0f;
    }

    pHeli->m_fThrottleControl = -0.5f;
}

void CCarCtrl::RegisterVehicleOfInterest(CVehicle* pVeh)
{
    int16 C, OldestC;
    uint32 OldestTime;

    for (C = 0; C < NUM_CARS_TO_KEEP; C++)
    {
        if (pVeh == apCarsToKeep[C])
        {
            aCarsToKeepTime[C] = CTimer::GetTimeInMilliseconds();
            return;
        }
    }

    for (C = 0; C < NUM_CARS_TO_KEEP; C++)
    {
        if (apCarsToKeep[C] == NULL)
        {
            apCarsToKeep[C] = pVeh;
            aCarsToKeepTime[C] = CTimer::GetTimeInMilliseconds();
            return;
        }
    }

    OldestTime = 0xffffffff;
    OldestC = 0;
    for (C = 0; C < NUM_CARS_TO_KEEP; C++)
    {
        if (apCarsToKeep[C] && aCarsToKeepTime[C] < OldestTime)
        {
            OldestC = C;
            OldestTime = aCarsToKeepTime[C];
        }
    }

    apCarsToKeep[OldestC] = pVeh;
    aCarsToKeepTime[OldestC] = CTimer::GetTimeInMilliseconds();
}

uint8 CCarCtrl::IsThisVehicleInteresting(CVehicle* pVeh)
{
    int16 C;

    for (C = 0; C < NUM_CARS_TO_KEEP; C++)
    {
        if (apCarsToKeep[C] == pVeh)
            return true;
    }
    return false;
}

void CCarCtrl::RemoveFromInterestingVehicleList(CVehicle* pVeh)
{
    int16 C;

    for (C = 0; C < NUM_CARS_TO_KEEP; C++)
    {
        if (apCarsToKeep[C] == pVeh)
            apCarsToKeep[C] = NULL;
    }
}

void CCarCtrl::ClearInterestingVehicleList()
{
    int16 C;

    for (C = 0; C < NUM_CARS_TO_KEEP; C++)
    {
        apCarsToKeep[C] = NULL;
    }
}

void CCarCtrl::PruneVehiclesOfInterest()
{
    if ((CTimer::m_FrameCounter & 63) == 19)
    {
        if (FindPlayerCoors().z < WORLD_INTERIOR_MIN_Z)
        {
            for (int32 C = 0; C < NUM_CARS_TO_KEEP; C++)
            {
                if (apCarsToKeep[C] && CTimer::GetTimeInMilliseconds() > aCarsToKeepTime[C] + CARS_TO_KEEP_TIME)
                {
                    apCarsToKeep[C] = NULL;
                }
            }
        }
    }
}

void CCarCtrl::SwitchVehicleToRealPhysics(CVehicle* pVeh)
{
    pVeh->SetStatus(STATUS_PHYSICS);

    pVeh->AutoPilot.TempAction = CAutoPilot::TEMPACT_NONE;

    pVeh->AutoPilot.LastTimeNotStuck = CTimer::GetTimeInMilliseconds() + SWITCH_TO_PHYSICS_NOT_STUCK_TIME;
    pVeh->AutoPilot.LastTimeMoving = CTimer::GetTimeInMilliseconds();

    pVeh->m_nNoOfStaticFrames = 0;
}

// PC counts the closest node's neighbours before it sets ClosestDistance and SecondClosestNode (Android after): in
// Android's order the node FindNodeClosestToCoorsFavourDirection returns gets a stack slot of its own, where the
// original's shares ClosestDistance's
void CCarCtrl::JoinCarWithRoadSystem(CVehicle* pVehicle)
{
    CNodeAddress ClosestNode, SecondClosestNode, CandidateNode, Buffer;
    int16 NeighLoop, Neighbours;
    float ClosestDistance, Distance;
    float CarFrontX, CarFrontY;

    pVehicle->AutoPilot.VeryOldNode.SetEmpty();
    pVehicle->AutoPilot.OldNode.SetEmpty();
    pVehicle->AutoPilot.NewNode.SetEmpty();
    pVehicle->AutoPilot.OldLink.SetEmpty();
    pVehicle->AutoPilot.VeryOldLink.SetEmpty();
    pVehicle->AutoPilot.NewLink.SetEmpty();
    pVehicle->AutoPilot.NumPathNodes = 0;

    // Find the closest node and the one connected to it that is closest. Join the car with the road system
    // in between those two.

    ClosestNode = ThePaths.FindNodeClosestToCoorsFavourDirection(pVehicle->GetPosition(), PFGRAPH_CARS, pVehicle->GetMatrix().GetForward().x, pVehicle->GetMatrix().GetForward().y);

    if (ClosestNode.IsEmpty() || !ThePaths.IsRegionLoaded(ClosestNode))
    {
        return;
    }

    Neighbours = ThePaths.FindNodePointer(ClosestNode)->NumberAdjNodes;
    ClosestDistance = PF_HUGE_DIST;
    SecondClosestNode.SetEmpty();

    for (NeighLoop = 0; NeighLoop < Neighbours; NeighLoop++)
    {
        CandidateNode = ThePaths.pAdjacentNodes[ClosestNode.GetRegion()][ThePaths.FindNodePointer(ClosestNode)->IndexAdjacentNodes + NeighLoop];

        if (ThePaths.IsRegionLoaded(CandidateNode))
        {
            Distance = CMaths::Sqrt((ThePaths.FindNodePointer(CandidateNode)->GetCoors().x - ThePaths.FindNodePointer(ClosestNode)->GetCoors().x) *
                                        (ThePaths.FindNodePointer(CandidateNode)->GetCoors().x - ThePaths.FindNodePointer(ClosestNode)->GetCoors().x) +
                                    (ThePaths.FindNodePointer(CandidateNode)->GetCoors().y - ThePaths.FindNodePointer(ClosestNode)->GetCoors().y) *
                                        (ThePaths.FindNodePointer(CandidateNode)->GetCoors().y - ThePaths.FindNodePointer(ClosestNode)->GetCoors().y));

            if (Distance < ClosestDistance)
            {
                ClosestDistance = Distance;
                SecondClosestNode = CandidateNode;
            }
        }
    }

    if (SecondClosestNode.IsEmpty())
    {
        return;
    }

    CarFrontX = pVehicle->GetMatrix().GetForward().x;
    CarFrontY = pVehicle->GetMatrix().GetForward().y;

    if (CarFrontX == 0.0f && CarFrontY == 0.0f)
    {
        CarFrontX = 1.0f;
    }

    if ((ThePaths.FindNodePointer(ClosestNode)->GetCoors().x - ThePaths.FindNodePointer(SecondClosestNode)->GetCoors().x) * CarFrontX +
            (ThePaths.FindNodePointer(ClosestNode)->GetCoors().y - ThePaths.FindNodePointer(SecondClosestNode)->GetCoors().y) * CarFrontY <
        0.0f)
    {
        Buffer = SecondClosestNode;
        SecondClosestNode = ClosestNode;
        ClosestNode = Buffer;
    }

    pVehicle->AutoPilot.VeryOldNode.SetEmpty();
    pVehicle->AutoPilot.OldNode = SecondClosestNode;
    pVehicle->AutoPilot.NewNode = ClosestNode;

    FindLinksToGoWithTheseNodes(pVehicle);

    pVehicle->AutoPilot.NewLane = pVehicle->AutoPilot.OldLane = 0;
}

void CCarCtrl::FindLinksToGoWithTheseNodes(CVehicle* pVehicle)
{
    int32 RandomLinkIndex;
    CLinkAddress RandomLink;
    int16 Link;

    if (pVehicle->ForcedRandomSeed)
    {
        CGeneral::SetRandomSeed(pVehicle->ForcedRandomSeed);
    }

    // Find the link between the old node and the new node
    Link = 0;
    while (Link < FIND_LINK_MAX_NEIGHBOURS &&
           ThePaths.pAdjacentNodes[pVehicle->AutoPilot.OldNode.GetRegion()][ThePaths.FindNodePointer(pVehicle->AutoPilot.OldNode)->IndexAdjacentNodes + Link] !=
               pVehicle->AutoPilot.NewNode)
    {
        Link++;
    }

    pVehicle->AutoPilot.NewLink =
        ThePaths.pAdjacentLinks[pVehicle->AutoPilot.OldNode.GetRegion()][ThePaths.FindNodePointer(pVehicle->AutoPilot.OldNode)->IndexAdjacentNodes + Link];
    if (pVehicle->AutoPilot.OldNode < pVehicle->AutoPilot.NewNode)
        pVehicle->AutoPilot.InvertDirNewLink = -1;
    else
        pVehicle->AutoPilot.InvertDirNewLink = 1;

    // Now find a link to come from (the one most in line with the car)
    if (ThePaths.FindNodePointer(pVehicle->AutoPilot.OldNode)->NumberAdjNodes == 1)
    {
        RandomLinkIndex = 0;
        RandomLink = ThePaths.pAdjacentLinks[pVehicle->AutoPilot.OldNode.GetRegion()][ThePaths.FindNodePointer(pVehicle->AutoPilot.OldNode)->IndexAdjacentNodes + RandomLinkIndex];
    }
    else
    {
        float TestDist, BestDist;
        CNodeAddress TestNode;

        RandomLinkIndex = -1;
        BestDist = PF_HUGE_DIST;
        for (int32 C = 0; C < ThePaths.FindNodePointer(pVehicle->AutoPilot.OldNode)->NumberAdjNodes; C++)
        {
            TestNode = ThePaths.pAdjacentNodes[pVehicle->AutoPilot.OldNode.GetRegion()][ThePaths.FindNodePointer(pVehicle->AutoPilot.OldNode)->IndexAdjacentNodes + C];
            if (TestNode != pVehicle->AutoPilot.NewNode && ThePaths.IsRegionLoaded(TestNode))
            {
                CVector T = ThePaths.FindNodePointer(pVehicle->AutoPilot.OldNode)->GetCoors();
                CVector T2 = ThePaths.FindNodePointer(TestNode)->GetCoors();
                TestDist = CCollision::DistToLine(&T, &T2, &pVehicle->GetPosition());

                if (TestDist < BestDist)
                {
                    BestDist = TestDist;
                    RandomLinkIndex = C;
                }
            }
        }

        if (RandomLinkIndex < 0)
            RandomLinkIndex = 0;

        RandomLink = ThePaths.pAdjacentLinks[pVehicle->AutoPilot.OldNode.GetRegion()][ThePaths.FindNodePointer(pVehicle->AutoPilot.OldNode)->IndexAdjacentNodes + RandomLinkIndex];
    }

    pVehicle->AutoPilot.OldLink = RandomLink;

    if (ThePaths.pAdjacentNodes[pVehicle->AutoPilot.OldNode.GetRegion()][ThePaths.FindNodePointer(pVehicle->AutoPilot.OldNode)->IndexAdjacentNodes + RandomLinkIndex] <
        pVehicle->AutoPilot.OldNode)
        pVehicle->AutoPilot.InvertDirOldLink = -1;
    else
        pVehicle->AutoPilot.InvertDirOldLink = 1;
}

// AddOrSub 0 counts the car in, anything else counts it out
void CCarCtrl::UpdateCarCount(CVehicle* pVeh, uint8 AddOrSub)
{
    if (AddOrSub == 0)
    {
        switch (pVeh->GetVehicleCreatedBy())
        {
            case RANDOM_VEHICLE:
            {
                if (pVeh->GetIsLawEnforcer())
                {
                    NumLawEnforcerCars++;
                }
                NumRandomCars++;
                break;
            }
            case MISSION_VEHICLE:
            {
                if (pVeh->GetIsLawEnforcer())
                {
                    pVeh->m_nVehicleFlags.bIsLawEnforcer = false;
                    NumLawEnforcerCars--;
                }
                NumMissionCars++;
                break;
            }
            case PARKED_VEHICLE:
            {
                NumParkedCars++;
                break;
            }
            case PERMANENT_VEHICLE:
            {
                NumPermanentVehicles++;
                break;
            }
            default:
                break;
        }
    }
    else
    {
        switch (pVeh->GetVehicleCreatedBy())
        {
            case RANDOM_VEHICLE:
            {
                if (pVeh->GetIsLawEnforcer())
                {
                    NumLawEnforcerCars--;
                    if (NumLawEnforcerCars < 0)
                        NumLawEnforcerCars = 0;
                }
                NumRandomCars--;
                if (NumRandomCars < 0)
                    NumRandomCars = 0;
                break;
            }
            case MISSION_VEHICLE:
            {
                NumMissionCars--;
                if (NumMissionCars < 0)
                    NumMissionCars = 0;
                break;
            }
            case PARKED_VEHICLE:
            {
                NumParkedCars--;
                if (NumParkedCars < 0)
                    NumParkedCars = 0;
                break;
            }
            case PERMANENT_VEHICLE:
            {
                NumPermanentVehicles--;
                if (NumPermanentVehicles < 0)
                    NumPermanentVehicles = 0;
                break;
            }
        }
    }
}

bool CCarCtrl::MapCouldMoveInThisArea(float TestX, float TestY)
{
    return false;
}
