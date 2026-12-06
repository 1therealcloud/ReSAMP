// what is left of CTheScripts without the scm interpreter: hud/text state, searchlights, the card stack and the
// helpers the engine, the native brains and the network code use
#pragma once

#include "../Core/Debug.h"
#include "../Core/dma.h"
#include "../Maths/Vector.h"
#include "../Renderer/color.h"

#include <rwcore.h>

#include <string.h>

class CEntity;
class CObject;
class CPed;
class CSprite2d;
class CVehicle;

#define SCRIPT_TEXT_LABEL_LENGTH 8
#define NUM_INTRO_TEXT_LINES 96
#define NUM_INTRO_RECTANGLES 128
#define NUM_SCRIPT_SPRITES 128
#define NUM_CARDS_IN_STACK 312 // six decks of 52
#define NUM_CARDS_IN_DECK 52
#define NUM_SCRIPT_SEARCHLIGHTS 8

// a script thing's handle: its array index in the low 16 bits and its slot's reference count above
#define SCRIPT_THING_INDEX_MASK 0xffff
#define SCRIPT_THING_REFERENCE_SHIFT 16
#define SCRIPT_THING_MAX_REFERENCE 0xfffe

// a z coordinate at or below this asks for the ground's
#define SCRIPT_FIND_GROUND_Z (-100.0f)

#define UPSIDEDOWN_CAR_MAX_UP_Z 0.3f

// intro text line defaults: scale, and the per-frame reset's wrap and centre size on the 640-wide screen
#define INTRO_TEXT_X_SCALE 0.48f
#define INTRO_TEXT_Y_SCALE 1.12f
#define INTRO_TEXT_WRAP_X 182.0f
#define INTRO_TEXT_CENTRE_SIZE DEFAULT_SCREEN_WIDTH

#define SCRIPT_STAND_STILL_FOREVER 999999 // a stand still time that never runs out
#define SCRIPT_MAX_ENTITIES_FOUND 16
#define SCRIPT_LOOK_AT_FOREVER 0x7fffffff

// script_searchlight_struct::SearchLightState's top bit: set while the light moves
#define SEARCHLIGHT_STATE_ACTIVE 0x80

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

struct intro_text_line
{
    float ScriptTextXScale;
    float ScriptTextYScale;
    CRGBA ScriptTextColor;
    bool ScriptTextJustify;
    bool ScriptTextCentre;
    bool ScriptTextBackgrnd;
    bool ScriptTextBackgrndOnlyText;
    float ScriptTextWrapX;
    float ScriptTextCentreSize;
    CRGBA ScriptTextBackgrndColor;
    bool ScriptTextProportional;
    CRGBA ScriptTextDropShadowColour;
    int8 ScriptTextDropShadow;
    int8 ScriptTextEdge;
    bool ScriptTextBeforeFade;
    bool ScriptTextRightJustify;
    uint8 Pad;
    int32 ScriptTextFontStyle;
    float ScriptTextAtX;
    float ScriptTextAtY;
    char ScriptTextLabel[SCRIPT_TEXT_LABEL_LENGTH];
    int32 NumberToInsert1;
    int32 NumberToInsert2;
};

enum EScriptWindowType
{
    WINDOW_NONE,
    WINDOW_HEADER_AND_TEXT,
    WINDOW_HEADER_NO_TEXT,
    WINDOW_SOLID_COLOUR,
    WINDOW_SPRITE_NO_ROTATION,
    WINDOW_SPRITE_WITH_ROTATION,
};

struct intro_script_rectangle
{
    EScriptWindowType eWindowType;
    bool ScriptRectBeforeFade;
    int16 ScriptSpriteIndex;
    float ScriptRectMinX;
    float ScriptRectMinY;
    float ScriptRectMaxX;
    float ScriptRectMaxY;
    float ScriptRectRotation;
    CRGBA ScriptRectColour;
    char pTitle[10];
    char pMessage[10];
    int32 nAlignment;
    int32 nSwirl;
};

