#include "Touch.h"

#include "../../App/Internal.h"
#include "../../Core/Console.h"
#include "../../Core/Log.h"
#include "../../Core/Maths/Maths.h"
#include "../../Core/Timer.h"
#include "../../FrontEnd/Frontend.h"
#include "../../FrontEnd/Hud.h"
#include "../../FrontEnd/MobileMenu.h"
#include "../../FrontEnd/Radar.h"
#include "../../GUI/Gui.h"
#include "../../GUI/Menu/ImGuiMenu.h"
#include "../../GUI/Windows/ScoreBoard.h"
#include "../../GUI/Windows/TouchBar.h"
#include "../../ModelInfo/ModelIds.h"
#include "../../ModelInfo/VehicleModelInfo.h"
#include "../../Renderer/Font.h"
#include "../../Renderer/RwStuff/MobileTextures.h"
#include "../../Renderer/ScreenScale.h"
#include "../../Renderer/Sprite2d.h"
#include "../../Vehicles/Vehicle.h"
#include "../../World/Camera/Camera.h"
#include "../../World/Pickups.h"
#include "../../World/Pools.h"
#include "../PedIntelligence.h"
#include "../PlayerPed.h"
#include "../Stats.h"
#include "ControllerConfig.h"

#include <algorithm>
#include <iterator>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

// the numbers are the mobile game's, its places are on a 640 x 448 screen: a centre and a half size
#define TOUCH_MAX_FINGERS 8
#define TOUCH_BUTTON_MARGIN 1.2f               // a touch beside a button still counts in its enlarged area
#define TOUCH_SWIPE_DISTANCE 0.015f            // of the screen's width
#define TOUCH_DOUBLE_TAP_TIME 330
#define TOUCH_HOLD_TIME 500
#define TOUCH_HOLD_DISTANCE 10.0f
#define TOUCH_FADE_SPEED 768.0f                  // alpha a second
#define TOUCH_MOVE_RADIUS 0.45f                  // the sticks' of their area's width
#define TOUCH_STEER_RADIUS 0.65f                 // less the sensitivity
#define TOUCH_CAMERA_ZOOM_STEP 0.065f            // two fingers going apart this far of the screen's width bring the camera a step closer
#define TOUCH_FLICK_DISTANCE 0.0049f             // of the screen's width
#define TOUCH_BURNOUT_SPEED 15.0f                // km/h
#define TOUCH_STANDING_SPEED 0.42f               // km/h
#define TOUCH_WHEELIE_SPEED 15.0f
#define TOUCH_WHEELIE_ANGLE 0.5f            // of the vehicle's forward z, a stoppie has it negative
#define TOUCH_WHEELIE_UP_ANGLE 0.2f
#define TOUCH_WHEELIE_TIME 1.5f            // it ends if the wheel isn't up by then
#define TOUCH_HOP_TIME 120                 // a second tap this long is a hop's, pedalling has shorter ones
#define TOUCH_HYDRAULICS_LOCK_TIME 2000
#define TOUCH_CLIMB_STICK 0.5f
#define TOUCH_NUB_SIZE 0.15f
#define TOUCH_WIDE_ASPECT 1.5f              // narrower screens have a layout of their own
#define TOUCH_PULSE_TIME 100                // a tap's press, long enough for the server's sync to see it
#define TOUCH_LOOK_SPEED 1150.0f            // the mouse's movement for a swipe over the whole width
#define TOUCH_RADAR_MARGIN 10.0f            // over the radar for its north blip, a long screen would cut it
#define TOUCH_BAR_LEFT 8.0f
#define TOUCH_BAR_LOWEST 180.0f            // a longer chat goes over it, there's the stick under it
#define TOUCH_BAR_WIDTH 28.0f
#define TOUCH_BAR_HEIGHT 36.0f
#define TOUCH_BAR_GAP 2.0f
#define TOUCH_BAR_MARGIN 4.0f
#define TOUCH_CHAT_WIDTH 400            // the gui's units
#define TOUCH_TAP_EFFECTS 4
#define TOUCH_TAP_EFFECT_TIME 0.4f            // seconds
#define TOUCH_RING_SEGMENTS 16
#define TOUCH_MIN_TILT 0.05f            // m/s^2
#define TOUCH_MIN_SPRINT_ENERGY -150.0f
#define TOUCH_ENTER_RANGE 10.0f            // a vehicle this near is in the enter button's picture

enum eTouchWidget
{
    // the areas are under the buttons
    TOUCH_LOOK,
    TOUCH_CHAT,
    TOUCH_MOVE,
    TOUCH_STEER,
    TOUCH_SPRINT_AREA,            // the adapted controls', instead of the buttons
    TOUCH_ACCELERATE_AREA,
    TOUCH_RADIO,
    TOUCH_PLAYER_INFO,
    TOUCH_RADAR,
    TOUCH_FIRST_BUTTON,

    TOUCH_ENTER_CAR = TOUCH_FIRST_BUTTON,
    TOUCH_PASSENGER,
    TOUCH_SWAP_WEAPON,
    TOUCH_ATTACK,
    TOUCH_TARGET,
    TOUCH_SHOOT,
    TOUCH_SHOOT_ALT,
    TOUCH_SPRINT,
    TOUCH_JETPACK_DOWN,
    TOUCH_ZOOM_IN,
    TOUCH_ZOOM_OUT,
    TOUCH_ACCELERATE,
    TOUCH_BRAKE,
    TOUCH_HANDBRAKE,
    TOUCH_STEER_LEFT,
    TOUCH_STEER_RIGHT,
    TOUCH_VEHICLE_LEFT,
    TOUCH_VEHICLE_RIGHT,
    TOUCH_VEHICLE_SHOOT,
    TOUCH_VEHICLE_SHOOT_ALT,
    TOUCH_HYDRAULICS,
    TOUCH_NOZZLE_UP,
    TOUCH_NOZZLE_DOWN,
    TOUCH_HORN,
    TOUCH_CAMERA,
    // sa-mp's, the mobile game has none: they're in the bar, CTouchBar
    TOUCH_FIRST_BAR_BUTTON,
    TOUCH_BAR_TOGGLE = TOUCH_FIRST_BAR_BUTTON,
    TOUCH_YES,
    TOUCH_NO,
    TOUCH_GROUP_BACK,
    TOUCH_WALK,
    TOUCH_SUBMISSION,

    NUM_TOUCH_WIDGETS
};

enum eTouchSize
{
    TOUCH_SMALLER,
    TOUCH_SMALL,
    TOUCH_MEDIUM,
    TOUCH_LARGE,
    TOUCH_LARGER,
};

struct TouchPlace
{
    int16 x, y;
    eTouchSize size;
};

struct TouchButton
{
    TouchPlace wide, narrow;
    int32 action;                    // -1 for the ones that do something else
    const char* pTexture;            // NULL: a circle with the label
    const char* pLabel;
};

// from TOUCH_FIRST_BUTTON
static const TouchButton s_aButtons[] = {
    {{607, 246, TOUCH_MEDIUM}, {600, 251, TOUCH_LARGE}, VEHICLE_ENTER_EXIT, "hud_car", "F"},
    {{554, 246, TOUCH_MEDIUM}, {606, 192, TOUCH_MEDIUM}, GROUP_CONTROL_FWD, "enterandexit", "G"},
    {{554, 246, TOUCH_MEDIUM}, {606, 192, TOUCH_MEDIUM}, PED_ANSWER_PHONE, "hud_swapgun", "TAB"},
    {{607, 310, TOUCH_MEDIUM}, {599, 315, TOUCH_LARGE}, PED_FIREWEAPON, "punch", "HIT"},
    {{607, 310, TOUCH_MEDIUM}, {599, 315, TOUCH_LARGE}, -1, "hud_lockon", "AIM"},
    {{553, 310, TOUCH_MEDIUM}, {538, 315, TOUCH_LARGE}, PED_FIREWEAPON, "shoot", "FIRE"},
    {{31, 247, TOUCH_MEDIUM}, {37, 240, TOUCH_LARGE}, PED_FIREWEAPON, "leftshoot", "FIRE"},
    {{603, 381, TOUCH_LARGE}, {598, 383, TOUCH_LARGER}, PED_SPRINT, "sprint", "RUN"},
    {{541, 381, TOUCH_LARGE}, {529, 383, TOUCH_LARGER}, PED_JUMPING, "brake", "DOWN"},
    {{614, 143, TOUCH_SMALL}, {606, 139, TOUCH_SMALL}, PED_SNIPER_ZOOM_IN, "hud_plus", "+"},
    {{614, 191, TOUCH_SMALL}, {606, 192, TOUCH_SMALL}, PED_SNIPER_ZOOM_OUT, "hud_minus", "-"},
    {{602, 380, TOUCH_LARGE}, {598, 383, TOUCH_LARGER}, VEHICLE_ACCELERATE, "accelerate", "GAS"},
    {{541, 381, TOUCH_LARGE}, {529, 383, TOUCH_LARGER}, VEHICLE_BRAKE, "brake", "BRAKE"},
    {{607, 310, TOUCH_MEDIUM}, {601, 315, TOUCH_LARGE}, VEHICLE_HANDBRAKE, "handbrake", "HAND"},
    {{36, 380, TOUCH_LARGE}, {41, 383, TOUCH_LARGER}, VEHICLE_STEER_LEFT, "hud_left", "<"},
    {{99, 381, TOUCH_LARGE}, {111, 383, TOUCH_LARGER}, VEHICLE_STEER_RIGHT, "hud_right", ">"},
    {{42, 389, TOUCH_MEDIUM}, {41, 389, TOUCH_LARGE}, VEHICLE_LOOKLEFT, "leftshoot", "<"},
    {{97, 389, TOUCH_MEDIUM}, {106, 389, TOUCH_LARGE}, VEHICLE_LOOKRIGHT, "shoot", ">"},
    {{554, 310, TOUCH_MEDIUM}, {538, 315, TOUCH_LARGE}, VEHICLE_FIREWEAPON, "shoot", "FIRE"},
    {{554, 245, TOUCH_MEDIUM}, {538, 249, TOUCH_LARGE}, VEHICLE_FIREWEAPON_ALT, "hud_rockets", "FIRE2"},
    {{554, 245, TOUCH_MEDIUM}, {538, 249, TOUCH_LARGE}, -1, "hydrauliccar", "HYD"},
    {{500, 245, TOUCH_MEDIUM}, {476, 249, TOUCH_LARGE}, VEHICLE_TURRETUP, "menu_up", "UP"},
    {{500, 310, TOUCH_MEDIUM}, {476, 315, TOUCH_LARGE}, VEHICLE_TURRETDOWN, "menu_down", "DOWN"},
    {{614, 191, TOUCH_SMALL}, {606, 139, TOUCH_MEDIUM}, VEHICLE_HORN, "horn", "H"},
    // beside the horn, over it as in the mobile game it touches the wanted stars
    {{573, 191, TOUCH_SMALL}, {606, 192, TOUCH_MEDIUM}, CAMERA_CHANGE_VIEW_ALL_SITUATIONS, "cam-toggle", "V"},
    // PlaceBar has the places of these
    {{}, {}, -1, NULL, NULL},
    {{}, {}, CONVERSATION_YES, NULL, "Y"},
    {{}, {}, CONVERSATION_NO, NULL, "N"},
    {{}, {}, GROUP_CONTROL_BWD, NULL, "H"},
    {{}, {}, PED_WALK, NULL, "ALT"},
    {{}, {}, TOGGLE_SUBMISSIONS, NULL, "2"},
};
static_assert(std::size(s_aButtons) == NUM_TOUCH_WIDGETS - TOUCH_FIRST_BUTTON, "a place for each button");
static_assert(NUM_TOUCH_WIDGETS - TOUCH_FIRST_BAR_BUTTON == CTouchBar::NUM_BUTTONS, "the bar has the same buttons");

