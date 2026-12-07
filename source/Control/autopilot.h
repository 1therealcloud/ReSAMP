// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/General.h"
#include "../Core/Timer.h"
#include "../Maths/Vector.h"
#include "pathfind.h"

class CEntity;

// CAutoPilot's default cruise speed. Real name unknown: Android has the literal
#define AUTOPILOT_DEFAULT_CRUISE_SPEED 10
#define AUTOPILOT_MIN_SPEED 0.01f

// 0x98 bytes: it's at 0x390 in CVehicle, and m_nVehicleFlags follows at 0x428
class CAutoPilot
{
public:
    enum
    {
        DRIVINGMODE_STOPFORCARS,              // stops for cars, peds and objects; stops at lights
        DRIVINGMODE_SLOWDOWNFORCARS,          // slows down for cars, peds and objects; stops at lights
        DRIVINGMODE_AVOIDCARS,                // weaves round cars and peds at cruise speed; ignores lights
        DRIVINGMODE_PLOUGHTHROUGH,            // drives at cruise speed, round nothing; ignores lights
        DRIVINGMODE_STOPFORCARS_IGNORELIGHTS, // as DRIVINGMODE_STOPFORCARS, but ignores lights
        DRIVINGMODE_AVOIDCARS_OBEYLIGHTS,     // as DRIVINGMODE_AVOIDCARS, but stops at lights
        DRIVINGMODE_AVOIDCARS_STOPFORPEDS_OBEYLIGHTS,
    };