// SearchLightState's low bits
enum
{
    SEARCHLIGHT_STATIONARY,
    SEARCHLIGHT_MOVING_TOWARDS_POINT1,
    SEARCHLIGHT_MOVING_TOWARDS_POINT2,
    SEARCHLIGHT_MOVING_TOWARDS_TARGET_ENTITY,
    SEARCHLIGHT_MOVING_TOWARDS_POINT1_TO_STOP,
};

struct script_searchlight_struct
{
    bool bUsed;
    bool bClipIfColliding;
    bool bRenderGroundLight;
    uint8 SearchLightState;
    uint16 ReferenceIndex;
    CVector SearchLightSource;
    CVector SearchLightPointAt;
    float Radius;
    float SourceRadius;
    CVector SearchLightPoint1;
    CVector SearchLightPoint2;
    float MoveSpeed;
    CEntity* pSearchLightSourceEntity;
    CEntity* pSearchLightTargetEntity;
    CObject* pSearchLightBase;
    CObject* pSearchLightHousing;
    CObject* pSearchLightBulb;
    CVector vecEllipseCentre;
    CVector vecEllipseForward;
    CVector vecEllipseSide;
};

// GetNewUniqueScriptThingIndex's and GetActualScriptThingIndex's ArrayToUse
#define SCRIPT_THING_SEARCHLIGHT 2
#define SCRIPT_THING_FIRE 5           // gFireManager.m_Fires
#define SCRIPT_THING_2D_EFFECT 6      // CScripted2dEffects (attractors)
#define SCRIPT_THING_DECISION_MAKER 7 // CDecisionMakerTypes
#define SCRIPT_THING_PED_GROUP 8      // CPedGroups

class CScriptState
{
public:
    static intro_text_line IntroTextLines[NUM_INTRO_TEXT_LINES];
    static uint16 NumberOfIntroTextLinesThisFrame;
    static uint8 UseTextCommands;
    static bool bUseMessageFormatting;
    static uint16 MessageCentre;
    static uint16 MessageWidth;
    static intro_script_rectangle IntroRectangles[NUM_INTRO_RECTANGLES];
    static uint16 NumberOfIntroRectanglesThisFrame;
    static CSprite2d ScriptSprites[NUM_SCRIPT_SPRITES];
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
    static script_searchlight_struct ScriptSearchLightArray[NUM_SCRIPT_SEARCHLIGHTS];
    static uint16 NumberOfScriptSearchLights;

    static void Init();
    static void Process();
    static void Shutdown()
    {
        RemoveScriptTextureDictionary();
    }
    static void RemoveScriptTextureDictionary();
    static void DrawScriptSpritesAndRectangles(bool bBeforeFade);

    static void ClearSpaceForMissionEntity(const CVector& Coors, CEntity* pEnt);
    static void HighlightImportantArea(u_native AreaID, float X1, float Y1, float X2, float Y2, float CentreZ);
    static bool IsPedStopped(CPed* pPedToCheck);
    static void RemoveThisPed(CPed* pPed);
    static void CleanUpThisVehicle(CVehicle* pVehicle);
    static void CleanUpThisObject(CObject* pObj);
    static int32 GetNewUniqueScriptThingIndex(int32 ArrayIndex, uint8 ArrayToUse);
    static int32 GetActualScriptThingIndex(int32 Index, uint8 ArrayToUse);

    static int32 AddScriptSearchLight(float NewSourceX, float NewSourceY, float NewSourceZ, CEntity* pSourceEntity, float NewPointAtX, float NewPointAtY, float NewPointAtZ,
                                      float NewRadius, float NewSourceRadius);
    static bool IsPointWithinSearchLight(CVector& Position, int32 ActualSearchlightIndex);
    static void ProcessAllSearchLights();
    static void RenderAllSearchLights();
    static uint16 GetNumberOfSearchLights()
    {
        return NumberOfScriptSearchLights;
    }
    static void AttachSearchlightToSearchlightObject(int32 ScriptSearchLightIndex, CObject* pBaseObject, CObject* pHousingObject, CObject* pBulbObject, float OffsetX,
                                                     float OffsetY, float OffsetZ);

    static void ScriptConnectLodsFunction(int32 ObjectId1, int32 ObjectId2);
};