static const float s_aButtonSizes[] = {14.0f, 17.0f, 24.0f, 29.0f, 32.0f};

enum eSteering
{
    STEERING_STICK,
    STEERING_BUTTONS,
    STEERING_FLICK,
    NUM_STEERINGS,
};

// the buttons the player can move and resize
struct LayoutEntry
{
    int32 widget;
    const char* pName;               // in the config
    int32 screens;                   // eTouchLayoutScreen
    int32 buttonSteering;            // with the steering buttons: 1 only, 0 never, -1 whatever
};

static const LayoutEntry s_aLayoutEntries[] = {
    {TOUCH_ENTER_CAR, "enter", TOUCH_LAYOUT_ON_FOOT | TOUCH_LAYOUT_DRIVING, -1},
    {TOUCH_PASSENGER, "passenger", TOUCH_LAYOUT_ON_FOOT, -1},
    {TOUCH_ATTACK, "attack", TOUCH_LAYOUT_ON_FOOT, -1},
    {TOUCH_SHOOT, "shoot", TOUCH_LAYOUT_ON_FOOT, -1},
    {TOUCH_SHOOT_ALT, "shoot_left", TOUCH_LAYOUT_ON_FOOT, -1},
    {TOUCH_SPRINT, "sprint", TOUCH_LAYOUT_ON_FOOT, -1},
    {TOUCH_JETPACK_DOWN, "jetpack_down", TOUCH_LAYOUT_ON_FOOT, -1},
    {TOUCH_ZOOM_IN, "zoom_in", TOUCH_LAYOUT_ON_FOOT, -1},
    {TOUCH_ZOOM_OUT, "zoom_out", TOUCH_LAYOUT_ON_FOOT, -1},
    {TOUCH_ACCELERATE, "accelerate", TOUCH_LAYOUT_DRIVING, -1},
    {TOUCH_BRAKE, "brake", TOUCH_LAYOUT_DRIVING, -1},
    {TOUCH_HANDBRAKE, "handbrake", TOUCH_LAYOUT_DRIVING, -1},
    {TOUCH_STEER_LEFT, "steer_left", TOUCH_LAYOUT_DRIVING, 1},
    {TOUCH_STEER_RIGHT, "steer_right", TOUCH_LAYOUT_DRIVING, 1},
    {TOUCH_VEHICLE_LEFT, "side_left", TOUCH_LAYOUT_DRIVING, 0},
    {TOUCH_VEHICLE_RIGHT, "side_right", TOUCH_LAYOUT_DRIVING, 0},
    // over the steering buttons
    {TOUCH_VEHICLE_LEFT, "side_left_high", TOUCH_LAYOUT_DRIVING, 1},
    {TOUCH_VEHICLE_RIGHT, "side_right_high", TOUCH_LAYOUT_DRIVING, 1},
    {TOUCH_VEHICLE_SHOOT, "vehicle_shoot", TOUCH_LAYOUT_DRIVING, -1},
    {TOUCH_VEHICLE_SHOOT_ALT, "vehicle_shoot_alt", TOUCH_LAYOUT_DRIVING, -1},
    {TOUCH_NOZZLE_UP, "lift_up", TOUCH_LAYOUT_DRIVING, -1},
    {TOUCH_NOZZLE_DOWN, "lift_down", TOUCH_LAYOUT_DRIVING, -1},
    {TOUCH_HORN, "horn", TOUCH_LAYOUT_DRIVING, -1},
    {TOUCH_CAMERA, "camera", TOUCH_LAYOUT_DRIVING, -1},
};
static_assert(std::size(s_aLayoutEntries) <= TOUCH_LAYOUT_MAX_BUTTONS, "the editor's list");

// the moved ones: "accelerate:602,380,29|brake:..."
class CTouchLayoutVar : public CConVarBase
{
public:
    struct Place
    {
        bool bMoved;
        CVector2D centre;
        float fSize;
    };

    CTouchLayoutVar(const char* pName, const char* pDescription) : CConVarBase(pName, pDescription, CVAR_SAVE, NULL) {}

    const Place& GetPlace(int32 entry) const
    {
        return m_aPlaces[entry];
    }
    void SetPlace(int32 entry, const Place& place)
    {
        m_aPlaces[entry] = place;
        Changed();
    }

    std::string GetText() const override
    {
        std::string text;
        for (size_t i = 0; i < std::size(m_aPlaces); i++)
        {
            const Place& place = m_aPlaces[i];
            if (!place.bMoved)
                continue;
            char entry[64];
            StrPrintf(entry, "%s%s:%.1f,%.1f,%.1f", text.empty() ? "" : "|", s_aLayoutEntries[i].pName, place.centre.x, place.centre.y, place.fSize);
            text += entry;
        }
        return text.empty() ? GetDefaultText() : text;
    }
    std::string GetDefaultText() const override
    {
        return "default";
    }
    std::string GetLimitsText() const override
    {
        return "";
    }
    bool SetText(const char* pText) override
    {
        if (!Read(pText))
            return false;
        Changed();
        return true;
    }
    void LoadText(const char* pText) override
    {
        Read(pText);
    }
    void Reset() override
    {
        SetText("default");
    }
    void Toggle() override {}
    bool IsSwitch() const override
    {
        return false;
    }

private:
    bool Read(const char* pText)
    {
        Place aPlaces[std::size(s_aLayoutEntries)] = {};
        const std::string text = pText;
        for (size_t start = 0; text != "default" && start < text.size();)
        {
            const size_t end = CMaths::Min(text.find('|', start), text.size());
            const std::string entry = text.substr(start, end - start);
            start = end + 1;
            const size_t colon = entry.find(':');
            Place place = {true};
            if (colon == std::string::npos || sscanf(entry.c_str() + colon, ":%f,%f,%f", &place.centre.x, &place.centre.y, &place.fSize) != 3)
                return false;
            // a wrong place would hide the button for good
            if (!(place.centre.x >= 0.0f && place.centre.x <= DEFAULT_SCREEN_WIDTH && place.centre.y >= 0.0f && place.centre.y <= DEFAULT_SCREEN_HEIGHT && place.fSize >= 5.0f &&
                  place.fSize <= 60.0f))
                return false;
            for (size_t i = 0; i < std::size(aPlaces); i++)
            {
                if (entry.compare(0, colon, s_aLayoutEntries[i].pName) == 0)
                    aPlaces[i] = place;
            }
        }
        std::copy(std::begin(aPlaces), std::end(aPlaces), m_aPlaces);
        return true;
    }

    Place m_aPlaces[std::size(s_aLayoutEntries)] = {};
};

// the pictures that take a button's place, after the buttons' own ones
static const char* const s_apPictures[] = {
    "hud_circle",
    "hud_analognub",
    "hud_car",
    "hud_bike",
    "hud_bicycle",
    "hud_boat",
    "hud_chopper",
    "hud_plane",
    "hud_monstertruck",
    "hud_train",
    "hud_trailer",
    "hud_nitro",
    "hud_swim",
    "hud_ticks",
    "hud_dive",
    "hud_parachute",
    "hud_drop_jetpack",
    "hud_x",
    "hud_left",
    "hud_right",
    "lock",
    "arrow",
    "cornergradient",
    "accelerate_solo",
    // the weapons'
    "brassknuckle",
    "hud_golfclub",
    "hud_nightstick",
    "hud_knife",
    "hud_bat",
    "shovel",
    "hud_poolcue",
    "hud_katana",
    "hud_chainsaw",
    "hud_dildo1",
    "hud_dildo2",
    "hud_flowers",
    "hud_cane",
    "hud_throw",
    "hud_teargas",
    "flamethrower",
    "hud_detonator",
    "hud_spraycan",
    "hud_extinguisher",
    "goggles",
};

static const char* GetWeaponPicture(eWeaponType type)
{
    static const char* const s_apMelee[] = {"punch",       "brassknuckle", "hud_golfclub", "hud_nightstick", "hud_knife",  "hud_bat",    "shovel",
                                            "hud_poolcue", "hud_katana",   "hud_chainsaw", "hud_dildo1",     "hud_dildo1", "hud_dildo2", "hud_dildo2",
                                            "hud_flowers", "hud_cane",     "hud_throw",    "hud_teargas",    "hud_throw"};
    if (type >= 0 && type < (int32)std::size(s_apMelee))
        return s_apMelee[type];
    switch (type)
    {
        case WEAPONTYPE_FLAMETHROWER:
            return "flamethrower";
        case WEAPONTYPE_REMOTE_SATCHEL_CHARGE:
            return "hud_throw";
        case WEAPONTYPE_DETONATOR:
            return "hud_detonator";
        case WEAPONTYPE_SPRAYCAN:
            return "hud_spraycan";
        case WEAPONTYPE_EXTINGUISHER:
            return "hud_extinguisher";
        case WEAPONTYPE_NIGHTVISION:
        case WEAPONTYPE_INFRARED:
            return "goggles";
        case WEAPONTYPE_PARACHUTE:
            return "hud_parachute";
        default:
            return "shoot";
    }
}

struct Finger
{
    SDL_FingerID id;
    int32 widget;            // where it began, -1 for a finger nothing takes
    CVector2D pos;
    CVector2D anchor;
    Uint64 startTime;
    float fScrollY;            // how far it has scrolled the chat
    bool bScrolled;
    bool bMoved;            // it left the hold's distance
    bool bNearButton;
    bool bLooksBehind;            // until it's up
    Uint64 lookTime;              // since when it may
};

struct Widget
{
    bool bShown;
    CVector2D centre;
    CVector2D halfSize;
    float fAlpha;
    const char* pPicture;
    Uint64 lastTap;
};

struct TapEffect
{
    CVector2D pos;
    Uint64 startTime;            // 0 for none
};

struct DrawnItem
{
    CRect rect;
    rw::Texture* pTexture;
    const char* pLabel;
    CRGBA colour;
    bool bDoor;
    float fTop, fBottom;            // the part of it that's drawn
    float fRing;                    // how much of a circle it's drawn round, 0 for all of it
};

#if defined(PLATFORM_ANDROID)
#define TOUCH_DEFAULT true
#else
#define TOUCH_DEFAULT false
#endif
static CConVar<bool> s_touch("cl_touch", TOUCH_DEFAULT, "The mobile game's buttons on a touch screen", CVAR_SAVE | CVAR_OPTION | CVAR_RESTART);
static CConVar<int32> s_steering("cl_touch_steering", STEERING_STICK, 0, NUM_STEERINGS - 1, "Steering on a touch screen: 0 a stick, 1 two buttons, 2 a flick to a side", CVAR_SAVE);
static CConVar<float> s_stickSensitivity("cl_touch_stick", 0.27f, 0.2f, 0.45f, "The steering stick's sensitivity on a touch screen", CVAR_SAVE);
static CConVar<bool> s_bikeStick("cl_touch_bike_stick", true, "Bikes have the steering stick whatever cl_touch_steering is, to lean", CVAR_SAVE);
static CConVar<bool> s_adapted("cl_touch_adapted", false, "The screen's lower right part runs and accelerates instead of the buttons", CVAR_SAVE);
static CConVar<bool> s_autoClimb("cl_touch_climb", true, "The stick held forward climbs up from a ledge", CVAR_SAVE);
static CTouchLayoutVar s_layout("cl_touch_layout", "Places of the touch buttons the player has moved, the menu's editor sets it");
static CConVar<float> s_lookSpeed("cl_touch_look", 1.0f, 0.1f, 5.0f, "How far a swipe turns the camera", CVAR_SAVE);
static CConVar<bool> s_cameraFollows("cl_touch_camera_follow", true, "The camera turns behind the player by itself, as in the mobile game", CVAR_SAVE);
static CConVar<int32> s_tilt("cl_touch_tilt", 0, 0, 2, "Tilting the phone steers: 0 no, 1 lightly, 2 strongly", CVAR_SAVE);
static CConVar<bool> s_vibration("cl_vibration", true, "The phone vibrates from crashes, shots and explosions", CVAR_SAVE);
static CConVar<bool> s_barOpen("cl_touch_bar", true, "The bar of sa-mp's keys on a touch screen is open", CVAR_SAVE);

