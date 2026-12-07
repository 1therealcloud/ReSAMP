// what is left of CTheScripts without the scm interpreter: hud/text state, the card stack and the
// helpers the engine, the native brains and the network code use
#pragma once

#include "../Core/Debug.h"
#include "../Core/dma.h"
#include "../Maths/Vector.h"
#include "../Renderer/color.h"

#include <string.h>

class CEntity;
class CObject;
class CPed;
class CSprite2d;
class CVehicle;

#define SCRIPT_TEXT_LABEL_LENGTH 8
#define NUM_CARDS_IN_STACK 312 // six decks of 52
#define NUM_CARDS_IN_DECK 52

// a script thing's handle: its array index in the low 16 bits and its slot's reference count above
#define SCRIPT_THING_INDEX_MASK 0xffff
#define SCRIPT_THING_REFERENCE_SHIFT 16
#define SCRIPT_THING_MAX_REFERENCE 0xfffe

// a z coordinate at or below this asks for the ground's
#define SCRIPT_FIND_GROUND_Z (-100.0f)

#define UPSIDEDOWN_CAR_MAX_UP_Z 0.3f

#define SCRIPT_STAND_STILL_FOREVER 999999 // a stand still time that never runs out
#define SCRIPT_MAX_ENTITIES_FOUND 16
#define SCRIPT_LOOK_AT_FOREVER 0x7fffffff

// the vehicle mod slots
enum
{
    VEHICLE_UPGRADE_BONNET,
    VEHICLE_UPGRADE_BONNET_LEFT_RIGHT,
    VEHICLE_UPGRADE_SPOILER,
    VEHICLE_UPGRADE_WING,
    VEHICLE_UPGRADE_FRONT_BULLBAR,
    VEHICLE_UPGRADE_REAR_BULLBAR,
    VEHICLE_UPGRADE_FRONT_LIGHTS,
    VEHICLE_UPGRADE_ROOF,
    VEHICLE_UPGRADE_NITRO,
    VEHICLE_UPGRADE_HYDRAULICS,
    VEHICLE_UPGRADE_STEREO,
    VEHICLE_REPLACEMENT_CHASSIS,
    VEHICLE_REPLACEMENT_WHEEL,
    VEHICLE_REPLACEMENT_EXHAUST,
    VEHICLE_REPLACEMENT_FRONT_BUMPER,
    VEHICLE_REPLACEMENT_REAR_BUMPER,
    VEHICLE_REPLACEMENT_MISC,
};

enum EScriptCrossHair
{
    SCRIPT_CROSSHAIR_OFF,
    SCRIPT_CROSSHAIR_NORMAL,
    SCRIPT_CROSSHAIR_CAMERA,
};

class CUpsideDownCarCheck
{
public:
    bool IsCarUpsideDown(const CVehicle* pVehicleToCheck);
};

// GetNewUniqueScriptThingIndex's and GetActualScriptThingIndex's ArrayToUse
#define SCRIPT_THING_FIRE 5           // gFireManager.m_Fires
#define SCRIPT_THING_2D_EFFECT 6      // CScripted2dEffects (attractors)
#define SCRIPT_THING_DECISION_MAKER 7 // CDecisionMakerTypes
#define SCRIPT_THING_PED_GROUP 8      // CPedGroups

class CScriptState
{
public:
    static bool bUseMessageFormatting;
    static uint16 MessageCentre;
    static uint16 MessageWidth;
    static const bool DbgFlag;
    static bool bPlayerIsOffTheMap;
    static uint8 RadarZoomValue;
    static bool RadarShowBlipOnAllLevels;
    static bool HideAllFrontEndMapBlips;
    static bool bDisplayHud;
    static float fCameraHeadingWhenPlayerIsAttached;
    static float fCameraHeadingStepWhenPlayerIsAttached;
    static bool bEnableCraneRaise;
    static bool bEnableCraneLower;
    static bool bEnableCraneRelease;
    static EScriptCrossHair bDrawCrossHair;
    static bool bAddNextMessageToPreviousBriefs;
    static bool bDrawOddJobTitleBeforeFade;
    static bool bDrawSubtitlesBeforeFade;
    static bool bMiniGameInProgress;
    // was main.scm's global 709 (0xa4a474), which sa-mp writes to toggle stunt bonuses
    static int32 bStuntBonusEnabled;
    static int16 CardStack[NUM_CARDS_IN_STACK];
    static int16 CardStackPosition;

    static void Init();

    static void ClearSpaceForMissionEntity(const CVector& Coors, CEntity* pEnt);
    static void HighlightImportantArea(u_native AreaID, float X1, float Y1, float X2, float Y2, float CentreZ);
    static bool IsPedStopped(CPed* pPedToCheck);
    static void RemoveThisPed(CPed* pPed);
    static void CleanUpThisVehicle(CVehicle* pVehicle);
    static void CleanUpThisObject(CObject* pObj);
    static int32 GetNewUniqueScriptThingIndex(int32 ArrayIndex, uint8 ArrayToUse);
    static int32 GetActualScriptThingIndex(int32 Index, uint8 ArrayToUse);

    static void ScriptConnectLodsFunction(int32 ObjectId1, int32 ObjectId2);
};
