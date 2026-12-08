#pragma once

#include "../Core/General.h"
#include "../Core/Timer.h"
#include "../Maths/Vector.h"

class CVehicle;

// CAutoPilot's default cruise speed. Real name unknown: Android has the literal
#define AUTOPILOT_DEFAULT_CRUISE_SPEED 10

// the area whose path nodes have to be loaded before a new car is steered
#define NODES_LOADED_CHECK_RANGE 270.0f

// a car hit into real physics isn't counted as stuck for this long (ms)
#define SWITCH_TO_PHYSICS_NOT_STUCK_TIME 2000

// stuck cars: the move speed that counts as moving, a collision too recent to count as stuck, the speed below which a
// car is stuck, how long for (by its random seed), the window in which it tries the next of its reverse moves, and each
// move's length
#define CARAI_MOVING_SPEED 0.05f           // real name unknown
#define CARAI_RECENT_COLLISION_TIME 500    // real name unknown
#define CARAI_STUCK_SPEED 0.012f           // real name unknown
#define CARAI_STUCK_TIME_SEED_MASK 15      // real name unknown
#define CARAI_STUCK_TIME_SEED_STEP 500     // real name unknown
#define CARAI_STUCK_TIME_STOPFORCARS 20000 // real name unknown
#define CARAI_REVERSE_RETRY_TIME 10000     // real name unknown
#define CARAI_NUM_REVERSE_TRIES 4          // real name unknown: WhatToTryForReverse's
#define CARAI_STUCK_REVERSE_TIME_SHORT 1500 // real name unknown
#define CARAI_STUCK_REVERSE_TIME_LONG 4000  // real name unknown
#define CARAI_STUCK_REVERSE_TIME_TURN 2500  // real name unknown
// a car on its roof waits
#define CARAI_UPSIDE_DOWN_UP_Z 0.7f      // real name unknown: negated
#define CARAI_UPSIDE_DOWN_WAIT_TIME 1000 // real name unknown
// a siren car's random horn: one frame in 256 (by its random seed) sounds it for this many frames
#define CARAI_SIREN_HORN_MASK 255  // real name unknown
#define CARAI_SIREN_HORN_VALUE 173 // real name unknown
#define CARAI_SIREN_HORN_TIME 45   // real name unknown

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
    enum
    {
        TEMPACT_NONE,
        TEMPACT_WAIT,
        TEMPACT_REVERSE,
        TEMPACT_HANDBRAKESTRAIGHT,
        TEMPACT_REVERSE_LEFT,
        TEMPACT_REVERSE_RIGHT,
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