static bool s_bEnabled;
static bool s_bPadUsed;
static bool s_bAiming;
static Finger s_aFingers[TOUCH_MAX_FINGERS];
static int32 s_nFingers;
static Widget s_aWidgets[NUM_TOUCH_WIDGETS];
static CVector2D s_look;            // the camera's movement since the last update, in widths
static float s_fPinch;              // two fingers going apart, in widths
static bool s_bCameraPinch;
static float s_fPinchStart;            // the camera's pinch
static int32 s_pinchStartZoom;
static bool s_abActions[NUM_OF_CONTROLLER_ACTIONS];
static Uint64 s_aPulseEnd[NUM_OF_CONTROLLER_ACTIONS];
static CVector2D s_stick;
static bool s_bAny;
static CVector2D s_stickCentre, s_stickNub;            // on the screen
static float s_fStickRadius, s_fNubSize;               // the radius is 0 while it isn't held
static int32 s_flick;                                  // -1 left, 1 right
static bool s_bFlickSteering;
static bool s_bBurnout;
static bool s_bHandbrakeBurnout;
static bool s_bWheelie, s_bStoppie;
static float s_fWheelieTime;            // with the wheel still down
static bool s_bHop;
static bool s_bSecondHit;            // the attack button's second tap
static int32 s_hydraulicsX, s_hydraulicsY;
static bool s_bHydraulicsLocked;            // they stay after the finger's gone
static Uint64 s_hydraulicsTime;             // since when they're there
static bool s_bLiftReversed;                // the stick's down is up for it
static TapEffect s_aTapEffects[TOUCH_TAP_EFFECTS];
static float s_fTired;            // of the running, 0 to 1
static SDL_Sensor* s_pTiltSensor;
static SDL_Haptic* s_pVibrator;
static int16 s_vibrationLeft;

static rw::Texture* s_apTextures[std::size(s_aButtons) + std::size(s_apPictures)];

// the render thread's
static DrawnItem s_aDrawn[NUM_TOUCH_WIDGETS + 16 + TOUCH_TAP_EFFECTS];
static int32 s_nDrawn;

static float ScreenWidth()
{
    return (float)RsGlobal.screenWidth;
}

static float ScreenHeight()
{
    return (float)RsGlobal.screenHeight;
}

static bool IsWide()
{
    return ScreenWidth() / ScreenHeight() >= TOUCH_WIDE_ASPECT;
}

static rw::Texture* GetPicture(const char* pName)
{
    if (!pName)
        return NULL;
    for (size_t i = 0; i < std::size(s_aButtons); i++)
    {
        if (s_aButtons[i].pTexture && strcmp(s_aButtons[i].pTexture, pName) == 0)
            return s_apTextures[i];
    }
    for (size_t i = 0; i < std::size(s_apPictures); i++)
    {
        if (strcmp(s_apPictures[i], pName) == 0)
            return s_apTextures[std::size(s_aButtons) + i];
    }
    return NULL;
}

void CTouchInterface::Initialise()
{
    s_bEnabled = s_touch.Get();
    if (!s_bEnabled || !CMobileTextures::IsActive())
        return;
    for (size_t i = 0; i < std::size(s_aButtons); i++)
    {
        // some share one
        if (s_aButtons[i].pTexture && !GetPicture(s_aButtons[i].pTexture))
            s_apTextures[i] = CMobileTextures::LoadControl(s_aButtons[i].pTexture);
        else
            s_apTextures[i] = NULL;
    }
    for (size_t i = 0; i < std::size(s_apPictures); i++)
        s_apTextures[std::size(s_aButtons) + i] = CMobileTextures::LoadControl(s_apPictures[i]);
}

void CTouchInterface::Shutdown()
{
    if (s_pTiltSensor)
        SDL_CloseSensor(s_pTiltSensor);
    s_pTiltSensor = NULL;
    if (s_pVibrator)
        SDL_CloseHaptic(s_pVibrator);
    s_pVibrator = NULL;
    for (rw::Texture*& pTexture : s_apTextures)
    {
        if (pTexture)
            pTexture->destroy();
        pTexture = NULL;
    }
}

bool CTouchInterface::IsEnabled()
{
    return s_bEnabled;
}

static bool IsMenuUp()
{
    return FrontEndMenuManager.m_bMenuActive || CImGuiMenu::IsOpen() || gGameState != GS_PLAYING_GAME;
}

bool CTouchInterface::TakesFingers()
{
    return s_bEnabled && !IsMenuUp() && !GuiCursorVisible();
}

// the width scales the heights too: a longer screen has them bigger
void CTouchInterface::GetRadarPlace(CVector2D& centre, float& fRadius)
{
    fRadius = SCREEN_SCALE_X(45.0f);
    centre.x = SCREEN_SCALE_X(50.0f);
    centre.y = CMaths::Max(SCREEN_SCALE_Y(IsWide() ? 70.0f : 60.0f), fRadius + SCREEN_SCALE_Y(TOUCH_RADAR_MARGIN));
}

void CTouchInterface::GetPlayerInfoPlace(CVector2D& centre, CVector2D& halfSize)
{
    halfSize = CVector2D(SCREEN_SCALE_X(75.0f), SCREEN_SCALE_X(45.0f));
    centre.x = SCREEN_SCALE_X(555.0f);
    centre.y = CMaths::Max(SCREEN_SCALE_Y(IsWide() ? 70.0f : 62.0f), halfSize.y);
}

int32 CTouchInterface::GetChatLeft()
{
    if (!s_bEnabled)
        return 0;
    CVector2D centre;
    float fRadius;
    GetRadarPlace(centre, fRadius);
    return (int32)(centre.x + fRadius * (CHud::IsAltimeterDrawn() ? 1.4f : 1.0f) + HUD_SCALE_SQUARE(8.0f));
}

int32 CTouchInterface::GetButtonsLeft()
{
    return (int32)SCREEN_SCALE_X(IsWide() ? 530.0f : 505.0f);
}

void CTouchInterface::PadUsed()
{
    if (s_nFingers == 0)
        s_bPadUsed = true;
}

static bool IsInside(const Widget& widget, const CVector2D& pos, float fMargin)
{
    return fabs(pos.x - widget.centre.x) <= widget.halfSize.x * fMargin && fabs(pos.y - widget.centre.y) <= widget.halfSize.y * fMargin;
}

// it's likely a miss
static bool IsNearButton(const CVector2D& pos)
{
    return std::any_of(s_aWidgets + TOUCH_FIRST_BUTTON, s_aWidgets + NUM_TOUCH_WIDGETS,
                       [&pos](const Widget& widget) { return widget.bShown && (pos - widget.centre).Magnitude() < widget.halfSize.x * 2.0f; });
}

// the buttons that a drag on turns the camera too, so one thumb can fire and aim
static bool IsLookButton(int32 widget)
{
    return widget == TOUCH_SHOOT || widget == TOUCH_SHOOT_ALT || widget == TOUCH_VEHICLE_SHOOT;
}

// a finger may slide onto these from another button
static bool IsSlideButton(int32 widget)
{
    return widget == TOUCH_SPRINT || widget == TOUCH_ACCELERATE || widget == TOUCH_BRAKE || widget == TOUCH_STEER_LEFT || widget == TOUCH_STEER_RIGHT;
}

static int32 FindWidget(const CVector2D& pos)
{
    int32 found = -1;
    for (int32 i = 0; i < NUM_TOUCH_WIDGETS; i++)
    {
        if (s_aWidgets[i].bShown && IsInside(s_aWidgets[i], pos, 1.0f))
            found = i;
    }
    if (found >= TOUCH_FIRST_BUTTON)
        return found;

    float fNearest = 0.0f;
    int32 nearest = -1;
    for (int32 i = TOUCH_FIRST_BUTTON; i < NUM_TOUCH_WIDGETS; i++)
    {
        if (!s_aWidgets[i].bShown || !IsInside(s_aWidgets[i], pos, TOUCH_BUTTON_MARGIN))
            continue;
        const float fDistance = (pos - s_aWidgets[i].centre).Magnitude();
        if (nearest < 0 || fDistance < fNearest)
        {
            nearest = i;
            fNearest = fDistance;
        }
    }
    return nearest >= 0 ? nearest : found;
}

static bool IsDown(int32 widget)
{
    if (!s_aWidgets[widget].bShown)
        return false;
    for (int32 i = 0; i < s_nFingers; i++)
    {
        const Finger& finger = s_aFingers[i];
        if (finger.widget == widget && (IsLookButton(widget) || IsInside(s_aWidgets[widget], finger.pos, TOUCH_BUTTON_MARGIN)))
            return true;
        if (IsSlideButton(widget) && finger.widget >= TOUCH_FIRST_BUTTON && !IsLookButton(finger.widget) && IsInside(s_aWidgets[widget], finger.pos, 1.0f))
            return true;
    }
    return false;
}

static bool IsScope()
{
    const int16 mode = TheCamera.Cams[TheCamera.ActiveCam].Mode;
    return mode == CCam::MODE_SNIPER || mode == CCam::MODE_CAMERA;
}

// in widths, false without two fingers
static bool GetPinchDistance(float& fDistance)
{
    const Finger* pFirst = NULL;
    for (int32 i = 0; i < s_nFingers; i++)
    {
        if (s_aFingers[i].widget != TOUCH_LOOK)
            continue;
        if (pFirst)
        {
            fDistance = (s_aFingers[i].pos - pFirst->pos).Magnitude() / ScreenWidth();
            return true;
        }
        pFirst = &s_aFingers[i];
    }
    return false;
}

bool CTouchInterface::GetCameraZoom(int32& zoom)
{
    float fDistance;
    if (!s_aWidgets[TOUCH_LOOK].bShown || IsScope() || !GetPinchDistance(fDistance))
    {
        s_bCameraPinch = false;
        return false;
    }
    if (!s_bCameraPinch)
    {
        s_bCameraPinch = true;
        s_fPinchStart = fDistance;
        s_pinchStartZoom = zoom;
    }
    const int32 steps = CMaths::Max(-2, CMaths::Min((int32)((fDistance - s_fPinchStart) / TOUCH_CAMERA_ZOOM_STEP), 2));
    if (steps == 0)
        return false;
    zoom = CMaths::Max(1, CMaths::Min(s_pinchStartZoom - steps, 3));
    return true;
}

static const Finger* GetFingerOf(int32 widget)
{
    for (int32 i = 0; i < s_nFingers; i++)
    {
        if (s_aFingers[i].widget == widget)
            return &s_aFingers[i];
    }
    return NULL;
}

bool CTouchInterface::IsUsed()
{
    return s_bEnabled && !s_bPadUsed;
}

bool CTouchInterface::CameraFollows()
{
    return IsUsed() && s_cameraFollows.Get();
}

bool CTouchInterface::IsLooking()
{
    return std::any_of(s_aFingers, s_aFingers + s_nFingers, [](const Finger& finger) { return finger.widget == TOUCH_LOOK || IsLookButton(finger.widget); });
}

bool CTouchInterface::IsJetpackHovering()
{
    if (!s_aWidgets[TOUCH_JETPACK_DOWN].bShown)
        return false;
    const Finger* pLook = GetFingerOf(TOUCH_LOOK);
    if (pLook && !pLook->bMoved && SDL_GetTicks() - pLook->startTime > TOUCH_HOLD_TIME)
        return true;
    return IsDown(TOUCH_JETPACK_DOWN) && IsDown(TOUCH_SPRINT);
}

