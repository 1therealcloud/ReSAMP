#pragma once

#include "../Core/General.h"
#include "../Core/Maths/Vector.h"
#include "../Core/Timer.h"

class CVehicle;

// CAutoPilot's default cruise speed
#define AUTOPILOT_DEFAULT_CRUISE_SPEED 10

// the area whose path nodes have to be loaded before a new car is steered
#define NODES_LOADED_CHECK_RANGE 270.0f

// a car hit into real physics isn't counted as stuck for this long (ms)
#define SWITCH_TO_PHYSICS_NOT_STUCK_TIME 2000

// stuck cars: the move speed that counts as moving, a collision too recent to count as stuck, the speed below which a
// car is stuck, how long for (by its random seed), the window in which it tries the next of its reverse moves, and each
// move's length
#define CARAI_MOVING_SPEED 0.05f
#define CARAI_RECENT_COLLISION_TIME 500
#define CARAI_STUCK_SPEED 0.012f
#define CARAI_STUCK_TIME_SEED_MASK 15
#define CARAI_STUCK_TIME_SEED_STEP 500
#define CARAI_STUCK_TIME_STOPFORCARS 20000
#define CARAI_REVERSE_RETRY_TIME 10000
#define CARAI_NUM_REVERSE_TRIES 4 // WhatToTryForReverse's
#define CARAI_STUCK_REVERSE_TIME_SHORT 1500
#define CARAI_STUCK_REVERSE_TIME_LONG 4000
#define CARAI_STUCK_REVERSE_TIME_TURN 2500
// a car on its roof waits
#define CARAI_UPSIDE_DOWN_UP_Z 0.7f // negated
#define CARAI_UPSIDE_DOWN_WAIT_TIME 1000
// a siren car's random horn: one frame in 256 (by its random seed) sounds it for this many frames

// sa-mp: what's left of the car ai, steering the STATUS_PHYSICS vehicles nobody drives
class CAutoPilot
{
public:
    // sa-mp: no driving missions, only a parked car's and a blown up plane's or heli's
    enum
    {
        MISSION_NONE,
        MISSION_PLANE_CRASH_AND_BURN,
        MISSION_HELI_CRASH_AND_BURN,
    };
    // the numbers are the scripts' (SET_CAR_TEMP_ACTION), the missing ones were the traffic's
    enum
    {
        TEMPACT_NONE = 0,
        TEMPACT_WAIT = 1,
        TEMPACT_REVERSE = 3,
        TEMPACT_HANDBRAKESTRAIGHT = 6,
        TEMPACT_REVERSE_LEFT = 13,
        TEMPACT_REVERSE_RIGHT = 14,
    };
    uint32 LastTimeNotStuck;
    int8 Mission;
    int8 TempAction;
    uint32 TempActionFinish;
    uint32 LastTimeWeStartedTempActReverse;
    uint8 WhatToTryForReverse;
    uint8 CruiseSpeed;
    bool bWaitForValidNodes;
    CAutoPilot()
    {
        Mission = MISSION_NONE;
        TempAction = TEMPACT_NONE;
        CruiseSpeed = AUTOPILOT_DEFAULT_CRUISE_SPEED;
        LastTimeNotStuck = CTimer::GetTimeInMilliseconds();
        LastTimeWeStartedTempActReverse = 0;
        WhatToTryForReverse = 0;
        bWaitForValidNodes = false;
    }
    ~CAutoPilot() {}

    static void Process(CVehicle* pVehicle);

private:
    static void UpdateStuckAndHorn(CVehicle* pVehicle);
    static void SteerForMission(CVehicle* pVehicle, float* pSteerAngle, float* pGasPedal, float* pBrakePedal, bool* pHandBrake);
    static float FindMaxSteerAngle(CVehicle* pVehicle);
};
