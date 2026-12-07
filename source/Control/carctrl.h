// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"
#include "pathfind.h"

#define PATHDIR_UNKNOWN 0  // a node missing, not loaded, or a zero-length link
#define PATHDIR_STRAIGHT 1 // straight on (the links' directions within about 66 degrees)
#define PATHDIR_RIGHT 2
#define PATHDIR_LEFT 4

#define LANE_WIDTH 5.4f

// A random car's rating: Android's names, which are its own
#define CARRATING_BIG 5
#define CARRATING_GANG1 14 // the ten gangs' cars: CARRATING_GANG1 + gang

// The cars kept from removal (RegisterVehicleOfInterest) and for how long (ms). Real names unknown: Android has the
// literals
#define NUM_CARS_TO_KEEP 2
#define CARS_TO_KEEP_TIME 180000

// a top-down camera's forward z, and the extended removal range's cap
#define TOP_DOWN_CAM_FORWARD_Z 0.9f // a camera looking down steeper than this is top-down
#define CAR_MAX_EXTENDED_REMOVAL_RANGE 255

// the scripted boats' and cars' cruise speeds
#define SCRIPT_BOAT_CRUISE_SPEED 20
#define SCRIPT_CAR_CRUISE_SPEED 13

// A BMX rides this far (in lanes) to the side of its lane
#define BMX_LANE_OFFSET 0.27f
// A move speed (per frame) times this is in CruiseSpeed's units, and a cruise speed times this a move speed
#define CARCTRL_SPEED_SCALE 60.0f

// PossiblyRemoveVehicle and RemoveCarsIfThePoolGetsFull: the removal distances (normally, times
// GenerationDistMultiplier; for a car the player won't miss; with a top-down camera), the car pool's free slots kept,
// the tilt a simple car is removed at, the stuck cars' and the wrecks' removal (ms, and the player's distance), and the
// distance road block peds are made within
#define CAR_REMOVAL_DIST 170.0f
#define CAR_REMOVAL_DIST_SMALL 45.0f
#define CAR_REMOVAL_DIST_TOP_DOWN 70.0f
#define CAR_POOL_MIN_FREE_SLOTS 8
#define CAR_REMOVAL_MIN_UP_Z 0.74f
#define CAR_REMOVAL_STUCK_TIME 5000
#define CAR_REMOVAL_STUCK_MIN_DIST 22.0f
#define WRECK_REMOVAL_TIME 60000
#define WRECK_REMOVAL_MIN_DIST 6.5f

// UpdateCarOnRails and SlowCarOnRailsDownForTrafficAndLights: the curve's per-car direction wobble, and the speed
// changes per time step
#define CAR_ON_RAILS_DIR_WOBBLE 0.009f
#define CAR_ON_RAILS_STOP_SPEED 0.1f
#define CAR_ON_RAILS_DECELERATION 0.7f
#define CAR_ON_RAILS_ACCELERATION 0.05f

// The traffic and ped scans: their ranges, the heights a thing counts as on the car's level, how close a ped makes a
// car slow down, wait or brake (and for how long, ms), the side margin a ped is warned within, and the stuck cars' jam
// (ms) and its way out (ms)
#define TRAFFIC_SCAN_RANGE 14.0f
#define PED_DANGER_SCAN_RANGE_PLAYER 44.0f
#define PED_DANGER_SCAN_RANGE 11.0f
#define PED_SLOW_MAX_Z_DIFF 6.0f
#define SLOW_DOWN_MAX_Z_DIFF 10.0f     // for cars and objects
#define CARCTRL_SAME_LEVEL_HEIGHT 3.0f // from the car's height along its slope
#define BIKE_PED_AVOID_WIDTH_MULT 1.6f
#define PED_SLOW_DOWN_DIST 13.0f
#define PED_WAIT_DIST 4.0f
#define PED_BRAKE_DIST 2.5f
#define PED_STOP_TIME 4000
#define CAR_COLLISION_SLOW_TIME 1.5f // a collision this soon (in frames per unit speed) slows us
#define CAR_JAM_TIME 15000
#define CAR_JAM_AVOID_TIME 1000
#define OBJECT_SLOW_DOWN_DIST 20.0f
#define OBJECT_STOP_DIST 7.0f
#define OBJECT_SLOW_DOWN_RANGE 13.0f // from OBJECT_STOP_DIST to OBJECT_SLOW_DOWN_DIST