static void Pulse(int32 action)
{
    s_aPulseEnd[action] = SDL_GetTicks() + TOUCH_PULSE_TIME;
}

static bool IsMelee(eWeaponType type)
{
    return type < WEAPONTYPE_GRENADE;
}

static float GetForwardSpeed(const CVehicle* pVehicle)
{
    return DotProduct(pVehicle->m_vecMoveSpeed, pVehicle->GetForward()) * 180.0f;            // km/h
}

static void AddTapEffect(const CVector2D& pos)
{
    TapEffect* pOldest = std::min_element(s_aTapEffects, s_aTapEffects + TOUCH_TAP_EFFECTS, [](const TapEffect& a, const TapEffect& b) { return a.startTime < b.startTime; });
    pOldest->pos = pos;
    pOldest->startTime = SDL_GetTicks();
}

static void DoubleTappedPedal(int32 widget)
{
    const CVehicle* pVehicle = FindPlayerVehicle();
    if (!pVehicle)
        return;
    const int32 type = pVehicle->GetVehicleType();
    const bool bArea = widget == TOUCH_ACCELERATE_AREA;

    if (bArea)
        s_bBurnout = pVehicle->m_vecMoveSpeed.Magnitude() * 180.0f < TOUCH_BURNOUT_SPEED;
    if (type != VEHICLE_TYPE_BIKE && type != VEHICLE_TYPE_BMX)
        return;
    if (widget == TOUCH_BRAKE)
        s_bStoppie = true;
    else
    {
        s_bHop = type == VEHICLE_TYPE_BMX;
        s_bWheelie = bArea || fabs(GetForwardSpeed(pVehicle)) > TOUCH_WHEELIE_SPEED;
        s_fWheelieTime = 0.0f;
    }
}

static void Pressed(int32 widget, const CVector2D& pos)
{
    const Uint64 now = SDL_GetTicks();
    const bool bDoubleTap = now - s_aWidgets[widget].lastTap < TOUCH_DOUBLE_TAP_TIME;
    s_aWidgets[widget].lastTap = bDoubleTap ? 0 : now;
    // where a double tap is something of its own
    if (bDoubleTap && (widget == TOUCH_ACCELERATE || widget == TOUCH_ACCELERATE_AREA || widget == TOUCH_BRAKE || widget == TOUCH_SPRINT || widget == TOUCH_SPRINT_AREA ||
                       (widget == TOUCH_MOVE && !IsScope())))
        AddTapEffect(pos);

    if (widget >= TOUCH_FIRST_BUTTON && s_aButtons[widget - TOUCH_FIRST_BUTTON].action >= 0)
        Pulse(s_aButtons[widget - TOUCH_FIRST_BUTTON].action);            // a tap that's over within a frame

    if (widget == TOUCH_ATTACK)
        s_bSecondHit = bDoubleTap;
    else if (bDoubleTap && (widget == TOUCH_ACCELERATE || widget == TOUCH_ACCELERATE_AREA || widget == TOUCH_BRAKE))
        DoubleTappedPedal(widget);

    if (widget == TOUCH_TARGET)
        s_bAiming = !s_bAiming;
    else if (widget == TOUCH_MOVE && bDoubleTap && !IsScope())
        Pulse(PED_DUCK);
    else if ((widget == TOUCH_SPRINT || widget == TOUCH_SPRINT_AREA) && bDoubleTap)
        Pulse(PED_JUMPING);
}

// the lines follow the finger, on the scrollbar it's the bar that does
static void DragChat(Finger& finger)
{
    const float fLine = (float)((pChatWindow->m_nCharHeight + 1) * GuiPixelScale());
    const bool bScrollbar = finger.anchor.x < pChatWindow->m_nTextLeft * GuiPixelScale();
    const float fStep = bScrollbar ? -fLine * pChatWindow->m_nShownLines / CChatWindow::MAX_MESSAGES : fLine;
    const int32 lines = (int32)((finger.pos.y - finger.fScrollY) / fStep);
    if (lines == 0)
        return;
    pChatWindow->ScrollLines(-lines);
    finger.fScrollY += lines * fStep;
    finger.bScrolled = true;
}

static void Released(const Finger& finger)
{
    const float fSwipe = finger.pos.x - finger.anchor.x;
    const bool bSwiped = fabs(fSwipe) > ScreenWidth() * TOUCH_SWIPE_DISTANCE;

    switch (finger.widget)
    {
        case TOUCH_PLAYER_INFO:
            if (bSwiped)
                Pulse(fSwipe < 0.0f ? PED_CYCLE_WEAPON_LEFT : PED_CYCLE_WEAPON_RIGHT);
            else
                CConsole::Execute("scoreboard");
            break;
        case TOUCH_RADIO:
            if (bSwiped)
                Pulse(fSwipe < 0.0f ? VEHICLE_RADIO_STATION_DOWN : VEHICLE_RADIO_STATION_UP);
            break;
        case TOUCH_RADAR:
            if (SDL_GetTicks() - finger.startTime < TOUCH_HOLD_TIME)
                FrontEndMenuManager.m_bWantsToOpenMenu = true;
            break;
        case TOUCH_CHAT:
            if (!finger.bScrolled && !bSwiped && SDL_GetTicks() - finger.startTime < TOUCH_HOLD_TIME)
                CConsole::Execute("chat_open");
            break;
        case TOUCH_BAR_TOGGLE:
            s_barOpen.Set(!s_barOpen.Get());
            break;
        case TOUCH_ATTACK:
        {
            // the second hit is the pc's enter key with the aim one
            CPlayerPed* pPed = FindPlayerPed();
            if (s_bSecondHit && pPed && IsMelee(pPed->GetWeapon()->m_eWeaponType) && !pPed->GetPedIntelligence()->GetTaskSwim() &&
                SDL_GetTicks() - finger.startTime < TOUCH_DOUBLE_TAP_TIME)
            {
                Pulse(PED_LOCK_TARGET);
                Pulse(VEHICLE_ENTER_EXIT);
            }
            break;
        }
        case TOUCH_HYDRAULICS:
            if (!finger.bMoved)
                s_bHydraulicsLocked = !s_bHydraulicsLocked;
            break;
    }
}

void CTouchInterface::FingerEvent(const SDL_TouchFingerEvent& event)
{
    if (!s_bEnabled)
        return;

    const CVector2D pos(event.x * ScreenWidth(), event.y * ScreenHeight());
    Finger* pFinger = std::find_if(s_aFingers, s_aFingers + s_nFingers, [&event](const Finger& finger) { return finger.id == event.fingerID; });
    const bool bKnown = pFinger != s_aFingers + s_nFingers;
    const bool bUp = event.type == SDL_EVENT_FINGER_UP || event.type == SDL_EVENT_FINGER_CANCELED;

    if (CMobileMenu::IsOpen())
    {
        // an up is always its, a finger that's gone would stay down there
        if (bUp || (!CImGuiMenu::IsOpen() && !GuiCursorVisible()))
            CMobileMenu::FingerEvent(event.fingerID, event.type, pos);
        return;
    }

    if (event.type == SDL_EVENT_FINGER_DOWN)
    {
        // the scoreboard's cursor is up with it, the place that opened it closes it
        if (pScoreBoard && pScoreBoard->m_bToggle && !IsMenuUp() && IsInside(s_aWidgets[TOUCH_PLAYER_INFO], pos, 1.0f))
        {
            CConsole::Execute("scoreboard");
            return;
        }
        if (bKnown || s_nFingers == TOUCH_MAX_FINGERS || !TakesFingers())
            return;
        s_bPadUsed = false;
        Finger& finger = s_aFingers[s_nFingers++];
        finger.id = event.fingerID;
        finger.widget = FindWidget(pos);
        finger.pos = finger.anchor = pos;
        finger.startTime = SDL_GetTicks();
        finger.bMoved = false;
        finger.bNearButton = IsNearButton(pos);
        finger.bLooksBehind = false;
        finger.lookTime = finger.startTime;
        finger.fScrollY = pos.y;
        finger.bScrolled = false;
        if (finger.widget >= 0)
            Pressed(finger.widget, pos);
        return;
    }
    if (!bKnown)
        return;

    if (pFinger->widget == TOUCH_LOOK || IsLookButton(pFinger->widget))
    {
        const Finger* pOther = NULL;
        for (int32 i = 0; i < s_nFingers; i++)
        {
            if (&s_aFingers[i] != pFinger && s_aFingers[i].widget == TOUCH_LOOK && pFinger->widget == TOUCH_LOOK)
                pOther = &s_aFingers[i];
        }
        if (pOther)
            s_fPinch += ((pos - pOther->pos).Magnitude() - (pFinger->pos - pOther->pos).Magnitude()) / ScreenWidth();
        else if (!pFinger->bLooksBehind)
        {
            s_look.x += (pos.x - pFinger->pos.x) / ScreenWidth();
            s_look.y += (pos.y - pFinger->pos.y) / ScreenWidth();
        }
    }
    pFinger->pos = pos;
    if (pFinger->widget == TOUCH_CHAT && pChatWindow)
        DragChat(*pFinger);
    if ((pos - pFinger->anchor).Magnitude() > TOUCH_HOLD_DISTANCE)
        pFinger->bMoved = true;

    if (bUp)
    {
        const Finger finger = *pFinger;
        *pFinger = s_aFingers[--s_nFingers];
        if (event.type == SDL_EVENT_FINGER_UP && finger.widget >= 0 && CTouchInterface::TakesFingers())
            Released(finger);
    }
}

static bool HasSteeringButtons()
{
    return s_steering.Get() == STEERING_BUTTONS;
}

static bool IsLayoutEntryUsed(const LayoutEntry& entry)
{
    return entry.buttonSteering < 0 || (entry.buttonSteering == 1) == HasSteeringButtons();
}

static void GetDefaultPlace(int32 widget, CVector2D& centre, float& fSize)
{
    const TouchButton& button = s_aButtons[widget - TOUCH_FIRST_BUTTON];
    const TouchPlace& place = IsWide() ? button.wide : button.narrow;
    centre = CVector2D(place.x, place.y);
    fSize = s_aButtonSizes[place.size];
    // over the two steering buttons
    if ((widget == TOUCH_VEHICLE_LEFT || widget == TOUCH_VEHICLE_RIGHT) && HasSteeringButtons())
        centre.y = 310.0f;
}

// round ones, the width is what scales them
static void GetButtonOnScreen(const CVector2D& place, float fSize, CVector2D& centre, float& fRadius)
{
    centre = CVector2D(SCREEN_SCALE_X(place.x), SCREEN_SCALE_Y(place.y));
    fRadius = SCREEN_SCALE_X(fSize * (IsWide() ? 0.85f : 1.0f));
}

static void PlaceArea(int32 widget, float x, float y, float fHalfWidth, float fHalfHeight)
{
    s_aWidgets[widget].centre = CVector2D(SCREEN_SCALE_X(x), SCREEN_SCALE_Y(y));
    s_aWidgets[widget].halfSize = CVector2D(SCREEN_SCALE_X(fHalfWidth), SCREEN_SCALE_Y(fHalfHeight));
}

