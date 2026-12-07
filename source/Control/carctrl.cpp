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

void CCarCtrl::InitSequence(int32 NumElements)
{
    SequenceElements = NumElements;

    SequenceRandomOffset = CGeneral::GetRandomNumber() % SequenceElements;

    if (CGeneral::GetRandomNumber() & 16)
        bSequenceOtherWay = true;
    else
        bSequenceOtherWay = false;
}

int32 CCarCtrl::FindSequenceElement(int32 Element)
{
    if (bSequenceOtherWay)
    {
        return (Element + SequenceRandomOffset) % SequenceElements;
    }
    else
    {
        return (SequenceRandomOffset - Element + SequenceElements) % SequenceElements;
    }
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

        if (pVehicle->GetStatus() == STATUS_SIMPLE)
        {
            if (ABS(pVehicle->GetMatrix().GetUp().z) < CAR_REMOVAL_MIN_UP_Z)
            {
                CWorld::Remove(pVehicle);
                delete pVehicle;
                return;
            }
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
            (pVehicle->GetStatus() == STATUS_SIMPLE ||
             (pVehicle->GetStatus() == STATUS_PHYSICS &&
              (pVehicle->AutoPilot.DrivingMode == CAutoPilot::DRIVINGMODE_STOPFORCARS || pVehicle->AutoPilot.DrivingMode == CAutoPilot::DRIVINGMODE_STOPFORCARS_IGNORELIGHTS))) &&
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

// (r4b, 2026-11-25) MATCHES with no invented part. The dead debug-flag block after the status test (FAKEMATCH #2730)
// is gone: the wobble lines' int32 cast sits on the link's index, as libGTASA's columns give (see DirVec1's note),
// rather than on the sum, and with it cl 13 numbers the seed and link2's temporaries the original's way. The notes
// below are the history; their temporary counts describe the old cast-on-the-sum text.
// (close2, 2026-11-15) MATCHED with two parts tagged under #2730, the dead block after the status test and Interp's
// bracket round the numerator's cast (the notes below are the history). The scheduler simulator on the region's log
// (#2528's kit) shows that Interp's old outer bracket put a #615 node between the fidiv and the fstp: it shares unit 0
// with DirXb's movsx at a lower priority, so the movsx went first. Without that node the order is the original's.
// Android's unbracketed Interp, with the block, folds the second lane offset's link pointer differently (750 bytes
// for 92-99 statements), so the bracket stays on the numerator.
// (fm3, 2026-11-16) That bracket is the original's, with no cast on the divisor (libGTASA's row 3036 has those column
// gaps), so the dead block is the one FAKEMATCH left.
// (probeacc, 2026-11-15) asm4's 95 dead statements reproduced (110 -> 19 bytes; 93, 94, 96 and 97 leave 110-111), as
// a tagged pad it would still leave Interp's fstp: the original issues `fstp Interp; fild InvertDirOldLink` before
// OldLink's DirXb movsx, this the movsx first. Not moved by Interp without its outer brackets (751 bytes), without the
// divisor's cast (19), with both casts bracketed (989), by one to eight more dead member stores or `Interp = 0.0f`
// in the block (19), or by the block after Interp with a late-folded reader of Interp (94 statements: 19).
// (asm4, 2026-11-15) MEASURED: DirVec2's operand order is only the late temporaries' count. A false flag's dead block,
// `bool bDebug = false; if (bDebug) { pVehicle->SetMoveSpeed(CVector(0.0f, 0.0f, 0.0f)); ... }`, leaves every byte as
// it is (13 masked, 110 bytes, for 1 to 4 statements) but its IL still numbers C2's temporaries: the wobble's seed,
// tv1085 here, moves +4 for one statement, +37 for two, +289 for 30. With 95 of them right after the status test the
// seed is tv2047 and link2 tv2060 (past the 1024 wrap), both DirVec2 sums take the seed first, and the function is 2
// masked instructions (19 bytes) off: only Interp's fstp, which the original issues before DirXb's movsx (ours readies
// the movsx at cycle 50 from the imul at 40, the fstp at 53). The same block at the function's top also turns the
// time test's sum. So the original's text has about 62 fewer temporaries ahead of the wobble (seed at 1011-1023);
// 95 dead statements are a measurement, not a form.
// (fresh3, 2026-11-15) The time test is `((int64)CTimer::GetTimeInMilliseconds()) >= (TimeToLeaveLink +
// TimeToGetToNextLink)`: one cast in brackets on the timer, the sum widened implicitly. libGTASA's row 3024 has the
// same column gaps (33, 57, 73) as Android's `((double)...)` spelling, where ours with two casts had 32, 63, 79; PC's
// asm needs the 64-bit integer compare, which the double form doesn't give under cl 13 (1099 bytes). Same code
// (110 bytes). The other hunks of ours alone are DIRB_TO_FLT's name, five characters longer than the original's
// (Android's DIRB_TO_FLT is its own unconfirmed name), so the gap is still the two pools of temporaries below.
// (idac1, 2026-11-15) By the inliner's rule (docs/symptoms/2026-11-15-0217-*) the 20 FindLinkPointer symbols are
// kept because the CLinkAddress argument is a member read that FindLinkPointer reads twice (region and index); only a
// local argument would free them, which changes the code, and libGTASA's DWARF has the parameter by value. The CVector
// constructors' x/y are kept as they're sums with member reads. SetMoveSpeed(0.0f, 0.0f, 0.0f) is no cheaper (its body
// builds its own CVector temporary: deficit still 22), and dropping the unused Result saves 2 (20). Nothing natural
// reaches 22.
// (c1num, 2026-11-14) What the locals class holds at its peak (ida/pool kit's sym/free hooks, a compile cut after
// this function): 92 live at the end of the split pass, 86 before the first late temporary, against the 64 that
// would leave out its third pool (544). 20 of them are the ten FindLinkPointer calls' Link parameter and its split
// member (a member-load argument, so both are kept), 4 the x/y parameters of CalcCurvePoint's two CVector
// constructors, 16 the two SetMoveSpeed(CVector(0, 0, 0)) statements (the temporary, two more symbols and five split
// members each) and most of the rest split members of DirVec1/2, ThingyCoors/Speed and CalcCurvePoint's
// temporaries. #2532's rule the other way round doesn't reach it: OldLink/NewLink copied into two locals and passed
// to every FindLinkPointer drops one pool of C2 temporaries (late tvs from 896) but the locals' peak deficit grows
// to 24, and the code changes (986 bytes), as cl then keeps each link in a register.
// (idapool, 2026-11-14) In C2's pool terms (docs/symptoms/2026-11-14-2001-*): the wobble's tv's are the late pass's
// (kind 15), numbered from 928 = 32 x the pools opened before that pass (23 extra pools of C2 temporaries, two extra of
// locals and inlined parameters). Two fewer needs 34 fewer early C2 temporaries in the whole function (the temporaries'
// last pool holds 2), or 2 fewer of those and 22 fewer locals-class symbols at their peak (the inliner's parameters);
// a member store for either SetMoveSpeed, Interp unbracketed, no Result or the status test as a block don't change it.
// (near4, 2026-11-14) DirVec2's operand order is cl 13's rank wrap: the commute log has the seed as tv1085 (rank f40)
// between link1's tv1081 (e40) and link2's tv1098 (1280), where the original puts the seed first in both, so it needs
// seed > link2 mod 1024, i.e. 62-74 fewer temporaries ahead of the wobble (seed 1011-1023, link2 past 1024) - no other
// count works. The temporaries move in pools of 32, not one by one: a logging compile cut after this function shows
// one SetMoveSpeed(CVector(0, 0, 0)) statement worth exactly 32, the wait case's NotStuck and Moving timer reads 32
// together and 0 alone (as do the time test's or Interp's read, or the chained `Moving = NotStuck = GetTime()`), the
// float SetMoveSpeed(x, y, z) overload 0, Interp's outer brackets 1 and a scope brace or an unused local 0. So the
// original has two pools (64) fewer, which none of these gives naturally: both cases keep their own SetMoveSpeed and
// three timer reads in the original's asm.
// Unlike Android's: the time test is a 64-bit integer compare, and the wobble's y sums are signed (solo60's note
// below; it used to add the whole 16-bit address through a cast, which is the same bytes once cl drops GetIndex()'s
// mask). Before solo60 it still
// differs (648 bytes, 47 instructions): the original works out the x and y wobble sums separately (cl merges ours),
// stores DirVec1.z and DirVec2.z later, and keeps the second OneWayLaneOffset's link pointer in another register.
// Brackets round Interp's quotient and DirVec1.x's product took it from 716 bytes; separate z stores in either
// order and (uint16)/(int16)/(uint8)/(int32)/(uint32) casts on either wobble sum didn't help
// Also unchanged (p2d): the link written before RandomSeed in either or both wobble sums of either link (cl still
// shares one sum), and each CVector local hoisted.
// (rgn2, 2026-11-13) Not a scheduler-region case: the first difference (Interp's fstp after DirXb's movsx, 436614)
// is in the first cycles of its block's first region, so it comes from priorities, not from where a region ends. The
// capped second block differs in its instructions (cl shares one wobble sum), which no region shift changes.
// (x87c, 2026-11-13) In the sched log the original's `fstp Interp` before DirXb's movsx needs that movsx ready later
// (after cycle 53): ours issues the imul at 40, once the fidiv frees the unit, and the movsx at 48. Brackets round
// Interp's casts (either: 660 or 957 bytes; both: 956) are worse, a bracketed (float) InvertDirOldLink leaves 648.
// (lscan, 2026-11-14) Android's line table (columns = indent): SlowCarOnRailsDownForTrafficAndLights is at one indent
// (after the switch, so the stuck/brake cases return), and everything from Interp to SetMoveSpeed at two, inside the
// status test (`if (GetStatus() != STATUS_PHYSICS) { ... }`, its `!=` at column 28) rather than after an early return.
// Written either way, or both: the same 648 bytes.
// (steamw, 2026-11-14) Steam's VC10 build (438c50, certain) is this source's VC10 code instruction for instruction but
// for the wobble sums, so the stores, the z order and the link registers above are cl 13's own: Steam keeps RandomSeed
// in one register for both links but adds it to each link TWICE (`lea edx, [eax + ecx]` for x, `add ecx, eax; sar ecx,
// 3` for y), where VC10 shares one sum as cl 13 does. So the two sums differ as expressions in the original. The link
// written first in y, (uint32)/(int32) casts and no int32 cast leave one sum; (uint16) on the y sums splits them with
// `shr` (VC10 33 -> 27 masked, cl 13 24 -> 41), on the x sums with Steam's `sar` but later scheduled (35; cl 13 43);
// `/ 8` and `% 8` add sign fixes.
// (steam3, 2026-11-14) Since solo60's wobble casts below, VC10 compiles this text to Steam's 438c50 exactly (dual.py:
// `VC10 matches Steam`), so it is the re-release's source; cl 13's 13 masked instructions (Interp's fstp, DirVec2's
// operand order) are 1.0's numbering, not a statement. It isn't dual, as the cl 13 side isn't SecuROM's bytes.
// (solo60, 2026-11-14) 648 -> 110 bytes (24 -> 13 masked). The wobble is GetIndex() (cl drops its 0x3ff mask, as
// & 7 and >> 3 & 7 only read the low bits), and the y sums are cast to int32 before the shift: the original's `sar` needs a signed sum, and
// that signed add is a separate expression from the x line's unsigned one, so cl no longer shares it. libGTASA's rows
// for 3062/3064 put the &, - and * at the columns of Android's text, so the cast sits where it adds no characters,
// `(((int32)(Seed + Link.GetIndex()) >> 3) & 7)` for Android's `(int32)(((Seed + Link.GetIndex()) >> 3) & 7)`: with
// it line-diff has no hunk on any wobble line. The DirVec1.x bracket is gone (it now costs 61 bytes). Still off:
// (1) Interp's fstp issues before DirXb's movsx (x87c's note above); (2) DirVec2's sums take the link first (`lea edx,
// [ecx+eax]`, `add ecx, eax`) where the original takes the seed first, and with that the z stores issue early. The
// commute log ranks them by C2 temporaries, link2's tv1097 over the seed's tv1084 (hashes 1240h and f00h); the seed
// first needs its number at 1011-1023 mod 1024 with link2's past the 1024 wrap, about 61-73 temporaries fewer ahead
// of the wobble (two pools of 32?), and nothing natural found gives that. Android's unbracketed Dir lines and Interp
// (the line table's form, like every bracketed Dir line in this file's matched functions) are 912 and 751, and every
// subset of those five bracket pairs is worse than these.
// (asm2, 2026-11-15) The float SetMoveSpeed(0.0f, 0.0f, 0.0f) for either or both CVector(0, 0, 0) calls: no change (13).
void CCarCtrl::UpdateCarOnRails(CVehicle* pVehicle)
{
    float OldDirX, OldDirY, NewDirX, NewDirY, Interp;
    CVector ThingyCoors, ThingySpeed, Result;
    float OldLaneOffset, NewLaneOffset;

    StopCarIfNodesAreInvalid(pVehicle);

    if (pVehicle->AutoPilot.bWaitForValidNodes)
    {
        return;
    }

    switch (pVehicle->AutoPilot.TempAction)
    {
        case CAutoPilot::TEMPACT_WAIT:
        case CAutoPilot::TEMPACT_BRAKE:
            pVehicle->SetMoveSpeed(CVector(0.0f, 0.0f, 0.0f));
            pVehicle->AutoPilot.ModifySpeed(0.0f);

            if (CTimer::GetTimeInMilliseconds() > pVehicle->AutoPilot.TempActionFinish)
            {
                pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_NONE;
                pVehicle->AutoPilot.LastTimeNotStuck = CTimer::GetTimeInMilliseconds();
                pVehicle->AutoPilot.LastTimeMoving = CTimer::GetTimeInMilliseconds();
            }
            break;
        case CAutoPilot::TEMPACT_STUCKINTRAFFIC:
            pVehicle->SetMoveSpeed(CVector(0.0f, 0.0f, 0.0f));
            pVehicle->AutoPilot.ModifySpeed(0.0f);
            break;
        default:
            SlowCarOnRailsDownForTrafficAndLights(pVehicle);

            if (((int64)CTimer::GetTimeInMilliseconds()) >= (pVehicle->AutoPilot.TimeToLeaveLink + pVehicle->AutoPilot.TimeToGetToNextLink))
            {
                PickNextNodeAccordingStrategy(pVehicle);
            }

            if (pVehicle->GetStatus() == STATUS_PHYSICS)
            {
                return;
            }

            // the bracket round the numerator's cast, and no cast on the divisor, are the original's: libGTASA's row 3036
            // has the cast at 20, the subtraction at 53, the divide at 93 and the divisor's load at 95
            Interp = ((float)(CTimer::GetTimeInMilliseconds() - pVehicle->AutoPilot.TimeToLeaveLink)) / pVehicle->AutoPilot.TimeToGetToNextLink;

            OldDirX = DIRB_TO_FLT(ThePaths.FindLinkPointer(pVehicle->AutoPilot.OldLink)->DirXb) * pVehicle->AutoPilot.InvertDirOldLink;
            OldDirY = DIRB_TO_FLT(ThePaths.FindLinkPointer(pVehicle->AutoPilot.OldLink)->DirYb) * pVehicle->AutoPilot.InvertDirOldLink;
            NewDirX = DIRB_TO_FLT(ThePaths.FindLinkPointer(pVehicle->AutoPilot.NewLink)->DirXb) * pVehicle->AutoPilot.InvertDirNewLink;
            NewDirY = DIRB_TO_FLT(ThePaths.FindLinkPointer(pVehicle->AutoPilot.NewLink)->DirYb) * pVehicle->AutoPilot.InvertDirNewLink;

            OldLaneOffset = LANE_WIDTH * (pVehicle->AutoPilot.OldLane + ThePaths.FindLinkPointer(pVehicle->AutoPilot.OldLink)->OneWayLaneOffset());
            NewLaneOffset = LANE_WIDTH * (pVehicle->AutoPilot.NewLane + ThePaths.FindLinkPointer(pVehicle->AutoPilot.NewLink)->OneWayLaneOffset());

            if (pVehicle->GetVehicleType() == VEHICLE_TYPE_BMX)
            {
                OldLaneOffset += BMX_LANE_OFFSET * LANE_WIDTH;
                NewLaneOffset += BMX_LANE_OFFSET * LANE_WIDTH;
            }

            {
                CVector DirVec1, DirVec2;
                // the int32 cast is on the link's index, not on the sum: libGTASA's rows for 3061/3063 put the `+` 49
                // columns before the `&` (21 after RandomSeed's load), which the cast on the index gives and the cast on
                // the sum (42) doesn't. The sum is signed either way, so the y lines keep their `sar`
                DirVec1.x = (((pVehicle->RandomSeed + (int32)pVehicle->AutoPilot.OldLink.GetIndex()) & 7) - 3) * CAR_ON_RAILS_DIR_WOBBLE;
                DirVec1.y = ((((pVehicle->RandomSeed + (int32)pVehicle->AutoPilot.OldLink.GetIndex()) >> 3) & 7) - 3) * CAR_ON_RAILS_DIR_WOBBLE;
                DirVec2.x = (((pVehicle->RandomSeed + (int32)pVehicle->AutoPilot.NewLink.GetIndex()) & 7) - 3) * CAR_ON_RAILS_DIR_WOBBLE;
                DirVec2.y = ((((pVehicle->RandomSeed + (int32)pVehicle->AutoPilot.NewLink.GetIndex()) >> 3) & 7) - 3) * CAR_ON_RAILS_DIR_WOBBLE;
                DirVec1.x += OldDirX;
                DirVec1.y += OldDirY;
                DirVec2.x += NewDirX;
                DirVec2.y += NewDirY;
                DirVec1.z = DirVec2.z = 0.0f;
                DirVec1.Normalise();
                DirVec2.Normalise();

                CCurves::CalcCurvePoint(CVector(ThePaths.FindLinkPointer(pVehicle->AutoPilot.OldLink)->GetCoorsX() + OldLaneOffset * OldDirY,
                                                ThePaths.FindLinkPointer(pVehicle->AutoPilot.OldLink)->GetCoorsY() - OldLaneOffset * OldDirX, 0.0f),
                                        CVector(ThePaths.FindLinkPointer(pVehicle->AutoPilot.NewLink)->GetCoorsX() + NewLaneOffset * NewDirY,
                                                ThePaths.FindLinkPointer(pVehicle->AutoPilot.NewLink)->GetCoorsY() - NewLaneOffset * NewDirX, 0.0f),
                                        DirVec1, DirVec2, Interp, pVehicle->AutoPilot.TimeToGetToNextLink, ThingyCoors, ThingySpeed);
            }

            ThingyCoors.z = 15.0f;

            DragCarToPoint(pVehicle, &ThingyCoors);

            ThingySpeed /= CARCTRL_SPEED_SCALE;

            if (pVehicle->AutoPilot.OldLink != pVehicle->AutoPilot.NewLink)
            {
                pVehicle->SetMoveSpeed(ThingySpeed);
            }
            break;
    }
}

float CCarCtrl::FindMaximumSpeedForThisCarInTraffic(CVehicle* pVehicle)
{
    float MinX, MinY, MaxX, MaxY, MaxSpeed;
    int32 nLeft, nTop, nRight, nBottom;
    int32 LoopX, LoopY;

    if (pVehicle->AutoPilot.DrivingMode == CAutoPilot::DRIVINGMODE_AVOIDCARS || pVehicle->AutoPilot.DrivingMode == CAutoPilot::DRIVINGMODE_PLOUGHTHROUGH ||
        pVehicle->AutoPilot.DrivingMode == CAutoPilot::DRIVINGMODE_AVOIDCARS_OBEYLIGHTS)
    {
        return pVehicle->AutoPilot.CruiseSpeed * pVehicle->AutoPilot.SpeedMultiplier;
    }

    MinX = pVehicle->GetPosition().x - TRAFFIC_SCAN_RANGE;
    MaxX = pVehicle->GetPosition().x + TRAFFIC_SCAN_RANGE;
    MinY = pVehicle->GetPosition().y - TRAFFIC_SCAN_RANGE;
    MaxY = pVehicle->GetPosition().y + TRAFFIC_SCAN_RANGE;

    nLeft = MAX((int32)SECTOR_FROM_COORD(MinX), 0);
    nBottom = MAX((int32)SECTOR_FROM_COORD(MinY), 0);
    nRight = MIN((int32)SECTOR_FROM_COORD(MaxX), NUM_SECTORS_X - 1);
    nTop = MIN((int32)SECTOR_FROM_COORD(MaxY), NUM_SECTORS_Y - 1);

    CWorld::AdvanceCurrentScanCode();

    MaxSpeed = pVehicle->AutoPilot.CruiseSpeed * pVehicle->AutoPilot.SpeedMultiplier;
    for (LoopY = nBottom; LoopY <= nTop; LoopY++)
    {
        for (LoopX = nLeft; LoopX <= nRight; LoopX++)
        {
            CRepeatSector& rsector = CWorld::GetRepeatSector(LoopX, LoopY);

            if (pVehicle->AutoPilot.DrivingMode != CAutoPilot::DRIVINGMODE_AVOIDCARS_STOPFORPEDS_OBEYLIGHTS)
            {
                SlowCarDownForCarsSectorList(rsector.GetOverlapVehiclePtrList(), pVehicle, MinX, MinY, MaxX, MaxY, &MaxSpeed,
                                             pVehicle->AutoPilot.CruiseSpeed * pVehicle->AutoPilot.SpeedMultiplier);
            }
            SlowCarDownForPedsSectorList(rsector.GetOverlapPedPtrList(), pVehicle, MinX, MinY, MaxX, MaxY, &MaxSpeed,
                                         pVehicle->AutoPilot.CruiseSpeed * pVehicle->AutoPilot.SpeedMultiplier);
            SlowCarDownForObjectsSectorList(rsector.GetOverlapObjectPtrList(), pVehicle, MinX, MinY, MaxX, MaxY, &MaxSpeed,
                                            pVehicle->AutoPilot.CruiseSpeed * pVehicle->AutoPilot.SpeedMultiplier);
        }
    }

    pVehicle->m_nVehicleFlags.bWarnedPeds = true;

    if (pVehicle->AutoPilot.DrivingMode == CAutoPilot::DRIVINGMODE_STOPFORCARS || pVehicle->AutoPilot.DrivingMode == CAutoPilot::DRIVINGMODE_STOPFORCARS_IGNORELIGHTS)
    {
        return MaxSpeed;
    }
    else
    {
        return (MaxSpeed + pVehicle->AutoPilot.CruiseSpeed * pVehicle->AutoPilot.SpeedMultiplier) * 0.5f;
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

void CCarCtrl::SlowCarOnRailsDownForTrafficAndLights(CVehicle* pVehicle)
{
    float MaxSpeed;

    if (!((CTimer::m_FrameCounter + pVehicle->RandomSeed) & 3))
    {
        if (CTrafficLights::ShouldCarStopForLight(pVehicle, false) || CTrafficLights::ShouldCarStopForBridge(pVehicle))
        {
            CCarAI::CarHasReasonToStop(pVehicle);
            pVehicle->AutoPilot.MaxSpeedBuffer = 0.0f;
        }
        else
        {
            pVehicle->AutoPilot.MaxSpeedBuffer = FindMaximumSpeedForThisCarInTraffic(pVehicle);
        }
    }
    MaxSpeed = pVehicle->AutoPilot.MaxSpeedBuffer;

    if (MaxSpeed < pVehicle->AutoPilot.ActualSpeed)
    {
        if (pVehicle->AutoPilot.ActualSpeed == 0.0f)
        {
            return;
        }
        if (pVehicle->AutoPilot.ActualSpeed < CAR_ON_RAILS_STOP_SPEED)
        {
            // this build tests for 0 a second time here (434832)
            if (pVehicle->AutoPilot.ActualSpeed != 0.0f)
            {
                pVehicle->AutoPilot.ModifySpeed(0.0f);
            }
        }
        else
        {
            pVehicle->AutoPilot.ModifySpeed(MAX(pVehicle->AutoPilot.ActualSpeed - CAR_ON_RAILS_DECELERATION * CTimer::GetTimeStep(), MaxSpeed));
        }
    }
    else if (MaxSpeed > pVehicle->AutoPilot.ActualSpeed)
    {
        pVehicle->AutoPilot.ModifySpeed(MIN(pVehicle->AutoPilot.ActualSpeed + CAR_ON_RAILS_ACCELERATION * CTimer::GetTimeStep(), MaxSpeed));
    }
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

void CCarCtrl::SlowCarDownForCarsSectorList(CPtrList& list, CVehicle* pVehicle, float MinX, float MinY, float MaxX, float MaxY, float* pMaxSpeed, float OriginalMaxSpeed)
{
    CPtrNode* pNode = list.GetHeadPtr();

    while (pNode)
    {
        CEntity* pEntity = (CEntity*)pNode->GetPtr();
        pNode = pNode->GetNextPtr();

        if (pEntity == pVehicle)
        {
            continue;
        }

        if (pEntity->GetScanCode() != CWorld::GetCurrentScanCode() && pEntity->GetUsesCollision())
        {
            pEntity->SetScanCode(CWorld::GetCurrentScanCode());

            CVector centre = pEntity->GetBoundCentre();

            if (centre.x > MinX && centre.x < MaxX && centre.y > MinY && centre.y < MaxY && ABS(centre.z - pVehicle->GetPosition().z) < SLOW_DOWN_MAX_Z_DIFF)
            {
                float DistAhead = CCollision::DistAlongLine2D(pVehicle->GetPosition().x, pVehicle->GetPosition().y, pVehicle->m_pMat->GetForward().x,
                                                              pVehicle->m_pMat->GetForward().y, centre.x, centre.y);
                float OurHeight = pVehicle->GetPosition().z + DistAhead * pVehicle->GetForward().z;

                if (ABS(centre.z - OurHeight) < CARCTRL_SAME_LEVEL_HEIGHT)
                {
                    SlowCarDownForOtherCar(pEntity, pVehicle, pMaxSpeed, OriginalMaxSpeed);
                }
            }
        }
    }
}

void CCarCtrl::SlowCarDownForOtherCar(CEntity* pEntity, CVehicle* pVehicle, float* pMaxSpeed, float OriginalMaxSpeed)
{
    float Length, DotPr;
    float OurCarDX, OurCarDY, HisCarDX, HisCarDY;
    float CollisionT, CollisionT2;
    CVector OurFront, HisFront;

    OurFront.x = pVehicle->GetMatrix().xy;
    OurFront.y = pVehicle->GetMatrix().yy;
    Length = CMaths::Sqrt(OurFront.x * OurFront.x + OurFront.y * OurFront.y);

    if (Length != 0.0f)
    {
        OurFront.x /= Length;
        OurFront.y /= Length;
    }
    else
    {
        OurFront.x = 1.0f;
    }

    DotPr = (pEntity->GetPosition().x - pVehicle->GetPosition().x) * OurFront.x + (pEntity->GetPosition().y - pVehicle->GetPosition().y) * OurFront.y;

    // Only cars ahead of us matter
    if (DotPr < 0.0f)
        return;

    OurFront.z = 0.0f;
    HisCarDX = ((CPhysical*)pEntity)->m_vecMoveSpeed.x * CARCTRL_SPEED_SCALE;
    HisCarDY = ((CPhysical*)pEntity)->m_vecMoveSpeed.y * CARCTRL_SPEED_SCALE;

    OurCarDX = OurFront.x * OriginalMaxSpeed;
    OurCarDY = OurFront.y * OriginalMaxSpeed;

    HisFront = CVector(pEntity->GetMatrix().GetForward().x, pEntity->GetMatrix().GetForward().y, 0.0f);
    Length = CMaths::Sqrt(HisFront.x * HisFront.x + HisFront.y * HisFront.y);
    if (Length != 0.0f)
    {
        HisFront.x /= Length;
        HisFront.y /= Length;
    }
    else
    {
        HisFront.x = 1.0f;
    }

    float DeltaSpeedX = HisCarDX - OurCarDX;
    float DeltaSpeedY = HisCarDY - OurCarDY;

    CollisionT = TestCollisionBetween2MovingRects_OnlyFrontBumper((CVehicle*)pEntity, pVehicle, DeltaSpeedX, DeltaSpeedY, &OurFront, &HisFront);
    CollisionT2 = TestCollisionBetween2MovingRects(pVehicle, (CVehicle*)pEntity, -DeltaSpeedX, -DeltaSpeedY, &HisFront, &OurFront);
    CollisionT = MIN(CollisionT, CollisionT2);

    if (CollisionT >= 0.0f && CollisionT < CAR_COLLISION_SLOW_TIME)
    {
        pVehicle->AutoPilot.SlowingDownForCar = true;
        pVehicle->AutoPilot.pObstructingEntity = pEntity;
        REGISTER_REFERENCE(pEntity, &pVehicle->AutoPilot.pObstructingEntity);

        if (CollisionT < 1.0f / OriginalMaxSpeed)
        {
            *pMaxSpeed = 0.0f;
        }
        else if (CollisionT < 3.0f / OriginalMaxSpeed)
        {
            *pMaxSpeed = MIN(*pMaxSpeed, 1.0f);
        }
        else
        {
            CollisionT = MAX(0.0f, (CollisionT - 0.2f) * (1.0f / 1.3f));
            *pMaxSpeed = MIN(*pMaxSpeed, CollisionT * OriginalMaxSpeed);
        }
    }

    if (CollisionT >= 0.0f && CollisionT < 0.5f)
    {
        if (pEntity->GetIsTypeVehicle())
        {
            if (CTimer::GetTimeInMilliseconds() - pVehicle->AutoPilot.LastTimeMoving > CAR_JAM_TIME &&
                CTimer::GetTimeInMilliseconds() - ((CVehicle*)pEntity)->AutoPilot.LastTimeMoving > CAR_JAM_TIME)
            {
                DotPr = pVehicle->GetMatrix().GetForward().x * pEntity->GetMatrix().GetForward().x + pVehicle->GetMatrix().GetForward().y * pEntity->GetMatrix().GetForward().y;

                if (pEntity != FindPlayerVehicle() && DotPr < -0.5f && pVehicle < pEntity)
                {
                    *pMaxSpeed = MAX(*pMaxSpeed, OriginalMaxSpeed * 0.2f);

                    if (pVehicle->GetStatus() == STATUS_SIMPLE)
                    {
                        SwitchVehicleToRealPhysics(pVehicle);
                    }
                    pVehicle->AutoPilot.DrivingMode = CAutoPilot::DRIVINGMODE_AVOIDCARS;
                    pVehicle->AutoPilot.TempActionFinish = CTimer::GetTimeInMilliseconds() + CAR_JAM_AVOID_TIME;
                }
            }
        }
    }
}

// The fraction of the next step at which his two front corners first come inside our bounding box, 1 when they don't.
// The four "too late" arms (a crossing after this step) only set the minimum: the binary neither stores nor reloads
// the maximum there, which is 1 already, where the four "moving away" arms set both. Android's text sets both in all
// eight, which its compiler can't tell apart (2026-11-13-0622).
float CCarCtrl::TestCollisionBetween2MovingRects(CVehicle* pHis, CVehicle* pOurs, float HisSpeedX, float HisSpeedY, CVector* pOurFront, CVector* pHisFront)
{
    float ReturnVal, ChangeInDist, DistFromCentralLine;
    int16 HisPoints;
    CVector LineStart;
    float MinVal1, MaxVal1, MinVal2, MaxVal2;
    float CrossVal, MinVal;

    float HisCarX = pHis->GetPosition().x - pOurs->GetPosition().x;
    float HisCarY = pHis->GetPosition().y - pOurs->GetPosition().y;

    float OurBBHalfLengthPos = CModelInfo::GetColModel(pOurs->GetModelIndex()).GetBoundBoxMax().y;
    float OurBBHalfWidth = CModelInfo::GetColModel(pOurs->GetModelIndex()).GetBoundBoxMax().x;
    float OurBBHalfLengthNeg = -CModelInfo::GetColModel(pOurs->GetModelIndex()).GetBoundBoxMin().y;
    float HisBBHalfLengthPos = CModelInfo::GetColModel(pHis->GetModelIndex()).GetBoundBoxMax().y;
    float HisBBHalfWidth = CModelInfo::GetColModel(pHis->GetModelIndex()).GetBoundBoxMax().x;
    float HisBBHalfLengthNeg = -CModelInfo::GetColModel(pHis->GetModelIndex()).GetBoundBoxMin().y;
    float OurCarX = pOurs->GetPosition().x;
    float OurCarY = pOurs->GetPosition().y;

    // Set here, ahead of the loop (libGTASA has no rows from the bounding boxes' lines to the loop's): initialised at
    // its declaration, as Android has it, cl loads the 1.0f ahead of the prologue
    ReturnVal = 1.0f;
    for (HisPoints = 0; HisPoints < 2; HisPoints++)
    {
        switch (HisPoints)
        {
            case 0:
                LineStart.x = HisCarX + HisBBHalfLengthPos * pHisFront->x + HisBBHalfWidth * pHisFront->y;
                LineStart.y = HisCarY + HisBBHalfLengthPos * pHisFront->y - HisBBHalfWidth * pHisFront->x;
                break;
            case 1:
                LineStart.x = HisCarX + HisBBHalfLengthPos * pHisFront->x - HisBBHalfWidth * pHisFront->y;
                LineStart.y = HisCarY + HisBBHalfLengthPos * pHisFront->y + HisBBHalfWidth * pHisFront->x;
                break;
        }

        MinVal1 = 0.0f;
        MaxVal1 = 1.0f;

        // sideways
        DistFromCentralLine = LineStart.x * pOurFront->y - LineStart.y * pOurFront->x;
        ChangeInDist = HisSpeedX * pOurFront->y - HisSpeedY * pOurFront->x;

        if (DistFromCentralLine > OurBBHalfWidth)
        {
            if (ChangeInDist < 0.0f)
            {
                CrossVal = -(DistFromCentralLine - OurBBHalfWidth) / ChangeInDist;
                if (CrossVal < 1.0f)
                {
                    MinVal1 = CrossVal;
                    CrossVal = MinVal1 - (2.0f * OurBBHalfWidth) / ChangeInDist;
                    if (CrossVal < 1.0f)
                        MaxVal1 = CrossVal;
                }
                else
                {
                    MinVal1 = 1.0f;
                }
            }
            else
            {
                MinVal1 = 1.0f;
                MaxVal1 = 1.0f;
            }
        }
        else if (DistFromCentralLine < -OurBBHalfWidth)
        {
            if (ChangeInDist > 0.0f)
            {
                CrossVal = -(DistFromCentralLine + OurBBHalfWidth) / ChangeInDist;
                if (CrossVal < 1.0f)
                {
                    MinVal1 = CrossVal;
                    CrossVal = MinVal1 + (2.0f * OurBBHalfWidth) / ChangeInDist;
                    if (CrossVal < 1.0f)
                        MaxVal1 = CrossVal;
                }
                else
                {
                    MinVal1 = 1.0f;
                }
            }
            else
            {
                MinVal1 = 1.0f;
                MaxVal1 = 1.0f;
            }
        }
        else
        {
            if (ChangeInDist > 0.0f)
            {
                CrossVal = (OurBBHalfWidth - DistFromCentralLine) / ChangeInDist;
                MaxVal1 = CrossVal;
            }
            else if (ChangeInDist < 0.0f)
            {
                CrossVal = -(DistFromCentralLine + OurBBHalfWidth) / ChangeInDist;
                MaxVal1 = CrossVal;
            }
        }

        MinVal2 = 0.0f;
        MaxVal2 = 1.0f;

        // lengthways
        DistFromCentralLine = LineStart.x * pOurFront->x + LineStart.y * pOurFront->y;
        ChangeInDist = HisSpeedX * pOurFront->x + HisSpeedY * pOurFront->y;

        if (DistFromCentralLine > OurBBHalfLengthPos)
        {
            if (ChangeInDist < 0.0f)
            {
                CrossVal = -(DistFromCentralLine - OurBBHalfLengthPos) / ChangeInDist;
                if (CrossVal < 1.0f)
                {
                    MinVal2 = CrossVal;
                    CrossVal = MinVal2 - (OurBBHalfLengthPos + OurBBHalfLengthNeg) / ChangeInDist;
                    if (CrossVal < 1.0f)
                        MaxVal2 = CrossVal;
                }
                else
                {
                    MinVal2 = 1.0f;
                }
            }
            else
            {
                MinVal2 = 1.0f;
                MaxVal2 = 1.0f;
            }
        }
        else if (DistFromCentralLine < -OurBBHalfLengthNeg)
        {
            if (ChangeInDist > 0.0f)
            {
                CrossVal = -(DistFromCentralLine + OurBBHalfLengthNeg) / ChangeInDist;
                if (CrossVal < 1.0f)
                {
                    MinVal2 = CrossVal;
                    CrossVal = MinVal2 + (OurBBHalfLengthPos + OurBBHalfLengthNeg) / ChangeInDist;
                    if (CrossVal < 1.0f)
                        MaxVal2 = CrossVal;
                }
                else
                {
                    MinVal2 = 1.0f;
                }
            }
            else
            {
                MinVal2 = 1.0f;
                MaxVal2 = 1.0f;
            }
        }
        else
        {
            if (ChangeInDist > 0.0f)
            {
                CrossVal = (OurBBHalfLengthPos - DistFromCentralLine) / ChangeInDist;
                MaxVal2 = CrossVal;
            }
            else if (ChangeInDist < 0.0f)
            {
                CrossVal = -(DistFromCentralLine + OurBBHalfLengthNeg) / ChangeInDist;
                MaxVal2 = CrossVal;
            }
        }

        MinVal = MAX(MinVal1, MinVal2);
        if (MinVal < MaxVal1 && MinVal < MaxVal2)
        {
            ReturnVal = MIN(ReturnVal, MinVal);
        }
    }

    return ReturnVal;
}

// The fraction of the next step at which one of his four corners first crosses our front bumper, 1 when none does
float CCarCtrl::TestCollisionBetween2MovingRects_OnlyFrontBumper(CVehicle* pHis, CVehicle* pOurs, float HisSpeedX, float HisSpeedY, CVector* pOurFront, CVector* pHisFront)
{
    float ReturnVal;
    int16 HisPoints;
    CVector LineStart;

    float HisCarX = pHis->GetPosition().x;
    float HisCarY = pHis->GetPosition().y;

    float OurBBHalfLengthPos = CModelInfo::GetColModel(pOurs->GetModelIndex()).GetBoundBoxMax().y;
    float OurBBHalfWidth = CModelInfo::GetColModel(pOurs->GetModelIndex()).GetBoundBoxMax().x;
    float OurBBHalfLengthNeg = -CModelInfo::GetColModel(pOurs->GetModelIndex()).GetBoundBoxMin().y;
    float HisBBHalfLengthPos = CModelInfo::GetColModel(pHis->GetModelIndex()).GetBoundBoxMax().y;
    float HisBBHalfWidth = CModelInfo::GetColModel(pHis->GetModelIndex()).GetBoundBoxMax().x;
    float HisBBHalfLengthNeg = -CModelInfo::GetColModel(pHis->GetModelIndex()).GetBoundBoxMin().y;
    float OurCarX = pOurs->GetPosition().x;
    float OurCarY = pOurs->GetPosition().y;
    ReturnVal = 1.0f; // set at its declaration in Android; this build stores it here, after the positions

    for (HisPoints = 0; HisPoints < 4; HisPoints++)
    {
        switch (HisPoints)
        {
            case 0:
                LineStart.x = HisCarX + HisBBHalfLengthPos * pHisFront->x + HisBBHalfWidth * pHisFront->y;
                LineStart.y = HisCarY + HisBBHalfLengthPos * pHisFront->y - HisBBHalfWidth * pHisFront->x;
                break;
            case 1:
                LineStart.x = HisCarX + HisBBHalfLengthPos * pHisFront->x - HisBBHalfWidth * pHisFront->y;
                LineStart.y = HisCarY + HisBBHalfLengthPos * pHisFront->y + HisBBHalfWidth * pHisFront->x;
                break;
            case 2:
                LineStart.x = HisCarX - HisBBHalfLengthNeg * pHisFront->x + HisBBHalfWidth * pHisFront->y;
                LineStart.y = HisCarY - HisBBHalfLengthNeg * pHisFront->y - HisBBHalfWidth * pHisFront->x;
                break;
            case 3:
                LineStart.x = HisCarX - HisBBHalfLengthNeg * pHisFront->x - HisBBHalfWidth * pHisFront->y;
                LineStart.y = HisCarY - HisBBHalfLengthNeg * pHisFront->y + HisBBHalfWidth * pHisFront->x;
                break;
        }

        CVector Bumper1, Bumper2, BumperNormal;
        Bumper1.x = OurCarX + OurBBHalfLengthPos * pOurFront->x + OurBBHalfWidth * pOurFront->y;
        Bumper1.y = OurCarY + OurBBHalfLengthPos * pOurFront->y - OurBBHalfWidth * pOurFront->x;
        Bumper2.x = OurCarX + OurBBHalfLengthPos * pOurFront->x - OurBBHalfWidth * pOurFront->y;
        Bumper2.y = OurCarY + OurBBHalfLengthPos * pOurFront->y + OurBBHalfWidth * pOurFront->x;
        BumperNormal.x = pOurFront->x; // Android copies the whole vector; this build doesn't copy z
        BumperNormal.y = pOurFront->y;

        CVector LineEnd = LineStart + CVector(HisSpeedX, HisSpeedY, 0.0f);

        float DotProduct1 = (LineStart.x - Bumper1.x) * BumperNormal.x + (LineStart.y - Bumper1.y) * BumperNormal.y;
        float DotProduct2 = (LineEnd.x - Bumper1.x) * BumperNormal.x + (LineEnd.y - Bumper1.y) * BumperNormal.y;

        if (DotProduct1 > 0.0f && DotProduct2 < 0.0f)
        {
            float TempDot1 = (Bumper1.x - LineStart.x) * HisSpeedY - (Bumper1.y - LineStart.y) * HisSpeedX;
            float TempDot2 = (Bumper2.x - LineStart.x) * HisSpeedY - (Bumper2.y - LineStart.y) * HisSpeedX;

            if (TempDot1 * TempDot2 < 0.0f)
            {
                float CollTime = DotProduct1 / (DotProduct1 - DotProduct2);
                ReturnVal = MIN(ReturnVal, CollTime);
            }
        }
    }

    return ReturnVal;
}

void CCarCtrl::SlowCarDownForObjectsSectorList(CPtrList& list, CVehicle* pVehicle, float MinX, float MinY, float MaxX, float MaxY, float* pMaxSpeed, float OriginalMaxSpeed)
{
    CPtrNode* pNode = list.GetHeadPtr();

    while (pNode)
    {
        CEntity* pEntity = (CEntity*)pNode->GetPtr();
        pNode = pNode->GetNextPtr();

        if (pEntity->GetScanCode() != CWorld::GetCurrentScanCode())
        {
            pEntity->SetScanCode(CWorld::GetCurrentScanCode());

            if (pEntity->GetModelIndex() == MI_ROADWORKBARRIER1 || pEntity->GetModelIndex() == MI_ROADBLOCKFUCKEDCAR1 || pEntity->GetModelIndex() == MI_ROADBLOCKFUCKEDCAR2)
            {
                CVector centre = pEntity->GetBoundCentre();

                if (centre.x > MinX && centre.x < MaxX && centre.y > MinY && centre.y < MaxY && CMaths::Abs(centre.z - pVehicle->GetPosition().z) < SLOW_DOWN_MAX_Z_DIFF)
                {
                    float DistAhead = CCollision::DistAlongLine2D(pVehicle->GetPosition().x, pVehicle->GetPosition().y, pVehicle->m_pMat->GetForward().x,
                                                                  pVehicle->m_pMat->GetForward().y, centre.x, centre.y);
                    float OurHeight = pVehicle->GetPosition().z + DistAhead * pVehicle->GetForward().z;

                    if (ABS(centre.z - OurHeight) < CARCTRL_SAME_LEVEL_HEIGHT)
                    {
                        SlowCarDownForObject(pEntity, pVehicle, pMaxSpeed, OriginalMaxSpeed);
                    }
                }
            }
        }
    }
}

void CCarCtrl::SlowCarDownForObject(CEntity* pEntity, CVehicle* pVehicle, float* pMaxSpeed, float OriginalMaxSpeed)
{
    CVector Diff = pEntity->GetPosition() - pVehicle->GetPosition();
    float Forward = DotProduct(Diff, pVehicle->m_pMat->GetForward());

    if (Forward > 0.0f && Forward < OBJECT_SLOW_DOWN_DIST)
    {
        float Side = DotProduct(pVehicle->m_pMat->GetRight(), Diff);

        if (CMaths::Abs(Side) < pEntity->GetBoundRadius() + CModelInfo::GetColModel(pVehicle->GetModelIndex()).GetBoundBoxMax().x)
        {
            if (Forward < OBJECT_STOP_DIST)
            {
                *pMaxSpeed = 0.0f;
            }
            else
            {
                *pMaxSpeed = CMaths::Min(*pMaxSpeed, OriginalMaxSpeed * (1.0f - (Forward - OBJECT_STOP_DIST) / OBJECT_SLOW_DOWN_RANGE));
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

bool CCarCtrl::PickNextNodeAccordingStrategy(CVehicle* pVehicle)
{
    pVehicle->AutoPilot.SpeedFromNodes = ThePaths.FindNodePointer(pVehicle->AutoPilot.NewNode)->Speed;
    switch (ThePaths.FindNodePointer(pVehicle->AutoPilot.NewNode)->SpecialFunction)
    {
        case CPathNode::SPECIAL_DRIVE_THROUGH:
        case CPathNode::SPECIAL_DRIVE_THROUGH_WINDOW:
            pVehicle->AutoPilot.SpeedFromNodes = -1;
            break;
    }

    // sa-mp: no chasing or path missions
    PickNextNodeRandomly(pVehicle);
    return false;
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

// Unlike Android's: no player-car test before switching a turning car to real physics, the first loop passes
// bGoingIntoOneWayStreet to IsThisAnAppropriateNode, the second and third loops don't call FindPathDirection, and the
// lane change and clamps sit in an `if (LanesToChooseFrom >= 0)` block, as in PickNextNodeToChaseCar. The lane change
// is an if/else (the original has an `inc al` and a `dec al` arm, 42e978), and the traffic flags are cleared ahead of
// `TempLink =` in all three loops, where libGTASA's rows leave two lines after FindPathDirection (5121-5123,
// 5158-5160, 5193-5195). The rows also give the operand orders of the Node1 tests (pathfind.h's operator== has its
// `this` at the link's ldrh) and of `FromNode != NewNode`. The found link stays in TempLink after the break (one
// variable from the loops to the tail: TempLink's slot [esp+58h] reloaded into bp), where Android copies it to
// FoundNewLink in each success block; FoundNewLink is Android's declaration, unused here but still counted.
void CCarCtrl::PickNextNodeRandomly(CVehicle* pVehicle)
{
    int32 Loop;
    CNodeAddress CurrNode, FromNode;
    CLinkAddress TempLink, FoundNewLink;
    int32 Neighbours, RandomNeighbour, LanesToChooseFrom;
    float NewDirX, NewDirY, OldDirX, OldDirY;
    uint8 AllowedDirs, PathDirection;
    bool bComingOutOfOneWayStreet, bSharpTurn, bGoingIntoOneWayStreet, GoingAgainstTraffic;
    float OldLaneOffset, NewLaneOffset;
    // Named limits (fmb, 2026-11-24; was FAKEMATCH #3014's five locals the DWARF doesn't have): five more symbols
    // here move the long-link test's GetCoors().y fields up a pool, so its sum takes the x term first, as the original
    // does (5 to 13 match, 0 to 4 don't)
    const int32 MinLanesForTurnsOnly = 3;    // from three lanes up the middle ones don't turn
    const int32 DeliveryWaitTime = 10000;    // ms at a deliveries node
    const float LongLinkSqr = 16.0f * 16.0f; // links longer than 16 change lanes now and then
    const int32 MinLaneChangeCounter = 4;
    const int32 MinTimeToGetToNextLink = 10; // ms

    bComingOutOfOneWayStreet = false;
    if (pVehicle->ForcedRandomSeed)
        CGeneral::SetRandomSeed(pVehicle->ForcedRandomSeed);

    if (!ThePaths.IsRegionLoaded(pVehicle->AutoPilot.OldNode) || !ThePaths.IsRegionLoaded(pVehicle->AutoPilot.NewNode) || !ThePaths.IsRegionLoaded(pVehicle->AutoPilot.NewLink))
    {
        return;
    }

    FromNode = pVehicle->AutoPilot.OldNode;
    CurrNode = pVehicle->AutoPilot.NewNode;

    Neighbours = ThePaths.FindNodePointer(CurrNode)->NumberAdjNodes;

    // are we coming out of a one way street? and how many lanes does the link we're on have?
    if (ThePaths.FindLinkPointer(pVehicle->AutoPilot.NewLink)->Node1 == CurrNode)
    {
        LanesToChooseFrom = ThePaths.FindLinkPointer(pVehicle->AutoPilot.NewLink)->LanesTo;
        if (ThePaths.FindLinkPointer(pVehicle->AutoPilot.NewLink)->LanesFro == 0)
            bComingOutOfOneWayStreet = true;
    }
    else
    {
        LanesToChooseFrom = ThePaths.FindLinkPointer(pVehicle->AutoPilot.NewLink)->LanesFro;
        if (ThePaths.FindLinkPointer(pVehicle->AutoPilot.NewLink)->LanesTo == 0)
            bComingOutOfOneWayStreet = true;
    }

    // the directions we can go in depend on the lane we're in: the innermost lane (0) may turn left, the outermost
    // one right, and straight on is allowed on roads of up to two lanes, from a middle lane or when neither turn is
    AllowedDirs = 0;
    if (pVehicle->AutoPilot.NewLane == 0)
        AllowedDirs |= PATHDIR_LEFT;
    if (pVehicle->AutoPilot.NewLane == LanesToChooseFrom - 1)
        AllowedDirs |= PATHDIR_RIGHT;
    if (LanesToChooseFrom < MinLanesForTurnsOnly || AllowedDirs == 0)
        AllowedDirs |= PATHDIR_STRAIGHT;

    pVehicle->AutoPilot.VeryOldNode = pVehicle->AutoPilot.OldNode;
    pVehicle->AutoPilot.OldNode = pVehicle->AutoPilot.NewNode;

    if (ThisVehicleShouldTryNotToTurn(pVehicle))
        AllowedDirs = PATHDIR_STRAIGHT;

    InitSequence(Neighbours);

    bool bHappyWithNode = false;

    // first try: a node in an allowed direction that doesn't take us the wrong way down a one way street
    for (Loop = 0; Loop < Neighbours; Loop++)
    {
        RandomNeighbour = FindSequenceElement(Loop);
        pVehicle->AutoPilot.NewNode = ThePaths.pAdjacentNodes[CurrNode.GetRegion()][ThePaths.FindNodePointer(CurrNode)->IndexAdjacentNodes + RandomNeighbour];

        if (!ThePaths.IsRegionLoaded(pVehicle->AutoPilot.NewNode))
            continue;

        PathDirection = FindPathDirection(FromNode, pVehicle->AutoPilot.OldNode, pVehicle->AutoPilot.NewNode, &bSharpTurn);

        // Accepted as readable (maintainer, 2026-11-24; was FAKEMATCH #3014).
        // the clears the other way round from Android's text (the stores' order at 42e103)
        GoingAgainstTraffic = false;
        bGoingIntoOneWayStreet = false;
        TempLink = ThePaths.pAdjacentLinks[CurrNode.GetRegion()][ThePaths.FindNodePointer(CurrNode)->IndexAdjacentNodes + RandomNeighbour];

        if (ThePaths.IsRegionLoaded(TempLink))
        {
            if (pVehicle->GetStatus() != STATUS_SIMPLE || !bSharpTurn)
            {
                if (ThePaths.FindLinkPointer(TempLink)->Node1 == CurrNode)
                {
                    if (ThePaths.FindLinkPointer(TempLink)->LanesFro == 0)
                        GoingAgainstTraffic = true;
                    if (ThePaths.FindLinkPointer(TempLink)->LanesTo == 0)
                        bGoingIntoOneWayStreet = true;
                }
                else
                {
                    if (ThePaths.FindLinkPointer(TempLink)->LanesTo == 0)
                        GoingAgainstTraffic = true;
                    if (ThePaths.FindLinkPointer(TempLink)->LanesFro == 0)
                        bGoingIntoOneWayStreet = true;
                }

                if (IsThisAnAppropriateNode(pVehicle, FromNode, CurrNode, pVehicle->AutoPilot.NewNode, GoingAgainstTraffic, bGoingIntoOneWayStreet) &&
                    (PathDirection & AllowedDirs) && (!bComingOutOfOneWayStreet || !bGoingIntoOneWayStreet))
                {
                    bHappyWithNode = true;
                    break;
                }
            }
        }
    }

    if (!bHappyWithNode)
        // second try: any node that doesn't take us back or against the traffic, avoiding switched off nodes
        for (Loop = 0; Loop < Neighbours; Loop++)
        {
            RandomNeighbour = FindSequenceElement(Loop);
            pVehicle->AutoPilot.NewNode = ThePaths.pAdjacentNodes[CurrNode.GetRegion()][ThePaths.FindNodePointer(CurrNode)->IndexAdjacentNodes + RandomNeighbour];

            if (!ThePaths.IsRegionLoaded(pVehicle->AutoPilot.NewNode))
                continue;

            bGoingIntoOneWayStreet = false;
            GoingAgainstTraffic = false;
            TempLink = ThePaths.pAdjacentLinks[CurrNode.GetRegion()][ThePaths.FindNodePointer(CurrNode)->IndexAdjacentNodes + RandomNeighbour];

            if (ThePaths.IsRegionLoaded(TempLink))
            {
                if (ThePaths.FindLinkPointer(TempLink)->Node1 == CurrNode)
                {
                    if (ThePaths.FindLinkPointer(TempLink)->LanesFro == 0)
                        GoingAgainstTraffic = true;
                }
                else
                {
                    if (ThePaths.FindLinkPointer(TempLink)->LanesTo == 0)
                        GoingAgainstTraffic = true;
                }

                if (FromNode != pVehicle->AutoPilot.NewNode && !GoingAgainstTraffic &&
                    (!ThePaths.FindNodePointer(pVehicle->AutoPilot.NewNode)->SwitchedOff || ThePaths.FindNodePointer(FromNode)->SwitchedOff))
                {
                    bHappyWithNode = true;
                    break;
                }
            }
        }

    if (!bHappyWithNode)
        // third try: any node that doesn't take us back or against the traffic
        for (Loop = 0; Loop < Neighbours; Loop++)
        {
            RandomNeighbour = FindSequenceElement(Loop);
            pVehicle->AutoPilot.NewNode = ThePaths.pAdjacentNodes[CurrNode.GetRegion()][ThePaths.FindNodePointer(CurrNode)->IndexAdjacentNodes + RandomNeighbour];

            if (ThePaths.IsRegionLoaded(pVehicle->AutoPilot.NewNode))
            {
                bGoingIntoOneWayStreet = false;
                GoingAgainstTraffic = false;
                TempLink = ThePaths.pAdjacentLinks[CurrNode.GetRegion()][ThePaths.FindNodePointer(CurrNode)->IndexAdjacentNodes + RandomNeighbour];

                if (ThePaths.IsRegionLoaded(TempLink))
                {
                    if (ThePaths.FindLinkPointer(TempLink)->Node1 == CurrNode)
                    {
                        if (ThePaths.FindLinkPointer(TempLink)->LanesFro == 0)
                            GoingAgainstTraffic = true;
                    }
                    else
                    {
                        if (ThePaths.FindLinkPointer(TempLink)->LanesTo == 0)
                            GoingAgainstTraffic = true;
                    }

                    if (FromNode != pVehicle->AutoPilot.NewNode && !GoingAgainstTraffic)
                    {
                        bHappyWithNode = true;
                        break;
                    }
                }
            }
        }

    if (!bHappyWithNode)
    {
        // nowhere to go: turn around
        pVehicle->AutoPilot.NewNode = FromNode;
        TempLink = pVehicle->AutoPilot.NewLink;
    }

    // turning around: switch to real physics
    if (FromNode == pVehicle->AutoPilot.NewNode && pVehicle->GetStatus() != STATUS_PHYSICS)
        SwitchVehicleToRealPhysics(pVehicle);

    switch (ThePaths.FindNodePointer(pVehicle->AutoPilot.NewNode)->SpecialFunction)
    {
        case CPathNode::SPECIAL_PARKING_PARALLEL:
            SwitchVehicleToRealPhysics(pVehicle);
            pVehicle->AutoPilot.DrivingMode = CAutoPilot::DRIVINGMODE_STOPFORCARS;
            pVehicle->AutoPilot.Mission = CAutoPilot::MISSION_PARK_PARALLEL;
            break;
        case CPathNode::SPECIAL_PARKING_PERPENDICULAR:
            SwitchVehicleToRealPhysics(pVehicle);
            pVehicle->AutoPilot.DrivingMode = CAutoPilot::DRIVINGMODE_STOPFORCARS;
            pVehicle->AutoPilot.Mission = CAutoPilot::MISSION_PARK_PERPENDICULAR;
            break;
        case CPathNode::SPECIAL_DELIVERIES_UNLOAD:
            pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_WAIT;
            pVehicle->AutoPilot.TempActionFinish = CTimer::GetTimeInMilliseconds() + DeliveryWaitTime;
            if (pVehicle->GetStatus() == STATUS_SIMPLE)
            {
                pVehicle->AutoPilot.ModifySpeed(0.0f);
            }
            break;
    }

    if (ThePaths.FindNodePointer(pVehicle->AutoPilot.OldNode)->SpecialFunction == CPathNode::SPECIAL_DRIVE_THROUGH_WINDOW)
    {
        // stop at the drive through window (not mission cars)
        if (pVehicle->GetVehicleCreatedBy() != MISSION_VEHICLE)
        {
            pVehicle->AutoPilot.TempAction = CAutoPilot::TEMPACT_WAIT;
            pVehicle->AutoPilot.TempActionFinish = CTimer::GetTimeInMilliseconds() + DRIVE_THROUGH_WINDOW_WAIT_TIME;
            if (pVehicle->GetStatus() == STATUS_SIMPLE)
            {
                pVehicle->AutoPilot.ModifySpeed(0.0f);
            }
        }
    }

    // written out, not +=: the add takes TimeToGetToNextLink first (loaded second), as in the original
    pVehicle->AutoPilot.TimeToLeaveLink = pVehicle->AutoPilot.TimeToLeaveLink + pVehicle->AutoPilot.TimeToGetToNextLink;

    pVehicle->AutoPilot.VeryOldLink = pVehicle->AutoPilot.OldLink;
    pVehicle->AutoPilot.OldLink = pVehicle->AutoPilot.NewLink;
    pVehicle->AutoPilot.InvertDirVeryOldLink = pVehicle->AutoPilot.InvertDirOldLink;
    pVehicle->AutoPilot.InvertDirOldLink = pVehicle->AutoPilot.InvertDirNewLink;
    pVehicle->AutoPilot.OldLane = pVehicle->AutoPilot.NewLane;
    pVehicle->AutoPilot.NewLink = TempLink;

    if (CurrNode < pVehicle->AutoPilot.NewNode)
    {
        pVehicle->AutoPilot.InvertDirNewLink = -1;
        if (ThePaths.IsRegionLoaded(pVehicle->AutoPilot.NewLink))
            LanesToChooseFrom = ThePaths.FindLinkPointer(pVehicle->AutoPilot.NewLink)->LanesFro;
        else
            LanesToChooseFrom = 1;
    }
    else
    {
        pVehicle->AutoPilot.InvertDirNewLink = 1;
        if (ThePaths.IsRegionLoaded(pVehicle->AutoPilot.NewLink))
            LanesToChooseFrom = ThePaths.FindLinkPointer(pVehicle->AutoPilot.NewLink)->LanesTo;
        else
            LanesToChooseFrom = 1;
    }

    OldDirX = DIRB_TO_FLT(ThePaths.FindLinkPointer(pVehicle->AutoPilot.OldLink)->DirXb) * pVehicle->AutoPilot.InvertDirOldLink;
    OldDirY = DIRB_TO_FLT(ThePaths.FindLinkPointer(pVehicle->AutoPilot.OldLink)->DirYb) * pVehicle->AutoPilot.InvertDirOldLink;
    NewDirX = DIRB_TO_FLT(ThePaths.FindLinkPointer(pVehicle->AutoPilot.NewLink)->DirXb) * pVehicle->AutoPilot.InvertDirNewLink;
    NewDirY = DIRB_TO_FLT(ThePaths.FindLinkPointer(pVehicle->AutoPilot.NewLink)->DirYb) * pVehicle->AutoPilot.InvertDirNewLink;

    if (LanesToChooseFrom >= 0)
    {
        // change lanes now and then on long links
        if ((ThePaths.FindNodePointer(pVehicle->AutoPilot.NewNode)->GetCoors().x - ThePaths.FindNodePointer(pVehicle->AutoPilot.OldNode)->GetCoors().x) *
                    (ThePaths.FindNodePointer(pVehicle->AutoPilot.NewNode)->GetCoors().x - ThePaths.FindNodePointer(pVehicle->AutoPilot.OldNode)->GetCoors().x) +
                (ThePaths.FindNodePointer(pVehicle->AutoPilot.NewNode)->GetCoors().y - ThePaths.FindNodePointer(pVehicle->AutoPilot.OldNode)->GetCoors().y) *
                    (ThePaths.FindNodePointer(pVehicle->AutoPilot.NewNode)->GetCoors().y - ThePaths.FindNodePointer(pVehicle->AutoPilot.OldNode)->GetCoors().y) >
            LongLinkSqr)
        {
            pVehicle->AutoPilot.LaneChangeCounter--;

            if (pVehicle->AutoPilot.LaneChangeCounter == 0)
            {
                pVehicle->AutoPilot.LaneChangeCounter = (CGeneral::GetRandomNumber() & 3) + MinLaneChangeCounter;

                if (CGeneral::GetRandomTrueFalse())
                    pVehicle->AutoPilot.NewLane++;
                else
                    pVehicle->AutoPilot.NewLane--;
            }
        }

        pVehicle->AutoPilot.NewLane = MIN(pVehicle->AutoPilot.NewLane, LanesToChooseFrom - 1);
        pVehicle->AutoPilot.NewLane = MAX(pVehicle->AutoPilot.NewLane, 0);
    }

    if (pVehicle->AutoPilot.bAlwaysInFastLane)
        pVehicle->AutoPilot.NewLane = 0;
    else if (pVehicle->AutoPilot.bAlwaysInSlowLane)
        pVehicle->AutoPilot.NewLane = MAX(0, LanesToChooseFrom - 1);

    if (pVehicle->GetStatus() == STATUS_SIMPLE)
    {
        OldLaneOffset = (pVehicle->AutoPilot.OldLane + ThePaths.FindLinkPointer(pVehicle->AutoPilot.OldLink)->OneWayLaneOffset()) * LANE_WIDTH;
        NewLaneOffset = (pVehicle->AutoPilot.NewLane + ThePaths.FindLinkPointer(pVehicle->AutoPilot.NewLink)->OneWayLaneOffset()) * LANE_WIDTH;

        pVehicle->AutoPilot.TimeToGetToNextLink =
            CCurves::CalcSpeedScaleFactor(CVector(ThePaths.FindLinkPointer(pVehicle->AutoPilot.OldLink)->GetCoorsX() + OldLaneOffset * OldDirY,
                                                  ThePaths.FindLinkPointer(pVehicle->AutoPilot.OldLink)->GetCoorsY() - OldLaneOffset * OldDirX, 0.0f),
                                          CVector(ThePaths.FindLinkPointer(pVehicle->AutoPilot.NewLink)->GetCoorsX() + NewLaneOffset * NewDirY,
                                                  ThePaths.FindLinkPointer(pVehicle->AutoPilot.NewLink)->GetCoorsY() - NewLaneOffset * NewDirX, 0.0f),
                                          DIRB_TO_FLT(ThePaths.FindLinkPointer(pVehicle->AutoPilot.OldLink)->DirXb) * pVehicle->AutoPilot.InvertDirOldLink,
                                          DIRB_TO_FLT(ThePaths.FindLinkPointer(pVehicle->AutoPilot.OldLink)->DirYb) * pVehicle->AutoPilot.InvertDirOldLink,
                                          DIRB_TO_FLT(ThePaths.FindLinkPointer(pVehicle->AutoPilot.NewLink)->DirXb) * pVehicle->AutoPilot.InvertDirNewLink,
                                          DIRB_TO_FLT(ThePaths.FindLinkPointer(pVehicle->AutoPilot.NewLink)->DirYb) * pVehicle->AutoPilot.InvertDirNewLink) *
            (1000.0f / pVehicle->AutoPilot.ActualSpeed);

        pVehicle->AutoPilot.TimeToGetToNextLink = MAX(pVehicle->AutoPilot.TimeToGetToNextLink, MinTimeToGetToNextLink);
    }
}

bool CCarCtrl::ThisVehicleShouldTryNotToTurn(CVehicle* pVehicle)
{
    switch (pVehicle->GetModelIndex())
    {
        case MODEL_LINERUN:
        case MODEL_DUMPER:
        case MODEL_BUS:
        case MODEL_COACH:
        case MODEL_PACKER:
        case MODEL_FLATBED:
        case MODEL_PETRO:
        case MODEL_RDTRAIN:
        case MODEL_CEMENT:
            return true;
    }
    return false;
}

uint8 CCarCtrl::FindPathDirection(CNodeAddress OldNode, CNodeAddress CurrentNode, CNodeAddress NewNode, bool* pSharpTurn)
{
    float Length, DeltaOldY, DeltaOldX, DeltaNewY, DeltaNewX, DotProduct, CrossProduct;
    *pSharpTurn = false;

    if (OldNode.IsEmpty())
        return PATHDIR_UNKNOWN;
    if (CurrentNode.IsEmpty())
        return PATHDIR_UNKNOWN;
    if (NewNode.IsEmpty())
        return PATHDIR_UNKNOWN;

    if (!ThePaths.IsRegionLoaded(OldNode))
        return PATHDIR_UNKNOWN;
    if (!ThePaths.IsRegionLoaded(CurrentNode))
        return PATHDIR_UNKNOWN;
    if (!ThePaths.IsRegionLoaded(NewNode))
        return PATHDIR_UNKNOWN;

    DeltaOldX = ThePaths.FindNodePointer(CurrentNode)->GetCoors().x - ThePaths.FindNodePointer(OldNode)->GetCoors().x;
    DeltaOldY = ThePaths.FindNodePointer(CurrentNode)->GetCoors().y - ThePaths.FindNodePointer(OldNode)->GetCoors().y;

    DeltaNewX = ThePaths.FindNodePointer(NewNode)->GetCoors().x - ThePaths.FindNodePointer(CurrentNode)->GetCoors().x;
    DeltaNewY = ThePaths.FindNodePointer(NewNode)->GetCoors().y - ThePaths.FindNodePointer(CurrentNode)->GetCoors().y;

    Length = CMaths::Sqrt(DeltaOldX * DeltaOldX + DeltaOldY * DeltaOldY);
    if (Length == 0.0f)
        return PATHDIR_UNKNOWN;

    DeltaOldX /= Length;
    DeltaOldY /= Length;

    Length = CMaths::Sqrt(DeltaNewX * DeltaNewX + DeltaNewY * DeltaNewY);
    if (Length == 0.0f)
        return PATHDIR_UNKNOWN;

    DeltaNewX /= Length;
    DeltaNewY /= Length;

    CrossProduct = DeltaOldX * DeltaNewY - DeltaOldY * DeltaNewX;
    DotProduct = DeltaOldX * DeltaNewX + DeltaOldY * DeltaNewY;

    if (DotProduct > PATHDIR_STRAIGHT_DOT)
        return PATHDIR_STRAIGHT;

    if (DotProduct < -PATHDIR_SHARP_TURN_DOT)
        *pSharpTurn = true;

    if (CrossProduct > 0.0f)
        return PATHDIR_LEFT;
    else
        return PATHDIR_RIGHT;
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

// The product terms of RearPoint's x and y are in parentheses: without them the original's CColLine setup puts the
// integer copies of FrontPoint and RearPoint in another order against the x87 loads (30 to 137 bytes). Unlike Android:
// FrontPoint takes only pCoors' x and y, HighPoint is a copy of the point with its z replaced, the
// second vertical line test stores its low end in the point again, and the front's successful tests set FrontPoint.z last
// (cl then merges them with the stored poly case as the original does). Android's ThisRoadObjectCouldMove stand-in
// (#1184 there) has no trace here.
void CCarCtrl::DragCarToPoint(CVehicle* pVehicle, CVector* pCoors)
{
    CVector FrontPoint, RearPoint;
    CVector VecAlongLength, ResultCoors;
    float Elevation, SinElevation, CosElevation;
    CColPoint TestColPoint;
    CEntity* TestEntity;
    CVector HighPoint, Up;
    float CarLength =
        (CModelInfo::GetColModel(pVehicle->GetModelIndex()).GetBoundBoxMax().y - CModelInfo::GetColModel(pVehicle->GetModelIndex()).GetBoundBoxMin().y) * DRAG_LENGTH_FRACTION;
    float HeightSampleRangeUp = DRAG_HEIGHT_SAMPLE_RANGE;
    float HeightSampleRangeDown = DRAG_HEIGHT_SAMPLE_RANGE;

    if (pVehicle->AutoPilot.FramesFloating > DRAG_FLOATING_FRAMES)
    {
        HeightSampleRangeUp = DRAG_FLOATING_SAMPLE_RANGE;
        HeightSampleRangeDown = DRAG_FLOATING_SAMPLE_RANGE;
    }

    CVector OldForward = pVehicle->GetMatrix().GetForward();

    VecAlongLength = pVehicle->GetMatrix().GetForward();

    RearPoint.x = pVehicle->GetPosition().x - (VecAlongLength.x * CarLength * 0.5f);
    RearPoint.y = pVehicle->GetPosition().y - (VecAlongLength.y * CarLength * 0.5f);

    FrontPoint.x = pCoors->x;
    FrontPoint.y = pCoors->y;

    CColLine Line;
    Line.m_vecStart = CVector(RearPoint.x, RearPoint.y, 0.0f);
    Line.m_vecEnd = Line.m_vecStart + 1.5f * CVector(VecAlongLength.x, VecAlongLength.y, 0.0f);
    CColSphere Sphere;
    Sphere.m_vecCentre = CVector(FrontPoint.x, FrontPoint.y, 0.0f);
    Sphere.m_fRadius = CarLength;
    float Ratio = 1.0f;
    CColPoint Result;

    if (CCollision::ProcessLineSphere(Line, Sphere, Result, Ratio))
    {
        RearPoint.x = Result.GetPosition().x;
        RearPoint.y = Result.GetPosition().y;
    }
    else
    {
        float Length = CMaths::Sqrt((FrontPoint.x - RearPoint.x) * (FrontPoint.x - RearPoint.x) + (FrontPoint.y - RearPoint.y) * (FrontPoint.y - RearPoint.y));

        RearPoint.x = (RearPoint.x - FrontPoint.x) * (CarLength / Length) + FrontPoint.x;
        RearPoint.y = (RearPoint.y - FrontPoint.y) * (CarLength / Length) + FrontPoint.y;
    }

    float TestHeight = CarLength * VecAlongLength.z * 0.5f + pVehicle->GetPosition().z;
    FrontPoint.z = TestHeight - HeightSampleRangeDown;
    HighPoint = FrontPoint;
    HighPoint.z = TestHeight + HeightSampleRangeUp;
    pVehicle->AutoPilot.FramesFloating++;

    if (!CCollision::IsStoredPolyStillValidVerticalLine(HighPoint, FrontPoint.z, TestColPoint, &pVehicle->StoredCollPolys[0]))
    {
        HighPoint.z = TestHeight + DRAG_PROBE_HEIGHT;
        FrontPoint.z = TestHeight - 2.0f;
        if (CWorld::ProcessVerticalLine(HighPoint, FrontPoint.z, TestColPoint, TestEntity, true, false, false, false, false, false, &pVehicle->StoredCollPolys[0]))
        {
            pVehicle->pEntityWeAreOnForVisibilityCheck = TestEntity;
            pVehicle->m_nFlags.bTunnel = TestEntity->m_nFlags.bTunnel;
            pVehicle->m_nFlags.bTunnelTransition = TestEntity->m_nFlags.bTunnelTransition;
            pVehicle->AutoPilot.FramesFloating = 0;
            FrontPoint.z = TestColPoint.GetPosition().z;
        }
        else
        {
            HighPoint.z = TestHeight + HeightSampleRangeUp;
            FrontPoint.z = TestHeight - HeightSampleRangeDown;
            if (CWorld::ProcessVerticalLine(HighPoint, FrontPoint.z, TestColPoint, TestEntity, true, false, false, false, false, false, &pVehicle->StoredCollPolys[0]))
            {
                pVehicle->pEntityWeAreOnForVisibilityCheck = TestEntity;
                pVehicle->m_nFlags.bTunnel = TestEntity->m_nFlags.bTunnel;
                pVehicle->m_nFlags.bTunnelTransition = TestEntity->m_nFlags.bTunnelTransition;
                pVehicle->AutoPilot.FramesFloating = 0;
                FrontPoint.z = TestColPoint.GetPosition().z;
            }
            else
            {
                FrontPoint.z = pVehicle->LastFrontHeight;
            }
        }
    }
    else
    {
        FrontPoint.z = TestColPoint.GetPosition().z;
    }
    pVehicle->LastFrontHeight = FrontPoint.z;

    TestHeight = pVehicle->GetPosition().z - CarLength * VecAlongLength.z * 0.5f;
    RearPoint.z = TestHeight - HeightSampleRangeDown;
    HighPoint = RearPoint;
    HighPoint.z = TestHeight + HeightSampleRangeUp;

    if (!CCollision::IsStoredPolyStillValidVerticalLine(HighPoint, RearPoint.z, TestColPoint, &pVehicle->StoredCollPolys[1]))
    {
        RearPoint.z = TestHeight - 2.0f;
        HighPoint.z = TestHeight + DRAG_PROBE_HEIGHT;
        if (CWorld::ProcessVerticalLine(HighPoint, RearPoint.z, TestColPoint, TestEntity, true, false, false, false, false, false, &pVehicle->StoredCollPolys[1]))
        {
            RearPoint.z = TestColPoint.GetPosition().z;
            pVehicle->pEntityWeAreOnForVisibilityCheck = TestEntity;
            pVehicle->m_nFlags.bTunnel = TestEntity->m_nFlags.bTunnel;
            pVehicle->m_nFlags.bTunnelTransition = TestEntity->m_nFlags.bTunnelTransition;
            pVehicle->AutoPilot.FramesFloating = 0;
        }
        else
        {
            RearPoint.z = TestHeight - HeightSampleRangeDown;
            HighPoint.z = TestHeight + HeightSampleRangeUp;
            if (CWorld::ProcessVerticalLine(HighPoint, RearPoint.z, TestColPoint, TestEntity, true, false, false, false, false, false, &pVehicle->StoredCollPolys[1]))
            {
                RearPoint.z = TestColPoint.GetPosition().z;
                pVehicle->pEntityWeAreOnForVisibilityCheck = TestEntity;
                pVehicle->m_nFlags.bTunnel = TestEntity->m_nFlags.bTunnel;
                pVehicle->m_nFlags.bTunnelTransition = TestEntity->m_nFlags.bTunnelTransition;
                pVehicle->AutoPilot.FramesFloating = 0;
            }
            else
            {
                RearPoint.z = pVehicle->LastRearHeight;
            }
        }
    }
    else
    {
        RearPoint.z = TestColPoint.GetPosition().z;
    }
    pVehicle->LastRearHeight = RearPoint.z;

    Elevation = CMaths::ATan((FrontPoint.z - RearPoint.z) / CarLength);
    CosElevation = CMaths::Cos(Elevation);
    SinElevation = CMaths::Sin(Elevation);

    pVehicle->GetMatrix().GetRight().x = (FrontPoint.y - RearPoint.y) / CarLength;
    pVehicle->GetMatrix().GetRight().y = -(FrontPoint.x - RearPoint.x) / CarLength;
    pVehicle->GetMatrix().GetRight().z = 0.0f;

    pVehicle->GetMatrix().GetForward().x = -CosElevation * pVehicle->GetMatrix().GetRight().y;
    pVehicle->GetMatrix().GetForward().y = CosElevation * pVehicle->GetMatrix().GetRight().x;
    pVehicle->GetMatrix().GetForward().z = SinElevation;

    Up = CrossProduct(pVehicle->GetMatrix().GetRight(), pVehicle->GetMatrix().GetForward());
    pVehicle->GetMatrix().GetUp().x = Up.x;
    pVehicle->GetMatrix().GetUp().y = Up.y;
    pVehicle->GetMatrix().GetUp().z = Up.z;

    ResultCoors = (RearPoint + FrontPoint) * 0.5f;
    ResultCoors.z += pVehicle->GetHeightAboveRoad();

    pVehicle->UpdateLightingFromStoredPolys();

    pVehicle->SetPosition(ResultCoors);

    CVector CrossP = CrossProduct(pVehicle->GetMatrix().GetForward(), OldForward);
    float SteerAngle = CrossP.z * -10.0f;
    SteerAngle = MIN(SteerAngle, 0.5f);
    SteerAngle = MAX(SteerAngle, -0.5f);
    pVehicle->SetSteerAngle(SteerAngle);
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

bool CCarCtrl::StopCarIfNodesAreInvalid(CVehicle* pVehicle)
{
    if (pVehicle->AutoPilot.OldLink.IsEmpty() || !ThePaths.IsRegionLoaded(pVehicle->AutoPilot.OldLink) || pVehicle->AutoPilot.NewLink.IsEmpty() ||
        !ThePaths.IsRegionLoaded(pVehicle->AutoPilot.NewLink) || pVehicle->AutoPilot.OldNode.IsEmpty() || !ThePaths.IsRegionLoaded(pVehicle->AutoPilot.OldNode) ||
        pVehicle->AutoPilot.NewNode.IsEmpty() || !ThePaths.IsRegionLoaded(pVehicle->AutoPilot.NewNode))
    {
        pVehicle->AutoPilot.bWaitForValidNodes = true;
        return true;
    }
    return false;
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