    // The DWARF's anonymous enums for Mission and TempAction (the original's AutoPilot.h, lines 46 and 121); both
    // fields are int8
    enum
    {
        MISSION_NONE,
        MISSION_CRUISE,
        MISSION_RAMPLAYER_FARAWAY,
        MISSION_RAMPLAYER_CLOSE,
        MISSION_BLOCKPLAYER_FARAWAY,
        MISSION_BLOCKPLAYER_CLOSE,
        MISSION_BLOCKPLAYER_HANDBRAKESTOP,
        MISSION_WAITFORDELETION,
        MISSION_GOTOCOORDINATES,
        MISSION_GOTOCOORDINATES_STRAIGHTLINE,
        MISSION_EMERGENCYVEHICLE_STOP,
        MISSION_STOP_FOREVER,
        MISSION_GOTOCOORDINATES_ACCURATE,
        MISSION_GOTOCOORDINATES_STRAIGHTLINE_ACCURATE,
        MISSION_GOTOCOORDINATES_ASTHECROWSWIMS,
        MISSION_RAMCAR_FARAWAY,
        MISSION_RAMCAR_CLOSE,
        MISSION_BLOCKCAR_FARAWAY,
        MISSION_BLOCKCAR_CLOSE,
        MISSION_BLOCKCAR_HANDBRAKESTOP,
        MISSION_HELI_FLYTOCOORS,
        MISSION_BOAT_ATTACKPLAYER,
        MISSION_PLANE_FLYTOCOORS,
        MISSION_HELI_ATTACK_PLAYER,
        MISSION_SLOWLY_DRIVE_TOWARDS_PLAYER_1,
        MISSION_SLOWLY_DRIVE_TOWARDS_PLAYER_2,
        MISSION_BLOCKPLAYER_FORWARDANDBACK,
        MISSION_PROTECTION_REAR,
        MISSION_PROTECTION_FRONT,
        MISSION_ESCORT_LEFT,
        MISSION_ESCORT_RIGHT,
        MISSION_ESCORT_REAR,
        MISSION_ESCORT_FRONT,
        MISSION_GOTOCOORDINATES_RACING,
        MISSION_FOLLOW_RECORDED_PATH,
        MISSION_PLANE_ATTACK_PLAYER,
        MISSION_PLANE_FLYINDIRECTION,
        MISSION_PLANE_FOLLOW_ENTITY,
        MISSION_HELI_FLYINDIRECTION,
        MISSION_HELI_FOLLOW_ENTITY,
        MISSION_HELI_POLICE_BEHAVIOUR,
        MISSION_HELI_NEWS_BEHAVIOUR,
        MISSION_HELI_FLY_AWAY_FROM_PLAYER,
        MISSION_APPROACHPLAYER_FARAWAY,
        MISSION_APPROACHPLAYER_CLOSE,
        MISSION_PARK_PERPENDICULAR,
        MISSION_PARK_PARALLEL,
        MISSION_HELI_LAND,
        MISSION_HELI_LAND_TOUCHING_DOWN,
        MISSION_PARK_PERPENDICULAR_2,
        MISSION_PARK_PARALLEL_2,
        MISSION_HELI_KEEP_ENTITY_IN_VIEW,
        MISSION_FOLLOWCAR_FARAWAY,
        MISSION_FOLLOWCAR_CLOSE,
        MISSION_KILLPED_FARAWAY,
        MISSION_KILLPED_CLOSE,
        MISSION_HELI_ATTACK_PLAYER_FLY_AWAY,
        MISSION_PLANE_CRASH_AND_BURN,
        MISSION_HELI_CRASH_AND_BURN,
        MISSION_PLANE_ATTACK_PLAYER_POLICE,
        MISSION_DO_DRIVEBY_CLOSE,
        MISSION_DO_DRIVEBY_FARAWAY,
        MISSION_PLANE_DOG_FIGHT_ENTITY,
        MISSION_PLANE_DOG_FIGHT_PLAYER,
        MISSION_BOAT_CIRCLEPLAYER,
        MISSION_ESCORT_LEFT_FARAWAY,
        MISSION_ESCORT_RIGHT_FARAWAY,
        MISSION_ESCORT_REAR_FARAWAY,
        MISSION_ESCORT_FRONT_FARAWAY,
    };
    enum
    {
        TEMPACT_NONE,
        TEMPACT_WAIT,
        TEMPACT_EMPTYTOBEREUSED,
        TEMPACT_REVERSE,
        TEMPACT_HANDBRAKETURNLEFT,
        TEMPACT_HANDBRAKETURNRIGHT,
        TEMPACT_HANDBRAKESTRAIGHT,
        TEMPACT_TURNLEFT,
        TEMPACT_TURNRIGHT,
        TEMPACT_GOFORWARD,
        TEMPACT_SWIRVELEFT,
        TEMPACT_SWIRVERIGHT,
        TEMPACT_STUCKINTRAFFIC,
        TEMPACT_REVERSE_LEFT,
        TEMPACT_REVERSE_RIGHT,
        TEMPACT_PLANE_FLY_UP,
        TEMPACT_PLANE_FLY_STRAIGHT,
        TEMPACT_PLANE_SHARP_LEFT,
        TEMPACT_PLANE_SHARP_RIGHT,
        TEMPACT_HEADON_COLLISION,
        TEMPACT_SWIRVELEFT_STOP,
        TEMPACT_SWIRVERIGHT_STOP,
        TEMPACT_REVERSE_STRAIGHT,
        TEMPACT_BOOST_USE_STEERING_ANGLE,
        TEMPACT_BRAKE,
    };
    CNodeAddress OldNode;                   // 0x00
    CNodeAddress NewNode;                   // 0x04
    CNodeAddress VeryOldNode;               // 0x08
    CLinkAddress OldLink;                   // 0x0c
    CLinkAddress NewLink;                   // 0x0e
    CLinkAddress VeryOldLink;               // 0x10
    uint32 LastTimeNotStuck;                // 0x14
    uint32 LastTimeMoving;                  // 0x18
    int8 InvertDirOldLink;                  // 0x1c
    int8 InvertDirNewLink;                  // 0x1d
    int8 DrivingMode;                       // 0x1e
    int8 Mission;                           // 0x1f
    int8 TempAction;                        // 0x20
    uint32 TempActionFinish;                // 0x24
    uint32 LastTimeWeStartedTempActReverse; // 0x28
    uint8 WhatToTryForReverse;              // 0x2c
    float ActualSpeed;                      // 0x30
    uint8 CruiseSpeed;                      // 0x34
    float SpeedMultiplier;                  // 0x38
    uint8 SlowingDownForCar : 1;            // 0x3c
    uint8 SlowingDownForPed : 1;
    uint8 bDontGoAgainstTraffic : 1;
    uint8 bWaitForValidNodes : 1;
    CVector TargetCoors;     // 0x40
    CEntity* pTargetEntity;  // 0x4c
    int8 RecordingNumber;    // 0x50
    // sa-mp: the fields only the cut traffic ai used are gone
    CAutoPilot()
    {
        InvertDirOldLink = InvertDirNewLink = 1;
        DrivingMode = DRIVINGMODE_STOPFORCARS;
        Mission = MISSION_NONE;
        TempAction = TEMPACT_NONE;
        CruiseSpeed = AUTOPILOT_DEFAULT_CRUISE_SPEED;
        ActualSpeed = CruiseSpeed;
        SlowingDownForCar = false;
        SlowingDownForPed = false;
        pTargetEntity = NULL;
        LastTimeMoving = LastTimeNotStuck = CTimer::GetTimeInMilliseconds();
        SpeedMultiplier = 1.0f;
        RecordingNumber = -1;
        LastTimeWeStartedTempActReverse = 0;
        WhatToTryForReverse = 0;
        bDontGoAgainstTraffic = false;
        bWaitForValidNodes = false;
    }
    // Android's autopilot.h:235 (AutoPilot.h:243 in the DWARF, a user destructor); its copy is 6d0a00
    ~CAutoPilot() {}
    void SetMission(int8 NewMission)
    {
        // the crash-and-burn missions can't be replaced (every inlined copy compares (uint8)(Mission - 57) with 2)
        if (Mission != MISSION_PLANE_CRASH_AND_BURN && Mission != MISSION_HELI_CRASH_AND_BURN)
            Mission = NewMission;
    }
};