static void PlaceWidgets()
{
    PlaceArea(TOUCH_LOOK, 320.0f, 224.0f, 320.0f, 224.0f);
    PlaceArea(TOUCH_MOVE, 120.0f, 348.0f, 120.0f, 100.0f);
    PlaceArea(TOUCH_STEER, 130.0f, 338.0f, 130.0f, 90.0f);
    PlaceArea(TOUCH_SPRINT_AREA, 520.0f, 348.0f, 120.0f, 100.0f);
    PlaceArea(TOUCH_ACCELERATE_AREA, 520.0f, 348.0f, 120.0f, 100.0f);
    PlaceArea(TOUCH_RADIO, 130.0f, 438.0f, 130.0f, 10.0f);
    CTouchInterface::GetPlayerInfoPlace(s_aWidgets[TOUCH_PLAYER_INFO].centre, s_aWidgets[TOUCH_PLAYER_INFO].halfSize);

    if (pChatWindow)
    {
        Widget& chat = s_aWidgets[TOUCH_CHAT];
        chat.halfSize = CVector2D(TOUCH_CHAT_WIDTH * GuiPixelScale() * 0.5f, pChatWindow->m_nWindowBottom * GuiPixelScale() * 0.5f);
        chat.centre = CVector2D(CTouchInterface::GetChatLeft() + chat.halfSize.x, chat.halfSize.y);
    }

    Widget& radar = s_aWidgets[TOUCH_RADAR];
    float fRadius;
    CTouchInterface::GetRadarPlace(radar.centre, fRadius);
    radar.halfSize = CVector2D(fRadius, fRadius);

    for (int32 i = TOUCH_FIRST_BUTTON; i < TOUCH_FIRST_BAR_BUTTON; i++)
    {
        CVector2D place;
        float fSize, fHalfSize;
        GetDefaultPlace(i, place, fSize);
        GetButtonOnScreen(place, fSize, s_aWidgets[i].centre, fHalfSize);
        s_aWidgets[i].halfSize = CVector2D(fHalfSize, fHalfSize);
        s_aWidgets[i].pPicture = s_aButtons[i - TOUCH_FIRST_BUTTON].pTexture;
    }
    for (size_t i = 0; i < std::size(s_aLayoutEntries); i++)
    {
        const CTouchLayoutVar::Place& place = s_layout.GetPlace((int32)i);
        if (!place.bMoved || !IsLayoutEntryUsed(s_aLayoutEntries[i]))
            continue;
        Widget& widget = s_aWidgets[s_aLayoutEntries[i].widget];
        float fHalfSize;
        GetButtonOnScreen(place.centre, place.fSize, widget.centre, fHalfSize);
        widget.halfSize = CVector2D(fHalfSize, fHalfSize);
    }
    // these are never up together
    for (const auto& [follower, leader] :
         {std::pair(TOUCH_TARGET, TOUCH_ATTACK), std::pair(TOUCH_HYDRAULICS, TOUCH_VEHICLE_SHOOT_ALT), std::pair(TOUCH_SWAP_WEAPON, TOUCH_PASSENGER)})
    {
        s_aWidgets[follower].centre = s_aWidgets[leader].centre;
        s_aWidgets[follower].halfSize = s_aWidgets[leader].halfSize;
    }
}

int32 CTouchInterface::GetLayout(TouchLayoutButton* aButtons, bool bDefault)
{
    int32 count = 0;
    for (size_t i = 0; i < std::size(s_aLayoutEntries); i++)
    {
        const LayoutEntry& entry = s_aLayoutEntries[i];
        if (!IsLayoutEntryUsed(entry) || (s_adapted.Get() && entry.widget == TOUCH_ACCELERATE))
            continue;
        TouchLayoutButton& button = aButtons[count++];
        button.entry = (int32)i;
        button.screens = entry.screens;
        const CTouchLayoutVar::Place& place = s_layout.GetPlace((int32)i);
        if (place.bMoved && !bDefault)
        {
            button.centre = place.centre;
            button.fSize = place.fSize;
        }
        else
            GetDefaultPlace(entry.widget, button.centre, button.fSize);
    }
    return count;
}

void CTouchInterface::SetLayout(const TouchLayoutButton* aButtons, int32 count)
{
    for (int32 i = 0; i < count; i++)
    {
        const TouchLayoutButton& button = aButtons[i];
        CTouchLayoutVar::Place place = {true, button.centre, button.fSize};
        CVector2D centre;
        float fSize;
        GetDefaultPlace(s_aLayoutEntries[button.entry].widget, centre, fSize);
        if ((centre - place.centre).Magnitude() < 0.1f && fSize == place.fSize)
            place = {};
        s_layout.SetPlace(button.entry, place);
    }
}

void CTouchInterface::GetLayoutPlace(const TouchLayoutButton& button, CVector2D& centre, float& fRadius)
{
    GetButtonOnScreen(button.centre, button.fSize, centre, fRadius);
}

void CTouchInterface::DrawLayoutButton(const TouchLayoutButton& button, const CRGBA& colour)
{
    CVector2D centre;
    float fRadius;
    GetLayoutPlace(button, centre, fRadius);
    const CRect rect(centre.x - fRadius, centre.y - fRadius, centre.x + fRadius, centre.y + fRadius);
    const char* pPicture = s_aButtons[s_aLayoutEntries[button.entry].widget - TOUCH_FIRST_BUTTON].pTexture;
    for (rw::Texture* pTexture : {GetPicture(pPicture), GetPicture("hud_circle")})
    {
        if (!pTexture)
            continue;
        CSprite2d sprite;
        sprite.mpTexture = pTexture;
        sprite.Draw(rect, colour);
        sprite.mpTexture = NULL;
    }
}

// the shown ones, side by side
static void PlaceBar()
{
    // under the radar and the chat, where the chat's input opens
    const Widget& radar = s_aWidgets[TOUCH_RADAR];
    float fTop = (radar.centre.y + radar.halfSize.y) / SCREEN_SCALE_Y(1.0f) + TOUCH_BAR_MARGIN;
    if (s_aWidgets[TOUCH_CHAT].bShown)
        fTop = CMaths::Max(fTop, pChatWindow->m_nWindowBottom * GuiPixelScale() / SCREEN_SCALE_Y(1.0f));
    fTop = CMaths::Min(fTop, TOUCH_BAR_LOWEST);

    float x = TOUCH_BAR_LEFT + TOUCH_BAR_WIDTH * 0.5f;
    for (int32 i = TOUCH_FIRST_BAR_BUTTON; i < NUM_TOUCH_WIDGETS; i++)
    {
        if (i != TOUCH_BAR_TOGGLE && !s_barOpen.Get())
            s_aWidgets[i].bShown = false;
        if (!s_aWidgets[i].bShown)
            continue;
        PlaceArea(i, x, fTop + TOUCH_BAR_HEIGHT * 0.5f, TOUCH_BAR_WIDTH * 0.5f, TOUCH_BAR_HEIGHT * 0.5f);
        x += TOUCH_BAR_WIDTH + TOUCH_BAR_GAP;
    }
}

static void Show(int32 widget)
{
    s_aWidgets[widget].bShown = true;
}

static void Show(int32 widget, const char* pPicture)
{
    s_aWidgets[widget].bShown = true;
    s_aWidgets[widget].pPicture = pPicture;
}

// a weapon that fires from the hip or strikes, the others are aimed first
static bool UsesAttackButton(eWeaponType type)
{
    return type <= WEAPONTYPE_MOLOTOV || type == WEAPONTYPE_FLAMETHROWER || (type >= WEAPONTYPE_REMOTE_SATCHEL_CHARGE && type <= WEAPONTYPE_EXTINGUISHER) ||
           type == WEAPONTYPE_NIGHTVISION || type == WEAPONTYPE_INFRARED || type == WEAPONTYPE_PARACHUTE;
}

static const char* GetVehiclePicture(CVehicle* pVehicle)
{
    switch (pVehicle->GetVehicleType())
    {
        case VEHICLE_TYPE_MONSTERTRUCK:
            return "hud_monstertruck";
        case VEHICLE_TYPE_HELI:
            return "hud_chopper";
        case VEHICLE_TYPE_PLANE:
            return "hud_plane";
        case VEHICLE_TYPE_BOAT:
            return "hud_boat";
        case VEHICLE_TYPE_TRAIN:
            return "hud_train";
        case VEHICLE_TYPE_BIKE:
            return "hud_bike";
        case VEHICLE_TYPE_BMX:
            return "hud_bicycle";
        case VEHICLE_TYPE_TRAILER:
            return "hud_trailer";
        default:
            return "hud_car";
    }
}

static CVehicle* FindNearVehicle(const CVector& pos)
{
    CVehicle* pNearest = NULL;
    float fNearest = TOUCH_ENTER_RANGE;
    CVehiclePool& pool = CPools::GetVehiclePool();
    for (int32 i = pool.GetSize() - 1; i >= 0; i--)
    {
        CVehicle* pVehicle = pool.GetSlot(i);
        if (!pVehicle || pVehicle->GetStatus() == STATUS_WRECKED)
            continue;
        const float fDistance = (pVehicle->GetPosition() - pos).Magnitude();
        if (fDistance < fNearest)
        {
            fNearest = fDistance;
            pNearest = pVehicle;
        }
    }
    return pNearest;
}

static void ShowOnFoot(CPlayerPed* pPed)
{
    const eWeaponType weapon = pPed->GetWeapon()->m_eWeaponType;
    const bool bSwimming = pPed->GetPedIntelligence()->GetTaskSwim() != NULL;
    const bool bJetPack = pPed->GetPedIntelligence()->GetTaskJetPack() != NULL;

    Show(TOUCH_MOVE);

    if (bSwimming || UsesAttackButton(weapon))
        s_bAiming = false;
    if (bSwimming)
        Show(TOUCH_ATTACK, "hud_dive");
    else if (UsesAttackButton(weapon))
        Show(TOUCH_ATTACK, GetWeaponPicture(weapon));
    else
        Show(TOUCH_TARGET, s_bAiming ? "hud_x" : "hud_lockon");

    if (s_bAiming)
    {
        Show(TOUCH_SHOOT);
        Show(TOUCH_SHOOT_ALT);
    }
    if (IsScope())
    {
        Show(TOUCH_ZOOM_IN);
        Show(TOUCH_ZOOM_OUT);
        return;
    }

    if (bJetPack)
    {
        Show(TOUCH_SPRINT, "accelerate");
        Show(TOUCH_JETPACK_DOWN);
    }
    else if (!s_bAiming)
        Show(s_adapted.Get() ? TOUCH_SPRINT_AREA : TOUCH_SPRINT, bSwimming ? "hud_swim" : "sprint");

    CVehicle* pVehicle = FindNearVehicle(pPed->GetPosition());
    if (bJetPack)
        Show(TOUCH_ENTER_CAR, "hud_drop_jetpack");
    else
        Show(TOUCH_ENTER_CAR, pVehicle ? GetVehiclePicture(pVehicle) : "hud_car");
    // it stands on a weapon of a slot that has one
    if (CPickups::PlayerOnWeaponPickup && !s_bAiming)
        Show(TOUCH_SWAP_WEAPON);
    else if (pVehicle && !s_bAiming && !bSwimming && !bJetPack)
        Show(TOUCH_PASSENGER);

    Show(TOUCH_GROUP_BACK);
    Show(TOUCH_WALK);
}

// something of it goes up and down
static bool HasLift(int32 model)
{
    return model == MODEL_HYDRA || model == MODEL_DUMPER || model == MODEL_PACKER || model == MODEL_DOZER || model == MODEL_TOWTRUCK || model == MODEL_TRACTOR ||
           model == MODEL_FORKLIFT || model == MODEL_ANDROM || model == MODEL_CEMENT;
}