// Weaving through traffic: the scan range (times the speed and CheckDistMult), the heights things count within, the
// margin round a car's box, the step a free angle turns by (6 degrees) and how many steps, and the size a ped or an
// object blocks (plus the car's width times WEAVE_CAR_WIDTH_MULT)
#define WEAVE_SCAN_RANGE 12.0f
#define WEAVE_MAX_Z_DIFF 8.0f // for cars and objects
#define WEAVE_PED_MAX_Z_DIFF 4.0f
#define WEAVE_OBJECT_MIN_UP_Z 0.9f // an object leaning more is ignored
#define WEAVE_CAR_BOX_MARGIN 0.2f
#define WEAVE_ANGLE_STEP 0.10471976f
#define WEAVE_MAX_ANGLE_STEPS 8
#define WEAVE_PED_SIZE 0.8f
#define WEAVE_OBJECT_SIZE 0.3f
#define WEAVE_CAR_WIDTH_MULT 2.4f
// where the poles of the traffic lights and street lights cars weave round stand in their models
#define TRAFFICLIGHTS_POLE_X 2.957f
#define TRAFFICLIGHTS_POLE_Y 0.147f
#define LAMPPOST1_POLE_X 0.744f
#define LAMPPOST2_POLE_X 0.043f
#define LAMPPOST3_POLE_X 1.143f
#define LAMPPOST3_POLE_Y 0.145f
#define DOUBLESTREETLIGHT1_POLE_Y 0.048f // negative, behind it

// IsThisAnAppropriateNode, PickNextNode* and FindPathDirection: the space a parking place needs, the largest car a
// drive-through takes (height, half width, half length), the wait at its window (ms), the turn tests' dot products, the
// chase's node search and the longest detour it takes (times the straight line), the links long enough for a lane
// change, the lane change counter's least value and the least time to the next link (ms)
#define PARKING_CLEAR_RADIUS 5.0f
#define DRIVE_THROUGH_MAX_HEIGHT 1.5f
#define DRIVE_THROUGH_MAX_WIDTH 2.0f
#define DRIVE_THROUGH_MAX_LENGTH 4.0f
#define DRIVE_THROUGH_WINDOW_WAIT_TIME 4500
#define PATHDIR_STRAIGHT_DOT 0.4f
#define PATHDIR_SHARP_TURN_DOT 0.3f // negative
#define FIND_LINK_MAX_NEIGHBOURS 12

// DragCarToPoint: the share of the car's length between its height samples, how far up and down they look (further
// for a car floating this many frames), and the probe's height above the last one
#define DRAG_LENGTH_FRACTION 0.95f
#define DRAG_HEIGHT_SAMPLE_RANGE 3.0f
#define DRAG_FLOATING_FRAMES 16
#define DRAG_FLOATING_SAMPLE_RANGE 100.0f
#define DRAG_PROBE_HEIGHT 1.5f

// SteerAICarWithPhysics and its missions: the area that has to be loaded, the temp actions' times (ms) and values, the
// distances the missions keep
#define NODES_LOADED_CHECK_RANGE 270.0f
#define REVERSE_FIRST_TIME 2000
#define SWERVE_STEER_ANGLE 0.25f
#define SWERVE_BACK_TIME 1250 // the steering turns back this long before the end
#define SWERVE_STOP_WAIT_TIME 4000
#define BOOST_ACCELERATION 0.012f

// Following the path: how close to the link (and once past it) the next link is taken, and the dot product that takes
// it anyway; the distance past which the car aims at the link itself; the bend slow-down's distance and least cruise
// speed

// The racing lines: the links looked at, the least turns (degrees) a bend has (on a wide road), the distance it slows
// down over, the furthest bend looked at, and the links too short to count
#define RACING_BMX_MIN_TURN_DEG 20.0f
#define RACING_BMX_MIN_TURN_WIDE_DEG 40.0f
#define RACING_MIN_TURN_DEG 30.0f
#define RACING_MIN_TURN_WIDE_DEG 60.0f
#define RACING_BMX_BEND_SLOWDOWN_DIST 50.0f
#define RACING_BEND_SLOWDOWN_DIST 40.0f
#define RACING_MAX_BEND_DIST 60.0f
#define RACING_SHORT_LINK_LENGTH 10.0f

// FindPercDependingOnDistToLink's distances, ClipTargetOrientationToLink's margin from the road's edge (in lanes), and
// a recording's first frames, in which it goes at least this speed

// Blocking a target: its velocity's limit, the distances it's reached and the handbrake stop is kept within, and the
// time (ms) the player sits still before cops get out; parking's cruise speed limit