static void ShowDriving(CPlayerPed* pPed, CVehicle* pVehicle)
{
    const int32 type = pVehicle->GetVehicleType();
    const bool bAir = type == VEHICLE_TYPE_HELI || type == VEHICLE_TYPE_PLANE;

    s_bAiming = false;
    Show(TOUCH_ENTER_CAR, GetVehiclePicture(pVehicle));
    Show(TOUCH_CAMERA);
    Show(TOUCH_RADIO);
    Show(TOUCH_VEHICLE_SHOOT, pVehicle->m_nNitroBoosts > 0 ? "hud_nitro" : "shoot");
    Show(TOUCH_HORN);
    if (pVehicle->pDriver != pPed)
        return;

    Show(s_adapted.Get() ? TOUCH_ACCELERATE_AREA : TOUCH_ACCELERATE, s_adapted.Get() ? "accelerate_solo" : "accelerate");
    Show(TOUCH_BRAKE);
    Show(TOUCH_SUBMISSION);
    // flying needs the stick
    const bool bStick = bAir || (s_bikeStick.Get() && (type == VEHICLE_TYPE_BIKE || type == VEHICLE_TYPE_BMX));
    s_bFlickSteering = s_steering.Get() == STEERING_FLICK && !bStick;
    if (HasSteeringButtons() && !bStick)
    {
        Show(TOUCH_STEER_LEFT);
        Show(TOUCH_STEER_RIGHT);
    }
    else
        Show(TOUCH_STEER);

    const int32 model = pVehicle->GetModelIndex();
    s_bLiftReversed = model == MODEL_FORKLIFT || model == MODEL_ANDROM || model == MODEL_CEMENT;
    if (HasLift(model))
    {
        Show(TOUCH_NOZZLE_UP);
        Show(TOUCH_NOZZLE_DOWN);
    }
    if (bAir)
    {
        // the rudder
        Show(TOUCH_VEHICLE_LEFT, "hud_left");
        Show(TOUCH_VEHICLE_RIGHT, "hud_right");
        Show(TOUCH_VEHICLE_SHOOT_ALT);
        return;
    }
    Show(TOUCH_HANDBRAKE);
    if (pVehicle->hFlagsLocal & HF_HYDRAULICS_INSTALLED)
        Show(TOUCH_HYDRAULICS);

    // the drive-by's, these have a water cannon instead
    if (model == MODEL_FIRETRUK || model == MODEL_SWATVAN)
        return;
    const CWeapon* pWeapon = &pPed->m_WeaponSlots[WEAPONSLOT_TYPE_SMG];
    if (pWeapon->m_eWeaponType != WEAPONTYPE_UNARMED && pWeapon->m_nAmmoTotal > 0)
    {
        Show(TOUCH_VEHICLE_LEFT);
        Show(TOUCH_VEHICLE_RIGHT);
    }
}

static void ShowWidgets()
{
    for (Widget& widget : s_aWidgets)
        widget.bShown = false;
    if (!CTouchInterface::TakesFingers() || s_bPadUsed || CTimer::m_UserPause)
    {
        s_bAiming = false;
        return;
    }

    PlaceWidgets();
    Show(TOUCH_LOOK);
    if (pChatWindow && pChatWindow->GetMode())
        Show(TOUCH_CHAT);
    Show(TOUCH_RADAR);
    Show(TOUCH_PLAYER_INFO);
    Show(TOUCH_BAR_TOGGLE);
    Show(TOUCH_YES);
    Show(TOUCH_NO);

    CPlayerPed* pPed = FindPlayerPed();
    if (!pPed || !pPed->IsAlive() || CPad::GetPad(0)->DisablePlayerControls || TheCamera.m_WideScreenOn)
    {
        s_bAiming = false;
        return;
    }
    CVehicle* pVehicle = FindPlayerVehicle();
    if (pVehicle)
        ShowDriving(pPed, pVehicle);
    else
        ShowOnFoot(pPed);
}

static void UpdateStick()
{
    const bool bSteer = s_aWidgets[TOUCH_STEER].bShown;
    const Finger* pFinger = GetFingerOf(bSteer ? TOUCH_STEER : TOUCH_MOVE);

    s_stick = CVector2D(0.0f, 0.0f);
    s_fStickRadius = 0.0f;
    if (!pFinger || !bSteer || !s_bFlickSteering)
        s_flick = 0;
    if (!pFinger || (!bSteer && !s_aWidgets[TOUCH_MOVE].bShown))
        return;

    // the first way it goes is kept until it's up
    if (bSteer && s_bFlickSteering)
    {
        const float fMoved = pFinger->pos.x - pFinger->anchor.x;
        if (s_flick == 0 && fabs(fMoved) > ScreenWidth() * TOUCH_FLICK_DISTANCE)
            s_flick = fMoved < 0.0f ? -1 : 1;
        s_stick.x = (float)s_flick;
        return;
    }

    // it's where the finger went down
    const float fHalfWidth = s_aWidgets[pFinger->widget].halfSize.x;
    s_fStickRadius = fHalfWidth * (bSteer ? TOUCH_STEER_RADIUS - s_stickSensitivity.Get() : TOUCH_MOVE_RADIUS);
    s_fNubSize = fHalfWidth * TOUCH_NUB_SIZE;
    s_stickCentre.x = CMaths::Max(pFinger->anchor.x, s_fStickRadius);
    s_stickCentre.y = CMaths::Min(pFinger->anchor.y, ScreenHeight() - s_fStickRadius);

    CVector2D offset = pFinger->pos - s_stickCentre;
    const float fDistance = offset.Magnitude();
    if (fDistance > s_fStickRadius)
        offset = CVector2D(offset.x * s_fStickRadius / fDistance, offset.y * s_fStickRadius / fDistance);
    s_stickNub = CVector2D(s_stickCentre.x + offset.x, s_stickCentre.y + offset.y);
    s_stick = CVector2D(offset.x / s_fStickRadius, offset.y / s_fStickRadius);

    // weaker round the middle
    if (bSteer)
    {
        for (float* pAxis : {&s_stick.x, &s_stick.y})
        {
            const float fSteer = fabs(*pAxis);
            *pAxis *= fSteer < 0.35f ? fSteer * (0.7f / 0.35f) : 1.0f - (1.0f - fSteer) * (0.3f / 0.65f);
        }
    }
}

// a finger on the button leans the car to where it's from the button's middle
static void UpdateHydraulics()
{
    if (!s_aWidgets[TOUCH_HYDRAULICS].bShown)
        s_bHydraulicsLocked = false;
    const Finger* pFinger = GetFingerOf(TOUCH_HYDRAULICS);
    if (pFinger && pFinger->bMoved)
    {
        const CVector2D offset = pFinger->pos - s_aWidgets[TOUCH_HYDRAULICS].centre;
        const int32 eighth = (int32)roundf(CMaths::ATan2(offset.y, offset.x) / (PI / 4.0f)) & 7;            // from the right one clockwise
        static const int32 s_aX[8] = {1, 1, 0, -1, -1, -1, 0, 1};
        const int32 x = s_aX[eighth], y = s_aX[(eighth + 6) & 7];
        if (x != s_hydraulicsX || y != s_hydraulicsY)
            s_hydraulicsTime = SDL_GetTicks();
        else if (SDL_GetTicks() - s_hydraulicsTime > TOUCH_HYDRAULICS_LOCK_TIME)
            s_bHydraulicsLocked = true;
        s_hydraulicsX = x;
        s_hydraulicsY = y;
    }
    else if (!s_bHydraulicsLocked)
        s_hydraulicsX = s_hydraulicsY = 0;

    // the stick's up is minus
    s_abActions[VEHICLE_TURRETLEFT] |= s_hydraulicsX < 0;
    s_abActions[VEHICLE_TURRETRIGHT] |= s_hydraulicsX > 0;
    s_abActions[VEHICLE_TURRETDOWN] |= s_hydraulicsY < 0;
    s_abActions[VEHICLE_TURRETUP] |= s_hydraulicsY > 0;
}

// held in a standing car it spins the wheels
static void UpdateHandbrake()
{
    const CVehicle* pVehicle = FindPlayerVehicle();
    if (!pVehicle || !IsDown(TOUCH_HANDBRAKE))
    {
        s_bHandbrakeBurnout = false;
        return;
    }
    const bool bCanSpin = !(pVehicle->hFlagsLocal & HF_HANDBRAKE_REARWHEELSTEER) || pVehicle->pHandling->Transmission.m_nDriveType == 'R';
    const bool bStanding = bCanSpin && pVehicle->GetVehicleType() != VEHICLE_TYPE_BMX && fabs(GetForwardSpeed(pVehicle)) < TOUCH_STANDING_SPEED;
    if (bStanding)
    {
        s_bHandbrakeBurnout = true;
        s_abActions[VEHICLE_HANDBRAKE] = false;
        s_aPulseEnd[VEHICLE_HANDBRAKE] = 0;
    }
    if (s_bHandbrakeBurnout)
        s_abActions[VEHICLE_ACCELERATE] = s_abActions[VEHICLE_BRAKE] = true;
}

// a bike's double taps, the stick leans by itself
static void UpdateLean()
{
    const Finger* pPedal = GetFingerOf(s_aWidgets[TOUCH_ACCELERATE_AREA].bShown ? TOUCH_ACCELERATE_AREA : TOUCH_ACCELERATE);
    const CVehicle* pVehicle = FindPlayerVehicle();
    if (!pVehicle || !pPedal)
        s_bWheelie = s_bHop = false;
    if (!pVehicle || !IsDown(TOUCH_BRAKE))
        s_bStoppie = false;
    if (!pVehicle)
        return;

    if (s_bHop && SDL_GetTicks() - pPedal->startTime > TOUCH_HOP_TIME)
        s_abActions[VEHICLE_FIREWEAPON_ALT] = true;

    if (s_aWidgets[TOUCH_STEER].bShown && !s_bFlickSteering)
        return;
    const float fUp = pVehicle->GetForward().z;
    if (s_bWheelie)
    {
        if (fUp < TOUCH_WHEELIE_ANGLE)
            s_stick.y = 1.0f;
        s_fWheelieTime = fUp < TOUCH_WHEELIE_UP_ANGLE ? s_fWheelieTime + CTimer::GetTimeStepInSeconds() : 0.0f;
        if (s_fWheelieTime > TOUCH_WHEELIE_TIME)
            s_bWheelie = false;
    }
    if (s_bStoppie && fUp > -TOUCH_WHEELIE_ANGLE)
        s_stick.y = -1.0f;
}

// a still finger on the screen looks behind
static void UpdateLookBehind()
{
    Finger* pLook = std::find_if(s_aFingers, s_aFingers + s_nFingers, [](const Finger& finger) { return finger.widget == TOUCH_LOOK; });
    if (pLook == s_aFingers + s_nFingers)
        return;
    const Uint64 now = SDL_GetTicks();
    const CPlayerPed* pPed = FindPlayerPed();
    const bool bJumping = pPed && !FindPlayerVehicle() && pPed->m_nPedFlags.bIsInTheAir;
    float fPinch;
    if (pLook->bNearButton || s_bAiming || bJumping || IsDown(TOUCH_SPRINT) || GetPinchDistance(fPinch) || s_aWidgets[TOUCH_JETPACK_DOWN].bShown)
        pLook->lookTime = now;
    else if (!pLook->bMoved && now - pLook->lookTime > TOUCH_HOLD_TIME)
        pLook->bLooksBehind = true;
    if (pLook->bLooksBehind)
        s_abActions[PED_LOOKBEHIND] = s_abActions[VEHICLE_LOOKBEHIND] = true;
}

static SDL_Sensor* OpenTiltSensor()
{
    if (!SDL_InitSubSystem(SDL_INIT_SENSOR))
        return NULL;
    SDL_Sensor* pSensor = NULL;
    int count = 0;
    SDL_SensorID* aSensors = SDL_GetSensors(&count);
    for (int i = 0; i < count && !pSensor; i++)
    {
        if (SDL_GetSensorTypeForID(aSensors[i]) == SDL_SENSOR_ACCEL)
            pSensor = SDL_OpenSensor(aSensors[i]);
    }
    SDL_free(aSensors);
    if (!pSensor)
        CLog::Print("! the phone's tilt can't be read: %s", SDL_GetError());
    return pSensor;
}

// the phone's held as a steering wheel
static void UpdateTilt()
{
    const CVehicle* pVehicle = FindPlayerVehicle();
    if (s_tilt.Get() == 0 || !pVehicle || pVehicle->pDriver != FindPlayerPed() || IsMenuUp())
    {
        if (s_pTiltSensor)
            SDL_CloseSensor(s_pTiltSensor);
        s_pTiltSensor = NULL;
        return;
    }
    if (!s_pTiltSensor)
    {
        s_pTiltSensor = OpenTiltSensor();
        if (!s_pTiltSensor)
        {
            s_tilt.Set(0);
            return;
        }
    }
    float aData[3] = {};            // m/s^2, upright the phone has the gravity in y
    if (!SDL_GetSensorData(s_pTiltSensor, aData, 3))
        return;
    const float fRight = SDL_GetCurrentDisplayOrientation(SDL_GetDisplayForWindow(gWindow)) == SDL_ORIENTATION_LANDSCAPE_FLIPPED ? -aData[1] : aData[1];
    if (fabs(fRight) > TOUCH_MIN_TILT)
        s_stick.x = CMaths::Clamp(s_stick.x + CMaths::Clamp(fRight / (s_tilt.Get() == 1 ? 11.0f : 7.0f), -1.0f, 1.0f), -1.0f, 1.0f);
}

static SDL_Haptic* OpenVibrator()
{
    if (!SDL_InitSubSystem(SDL_INIT_HAPTIC))
        return NULL;
    SDL_Haptic* pVibrator = NULL;
    int count = 0;
    SDL_HapticID* aDevices = SDL_GetHaptics(&count);
    for (int i = 0; i < count && !pVibrator; i++)
    {
        // the joypads have theirs in the list too
        const char* pName = SDL_GetHapticNameForID(aDevices[i]);
        if (pName && strcmp(pName, "VIBRATOR_SERVICE") == 0)
            pVibrator = SDL_OpenHaptic(aDevices[i]);
    }
    SDL_free(aDevices);
    if (pVibrator && !SDL_InitHapticRumble(pVibrator))
    {
        SDL_CloseHaptic(pVibrator);
        pVibrator = NULL;
    }
    return pVibrator;
}

// what the game gives the pad's motors
static void UpdateVibration()
{
    FrontEndMenuManager.m_PrefsUseVibration = s_vibration.Get();
    CPad* pPad = CPad::GetPad(0);
    if (pPad->ShakeDur > s_vibrationLeft && !IsMenuUp())
    {
        static bool s_bOpened;
        if (!s_bOpened)
            s_pVibrator = OpenVibrator();
        s_bOpened = true;
        // the mobile game's are half as long
        if (s_pVibrator)
            SDL_PlayHapticRumble(s_pVibrator, pPad->ShakeFreq / 255.0f, pPad->ShakeDur / 2);
    }
    s_vibrationLeft = pPad->ShakeDur = (int16)CMaths::Max((float)pPad->ShakeDur - (float)CTimer::GetTimeElapsedInMillisecondsNonClipped(), 0.0f);
}

void CTouchInterface::Update()
{
    if (!s_bEnabled)
        return;

    ShowWidgets();
    PlaceBar();
    if (!TakesFingers())
    {
        s_nFingers = 0;
        memset(s_aPulseEnd, 0, sizeof(s_aPulseEnd));
    }

    const Uint64 now = SDL_GetTicks();
    for (int32 i = 0; i < NUM_OF_CONTROLLER_ACTIONS; i++)
        s_abActions[i] = now < s_aPulseEnd[i];
    for (int32 i = TOUCH_FIRST_BUTTON; i < NUM_TOUCH_WIDGETS; i++)
    {
        const int32 action = s_aButtons[i - TOUCH_FIRST_BUTTON].action;
        if (action >= 0 && IsDown(i))
            s_abActions[action] = true;
    }
    if (s_bAiming)
        s_abActions[PED_LOCK_TARGET] = true;
    if (s_bLiftReversed)
        std::swap(s_abActions[VEHICLE_TURRETUP], s_abActions[VEHICLE_TURRETDOWN]);
    UpdateHydraulics();

    if (s_aWidgets[TOUCH_SPRINT_AREA].bShown && GetFingerOf(TOUCH_SPRINT_AREA))
        s_abActions[PED_SPRINT] = true;
    if (s_aWidgets[TOUCH_ACCELERATE_AREA].bShown && GetFingerOf(TOUCH_ACCELERATE_AREA))
    {
        s_abActions[VEHICLE_ACCELERATE] = true;
        if (s_bBurnout)
            s_abActions[VEHICLE_BRAKE] = true;
    }
    else
        s_bBurnout = false;

    UpdateHandbrake();

    // held it goes on hitting, each hit is a new press
    const Finger* pAttack = GetFingerOf(TOUCH_ATTACK);
    if (pAttack && s_aWidgets[TOUCH_ATTACK].bShown)
    {
        CPlayerPed* pPed = FindPlayerPed();
        const eWeaponType weapon = pPed->GetWeapon()->m_eWeaponType;
        if (IsMelee(weapon) && weapon != WEAPONTYPE_CHAINSAW && !pPed->GetPedIntelligence()->GetTaskSwim() && (now - pAttack->startTime) / TOUCH_PULSE_TIME % 2)
            s_abActions[PED_FIREWEAPON] = false;
    }

    // the drive-by looks to the side at once, and fires while it's held
    if (s_aWidgets[TOUCH_HANDBRAKE].bShown)
    {
        for (int32 widget : {TOUCH_VEHICLE_LEFT, TOUCH_VEHICLE_RIGHT})
        {
            const Finger* pFinger = GetFingerOf(widget);
            if (pFinger && IsDown(widget) && now - pFinger->startTime > TOUCH_HOLD_TIME)
                s_abActions[VEHICLE_FIREWEAPON] = true;
        }
    }

    // tab: the server gets the key first, the scoreboard's cursor takes the fingers. a tap beside it closes it
    const Finger* pRadar = GetFingerOf(TOUCH_RADAR);
    if (pRadar && now - pRadar->startTime > TOUCH_HOLD_TIME)
    {
        s_abActions[PED_ANSWER_PHONE] = true;
        if (now - pRadar->startTime > TOUCH_HOLD_TIME + TOUCH_PULSE_TIME)
        {
            s_nFingers = 0;
            CConsole::Execute("scoreboard");
        }
    }

    // the console, its window has the screen then
    const Finger* pBarToggle = GetFingerOf(TOUCH_BAR_TOGGLE);
    if (pBarToggle && !pBarToggle->bMoved && now - pBarToggle->startTime > TOUCH_HOLD_TIME)
    {
        s_nFingers = 0;
        CConsole::Execute("toggleconsole");
    }

    UpdateLookBehind();

    if (s_fPinch != 0.0f && s_aWidgets[TOUCH_ZOOM_IN].bShown)
        Pulse(s_fPinch > 0.0f ? PED_SNIPER_ZOOM_IN : PED_SNIPER_ZOOM_OUT);
    s_fPinch = 0.0f;

    UpdateStick();
    UpdateLean();
    UpdateTilt();
    UpdateVibration();
    if (CPlayerPed* pPed = FindPlayerPed())
    {
        const float fMax = CStats::GetFatAndMuscleModifier(STAT_MODIFIER_SPRINT_ENERGY);
        s_fTired = 1.0f - CMaths::Clamp((pPed->GetPlayerData()->m_fSprintEnergy - TOUCH_MIN_SPRINT_ENERGY) / (fMax - TOUCH_MIN_SPRINT_ENERGY), 0.0f, 1.0f);
    }

    // the climb up waits for a new press of the jump
    if (s_autoClimb.Get() && s_aWidgets[TOUCH_MOVE].bShown && s_stick.y < -TOUCH_CLIMB_STICK)
    {
        const CPlayerPed* pPed = FindPlayerPed();
        if (pPed && pPed->GetPedIntelligence()->GetTaskClimb() && now / TOUCH_PULSE_TIME % 2)
            s_abActions[PED_JUMPING] = true;
    }
    s_bAny = s_flick != 0 || s_stick.y != 0.0f || s_fStickRadius > 0.0f || s_pTiltSensor ||
             std::find(s_abActions, s_abActions + NUM_OF_CONTROLLER_ACTIONS, true) != s_abActions + NUM_OF_CONTROLLER_ACTIONS;

    gMouseDeltaX += s_look.x * TOUCH_LOOK_SPEED * s_lookSpeed.Get();
    gMouseDeltaY += s_look.y * TOUCH_LOOK_SPEED * s_lookSpeed.Get();
    s_look = CVector2D(0.0f, 0.0f);
}

bool CTouchInterface::GetActions(const bool*& pActions, float& fStickX, float& fStickY)
{
    pActions = s_abActions;
    fStickX = s_stick.x;
    fStickY = s_stick.y;
    return s_bEnabled && s_bAny;
}

static void AddDrawn(const CVector2D& centre, const CVector2D& halfSize, rw::Texture* pTexture, const char* pText, const CRGBA& colour)
{
    DrawnItem& item = s_aDrawn[s_nDrawn++];
    item.rect = CRect(centre.x - halfSize.x, centre.y - halfSize.y, centre.x + halfSize.x, centre.y + halfSize.y);
    item.pTexture = pTexture;
    item.pLabel = pText;
    item.colour = colour;
    item.bDoor = false;
    item.fTop = 0.0f;
    item.fBottom = 1.0f;
    item.fRing = 0.0f;
}

// green from the bottom, as tired as the player is. the picture is between its two rows
static void AddTiredDrawn(const Widget& widget, rw::Texture* pTexture, float fPictureTop, float fPictureBottom, uint8 alpha)
{
    const float fSplit = 1.0f - (fPictureTop + (fPictureBottom - fPictureTop) * s_fTired);
    AddDrawn(widget.centre, widget.halfSize, pTexture, NULL, CRGBA(255, 255, 255, alpha));
    s_aDrawn[s_nDrawn - 1].fBottom = fSplit;
    AddDrawn(widget.centre, widget.halfSize, pTexture, NULL, CRGBA(153, 204, 153, alpha));
    s_aDrawn[s_nDrawn - 1].fTop = fSplit;
}

// how long a finger's been there, until the hold does something
static void AddHoldRing(const CVector2D& centre, float fRadius, Uint64 startTime, uint8 alpha)
{
    const float fTime = (float)(SDL_GetTicks() - startTime);
    const float fPart = (fTime - TOUCH_HOLD_TIME * 0.25f) / (TOUCH_HOLD_TIME * 0.625f);
    if (fPart <= 0.0f || fTime > TOUCH_HOLD_TIME * 1.5f || !GetPicture("hud_ticks"))
        return;
    AddDrawn(centre, CVector2D(fRadius, fRadius), GetPicture("hud_ticks"), NULL, CRGBA(255, 255, 255, alpha));
    s_aDrawn[s_nDrawn - 1].fRing = CMaths::Min(fPart, 1.0f);
}