// The planes: the terrain rays' angles and how often (ms period, by random seed) the heading is checked and how many
// tried, the take-off speed and the time on the ground before the gear goes up (ms); the dog fight's moves (distance,
// height and times, ms); the heat-seeking missiles (interval ms, range, aim); the attack's diversions
#define PLANE_NUM_TERRAIN_ANGLES 6

// The helis: how often (ms period) the terrain is checked, when a heli leaves (ms after its creation, or below these
// healths), the rockets (interval ms, range, distance from the line ahead), and the heights kept over a followed target

// SwitchVehicleToRealPhysics's grace before a car counts as stuck (ms)
#define SWITCH_TO_PHYSICS_NOT_STUCK_TIME 2000

// FindNodesThisCarIsNearestTo (the neighbouring regions' margins, the search distance, the weight of
// height and of direction)

// FindSpeedMultiplierWithSpeedFromNodes's slow and fast nodes' multipliers

class CAutomobile;
class CEntity;
class CHeli;
class CPhysical;
class CPlane;
class CPtrList;
class CVector;
class CVehicle;

class CCarCtrl
{
public:
    static void UpdateCarOnRails(CVehicle* pVehicle);
    static void SteerAICarWithPhysics(CVehicle* pVehicle);
    static int32 NumLawEnforcerCars;
    static int32 NumRandomCars;
    static int32 NumMissionCars;
    static int32 NumParkedCars;
    static int32 NumPermanentVehicles;
    static void Init();
    static void ReInit();
    static CVehicle* GetNewVehicleDependingOnCarModel(int32 CarModel, uint8 CreatedBy);
    static bool bCarIsBeingCreated;
    static void JoinCarWithRoadSystem(CVehicle* pVehicle);
    static void UpdateCarCount(CVehicle* pVeh, uint8 AddOrSub);
    static void SwitchVehicleToRealPhysics(CVehicle* pVeh);
    static void InitSequence(int32 NumElements);
    static int32 FindSequenceElement(int32 Element);
    static void RemoveFromInterestingVehicleList(CVehicle* pVeh);
    // a mission vehicle back to a random one
    static CVehicle* CreateCarForScript(int32 ModelIndex, CVector vecPosition, bool bAddToMissionCleanup);
    static void SetCoordsOfScriptCar(CVehicle* pVehicle, float NewX, float NewY, float NewZ, bool bClearCarOrientation, bool bAddOffset);
    static bool IsThisAnAppropriateNode(CVehicle* pVehicle, CNodeAddress VeryOldNode, CNodeAddress OldNode, CNodeAddress CandidateNode, bool bGoingAgainstTraffic,
                                        bool bGoingDownOneWayStreet);
    static float FindMaximumSpeedForThisCarInTraffic(CVehicle* pVehicle);
    static void ScanForPedDanger(CVehicle* pVehicle);
    static void SlowCarOnRailsDownForTrafficAndLights(CVehicle* pVehicle);
    static void SlowCarDownForCarsSectorList(CPtrList& list, CVehicle* pVehicle, float MinX, float MinY, float MaxX, float MaxY, float* pMaxSpeed, float OriginalMaxSpeed);
    static void SlowCarDownForOtherCar(CEntity* pEntity, CVehicle* pVehicle, float* pMaxSpeed, float OriginalMaxSpeed);
    static void SlowCarDownForObjectsSectorList(CPtrList& list, CVehicle* pVehicle, float MinX, float MinY, float MaxX, float MaxY, float* pMaxSpeed, float OriginalMaxSpeed);
    static float FindAngleToWeaveThroughTraffic(CVehicle* pVehicle, CPhysical* pException, float Direction, float CarOrientation, float CheckDistMult);
    static void WeaveThroughCarsSectorList(CPtrList& list, CVehicle* pVehicle, CPhysical* pException, float MinX, float MinY, float MaxX, float MaxY, float* pLeftAngle,
                                           float* pRightAngle);
    static void WeaveThroughPedsSectorList(CPtrList& list, CVehicle* pVehicle, CPhysical* pException, float MinX, float MinY, float MaxX, float MaxY, float* pLeftAngle,
                                           float* pRightAngle);
    static void WeaveThroughObjectsSectorList(CPtrList& list, CVehicle* pVehicle, float MinX, float MinY, float MaxX, float MaxY, float* pLeftAngle, float* pRightAngle);
    static void FindLinksToGoWithTheseNodes(CVehicle* pVehicle);
    static void WeaveForOtherCar(CEntity* pEntity, CVehicle* pVehicle, float* pLeftAngle, float* pRightAngle);
    static void WeaveForObject(CEntity* pEntity, CVehicle* pVehicle, float* pLeftAngle, float* pRightAngle);
    static void WeaveForPed(CEntity* pEntity, CVehicle* pVehicle, float* pLeftAngle, float* pRightAngle);
    static void SlowCarDownForObject(CEntity* pEntity, CVehicle* pVehicle, float* pMaxSpeed, float OriginalMaxSpeed);
    static float TestCollisionBetween2MovingRects(CVehicle* pHis, CVehicle* pOurs, float HisSpeedX, float HisSpeedY, CVector* pOurFront, CVector* pHisFront);
    static float TestCollisionBetween2MovingRects_OnlyFrontBumper(CVehicle* pHis, CVehicle* pOurs, float HisSpeedX, float HisSpeedY, CVector* pOurFront, CVector* pHisFront);
    static void SlowCarDownForPedsSectorList(CPtrList& list, CVehicle* pVehicle, float MinX, float MinY, float MaxX, float MaxY, float* pMaxSpeed, float OriginalMaxSpeed);
    static void RegisterVehicleOfInterest(CVehicle* pVeh);
    static uint8 IsThisVehicleInteresting(CVehicle* pVeh);
    static void ClearInterestingVehicleList();
    static void PruneVehiclesOfInterest();
    static bool MapCouldMoveInThisArea(float TestX, float TestY);
    static bool ThisVehicleShouldTryNotToTurn(CVehicle* pVehicle);
    static uint8 FindPathDirection(CNodeAddress OldNode, CNodeAddress CurrentNode, CNodeAddress NewNode, bool* pSharpTurn);
    static void SwitchBetweenPhysicsAndGhost(CVehicle* pVehicle);
    static float FindGhostRoadHeight(CVehicle* pVehicle);
    static float FindSpeedMultiplier(float Angle, float MaxAngle, float MinAngle, float MinSpeed);
    static bool StopCarIfNodesAreInvalid(CVehicle* pVehicle);
    static void FindIntersection2Lines(float Center1X, float Center1Y, float Dir1X, float Dir1Y, float Center2X, float Center2Y, float Dir2X, float Dir2Y, float* pResultX,
                                       float* pResultY);
    static float FindMaxSteerAngle(CVehicle* pVehicle);
    static void RemoveDistantCars();
    static void PossiblyRemoveVehicle(CVehicle* pVehicle);
    static void RemoveCarsIfThePoolGetsFull();
    static bool PickNextNodeAccordingStrategy(CVehicle* pVehicle);
    static void PickNextNodeRandomly(CVehicle* pVehicle);
    static void JoinCarWithRoadAccordingToMission(CVehicle* pVehicle);
    static void SteerAIPlaneToCrashAndBurn(CAutomobile* pVeh);
    static void SteerAIHeliToCrashAndBurn(CAutomobile* pVeh);
    static void SteerAICarWithPhysicsHeadingForTarget(CVehicle* pVehicle, CPhysical* pException, float TargetX, float TargetY, float* pSteerAngle, float* pGasPedal,
                                                      float* pBrakePedal, bool* pHandBrake);
    static void SteerAICarTowardsPointInEscort(CVehicle* pCar, CVehicle* pTargetCar, float OffsetX, float OffsetY, float* pSteerAngle, float* pGasPedal, float* pBrakePedal,
                                               bool* pHandBrake);
    // libGTASA's DWARF declares this (carctrl.h:280); no libGTASA unit defines it: a payment (#3499)
    static void SteerAICarTowardsPointInEscort_HoldOffPlayer(CVehicle*, CVehicle*, float, bool, float*, float*, float*, bool*);
    static bool DealWithBend_Racing(CVehicle* pVehicle, CLinkAddress Link1, CLinkAddress Link2, CLinkAddress Link3, CLinkAddress Link4, int8 InvertDirLink1, int8 InvertDirLink2,
                                    int8 InvertDirLink3, int8 InvertDirLink4, float Speed, float* pTargetOrientation, float* pSpeedMultiplierBend, float* pBendAngle,
                                    float* pDistToBend, CVector* pInPoint);
    static void SteerAICarWithPhysics_OnlyMission(CVehicle* pVehicle, float* pSteerAngle, float* pGasPedal, float* pBrakePedal, bool* pHandBrake);
    static void DragCarToPoint(CVehicle* pVehicle, CVector* pCoors);
};