void CTouchInterface::BeforeRender()
{
    s_nDrawn = 0;
    if (!s_bEnabled)
        return;

    static Uint64 s_lastTime;
    const Uint64 now = SDL_GetTicks();
    const float fFade = CMaths::Min((now - s_lastTime) / 1000.0f, 0.1f) * TOUCH_FADE_SPEED;
    s_lastTime = now;
    const bool bHidden = IsMenuUp();

    if (pTouchBar)
    {
        for (int32 i = TOUCH_FIRST_BAR_BUTTON; i < NUM_TOUCH_WIDGETS; i++)
        {
            const Widget& widget = s_aWidgets[i];
            const char* pText = i == TOUCH_BAR_TOGGLE ? (s_barOpen.Get() ? "<<" : ">>") : s_aButtons[i - TOUCH_FIRST_BUTTON].pLabel;
            pTouchBar->SetButton(i - TOUCH_FIRST_BAR_BUTTON, pText, widget.bShown && !bHidden, IsDown(i), widget.centre.x - widget.halfSize.x, widget.centre.y - widget.halfSize.y,
                                 widget.halfSize.x * 2.0f, widget.halfSize.y * 2.0f);
        }
    }

    for (int32 i = TOUCH_FIRST_BUTTON; i < TOUCH_FIRST_BAR_BUTTON; i++)
    {
        Widget& widget = s_aWidgets[i];
        widget.fAlpha = CMaths::Clamp(widget.fAlpha + (widget.bShown ? fFade : -fFade), 0.0f, 255.0f);
        if (widget.fAlpha <= 0.0f || bHidden)
            continue;

        rw::Texture* pTexture = GetPicture(widget.pPicture);
        const CRGBA colour = IsDown(i) ? CRGBA(153, 204, 153, (uint8)widget.fAlpha) : CRGBA(255, 255, 255, (uint8)widget.fAlpha);
        // the mobile game's running and swimming have no ring
        if (i == TOUCH_SPRINT && pTexture && strcmp(widget.pPicture, "accelerate") != 0)
            AddDrawn(widget.centre, widget.halfSize, GetPicture("hud_circle"), NULL, colour);
        if (i == TOUCH_SPRINT && pTexture && !IsDown(i) && strcmp(widget.pPicture, "sprint") == 0)
        {
            AddTiredDrawn(widget, pTexture, 0.12f, 0.88f, colour.alpha);
            continue;
        }
        if (i == TOUCH_SPRINT && pTexture && !IsDown(i) && strcmp(widget.pPicture, "hud_swim") == 0)
        {
            AddTiredDrawn(widget, pTexture, 0.25f, 0.8f, colour.alpha);
            continue;
        }
        AddDrawn(widget.centre, widget.halfSize, pTexture ? pTexture : GetPicture("hud_circle"), pTexture ? NULL : s_aButtons[i - TOUCH_FIRST_BUTTON].pLabel, colour);
        if (pTexture && strcmp(widget.pPicture, "enterandexit") == 0)
        {
            s_aDrawn[s_nDrawn - 1].bDoor = true;
            AddDrawn(widget.centre, widget.halfSize, GetPicture("hud_circle"), NULL, colour);
        }
    }

    if (s_aWidgets[TOUCH_HYDRAULICS].bShown && s_bHydraulicsLocked && !bHidden)
    {
        const Widget& hydraulics = s_aWidgets[TOUCH_HYDRAULICS];
        AddDrawn(hydraulics.centre, hydraulics.halfSize * 0.5f, GetPicture("lock"), NULL, CRGBA(255, 255, 255, 255));
    }

    // the areas are seen while they're held
    for (int32 area : {TOUCH_SPRINT_AREA, TOUCH_ACCELERATE_AREA})
    {
        if (!s_aWidgets[area].bShown || bHidden || !GetFingerOf(area))
            continue;
        const CVector2D gradient(ScreenWidth() * 0.0625f, ScreenHeight() * 0.0835f);
        AddDrawn(CVector2D(ScreenWidth() - gradient.x, ScreenHeight() - gradient.y), gradient, GetPicture("cornergradient"), NULL, CRGBA(255, 255, 255, 255));
        const float fIcon = ScreenWidth() * 0.02375f;
        AddDrawn(CVector2D(ScreenWidth() * 0.985f - fIcon, ScreenHeight() - ScreenWidth() * 0.015f - fIcon), CVector2D(fIcon, fIcon), GetPicture(s_aWidgets[area].pPicture), NULL,
                 CRGBA(255, 255, 255, 255));
    }

    const Finger* pFlick = s_flick != 0 && !bHidden ? GetFingerOf(TOUCH_STEER) : NULL;
    if (pFlick)
    {
        const float fSize = ScreenWidth() * 0.03125f;
        // the picture points right
        AddDrawn(CVector2D(pFlick->pos.x + s_flick * ScreenWidth() * 0.0323f, pFlick->pos.y - ScreenHeight() * 0.0651f), CVector2D(fSize * s_flick, fSize), GetPicture("arrow"),
                 NULL, CRGBA(255, 255, 255, 255));
    }

    if (!bHidden)
    {
        const Finger* pRadar = GetFingerOf(TOUCH_RADAR);
        if (pRadar)
        {
            CVector2D centre;
            float fRadius;
            GetRadarPlace(centre, fRadius);
            AddHoldRing(centre, fRadius, pRadar->startTime, 255);
        }
        const Finger* pBarToggle = GetFingerOf(TOUCH_BAR_TOGGLE);
        if (pBarToggle && !pBarToggle->bMoved)
            AddHoldRing(s_aWidgets[TOUCH_BAR_TOGGLE].centre, s_aWidgets[TOUCH_BAR_TOGGLE].halfSize.x * 1.3f, pBarToggle->startTime, 255);
        const Finger* pLook = GetFingerOf(TOUCH_LOOK);
        if (pLook && !pLook->bMoved && !pLook->bLooksBehind)
            AddHoldRing(pLook->pos, SCREEN_SCALE_X(20.0f), pLook->lookTime, 64);

        for (const TapEffect& effect : s_aTapEffects)
        {
            const float fTime = (now - effect.startTime) / 1000.0f;
            if (!effect.startTime || fTime > TOUCH_TAP_EFFECT_TIME)
                continue;
            // slower and slower, the last half fades
            const float fSize = 200.0f * fTime - 125.0f * fTime * fTime;
            const float fRadius = SCREEN_SCALE_X(fSize);
            AddDrawn(effect.pos, CVector2D(fRadius, fRadius), GetPicture("hud_circle"), NULL,
                     CRGBA(255, 255, 255, (uint8)(128.0f * CMaths::Clamp(2.0f - fSize / 30.0f, 0.0f, 1.0f))));
        }
    }

    if (s_fStickRadius > 0.0f && !bHidden)
    {
        const CRGBA white(255, 255, 255, 255);
        AddDrawn(s_stickCentre, CVector2D(s_fStickRadius, s_fStickRadius), GetPicture("hud_circle"), NULL, white);
        AddDrawn(s_stickNub, CVector2D(s_fNubSize, s_fNubSize), GetPicture("hud_analognub"), NULL, white);
    }
}

// its picture is half transparent, grey and with a dark ground, unlike the others: added up it's white and the ground is gone
static void DrawDoor(CSprite2d& sprite, const DrawnItem& item)
{
    static const float DOOR_CUT = 0.18f;            // leaves the ring out
    const float fCutX = (item.rect.right - item.rect.left) * DOOR_CUT;
    const float fCutY = (item.rect.bottom - item.rect.top) * DOOR_CUT;
    const CRect rect(item.rect.left + fCutX, item.rect.top + fCutY, item.rect.right - fCutX, item.rect.bottom - fCutY);

    rw::SetRenderState(rw::DESTBLEND, rw::BLENDONE);
    for (int32 i = 0; i < 3; i++)
        sprite.Draw(rect, item.colour, DOOR_CUT, 1.0f - DOOR_CUT, 1.0f - DOOR_CUT, 1.0f - DOOR_CUT, DOOR_CUT, DOOR_CUT, 1.0f - DOOR_CUT, DOOR_CUT);
    rw::SetRenderState(rw::DESTBLEND, rw::BLENDINVSRCALPHA);
}

static void DrawRing(const DrawnItem& item)
{
    const int32 count = CMaths::Max((int32)(item.fRing * TOUCH_RING_SEGMENTS), (int32)1);
    const CVector2D centre((item.rect.left + item.rect.right) * 0.5f, (item.rect.top + item.rect.bottom) * 0.5f);
    const float fRadius = item.rect.right - centre.x;
    rw::RWDEVICE::Im2DVertex aVertices[TOUCH_RING_SEGMENTS + 2];
    for (int32 i = 0; i < count + 2; i++)
    {
        // from the top, clockwise
        const float fAngle = (i - 1) * TWOPI / TOUCH_RING_SEGMENTS - HALFPI;
        const CVector2D offset = i == 0 ? CVector2D(0.0f, 0.0f) : CVector2D(CMaths::Cos(fAngle), CMaths::Sin(fAngle));
        aVertices[i].setScreenX(centre.x + offset.x * fRadius);
        aVertices[i].setScreenY(centre.y + offset.y * fRadius);
        aVertices[i].setScreenZ(CSprite2d::NearScreenZ);
        aVertices[i].setRecipCameraZ(CSprite2d::RecipNearClip);
        aVertices[i].setU((offset.x + 1.0f) * 0.5f, CSprite2d::RecipNearClip);
        aVertices[i].setV((offset.y + 1.0f) * 0.5f, CSprite2d::RecipNearClip);
        aVertices[i].setColor(item.colour.red, item.colour.green, item.colour.blue, item.colour.alpha);
    }
    rw::SetRenderStatePtr(rw::TEXTURERASTER, item.pTexture->raster);
    rw::SetRenderState(rw::VERTEXALPHA, TRUE);
    rw::im2d::RenderPrimitive(rw::PRIMTYPETRIFAN, aVertices, count + 2);
}

void CTouchInterface::Draw()
{
    if (s_nDrawn == 0)
        return;

    rw::SetRenderState(rw::TEXTUREFILTER, rw::Texture::LINEAR);
    for (int32 i = 0; i < s_nDrawn; i++)
    {
        const DrawnItem& item = s_aDrawn[i];
        if (item.pTexture)
        {
            CSprite2d sprite;
            sprite.mpTexture = item.pTexture;
            if (item.bDoor)
                DrawDoor(sprite, item);
            else if (item.fRing > 0.0f)
                DrawRing(item);
            else if (item.fTop > 0.0f || item.fBottom < 1.0f)
            {
                const float y = CMaths::Min(item.rect.top, item.rect.bottom);
                const float fHeight = fabs(item.rect.top - item.rect.bottom);
                sprite.Draw(CRect(item.rect.left, y + fHeight * item.fTop, item.rect.right, y + fHeight * item.fBottom), item.colour, 0.0f, item.fTop, 1.0f, item.fTop, 0.0f,
                            item.fBottom, 1.0f, item.fBottom);
            }
            else
                sprite.Draw(item.rect, item.colour);
            sprite.mpTexture = NULL;
        }
        else
        {
            const CVector2D centre((item.rect.left + item.rect.right) * 0.5f, (item.rect.top + item.rect.bottom) * 0.5f);
            CSprite2d::DrawCircleAtNearClip(centre, item.rect.right - centre.x, CRGBA(item.colour.red / 4, item.colour.green / 4, item.colour.blue / 4, item.colour.alpha / 2), 32);
        }
    }

    CFont::SetBackground(false, false);
    CFont::SetProportional(true);
    CFont::SetOrientation(FO_CENTRE);
    CFont::SetCentreSize(ScreenWidth());
    CFont::SetFontStyle(FO_FONT_STYLE_STANDARD);
    CFont::SetEdge(1);
    for (int32 i = 0; i < s_nDrawn; i++)
    {
        const DrawnItem& item = s_aDrawn[i];
        if (!item.pLabel)
            continue;
        // a letter's height is 18 units of the scale
        const float fHeight = (item.rect.top - item.rect.bottom) * (strlen(item.pLabel) > 2 ? 0.3f : 0.45f);
        CFont::SetScale(fHeight / 36.0f, fHeight / 18.0f);
        CFont::SetDropColor(CRGBA(0, 0, 0, item.colour.alpha));
        CFont::SetColor(item.colour);
        char label[8];
        strcpy(label, item.pLabel);
        CFont::PrintString((item.rect.left + item.rect.right) * 0.5f, (item.rect.top + item.rect.bottom - fHeight) * 0.5f, label);
    }
    CFont::SetEdge(0);
    CFont::RenderFontBuffer();
}
