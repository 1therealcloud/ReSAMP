#include "MobileMenu.h"

#include "../App/App.h"
#include "../App/Internal.h"
#include "../App/Skeleton.h"
#include "../Audio/AudioEngine.h"
#include "../Audio/GameAudioEvents.h"
#include "../Core/Console.h"
#include "../Core/Maths/Maths.h"
#include "../Network/NetGame.h"
#include "../Network/Pools/GangZonePool.h"
#include "../Peds/Input/Pad.h"
#include "../Peds/Input/Touch.h"
#include "../Renderer/Font.h"
#include "../Renderer/RwStuff/MobileTextures.h"
#include "../Renderer/ScreenScale.h"
#include "../Renderer/Sprite2d.h"
#include "../Scripts/Script.h"
#include "../World/Streaming/Streaming.h"
#include "../World/World.h"
#include "Frontend.h"
#include "Radar.h"
#include "Text.h"

#include <algorithm>
#include <iterator>
#include <math.h>
#include <stdlib.h>
#include <string.h>
#include <string>

// the numbers are the mobile game's. its menu's places are on a 640 x 480 screen in the real one's middle, a unit is as wide as high
#define MENU_SCREEN_WIDTH 640.0f
#define MENU_SCREEN_HEIGHT 480.0f

#define WHEEL_CENTRE_X 320.0f
#define WHEEL_CENTRE_Y -700.0f
#define WHEEL_INNER_RADIUS 1050.0f
#define WHEEL_OUTER_RADIUS 1130.0f
#define WHEEL_ITEM_ANGLE 0.12f
#define WHEEL_DRAG_SPEED 0.007f            // items a unit
#define WHEEL_TOP 320.0f                   // the map's over it
#define WHEEL_ICON_SIZE 18.0f
#define WHEEL_LINE_WIDTH 1.7f
#define WHEEL_LABEL_Y 438.0f

#define LIST_LEFT 20.0f
#define LIST_RIGHT 630.0f
#define LIST_TOP 70.0f
#define LIST_BOTTOM 430.0f
#define LIST_MIN_ROWS 9
#define LIST_MAX_ROWS 10            // longer ones scroll
#define NUM_STATION_PICTURES (SPRITEI_FE_RADIO_11 - SPRITEI_FE_RADIO_1 + 1)
#define LIST_LABEL_PART 0.6f               // of the width, the value has the rest
#define LIST_TOUCH_MARGIN 20.0f            // beside the list, a slider's nub is half out of it at the ends

#define BACK_WIDTH 120.0f
#define BACK_HEIGHT 27.0f
#define BACK_MARGIN 12.5f
#define BACK_Y 440.0f

#define PAUSE_DARK_TOP 0.85f            // of the height, it's all black from there
#define MAP_DARK_TOP 0.7f

// the layout's editor: its bars, the buttons stay between them
#define LAYOUT_TOP 36.0f
#define LAYOUT_BOTTOM 448.0f
#define LAYOUT_TAB_WIDTH 170.0f
#define LAYOUT_PUSH_STEP 0.0023f            // of the screen's width
#define LAYOUT_PUSH_STEPS 100

#define TAP_TIME 250
#define TAP_DISTANCE 8.0f
#define FADE_SPEED 5.0f

#define TOUCH_MAP_MAX_SCALE 2200.0f
#define TOUCH_MAP_STREAM_MARGIN 1.0f             // sections
#define TOUCH_MAP_WAYPOINT_SIZE 24.0f            // a tap this near it takes it away

enum eScreen
{
    SCREEN_PAUSE,
    SCREEN_SETTINGS,
    SCREEN_CONTROLS,
    SCREEN_GAME,
    SCREEN_DISPLAY,
    SCREEN_AUDIO,
    SCREEN_LANGUAGE,
    SCREEN_QUIT,
    SCREEN_LAYOUT,
    NUM_SCREENS,
    SCREEN_RESUME,
    SCREEN_QUITTING,
};

struct WheelItem
{
    const char* pKey;
    const char* pTexture;
    int32 screen;
};

enum eRow
{
    ROW_SWITCH,
    ROW_LIST,
    ROW_NAMES,            // a list of the variable's own names
    ROW_SLIDER,
    ROW_PRESET,            // a value is several variables', its pText is "variable value|variable value"
    ROW_STATION,
    ROW_STATIONS,            // their pictures
    ROW_ANTIALIASING,
    ROW_LANGUAGE,
    ROW_LAYOUT,
    ROW_DEFAULTS,
    ROW_QUIT,
    ROW_BACK,
};

struct Value
{
    const char* pText;            // the variable's
    const char* pKey;
    const char* pName;            // where the game has no text for it
};

struct Row
{
    eRow type;
    const char* pKey;
    const char* pName;
    const char* pVariable;
    const Value* pValues;
    int32 numValues;
    float fMin, fMax;
};

struct Screen
{
    const char* pTitleKey;
    const char* pTitle;
    int32 parent;
    const WheelItem* pItems;
    const Row* pRows;
    int32 count;
};

static const WheelItem s_aPauseItems[] = {
    {"FEP_RES", "menu_mainresume", SCREEN_RESUME},
    {"FEP_OPT", "menu_mainsettings", SCREEN_SETTINGS},
    {"FEP_QUI", "menu_mainquit", SCREEN_QUIT},
};

static const WheelItem s_aSettingsItems[] = {
    {"FEO_CON", "menu_maincontrols", SCREEN_CONTROLS}, {"FEH_LOA", "menu_mainsettings", SCREEN_GAME},     {"FEO_DIS", "menu_maindisplay", SCREEN_DISPLAY},
    {"FEO_AUD", "menu_mainaudio", SCREEN_AUDIO},       {"FEO_LAN", "menu_mainlanguage", SCREEN_LANGUAGE},
};

static const Value s_aSteering[] = {{"0", "FET_ALG", "Stick"}, {"1", "FET_DIG", "Buttons"}, {"2", "FET_FLI", "Flick"}};
static const Value s_aTouchLayouts[] = {{"0", "MOB_CLA", "Classic"}, {"1", "MOB_ADA", "Adapted"}};
static const Value s_aRadarModes[] = {{"full", "FED_RDM", NULL}, {"blips", "FED_RDB", NULL}, {"off", "FEM_OFF", NULL}};
static const Value s_aGuiScales[] = {{"0", NULL, "Auto"}, {"1", NULL, "1x"}, {"2", NULL, "2x"}, {"3", NULL, "3x"}, {"4", NULL, "4x"}};
static const Value s_aFpsLimits[] = {{"0", "FEM_OFF", NULL}, {"30", NULL, "30"}, {"45", NULL, "45"}, {"60", NULL, "60"}, {"90", NULL, "90"}, {"120", NULL, "120"}};

static const Value s_aTilts[] = {{"0", "FEM_OFF", NULL}, {"1", "FEG_LIG", "Light"}, {"2", "FEG_HEA", "Heavy"}};
static const Value s_aCameraHeights[] = {{"0", "MOB_LOW", "Low"}, {"1", "MOB_HIG", "High"}};
static const Value s_aReflections[] = {{"off", "FEM_OFF", NULL}, {"screen", "FEM_ON", NULL}};
static const Value s_aGraphics[] = {
    {"r_fx_quality low|r_texture_variation 0|r_soft_particles 0|r_half_res_particles 1|r_heat_haze 0|r_speed_blur 0|r_nitro_blur 0|r_vegetation_wind 0|r_grass 0", "MOB_VS0",
     "Low"},
    {"r_fx_quality medium|r_texture_variation 0|r_soft_particles 1|r_half_res_particles 1|r_heat_haze 0|r_speed_blur 1|r_nitro_blur 1|r_vegetation_wind 1|r_grass 0", "MOB_VS1",
     "Medium"},
    {"r_fx_quality high|r_texture_variation 1|r_soft_particles 1|r_half_res_particles 1|r_heat_haze 1|r_speed_blur 1|r_nitro_blur 1|r_vegetation_wind 1|r_grass 0", "MOB_VS2",
     "High"},
    {"r_fx_quality very_high|r_texture_variation 1|r_soft_particles 1|r_half_res_particles 0|r_heat_haze 1|r_speed_blur 1|r_nitro_blur 1|r_vegetation_wind 1|r_grass 1", "MOB_VS3",
     "Very high"},
};
static const Value s_aShadows[] = {
    {"r_soft_shadows 0|r_volumetric_shadows 0", "FEM_OFF", NULL},
    {"r_soft_shadows 1|r_volumetric_shadows 0", "FEG_CLA", "Classic"},
    {"r_soft_shadows 1|r_volumetric_shadows 1", "MOB_SHA", "Realtime"},
};

#define VALUES(aValues) aValues, (int32)std::size(aValues)

static const Row s_aControls[] = {
    {ROW_LAYOUT, "FEC_ADJ", "Move the buttons", "cl_touch_layout"},
    {ROW_LIST, "FEC_TOU", "Touch layout", "cl_touch_adapted", VALUES(s_aTouchLayouts)},
    {ROW_LIST, "FEC_STE", "Steering", "cl_touch_steering", VALUES(s_aSteering)},
    {ROW_LIST, "MOB_ACC", "Tilt steering", "cl_touch_tilt", VALUES(s_aTilts)},
    {ROW_SWITCH, "MOB_BIK", "Stick on bikes", "cl_touch_bike_stick"},
    {ROW_SLIDER, "MOB_ANA", "Stick sensitivity", "cl_touch_stick", NULL, 0, 0.2f, 0.45f},
    {ROW_SLIDER, NULL, "Camera speed", "cl_touch_look", NULL, 0, 0.2f, 3.0f},
    {ROW_SLIDER, "MOB_MSX", "Mouse speed", "m_sensitivity", NULL, 0, 0.2f, 3.0f},
    {ROW_SWITCH, "FEC_ILU", "Invert look", "m_invert_y"},
    {ROW_SWITCH, "MOB_ATC", "Climb up by itself", "cl_touch_climb"},
    {ROW_SWITCH, NULL, "SA-MP's keys bar", "cl_touch_bar"},
    {ROW_DEFAULTS, "MOB_RTD", "Restore defaults"},
};

static const Row s_aGame[] = {
    {ROW_LIST, "FED_RDR", "Radar", "cl_radar", VALUES(s_aRadarModes)},
    {ROW_SWITCH, NULL, "HUD", "cl_drawhud"},
    {ROW_LIST, "MOB_CAM", "Camera height", "cl_camera_high", VALUES(s_aCameraHeights)},
    {ROW_SWITCH, "MOB_VIB", "Vibration", "cl_vibration"},
    {ROW_SWITCH, NULL, "FPS counter", "cl_showfps"},
    {ROW_LIST, NULL, "SA-MP's windows size", "cl_gui_scale", VALUES(s_aGuiScales)},
    {ROW_NAMES, NULL, "Servers' text encoding", "cl_charset"},
    {ROW_SWITCH, NULL, "Join as 0.3.DL", "cl_custommodels"},
    {ROW_DEFAULTS, "MOB_RTD", "Restore defaults"},
};

static const Row s_aDisplay[] = {
    {ROW_SLIDER, "FED_BRI", "Brightness", "vid_brightness", NULL, 0, 0.0f, 1.5f},      {ROW_PRESET, "MOB_VS", "Graphics", NULL, VALUES(s_aGraphics)},
#if defined(PLATFORM_ANDROID)
    {ROW_SLIDER, "MOB_RES", "Resolution", "vid_resolution", NULL, 0, 0.3f, 1.0f},
#endif
    {ROW_SLIDER, "FEM_LOD", "Draw distance", "r_draw_distance", NULL, 0, 0.93f, 1.8f}, {ROW_PRESET, "MOB_SH", "Shadows", NULL, VALUES(s_aShadows)},
    {ROW_LIST, NULL, "Reflections", "r_reflections", VALUES(s_aReflections)},          {ROW_ANTIALIASING, "FED_AAS", "Antialiasing", "r_antialiasing_level"},
    {ROW_LIST, "FEM_FRM", "Frame limiter", "cl_fps_max", VALUES(s_aFpsLimits)},        {ROW_DEFAULTS, "MOB_RTD", "Restore defaults"},
};

static const Row s_aAudio[] = {
    {ROW_SLIDER, "FEA_MUS", "Radio", "snd_music_volume", NULL, 0, 0.0f, 1.0f},
    {ROW_SLIDER, "FEA_SFX", "Effects", "snd_volume", NULL, 0, 0.0f, 1.0f},
    {ROW_SWITCH, "FEA_HRF", "3D sound for headphones", "snd_hrtf"},
    {ROW_STATION, "FEA_RSS", "Radio station", "snd_radio_station"},
    {ROW_STATIONS, NULL, NULL, "snd_radio_station"},
    {ROW_SWITCH, "FEA_BAS", "Radio equaliser", "snd_bass"},
    {ROW_SWITCH, "FEA_ART", "Radio auto-tune", "snd_radio_retune"},
    {ROW_DEFAULTS, "MOB_RTD", "Restore defaults"},
};

static const Value s_aLanguages[] = {{"auto"}, {"english"}, {"french"}, {"german"}, {"italian"}, {"spanish"}};
static const Row s_aLanguageRows[] = {
    {ROW_LANGUAGE, NULL, "Auto", "cl_language", &s_aLanguages[0], 1},         {ROW_LANGUAGE, "FEL_ENG", "English", "cl_language", &s_aLanguages[1], 1},
    {ROW_LANGUAGE, "FEL_FRE", "French", "cl_language", &s_aLanguages[2], 1},  {ROW_LANGUAGE, "FEL_GER", "German", "cl_language", &s_aLanguages[3], 1},
    {ROW_LANGUAGE, "FEL_ITA", "Italian", "cl_language", &s_aLanguages[4], 1}, {ROW_LANGUAGE, "FEL_SPA", "Spanish", "cl_language", &s_aLanguages[5], 1},
};

static const Row s_aQuitRows[] = {
    {ROW_QUIT, "FEM_YES", "Yes"},
    {ROW_BACK, "FEM_NO", "No"},
};

#define ITEMS(aItems) aItems, NULL, (int32)std::size(aItems)
#define ROWS(aRows) NULL, aRows, (int32)std::size(aRows)

// eScreen's order
static const Screen s_aScreens[] = {
    {NULL, NULL, SCREEN_RESUME, ITEMS(s_aPauseItems)},
    {NULL, NULL, SCREEN_PAUSE, ITEMS(s_aSettingsItems)},
    {"FEO_CON", "Controls", SCREEN_SETTINGS, ROWS(s_aControls)},
    {"FEH_LOA", "Game", SCREEN_SETTINGS, ROWS(s_aGame)},
    {"FEO_DIS", "Display", SCREEN_SETTINGS, ROWS(s_aDisplay)},
    {"FEO_AUD", "Audio", SCREEN_SETTINGS, ROWS(s_aAudio)},
    {"FEO_LAN", "Language", SCREEN_SETTINGS, ROWS(s_aLanguageRows)},
    {"FEP_QUI", "Quit", SCREEN_PAUSE, ROWS(s_aQuitRows)},
    {NULL, NULL, SCREEN_CONTROLS, NULL, NULL, 0},
};
static_assert(std::size(s_aScreens) == NUM_SCREENS, "screens");

struct Finger
{
    uint64 id;
    CVector2D pos;            // pixels
    CVector2D start;
    uint32 startTime;
    bool bMoved;
};

static bool s_bOpen;
static int32 s_screen;
static int32 s_selected[NUM_SCREENS];
static float s_fWheel;              // the item in the middle, between two while it turns
static bool s_bActivate;            // the selected item once the wheel's there
static float s_fFade;
static bool s_bMapMode;
static float s_fMapMode;               // how far it has come, the wheel fades with it
static int32 s_slider = -1;            // the row a finger drags
static bool s_bSliderMoves;            // it went along it, not up or down the list
static const Row* s_apRows[16];
static int32 s_numRows;
static float s_fScroll;            // of the list
static float s_fHighlight;
static uint32 s_restartRow = ~0u;

static TouchLayoutButton s_aLayout[TOUCH_LAYOUT_MAX_BUTTONS];
static int32 s_numLayout;
static int32 s_layoutScreen;
static int32 s_dragged = -1;
static CVector2D s_vecDragStart;            // where the dragged one was

static uint64 s_lastTime;
static CVector2D s_vecBackground, s_vecBackgroundStart, s_vecBackgroundTarget;

static Finger s_aFingers[2];
static int32 s_nFingers;

static CSprite2d s_aIcons[2][5];
static CSprite2d s_background, s_selector, s_sliderEmpty, s_sliderFull, s_sliderNub;
static CSprite2d s_aStations[NUM_STATION_PICTURES];

static float Width()
{
    return (float)RsGlobal.screenWidth;
}

static float Height()
{
    return (float)RsGlobal.screenHeight;
}

static float Size(float a)
{
    return a * Height() / MENU_SCREEN_HEIGHT;
}

static float ToScreenX(float x)
{
    return Size(x - MENU_SCREEN_WIDTH * 0.5f) + Width() * 0.5f;
}

static float ToMenuX(float x)
{
    return (x - Width() * 0.5f) * MENU_SCREEN_HEIGHT / Height() + MENU_SCREEN_WIDTH * 0.5f;
}

static float ToMenuY(float y)
{
    return y * MENU_SCREEN_HEIGHT / Height();
}

static float ScreenLeftEdge()
{
    return ToMenuX(0.0f);
}

static float ScreenRightEdge()
{
    return ToMenuX(Width());
}

static float ListLeft()
{
    return CMaths::Max(LIST_LEFT, ScreenLeftEdge());
}

static float ListRight()
{
    return CMaths::Min(LIST_RIGHT, ScreenRightEdge());
}

static void PlaySound(tAudioEvent event)
{
    AudioEngine.ReportFrontendAudioEvent(event, 0.0f, 1.0f);
}

static CMenuManager& Menu()
{
    return FrontEndMenuManager;
}

// the map

static void LimitMap()
{
    CMenuManager& menu = Menu();
    // it always covers the screen
    const float fMinScale = CMaths::Max(DEFAULT_SCREEN_WIDTH * 0.5f / menu.m_fMapWidthScale, DEFAULT_SCREEN_HEIGHT * 0.5f);
    menu.NEW_MAP_SCALE = CMaths::Min(CMaths::Max(menu.NEW_MAP_SCALE, fMinScale), TOUCH_MAP_MAX_SCALE);
    const float fHalfWidth = menu.NEW_MAP_SCALE * menu.m_fMapWidthScale;
    menu.MAP_OFFSET_X = CMaths::Min(CMaths::Max(menu.MAP_OFFSET_X, DEFAULT_SCREEN_WIDTH - fHalfWidth), fHalfWidth);
    menu.MAP_OFFSET_Y = CMaths::Min(CMaths::Max(menu.MAP_OFFSET_Y, DEFAULT_SCREEN_HEIGHT - menu.NEW_MAP_SCALE), menu.NEW_MAP_SCALE);
}

static CVector2D MapToWorld(const CVector2D& pos)
{
    const CMenuManager& menu = Menu();
    const float x = pos.x * DEFAULT_SCREEN_WIDTH / Width() - menu.MAP_OFFSET_X;
    const float y = menu.MAP_OFFSET_Y - pos.y * DEFAULT_SCREEN_HEIGHT / Height();
    return CVector2D(x / (menu.NEW_MAP_SCALE * menu.m_fMapWidthScale), y / menu.NEW_MAP_SCALE) * WORLD_HALF_SIZE;
}

static CVector2D WorldToMap(float x, float y)
{
    const CMenuManager& menu = Menu();
    return CVector2D((menu.MAP_OFFSET_X + x / WORLD_HALF_SIZE * menu.NEW_MAP_SCALE * menu.m_fMapWidthScale) * Width() / DEFAULT_SCREEN_WIDTH,
                     (menu.MAP_OFFSET_Y - y / WORLD_HALF_SIZE * menu.NEW_MAP_SCALE) * Height() / DEFAULT_SCREEN_HEIGHT);
}

static void MoveMap(const CVector2D& delta)
{
    Menu().MAP_OFFSET_X += delta.x * DEFAULT_SCREEN_WIDTH / Width();
    Menu().MAP_OFFSET_Y += delta.y * DEFAULT_SCREEN_HEIGHT / Height();
    LimitMap();
}

// what's under the point stays under it
static void ZoomMap(const CVector2D& pos, float fRatio)
{
    CMenuManager& menu = Menu();
    const float fOldScale = menu.NEW_MAP_SCALE;
    menu.NEW_MAP_SCALE *= fRatio;
    LimitMap();
    fRatio = menu.NEW_MAP_SCALE / fOldScale;
    const float x = pos.x * DEFAULT_SCREEN_WIDTH / Width();
    const float y = pos.y * DEFAULT_SCREEN_HEIGHT / Height();
    menu.MAP_OFFSET_X = x + (menu.MAP_OFFSET_X - x) * fRatio;
    menu.MAP_OFFSET_Y = y + (menu.MAP_OFFSET_Y - y) * fRatio;
    LimitMap();
}

static bool AreBlipsShown()
{
    return !CTheScripts::HideAllFrontEndMapBlips && !CRadar::ms_bPlayerIsOffTheMap;
}

// a tap moves the waypoint there, one on it takes it away
static void PlaceWaypoint(const CVector2D& pos)
{
    if (!AreBlipsShown())
        return;

    CMenuManager& menu = Menu();
    if (menu.waypoint_blip)
    {
        const int32 index = CRadar::GetActualBlipArrayIndex(menu.waypoint_blip);
        const bool bNear =
            index >= 0 && (WorldToMap(CRadar::ms_RadarTrace[index].position.x, CRadar::ms_RadarTrace[index].position.y) - pos).Magnitude() < Size(TOUCH_MAP_WAYPOINT_SIZE);
        CRadar::ClearBlip(menu.waypoint_blip);
        menu.waypoint_blip = 0;
        if (bNear)
        {
            PlaySound(AUDIO_EVENT_FRONTEND_BACK);
            return;
        }
    }
    PlaySound(AUDIO_EVENT_FRONTEND_SELECT);
    const CVector2D world = MapToWorld(pos);
    menu.waypoint_blip = CRadar::SetCoordBlip(BLIPTYPE_COORDS, CVector(world.x, world.y, 0.0f), 0, BLIPDISPLAY_BLIPONLY, "CODEWAY");
    CRadar::SetBlipSprite(menu.waypoint_blip, RADAR_SPRITE_WAYPOINT);
    NetSendMapWaypoint();
}

struct MapPlace
{
    float left, top, width, height;            // pixels, of a section
};

static MapPlace GetMapPlace()
{
    const CMenuManager& menu = Menu();
    const float fHalfWidth = menu.NEW_MAP_SCALE * menu.m_fMapWidthScale;
    MapPlace place;
    place.left = (menu.MAP_OFFSET_X - fHalfWidth) * Width() / DEFAULT_SCREEN_WIDTH;
    place.top = (menu.MAP_OFFSET_Y - menu.NEW_MAP_SCALE) * Height() / DEFAULT_SCREEN_HEIGHT;
    place.width = fHalfWidth * 2.0f / RADAR_NUM_TILES * Width() / DEFAULT_SCREEN_WIDTH;
    place.height = menu.NEW_MAP_SCALE * 2.0f / RADAR_NUM_TILES * Height() / DEFAULT_SCREEN_HEIGHT;
    return place;
}

static bool IsSectionSeen(const MapPlace& place, int32 i, int32 j, float fMargin)
{
    return place.left + place.width * (i + 1 + fMargin) > 0.0f && place.left + place.width * (i - fMargin) < Width() && place.top + place.height * (j + 1 + fMargin) > 0.0f &&
           place.top + place.height * (j - fMargin) < Height();
}

static void StreamMap(bool bAll)
{
    const MapPlace place = GetMapPlace();
    for (int32 i = 0; i < RADAR_NUM_TILES; i++)
    {
        for (int32 j = 0; j < RADAR_NUM_TILES; j++)
        {
            if (IsSectionSeen(place, i, j, TOUCH_MAP_STREAM_MARGIN))
                CRadar::RequestMapSection(i, j);
            else
                CRadar::RemoveMapSection(i, j);
        }
    }
    if (bAll)
        CStreaming::LoadAllRequestedModels(false);
    else
        CStreaming::LoadRequestedModels();
}

static void DrawMap()
{
    CMenuManager& menu = Menu();
    menu.DisplayingMap = true;
    menu.InOptionsMenu = true;
    CRadar::InitFrontEndMap();

    CSprite2d::DrawRect(CRect(0.0f, 0.0f, Width(), Height()), CRGBA(111, 137, 170, 255));
    const MapPlace place = GetMapPlace();
    for (int32 i = 0; i < RADAR_NUM_TILES; i++)
    {
        for (int32 j = 0; j < RADAR_NUM_TILES; j++)
        {
            if (IsSectionSeen(place, i, j, 0.0f))
                CRadar::DrawRadarSectionMap(
                    i, j, CRect(place.left + place.width * i, place.top + place.height * j, place.left + place.width * (i + 1), place.top + place.height * (j + 1)));
        }
    }
    NetDrawGangZones(true);
    if (AreBlipsShown())
        CRadar::DrawBlips();
    menu.DisplayingMap = false;
    menu.SetFrontEndRenderStates();
}

// the console variables

static CConVarBase* GetVariable(const Row& row)
{
    return row.pVariable ? CConVarBase::Find(row.pVariable) : NULL;
}

static float GetSliderValue(const Row& row)
{
    const CConVarBase* pVariable = GetVariable(row);
    return pVariable ? (float)atof(pVariable->GetText().c_str()) : row.fMin;
}

static int32 FindValue(const Row& row, const CConVarBase* pVariable)
{
    const std::string text = pVariable->GetText();
    for (int32 i = 0; i < row.numValues; i++)
    {
        if (text == row.pValues[i].pText)
            return i;
    }
    return -1;
}

static void NextAntialiasing()
{
    static const char* const aModes[] = {"msaa", "cmaa2", "taa"};
    static_assert(std::size(aModes) == NUM_ANTIALIASING_MODES, "modes");
    int32 choice = Menu().GetAntialiasingChoice();
    do
        choice = (choice + 1) % NUM_ANTIALIASING_CHOICES;
    while (!IsAntialiasingChoiceSupported(choice));

    CConVarBase* pMode = CConVarBase::Find("r_antialiasing_mode");
    CConVarBase* pLevel = CConVarBase::Find("r_antialiasing_level");
    if (choice)
        pMode->SetText(aModes[(choice - 1) / ANTIALIASING_MAX_LEVEL]);
    pLevel->SetText(std::to_string(choice ? (choice - 1) % ANTIALIASING_MAX_LEVEL + 1 : 0).c_str());
}

// calls pProc with each of a preset's variables until it returns false
template <typename Proc>
static bool ForAllPresetVariables(const char* pPreset, Proc proc)
{
    std::string text = pPreset;
    for (size_t start = 0; start < text.size();)
    {
        const size_t end = (std::min)(text.find('|', start), text.size());
        const size_t space = text.find(' ', start);
        CConVarBase* pVariable = CConVarBase::Find(text.substr(start, space - start).c_str());
        if (pVariable && !proc(pVariable, text.substr(space + 1, end - space - 1)))
            return false;
        start = end + 1;
    }
    return true;
}

// -1 for a mix of its own
static int32 FindPreset(const Row& row)
{
    for (int32 i = 0; i < row.numValues; i++)
    {
        if (ForAllPresetVariables(row.pValues[i].pText, [](const CConVarBase* pVariable, const std::string& value) { return pVariable->GetText() == value; }))
            return i;
    }
    return -1;
}

static void SetStation(int32 station)
{
    CConVarBase::Find("snd_radio_station")->SetText(std::to_string(station).c_str());
}

static void NextValue(const Row& row, uint32 index)
{
    if (row.type == ROW_PRESET)
    {
        ForAllPresetVariables(row.pValues[(FindPreset(row) + 1) % row.numValues].pText, [](CConVarBase* pVariable, const std::string& value) {
            pVariable->SetText(value.c_str());
            return true;
        });
        return;
    }
    CConVarBase* pVariable = GetVariable(row);
    if (!pVariable)
        return;
    switch (row.type)
    {
        case ROW_SWITCH:
            pVariable->Toggle();
            break;
        case ROW_LIST:
            pVariable->SetText(row.pValues[(FindValue(row, pVariable) + 1) % row.numValues].pText);
            break;
        case ROW_NAMES:
        {
            const CConVarList* pList = static_cast<CConVarList*>(pVariable);
            const std::string text = pVariable->GetText();
            int32 value = 0;
            while (value < pList->GetNumNames() - 1 && text != pList->GetValueName(value))
                value++;
            pVariable->SetText(pList->GetValueName((value + 1) % pList->GetNumNames()));
            break;
        }
        case ROW_ANTIALIASING:
            NextAntialiasing();
            break;
        case ROW_STATION:
        case ROW_STATIONS:
            Menu().ScrollRadioStations(1);
            break;
        case ROW_LANGUAGE:
            pVariable->SetText(row.pValues[0].pText);
            break;
        default:
            break;
    }
    if (pVariable->HasFlag(CVAR_RESTART))
        s_restartRow = index;
}

static void SetSlider(const Row& row, float x)
{
    const float fLeft = ListLeft() + (ListRight() - ListLeft()) * LIST_LABEL_PART;
    const float fPart = CMaths::Min(CMaths::Max((x - fLeft) / (ListRight() - fLeft), 0.0f), 1.0f);
    char text[32];
    StrPrintf(text, "%.2f", row.fMin + (row.fMax - row.fMin) * fPart);
    if (CConVarBase* pVariable = GetVariable(row))
        pVariable->SetText(text);
}

static void ResetRows(const Screen& screen)
{
    for (int32 i = 0; i < screen.count; i++)
    {
        const Row& row = screen.pRows[i];
        if (CConVarBase* pVariable = GetVariable(row))
            pVariable->Reset();
        else if (row.type == ROW_PRESET)
            ForAllPresetVariables(row.pValues[0].pText, [](CConVarBase* pVariable, const std::string&) {
                pVariable->Reset();
                return true;
            });
    }
}

// the game's text or, where it has none, ours
static const char* GetText(const char* pKey, const char* pName, char* pBuffer)
{
    const char* pText = pKey ? TheText.Get(pKey) : "";
    if (pText[0] || !pName)
        return pText;
    AsciiToGxtChar(pName, pBuffer);
    return pBuffer;
}

#define TEXT_LENGTH 128

static const char* GetValueText(const Row& row, char* pBuffer)
{
    static const char* const aAntialiasing[] = {NULL, "MSAA 2x", "MSAA 4x", "MSAA 8x", "CMAA2 Low", "CMAA2 Medium", "CMAA2 High", "TAA Low", "TAA Medium", "TAA High"};
    static_assert(std::size(aAntialiasing) == NUM_ANTIALIASING_CHOICES, "names");

    if (row.type == ROW_PRESET)
    {
        const int32 preset = FindPreset(row);
        return preset < 0 ? GetText(NULL, "Custom", pBuffer) : GetText(row.pValues[preset].pKey, row.pValues[preset].pName, pBuffer);
    }
    const CConVarBase* pVariable = GetVariable(row);
    if (!pVariable)
        return "";
    switch (row.type)
    {
        case ROW_SWITCH:
        {
            const std::string text = pVariable->GetText();
            return TheText.Get(text == "0" || text == "off" || text == "false" ? "FEM_OFF" : "FEM_ON");
        }
        case ROW_LIST:
        {
            const int32 value = FindValue(row, pVariable);
            if (value >= 0)
                return GetText(row.pValues[value].pKey, row.pValues[value].pName, pBuffer);
            break;
        }
        case ROW_STATION:
            return (const char*)AudioEngine.GetRadioStationName(Menu().m_PrefsRadioStation);
        case ROW_ANTIALIASING:
            return GetText(Menu().GetAntialiasingChoice() ? NULL : "FEM_OFF", aAntialiasing[Menu().GetAntialiasingChoice()], pBuffer);
        case ROW_LANGUAGE:
            return "";
        default:
            break;
    }
    AsciiToGxtChar(pVariable->GetText().substr(0, TEXT_LENGTH - 1).c_str(), pBuffer);
    return pBuffer;
}

// the screens

static bool IsWheel()
{
    return s_aScreens[s_screen].pItems != NULL;
}

static bool IsRowShown(const Row& row)
{
    return !row.pVariable || strcmp(row.pVariable, "m_sensitivity") != 0 || SDL_HasMouse();
}

static void GoTo(int32 screen)
{
    if (screen == SCREEN_RESUME || screen == SCREEN_QUITTING)
    {
        s_screen = screen;
        return;
    }

    if (s_screen == SCREEN_AUDIO)
    {
        AudioEngine.StopRadio(NULL, false);
        PlaySound(AUDIO_EVENT_FRONTEND_RADIO_RETUNE_STOP);
    }
    // the way down starts at the first item, the way back at where it was left
    if (s_aScreens[screen].parent == s_screen)
        s_selected[screen] = 0;
    s_screen = screen;
    s_fWheel = (float)s_selected[screen];
    s_bActivate = false;
    s_fFade = 0.0f;
    s_fHighlight = 0.0f;
    s_slider = -1;
    s_restartRow = ~0u;
    s_fScroll = 0.0f;
    s_numRows = 0;
    for (int32 i = 0; s_aScreens[screen].pRows && i < s_aScreens[screen].count; i++)
    {
        ASSERT(s_numRows < (int32)std::size(s_apRows), "a longer menu screen");
        if (IsRowShown(s_aScreens[screen].pRows[i]))
            s_apRows[s_numRows++] = &s_aScreens[screen].pRows[i];
    }
    if (screen == SCREEN_LAYOUT)
    {
        s_numLayout = CTouchInterface::GetLayout(s_aLayout, false);
        s_layoutScreen = TOUCH_LAYOUT_ON_FOOT;
        s_dragged = -1;
    }
    if (screen == SCREEN_AUDIO)
        AudioEngine.StartRadio(Menu().m_PrefsRadioStation, 0);
}

// of the wheel's items or the list's rows
static int32 GetCount()
{
    return IsWheel() ? s_aScreens[s_screen].count : s_numRows;
}

static void GoBack()
{
    PlaySound(AUDIO_EVENT_FRONTEND_BACK);
    if (s_bMapMode)
        s_bMapMode = false;
    else
        GoTo(s_aScreens[s_screen].parent);
}

static void Select(int32 item)
{
    if (item < 0 || item >= GetCount())
    {
        PlaySound(AUDIO_EVENT_FRONTEND_ERROR);
        return;
    }
    if (item != s_selected[s_screen])
        PlaySound(AUDIO_EVENT_FRONTEND_HIGHLIGHT);
    s_selected[s_screen] = item;
}

static void Activate()
{
    const Screen& screen = s_aScreens[s_screen];
    const int32 selected = s_selected[s_screen];
    PlaySound(AUDIO_EVENT_FRONTEND_SELECT);
    if (IsWheel())
    {
        GoTo(screen.pItems[selected].screen);
        return;
    }

    const Row& row = *s_apRows[selected];
    s_fHighlight = 1.0f;
    switch (row.type)
    {
        case ROW_SLIDER:
            break;
        case ROW_LAYOUT:
            GoTo(SCREEN_LAYOUT);
            break;
        case ROW_DEFAULTS:
            ResetRows(screen);
            break;
        case ROW_QUIT:
            GoTo(SCREEN_QUITTING);
            break;
        case ROW_BACK:
            GoTo(screen.parent);
            break;
        default:
            NextValue(row, selected);
            break;
    }
}

static float GetListTop()
{
    return s_screen == SCREEN_QUIT ? 150.0f : LIST_TOP;            // under the question
}

static float GetRowHeight()
{
    return (LIST_BOTTOM - LIST_TOP) / std::clamp(s_numRows, LIST_MIN_ROWS, LIST_MAX_ROWS);
}

static float GetMaxScroll()
{
    return CMaths::Max((s_numRows - LIST_MAX_ROWS) * GetRowHeight(), 0.0f);
}

// the defaults are at the bottom, away from the rest
static float GetRowTop(int32 row)
{
    if (s_apRows[row]->type == ROW_DEFAULTS && GetMaxScroll() == 0.0f)
        return LIST_BOTTOM - GetRowHeight();
    return GetListTop() + GetRowHeight() * row - s_fScroll;
}

static void ScrollTo(int32 row)
{
    const float top = GetListTop() + GetRowHeight() * row;
    s_fScroll = CMaths::Clamp(s_fScroll, top + GetRowHeight() - LIST_BOTTOM, top - LIST_TOP);
    s_fScroll = CMaths::Clamp(s_fScroll, 0.0f, GetMaxScroll());
}

static int32 FindRow(float x, float y)
{
    if (x < ListLeft() - LIST_TOUCH_MARGIN || x > ListRight() + LIST_TOUCH_MARGIN || y < LIST_TOP || y > LIST_BOTTOM)
        return -1;
    for (int32 i = 0; i < s_numRows; i++)
    {
        if (y >= GetRowTop(i) && y < GetRowTop(i) + GetRowHeight())
            return i;
    }
    return -1;
}

static bool IsBackShown()
{
    return s_screen != SCREEN_LAYOUT && (s_screen != SCREEN_PAUSE || s_bMapMode);
}

// a finger's height and more is taken around the text
static bool IsOnBack(float x, float y)
{
    return IsBackShown() && x > ScreenRightEdge() - BACK_MARGIN * 2.0f - BACK_WIDTH && y > BACK_Y - BACK_HEIGHT * 0.5f;
}

static bool IsScreenShown()
{
    return s_screen < NUM_SCREENS;
}

// the layout's editor

enum eLayoutPlace
{
    LAYOUT_NOWHERE,
    LAYOUT_TAB_ON_FOOT,
    LAYOUT_TAB_DRIVING,
    LAYOUT_SAVE,
    LAYOUT_DEFAULTS,
    LAYOUT_CANCEL,
};

struct LayoutTab
{
    eLayoutPlace place;
    float x;            // its middle
    bool bBottom;
    const char* pKey;
    const char* pName;
};

static const LayoutTab s_aLayoutTabs[] = {
    {LAYOUT_TAB_ON_FOOT, 230.0f, false, "HUD_FOT", "On foot"}, {LAYOUT_TAB_DRIVING, 410.0f, false, "HUD_VEH", "In vehicle"}, {LAYOUT_SAVE, 140.0f, true, "HUD_SAV", "Save"},
    {LAYOUT_DEFAULTS, 320.0f, true, "HUD_DEF", "Defaults"},    {LAYOUT_CANCEL, 500.0f, true, "HUD_CAN", "Cancel"},
};

static bool IsLayoutButtonShown(int32 index)
{
    return (s_aLayout[index].screens & s_layoutScreen) != 0;
}

static void LimitLayoutButton(TouchLayoutButton& button)
{
    CVector2D centre;
    float fRadius;
    CTouchInterface::GetLayoutPlace(button, centre, fRadius);
    centre.x = CMaths::Min(CMaths::Max(centre.x, fRadius), Width() - fRadius);
    centre.y = CMaths::Min(CMaths::Max(centre.y, Size(LAYOUT_TOP) + fRadius), Size(LAYOUT_BOTTOM) - fRadius);
    button.centre = CVector2D(centre.x / SCREEN_SCALE_X(1.0f), centre.y / SCREEN_SCALE_Y(1.0f));
}

// the one it lies on, -1 if it's free. A button of both screens has to be free on both
static int32 FindLayoutOverlap(int32 index, CVector2D& away)
{
    CVector2D centre;
    float fRadius;
    CTouchInterface::GetLayoutPlace(s_aLayout[index], centre, fRadius);
    int32 nearest = -1;
    float fNearest = 0.0f;
    for (int32 i = 0; i < s_numLayout; i++)
    {
        if (i == index || !(s_aLayout[i].screens & s_aLayout[index].screens))
            continue;
        CVector2D other;
        float fOther;
        CTouchInterface::GetLayoutPlace(s_aLayout[i], other, fOther);
        const float fDistance = (centre - other).Magnitude();
        if (fDistance >= (fRadius + fOther) * 0.98f || (nearest >= 0 && fDistance >= fNearest))
            continue;
        nearest = i;
        fNearest = fDistance;
        away = fDistance > 1.0f ? (centre - other) * (1.0f / fDistance) : CVector2D(-1.0f, 0.0f);
    }
    return nearest;
}

// off the others, false if there's no room near
static bool SettleLayoutButton(int32 index)
{
    TouchLayoutButton& button = s_aLayout[index];
    LimitLayoutButton(button);
    CVector2D away;
    for (int32 i = 0; FindLayoutOverlap(index, away) >= 0; i++)
    {
        if (i == LAYOUT_PUSH_STEPS)
            return false;
        const CVector2D push = away * (Width() * LAYOUT_PUSH_STEP);
        button.centre += CVector2D(push.x / SCREEN_SCALE_X(1.0f), push.y / SCREEN_SCALE_Y(1.0f));
        LimitLayoutButton(button);
    }
    return true;
}

// the next size, the smallest after the largest
static void GrowLayoutButton(int32 index)
{
    static const float s_aSizes[] = {11.5f, 14.0f, 17.0f, 24.0f, 29.0f, 32.0f, 36.0f, 42.0f};
    TouchLayoutButton& button = s_aLayout[index];
    const TouchLayoutButton old = button;
    const float* pSize = std::find_if(std::begin(s_aSizes), std::end(s_aSizes), [&button](float fSize) { return fSize > button.fSize + 0.1f; });
    button.fSize = pSize != std::end(s_aSizes) ? *pSize : s_aSizes[0];
    if (SettleLayoutButton(index))
        return;
    button = old;
    button.fSize = s_aSizes[0];
}

static eLayoutPlace FindLayoutTab(float x, float y)
{
    for (const LayoutTab& tab : s_aLayoutTabs)
    {
        if (fabsf(x - tab.x) < LAYOUT_TAB_WIDTH * 0.5f && (tab.bBottom ? y > LAYOUT_BOTTOM : y < LAYOUT_TOP))
            return tab.place;
    }
    return LAYOUT_NOWHERE;
}

static void LayoutFingerDown(const Finger& finger)
{
    s_dragged = -1;
    float fNearest = 0.0f;
    for (int32 i = 0; i < s_numLayout; i++)
    {
        CVector2D centre;
        float fRadius;
        CTouchInterface::GetLayoutPlace(s_aLayout[i], centre, fRadius);
        const float fDistance = (finger.pos - centre).Magnitude();
        if (IsLayoutButtonShown(i) && fDistance < fRadius * 1.1f && (s_dragged < 0 || fDistance < fNearest))
        {
            s_dragged = i;
            fNearest = fDistance;
        }
    }
    if (s_dragged >= 0)
        s_vecDragStart = s_aLayout[s_dragged].centre;
}

static void LayoutFingerMoved(const Finger& finger, const CVector2D& pos)
{
    if (s_dragged < 0 || !finger.bMoved)
        return;
    TouchLayoutButton& button = s_aLayout[s_dragged];
    button.centre = s_vecDragStart + CVector2D((pos.x - finger.start.x) / SCREEN_SCALE_X(1.0f), (pos.y - finger.start.y) / SCREEN_SCALE_Y(1.0f));
    LimitLayoutButton(button);
}

static void LayoutReleased(const Finger& finger)
{
    if (s_dragged >= 0)
    {
        if (!finger.bMoved)
        {
            PlaySound(AUDIO_EVENT_FRONTEND_HIGHLIGHT);
            GrowLayoutButton(s_dragged);
        }
        else if (!SettleLayoutButton(s_dragged))
        {
            PlaySound(AUDIO_EVENT_FRONTEND_ERROR);
            s_aLayout[s_dragged].centre = s_vecDragStart;
        }
        s_dragged = -1;
        return;
    }
    if (finger.bMoved)
        return;

    const eLayoutPlace place = FindLayoutTab(ToMenuX(finger.pos.x), ToMenuY(finger.pos.y));
    if (place != LAYOUT_NOWHERE && place != LAYOUT_CANCEL)
        PlaySound(AUDIO_EVENT_FRONTEND_SELECT);
    switch (place)
    {
        case LAYOUT_TAB_ON_FOOT:
            s_layoutScreen = TOUCH_LAYOUT_ON_FOOT;
            break;
        case LAYOUT_TAB_DRIVING:
            s_layoutScreen = TOUCH_LAYOUT_DRIVING;
            break;
        case LAYOUT_SAVE:
            CTouchInterface::SetLayout(s_aLayout, s_numLayout);
            GoTo(SCREEN_CONTROLS);
            break;
        case LAYOUT_DEFAULTS:
            s_numLayout = CTouchInterface::GetLayout(s_aLayout, true);
            break;
        case LAYOUT_CANCEL:
            GoBack();
            break;
        default:
            break;
    }
}

static void FingerDown(const Finger& finger)
{
    if (s_screen == SCREEN_LAYOUT)
    {
        LayoutFingerDown(finger);
        return;
    }
    const float x = ToMenuX(finger.pos.x);
    const float y = ToMenuY(finger.pos.y);
    if (IsWheel() || IsOnBack(x, y))
        return;
    const int32 row = FindRow(x, y);
    if (row < 0)
        return;
    s_selected[s_screen] = row;
    s_fHighlight = 1.0f;
    s_bSliderMoves = false;
    if (s_apRows[row]->type == ROW_SLIDER && x > ListLeft() + (ListRight() - ListLeft()) * LIST_LABEL_PART - LIST_TOUCH_MARGIN)
        s_slider = row;
}

static void FingerMoved(Finger& finger, const CVector2D& pos)
{
    if (s_screen == SCREEN_LAYOUT)
    {
        LayoutFingerMoved(finger, pos);
        return;
    }
    const CVector2D delta = pos - finger.pos;
    if (s_bMapMode)
    {
        if (s_nFingers == 2)
        {
            const Finger& other = s_aFingers[&finger == &s_aFingers[0]];
            const float fOld = (finger.pos - other.pos).Magnitude();
            const float fNew = (pos - other.pos).Magnitude();
            const CVector2D middle = (pos + other.pos) * 0.5f;
            MoveMap(delta * 0.5f);
            if (fOld > 1.0f && fNew > 1.0f)
                ZoomMap(middle, fNew / fOld);
        }
        else if (finger.bMoved)
            MoveMap(delta);
        return;
    }

    if (!IsWheel())
    {
        if (!finger.bMoved)
            return;
        if (s_slider >= 0 && !s_bSliderMoves)
        {
            const CVector2D moved = pos - finger.start;
            if (fabsf(moved.x) >= fabsf(moved.y))
                s_bSliderMoves = true;
            else
                s_slider = -1;
        }
        if (s_slider >= 0)
            SetSlider(*s_apRows[s_slider], ToMenuX(pos.x));
        else
            s_fScroll = CMaths::Clamp(s_fScroll - delta.y * MENU_SCREEN_HEIGHT / Height(), 0.0f, GetMaxScroll());
    }
    else if (finger.bMoved && s_nFingers == 1)
    {
        if (s_screen == SCREEN_PAUSE && ToMenuY(finger.start.y) < WHEEL_TOP)
        {
            s_bMapMode = true;
            return;
        }
        s_bActivate = false;
        const int32 last = s_aScreens[s_screen].count - 1;
        s_fWheel = CMaths::Min(CMaths::Max(s_fWheel - (ToMenuX(pos.x) - ToMenuX(finger.pos.x)) * WHEEL_DRAG_SPEED, -0.4f), last + 0.4f);
        const int32 nearest = CMaths::Min(CMaths::Max((int32)roundf(s_fWheel), (int32)0), last);
        if (nearest != s_selected[s_screen])
            Select(nearest);
    }
}

static float GetStationWidth()
{
    return CMaths::Min(GetRowHeight() - 2.0f, (ListRight() - ListLeft()) / NUM_STATION_PICTURES);
}

static float GetStationsLeft()
{
    return (ListLeft() + ListRight() - GetStationWidth() * NUM_STATION_PICTURES) * 0.5f;
}

static void Tapped(const Finger& finger)
{
    const float x = ToMenuX(finger.pos.x);
    const float y = ToMenuY(finger.pos.y);
    if (IsOnBack(x, y))
    {
        GoBack();
        return;
    }
    if (s_bMapMode)
    {
        PlaceWaypoint(finger.pos);
        return;
    }
    if (!IsWheel())
    {
        const int32 row = FindRow(x, y);
        if (row < 0 || s_slider >= 0)
            return;
        if (s_apRows[row]->type == ROW_STATIONS)
        {
            const float fWidth = GetStationWidth();
            const int32 station = (int32)floorf((x - GetStationsLeft()) / fWidth) + 1;
            if (station >= SPRITEI_FE_RADIO_1 && station <= SPRITEI_FE_RADIO_11)
                SetStation(station);
        }
        else
            Activate();
        return;
    }
    if (y < WHEEL_TOP)
    {
        if (s_screen == SCREEN_PAUSE)
        {
            PlaySound(AUDIO_EVENT_FRONTEND_SELECT);
            s_bMapMode = true;
        }
        return;
    }

    int32 item = s_selected[s_screen];
    if (x < 120.0f)
        item -= 2;
    else if (x < 240.0f)
        item -= 1;
    else if (x > 520.0f)
        item += 2;
    else if (x > 400.0f)
        item += 1;
    if (item < 0 || item >= s_aScreens[s_screen].count)
        return;
    Select(item);
    s_bActivate = true;
}

void CMobileMenu::FingerEvent(uint64 id, int32 type, const CVector2D& pos)
{
    if (!s_bOpen || !IsScreenShown())
        return;

    int32 index = 0;
    while (index < s_nFingers && s_aFingers[index].id != id)
        index++;

    if (type == SDL_EVENT_FINGER_DOWN)
    {
        // on the lists and the wheels one finger at a time
        if (index < s_nFingers || s_nFingers == (s_bMapMode ? 2 : 1))
            return;
        Finger& finger = s_aFingers[s_nFingers++];
        finger.id = id;
        finger.pos = finger.start = pos;
        finger.startTime = SDL_GetTicks();
        finger.bMoved = false;
        if (s_nFingers == 2)
            s_aFingers[0].bMoved = finger.bMoved = true;            // no taps while it zooms
        else if (!s_bMapMode)
            FingerDown(finger);
        return;
    }
    if (index == s_nFingers)
        return;

    Finger& finger = s_aFingers[index];
    if ((pos - finger.start).Magnitude() > Size(TAP_DISTANCE))
        finger.bMoved = true;
    FingerMoved(finger, pos);
    finger.pos = pos;
    if (type == SDL_EVENT_FINGER_MOTION)
        return;

    const Finger released = finger;
    s_aFingers[index] = s_aFingers[--s_nFingers];
    if (s_screen == SCREEN_LAYOUT)
    {
        LayoutReleased(released);
        return;
    }
    if (s_slider >= 0 && !s_bSliderMoves)
        SetSlider(*s_apRows[s_slider], ToMenuX(pos.x));
    if (type == SDL_EVENT_FINGER_UP && !released.bMoved && SDL_GetTicks() - released.startTime < TAP_TIME)
        Tapped(released);
    else if (s_slider >= 0)
        PlaySound(AUDIO_EVENT_FRONTEND_HIGHLIGHT);
    s_slider = -1;
}

static void ProcessKeys()
{
    CMenuManager& menu = Menu();
    CPad* pPad = CPad::GetPad(0);
    if (pPad->GetEscapeJustDown() || pPad->ButtonTriangleJustDown())
    {
        GoBack();
        return;
    }
    if (s_bMapMode || s_screen == SCREEN_LAYOUT)
        return;

    const bool bEnter = pPad->GetReturnJustDown() || pPad->ButtonCrossJustDown();
    const int32 selected = s_selected[s_screen];
    if (IsWheel())
    {
        if (menu.CheckFrontEndLeftInput())
            Select(selected - 1);
        else if (menu.CheckFrontEndRightInput())
            Select(selected + 1);
        else if (bEnter)
            s_bActivate = true;
        return;
    }

    if (menu.CheckFrontEndUpInput() || menu.CheckFrontEndDownInput())
    {
        Select(selected + (menu.CheckFrontEndUpInput() ? -1 : 1));
        ScrollTo(s_selected[s_screen]);
        s_fHighlight = 1.0f;
        return;
    }
    const Row& row = *s_apRows[selected];
    if (row.type == ROW_SLIDER && (menu.CheckFrontEndLeftInput() || menu.CheckFrontEndRightInput()))
    {
        const float fPart = (GetSliderValue(row) - row.fMin) / (row.fMax - row.fMin) + (menu.CheckFrontEndLeftInput() ? -0.05f : 0.05f);
        SetSlider(row, ListLeft() + (ListRight() - ListLeft()) * (LIST_LABEL_PART + fPart * (1.0f - LIST_LABEL_PART)));
        s_fHighlight = 1.0f;
    }
    else if (bEnter)
        Activate();
}

static float Approach(float value, float target, float step)
{
    return value < target ? CMaths::Min(value + step, target) : CMaths::Max(value - step, target);
}

static float Random01()
{
    return rand() / (float)RAND_MAX;
}

static void MoveBackground(float fStep)
{
    const CVector2D way = s_vecBackgroundTarget - s_vecBackground;
    const float fDistance = way.Magnitude();
    if (fDistance > 0.009f * fStep)
    {
        s_vecBackground += way * (0.009f * fStep / fDistance);
        return;
    }
    // the corner of what's seen of the picture, from one place to another
    const float fMaxU = CMaths::Max(1.0f - 0.4f * Width() / Height(), 0.0f);
    s_vecBackground = s_vecBackgroundStart = CVector2D(Random01() * fMaxU, Random01() * 0.6f);
    s_vecBackgroundTarget = CVector2D(Random01() * fMaxU, Random01() * 0.6f);
}

void CMobileMenu::Process()
{
    if (!s_bOpen)
        return;

    // the retuning radio holds the menu open, it's asked again until it closes
    if (s_screen == SCREEN_RESUME)
    {
        Menu().m_bWantsToCloseMenu = true;
        return;
    }
    if (s_screen == SCREEN_QUITTING)
    {
        Menu().SaveSettings();
        RsEventHandler(rsQUITAPP, NULL);
        return;
    }

    const uint64 now = SDL_GetTicksNS();
    const float fStep = CMaths::Min((now - s_lastTime) / 1e9f, 0.1f);
    s_lastTime = now;

    ProcessKeys();
    if (!IsScreenShown())
        return;

    s_fFade = Approach(s_fFade, 1.0f, fStep * FADE_SPEED);
    s_fMapMode = Approach(s_fMapMode, s_bMapMode ? 1.0f : 0.0f, fStep * FADE_SPEED);
    s_fHighlight = Approach(s_fHighlight, s_nFingers ? 1.0f : 0.0f, fStep * (s_nFingers ? 4.0f : 1.25f));
    MoveBackground(fStep);

    if (IsWheel() && (s_nFingers == 0 || !s_aFingers[0].bMoved))
    {
        // a tenth of the way a tick of the original's 30
        s_fWheel += (s_selected[s_screen] - s_fWheel) * (1.0f - powf(0.9f, fStep * 60.0f));
        if (s_bActivate && fabsf(s_selected[s_screen] - s_fWheel) < 0.05f)
        {
            s_bActivate = false;
            Activate();
        }
    }
    if (IsScreenShown())
        StreamMap(false);
}

// the drawing

static CRGBA Grey(int32 brightness, float fAlpha)
{
    const uint8 value = (uint8)brightness;
    return CRGBA(value, value, value, (uint8)CMaths::Min(CMaths::Max(fAlpha, 0.0f), 255.0f));
}

// the corners by the screen: from the top left one clockwise, in pixels
static void DrawQuad(const CVector2D* pCorners, const CRGBA* pColours)
{
    rw::SetRenderStatePtr(rw::TEXTURERASTER, nullptr);
    rw::SetRenderState(rw::VERTEXALPHA, TRUE);
    CSprite2d::SetVertices(pCorners[3].x, pCorners[3].y, pCorners[2].x, pCorners[2].y, pCorners[0].x, pCorners[0].y, pCorners[1].x, pCorners[1].y, pColours[3], pColours[2],
                           pColours[0], pColours[1]);
    rw::im2d::RenderPrimitive(rw::PRIMTYPETRIFAN, CSprite2d::maVertices, 4);
}

static void DrawGradient(float left, float top, float right, float bottom, const CRGBA& topLeft, const CRGBA& topRight, const CRGBA& bottomRight, const CRGBA& bottomLeft)
{
    const CVector2D aCorners[4] = {CVector2D(left, top), CVector2D(right, top), CVector2D(right, bottom), CVector2D(left, bottom)};
    const CRGBA aColours[4] = {topLeft, topRight, bottomRight, bottomLeft};
    DrawQuad(aCorners, aColours);
}

// a solid line, its edges soft over a pixel
static void DrawLine(const CVector2D& from, const CVector2D& to, const CRGBA& fromColour, const CRGBA& toColour)
{
    CVector2D side(from.y - to.y, to.x - from.x);
    const float fLength = side.Magnitude();
    if (fLength < 0.01f)
        return;
    side *= 1.0f / fLength;
    const CVector2D inner = side * CMaths::Max(Size(WHEEL_LINE_WIDTH) - 0.5f, 0.5f);
    const CVector2D aCore[4] = {from + inner, to + inner, to - inner, from - inner};
    const CRGBA aCoreColours[4] = {fromColour, toColour, toColour, fromColour};
    DrawQuad(aCore, aCoreColours);

    CRGBA fromClear = fromColour, toClear = toColour;
    fromClear.alpha = toClear.alpha = 0;
    for (float fSign = -1.0f; fSign < 2.0f; fSign += 2.0f)
    {
        const CVector2D edge = inner * fSign, outer = edge + side * fSign;
        const CVector2D aCorners[4] = {from + edge, to + edge, to + outer, from + outer};
        const CRGBA aColours[4] = {fromColour, toColour, toClear, fromClear};
        DrawQuad(aCorners, aColours);
    }
}

static void DrawSprite(CSprite2d& sprite, float x, float y, float fHalfWidth, float fHalfHeight, const CRGBA& colour)
{
    if (sprite.mpTexture)
        sprite.Draw(CRect(ToScreenX(x - fHalfWidth), Size(y - fHalfHeight), ToScreenX(x + fHalfWidth), Size(y + fHalfHeight)), colour);
}

// in the menu's units, the text gets narrower to fit the width. x is the side it's aligned to
static void DrawText(const char* pText, uint8 orientation, float x, float y, float fWidth, float fHeight, const CRGBA& colour, int8 edge = 0, uint8 style = FO_FONT_STYLE_STANDARD)
{
    if (!pText[0] || colour.alpha == 0)
        return;
    char text[TEXT_LENGTH * 2];
    StrPrintf(text, "%s", pText);

    CFont::SetBackground(false, false);
    CFont::SetJustify(false);
    CFont::SetProportional(true);
    CFont::SetFontStyle(style);
    CFont::SetDropShadowPosition(0);
    CFont::SetEdge(edge);
    CFont::SetDropColor(CRGBA(0, 0, 0, colour.alpha));
    CFont::SetColor(colour);
    CFont::SetOrientation(orientation);
    CFont::SetWrapx(Width() * 4.0f);
    CFont::SetRightJustifyWrap(-Width() * 4.0f);
    CFont::SetCentreSize(Width() * 4.0f);

    const float fScale = Size(fHeight) / 20.0f;
    CFont::SetScale(fScale * 0.5f, fScale);
    const float fTextWidth = CFont::GetStringWidth(text, true);
    if (fTextWidth > Size(fWidth))
        CFont::SetScale(fScale * 0.5f * Size(fWidth) / fTextWidth, fScale);
    CFont::PrintString(ToScreenX(x), Size(y), text);
    CFont::RenderFontBuffer();
    CFont::SetEdge(0);
    Menu().SetFrontEndRenderStates();
}

static CVector2D GetWheelPoint(float fAngle, float fRadius)
{
    return CVector2D(WHEEL_CENTRE_X + sinf(fAngle) * fRadius, WHEEL_CENTRE_Y + cosf(fAngle) * fRadius);
}

static CVector2D ToPixels(const CVector2D& pos)
{
    return CVector2D(ToScreenX(pos.x), Size(pos.y));
}

static void DrawWheelItem(const WheelItem& item, CSprite2d& icon, float fPlace, bool bSelected, float fAlpha)
{
    const float fDistance = fabsf(fPlace);
    const float fAngle = 1.1f * fPlace;
    const float fHalf = fDistance < 1.0f ? 0.5f - 0.1f * (0.8f * fDistance + 0.025f) : 0.4175f;
    const float fLeft = CMaths::Min(fabsf(fPlace - 0.4f), 2.0f);
    const float fRight = CMaths::Min(fabsf(fPlace + 0.4f), 2.0f);

    CVector2D topLeft = GetWheelPoint((fAngle - 0.45f) * WHEEL_ITEM_ANGLE, WHEEL_INNER_RADIUS);
    CVector2D topRight = GetWheelPoint((fAngle + 0.45f) * WHEEL_ITEM_ANGLE, WHEEL_INNER_RADIUS);
    topLeft.y += 5.0f * fLeft;
    topRight.y += 5.0f * fRight;
    const CVector2D bottomLeft = GetWheelPoint((fAngle - fHalf) * WHEEL_ITEM_ANGLE, WHEEL_OUTER_RADIUS);
    const CVector2D bottomRight = GetWheelPoint((fAngle + fHalf) * WHEEL_ITEM_ANGLE, WHEEL_OUTER_RADIUS);

    const int32 brightness = bSelected ? 0xF0 : 0xB4;
    const CRGBA leftColour = Grey(brightness, (bSelected ? 255.0f : 254.0f - 127.0f * fLeft) * fAlpha);
    const CRGBA rightColour = Grey(brightness, (bSelected ? 255.0f : 254.0f - 127.0f * fRight) * fAlpha);
    const CRGBA clear = Grey(brightness, 0.0f);
    DrawLine(ToPixels(topLeft), ToPixels(topRight), leftColour, rightColour);
    DrawLine(ToPixels(topLeft), ToPixels(bottomLeft), leftColour, clear);
    DrawLine(ToPixels(topRight), ToPixels(bottomRight), rightColour, clear);

    const CVector2D middle = (topLeft + topRight + bottomLeft + bottomRight) * 0.25f;
    const float fSize = bSelected ? WHEEL_ICON_SIZE + 3.0f : WHEEL_ICON_SIZE;
    DrawSprite(icon, middle.x, middle.y, fSize, fSize, Grey(255, (254.0f - 127.0f * CMaths::Min(fDistance, 2.0f)) * fAlpha));

    if (fDistance < 0.5f)
    {
        const float fLabel = 1.0f - 2.0f * fDistance;
        DrawText(TheText.Get(item.pKey), FO_CENTRE, WHEEL_CENTRE_X, WHEEL_LABEL_Y, MENU_SCREEN_WIDTH, 27.0f, Grey(0xF0, fLabel * fLabel * 255.0f * fAlpha));
    }
}

static void DrawWheel(float fAlpha)
{
    const Screen& screen = s_aScreens[s_screen];
    for (int32 i = 0; i < screen.count; i++)
        DrawWheelItem(screen.pItems[i], s_aIcons[s_screen][i], i - s_fWheel, i == s_selected[s_screen], fAlpha);
}

static void DrawSliderPicture(CSprite2d& sprite, float left, float top, float right, float bottom, float fClipRight, const CRGBA& colour)
{
    if (!sprite.mpTexture)
        return;
    // its ends keep their shape
    const float fEnd = (bottom - top) * 0.8f;
    const float aX[4] = {left, left + fEnd, right - fEnd, right};
    static const float aU[4] = {0.0f, 0.2f, 0.8f, 1.0f};
    for (int32 i = 0; i < 3; i++)
    {
        if (aX[i] >= fClipRight)
            break;
        const float x2 = CMaths::Min(aX[i + 1], fClipRight);
        const float u2 = aU[i] + (aU[i + 1] - aU[i]) * (x2 - aX[i]) / (aX[i + 1] - aX[i]);
        sprite.Draw(CRect(ToScreenX(aX[i]), Size(top), ToScreenX(x2), Size(bottom)), colour, aU[i], 0.0f, u2, 0.0f, aU[i], 1.0f, u2, 1.0f);
    }
}

static void DrawSlider(const Row& row, float left, float right, float y, float fAlpha)
{
    const float fValue = GetSliderValue(row);
    const float fPart = CMaths::Min(CMaths::Max((fValue - row.fMin) / (row.fMax - row.fMin), 0.0f), 1.0f);
    const float x = left + (right - left) * fPart;
    const CRGBA white = Grey(255, 255.0f * fAlpha);
    DrawSliderPicture(s_sliderEmpty, left, y - 9.0f, right, y + 9.0f, right, white);
    DrawSliderPicture(s_sliderFull, left, y - 9.0f, right, y + 9.0f, x, white);
    DrawSprite(s_sliderNub, x, y, 9.0f, 9.0f, white);

    char ascii[16], text[16];
    StrPrintf(ascii, "%d%%", (int)roundf(fValue * 100.0f));
    AsciiToGxtChar(ascii, text);
    DrawText(text, FO_CENTRE, (left + right) * 0.5f, y - 7.0f, right - left, 14.0f, Grey(0xF0, 255.0f * fAlpha), 1);
}

static void DrawStations(float y, float fAlpha)
{
    const float fWidth = GetStationWidth();
    for (int32 station = SPRITEI_FE_RADIO_1; station <= SPRITEI_FE_RADIO_11; station++)
    {
        const bool bOn = Menu().m_PrefsRadioStation == station;
        const float x = GetStationsLeft() + fWidth * (station - SPRITEI_FE_RADIO_1 + 0.5f);
        DrawSprite(s_aStations[station - SPRITEI_FE_RADIO_1], x, y, fWidth * 0.5f, fWidth * 0.5f, CRGBA(255, 255, 255, (uint8)((bOn ? 255.0f : 140.0f) * fAlpha)));
        if (!bOn)
            continue;
        const float left = ToScreenX(x - fWidth * 0.5f), right = ToScreenX(x + fWidth * 0.5f), top = Size(y - fWidth * 0.5f), bottom = Size(y + fWidth * 0.5f);
        const CRGBA clear = Grey(0xF0, 0.0f), light = Grey(0xF0, 96.0f * fAlpha), frame = Grey(0xFF, 128.0f * fAlpha);
        DrawGradient(left, top, right, bottom, clear, clear, light, light);
        const float fLine = Size(1.0f);
        CSprite2d::DrawRect(CRect(left, top, right, top + fLine), frame);
        CSprite2d::DrawRect(CRect(left, bottom - fLine, right, bottom), frame);
        CSprite2d::DrawRect(CRect(left, top + fLine, left + fLine, bottom - fLine), frame);
        CSprite2d::DrawRect(CRect(right - fLine, top + fLine, right, bottom - fLine), frame);
    }
}

static void DrawList(float fScreenAlpha)
{
    const Screen& screen = s_aScreens[s_screen];
    const float left = ListLeft();
    const float right = ListRight();
    const float fSplit = left + (right - left) * LIST_LABEL_PART;
    const float fRowHeight = GetRowHeight();
    char buffer[TEXT_LENGTH];

    DrawText(GetText(screen.pTitleKey, screen.pTitle, buffer), FO_LEFT, left, 30.0f - 6.0f, right - left, 38.0f, Grey(0xF0, 255.0f * fScreenAlpha));
    if (s_screen == SCREEN_QUIT)
        DrawText(GetText("FEQ_SRW", "Do you want to quit?", buffer), FO_LEFT, left, 100.0f, right - left, 18.0f, Grey(0xF0, 255.0f * fScreenAlpha));

    for (int32 i = 0; i < s_numRows; i++)
    {
        const Row& row = *s_apRows[i];
        const float top = GetRowTop(i);
        // what scrolls out of the list fades
        const float fOut = CMaths::Max(LIST_TOP - top, top + fRowHeight - LIST_BOTTOM) / fRowHeight;
        const float fAlpha = fScreenAlpha * CMaths::Clamp(1.0f - fOut * 1.5f, 0.0f, 1.0f);
        if (fAlpha <= 0.0f)
            continue;
        const bool bSelected = i == s_selected[s_screen];
        if (bSelected && s_fHighlight > 0.0f)
        {
            const float fHighlight = 0.4f * s_fHighlight * fAlpha;
            DrawGradient(ToScreenX(left - 5.0f), Size(top + 4.0f), ToScreenX(right), Size(top + fRowHeight - 4.0f), Grey(0xF0, 255.0f * fHighlight),
                         Grey(0xF0, 127.0f * fHighlight), Grey(0xF0, 127.0f * fHighlight), Grey(0xF0, 255.0f * fHighlight));
        }

        const float fTextHeight = bSelected ? 18.0f : 16.0f;
        const float y = top + fRowHeight * 0.5f;
        if (row.type == ROW_STATIONS)
        {
            DrawStations(y, fAlpha);
            continue;
        }
        const CConVarBase* pVariable = GetVariable(row);
        // the languages: the one that's on stands out
        const bool bOn = row.type != ROW_LANGUAGE || (pVariable && FindValue(row, pVariable) == 0);
        const CRGBA colour = Grey(bOn ? 0xF0 : 0x80, 255.0f * fAlpha);
        const bool bWhole = (!pVariable && row.type != ROW_PRESET) || row.type == ROW_LANGUAGE || row.type == ROW_LAYOUT;
        DrawText(GetText(row.pKey, row.pName, buffer), FO_LEFT, left, y - fTextHeight * 0.5f, bWhole ? right - left : fSplit - left - 10.0f, fTextHeight, colour);
        if (bWhole)
            continue;
        if (row.type == ROW_SLIDER)
            DrawSlider(row, fSplit, right, y, fAlpha);
        else
            DrawText(GetValueText(row, buffer), FO_RIGHT, right, y - fTextHeight * 0.5f, right - fSplit, fTextHeight, colour);
    }

    if (s_restartRow != ~0u)
    {
        AsciiToGxtChar("Takes effect on the next start", buffer);
        DrawText(buffer, FO_LEFT, left, BACK_Y + 5.0f, 400.0f, 14.0f, Grey(0xB4, 255.0f * fScreenAlpha));
    }
}

static void DrawLayout(float fAlpha)
{
    char buffer[TEXT_LENGTH];
    for (const LayoutTab& tab : s_aLayoutTabs)
    {
        const bool bOn = (tab.place == LAYOUT_TAB_ON_FOOT && s_layoutScreen == TOUCH_LAYOUT_ON_FOOT) || (tab.place == LAYOUT_TAB_DRIVING && s_layoutScreen == TOUCH_LAYOUT_DRIVING);
        const float top = tab.bBottom ? LAYOUT_BOTTOM + 2.0f : 2.0f;
        const float bottom = tab.bBottom ? MENU_SCREEN_HEIGHT - 2.0f : LAYOUT_TOP - 2.0f;
        const float fHalf = LAYOUT_TAB_WIDTH * 0.5f - 3.0f;
        const CRGBA light(153, 204, 153, (uint8)((bOn ? 0x99 : 0x40) * fAlpha));
        const CRGBA dark(153, 204, 153, (uint8)((bOn ? 0x66 : 0x20) * fAlpha));
        DrawGradient(ToScreenX(tab.x - fHalf), Size(top), ToScreenX(tab.x + fHalf), Size(bottom), light, light, dark, dark);
        DrawText(GetText(tab.pKey, tab.pName, buffer), FO_CENTRE, tab.x, (top + bottom) * 0.5f - 8.0f, LAYOUT_TAB_WIDTH - 20.0f, 16.0f, Grey(0xF0, 255.0f * fAlpha), 1);
    }

    const uint8 alpha = (uint8)(255.0f * fAlpha);
    for (int32 i = 0; i < s_numLayout; i++)
    {
        if (!IsLayoutButtonShown(i) || i == s_dragged)
            continue;
        CTouchInterface::DrawLayoutButton(s_aLayout[i], CRGBA(255, 255, 255, alpha));
    }
    if (s_dragged >= 0)
    {
        CVector2D away;
        CTouchInterface::DrawLayoutButton(s_aLayout[s_dragged], FindLayoutOverlap(s_dragged, away) >= 0 ? CRGBA(255, 80, 80, alpha) : CRGBA(153, 204, 153, alpha));
    }
}

static void DrawBack(float fAlpha)
{
    char buffer[TEXT_LENGTH];
    const bool bPressed = s_nFingers == 1 && IsOnBack(ToMenuX(s_aFingers[0].start.x), ToMenuY(s_aFingers[0].start.y));
    const CRGBA colour = Grey(bPressed ? 0xF0 : 0xC8, 255.0f * fAlpha);
    const float right = ScreenRightEdge() - BACK_MARGIN;
    const char* pText = GetText("FEDS_TB", "Back", buffer);
    DrawText(pText, FO_RIGHT, right, BACK_Y, BACK_WIDTH, BACK_HEIGHT, colour);
    // the scale is still the text's
    char text[TEXT_LENGTH];
    StrPrintf(text, "%s", pText);
    const float fTextWidth = CFont::GetStringWidth(text, true) * MENU_SCREEN_HEIGHT / Height();
    DrawSprite(s_selector, right - fTextWidth - 12.0f, BACK_Y + BACK_HEIGHT * 0.5f, 7.0f, 14.0f, Grey(255, colour.alpha));
}

static void DrawBackgroundPicture()
{
    if (!s_background.mpTexture)
    {
        CSprite2d::DrawRect(CRect(0.0f, 0.0f, Width(), Height()), CRGBA(0, 0, 0, 255));
        return;
    }
    // it comes out of the dark at a new place and goes back into it
    const float fEnds = CMaths::Min((s_vecBackground - s_vecBackgroundStart).Magnitude(), (s_vecBackgroundTarget - s_vecBackground).Magnitude());
    // the buttons' black rings need it lit while they are moved
    const float fBrightness = s_screen == SCREEN_LAYOUT ? 1.0f : CMaths::Min(fEnds * 35.0f, 1.0f);
    const float u1 = s_vecBackground.x, v1 = s_vecBackground.y;
    const float u2 = CMaths::Min(u1 + 0.4f * Width() / Height(), 1.0f), v2 = v1 + 0.4f;
    s_background.Draw(CRect(0.0f, 0.0f, Width(), Height()), Grey((int32)(fBrightness * fBrightness * 50.0f), 255.0f), u1, v1, u2, v1, u1, v2, u2, v2);
    const CRGBA clear(0, 0, 0, 0), black(0, 0, 0, 255);
    DrawGradient(0.0f, 0.0f, Width(), Height(), clear, clear, black, black);
}

static void DrawPause()
{
    const float fWheel = 1.0f - s_fMapMode;
    const CRGBA clear(0, 0, 0, 0);
    DrawMap();
    const CRGBA mapBlack(0, 0, 0, (uint8)(255.0f * s_fMapMode));
    DrawGradient(0.0f, Height() * MAP_DARK_TOP, Width(), Height(), clear, clear, mapBlack, mapBlack);

    const CRGBA black(0, 0, 0, (uint8)(255.0f * fWheel));
    const CRGBA dark(0, 0, 0, (uint8)(128.0f * fWheel));
    // the map goes into the dark under the wheel
    DrawGradient(0.0f, 0.0f, Width(), Height() * PAUSE_DARK_TOP, clear, clear, black, black);
    DrawGradient(0.0f, Height() * PAUSE_DARK_TOP, Width(), Height(), black, black, black, black);
    DrawGradient(0.0f, 0.0f, Width(), Size(50.0f), dark, dark, clear, clear);

    char buffer[TEXT_LENGTH];
    DrawText(GetText("MOB_VWM", "Tap to view the map", buffer), FO_CENTRE, WHEEL_CENTRE_X, 15.0f, MENU_SCREEN_WIDTH, 21.0f, Grey(0xE0, 255.0f * fWheel * s_fFade));
    if (fWheel > 0.0f)
        DrawWheel(fWheel * s_fFade);
    if (s_fMapMode > 0.0f)
    {
        const CVector2D middle = MapToWorld(CVector2D(Width() * 0.5f, Height() * 0.5f));
        DrawText(GetZoneNameForMap(middle.x, middle.y), FO_RIGHT, ScreenRightEdge() - 19.6f, 383.6f, 400.0f, 17.2f, Grey(0xF0, 255.0f * s_fMapMode), 2, FO_FONT_STYLE_HEADING);
        DrawBack(s_fMapMode);
    }
}

void CMobileMenu::Draw()
{
    if (!IsScreenShown())
        return;            // the menu's closing
    if (s_screen == SCREEN_PAUSE)
    {
        DrawPause();
        return;
    }
    DrawBackgroundPicture();
    if (s_screen == SCREEN_LAYOUT)
    {
        DrawLayout(s_fFade);
        return;
    }
    if (IsWheel())
        DrawWheel(s_fFade);
    else
        DrawList(s_fFade);
    DrawBack(s_fFade);
}

// opening

static bool LoadPicture(CSprite2d& sprite, const char* pName)
{
    sprite.Delete();
    sprite.mpTexture = CMobileTextures::LoadMenuTexture(pName);
    sprite.SetAddressing(rw::Texture::CLAMP);
    return sprite.mpTexture != NULL;
}

bool CMobileMenu::Open()
{
    if (!CTouchInterface::IsEnabled() || !CMobileTextures::IsActive())
        return false;

    bool bLoaded = true;
    for (size_t i = 0; i < std::size(s_aPauseItems); i++)
        bLoaded &= LoadPicture(s_aIcons[SCREEN_PAUSE][i], s_aPauseItems[i].pTexture);
    for (size_t i = 0; i < std::size(s_aSettingsItems); i++)
        bLoaded &= LoadPicture(s_aIcons[SCREEN_SETTINGS][i], s_aSettingsItems[i].pTexture);
    if (!bLoaded)
    {
        Close();
        return false;
    }
    LoadPicture(s_background, "menu_bgmap");
    LoadPicture(s_selector, "menu_selector");
    LoadPicture(s_sliderEmpty, "menu_sliderempty");
    LoadPicture(s_sliderFull, "menu_sliderfull");
    LoadPicture(s_sliderNub, "menu_slidernub");
    for (int32 i = 0; i < NUM_STATION_PICTURES; i++)
    {
        s_aStations[i].mpTexture = CMobileTextures::Load(FrontEndFilenames[SPRITEI_FE_RADIO_1 + i][0], "fronten1", true);
        s_aStations[i].SetAddressing(rw::Texture::CLAMP);
    }

    s_bOpen = true;
    s_screen = SCREEN_PAUSE;
    memset(s_selected, 0, sizeof(s_selected));
    s_fWheel = 0.0f;
    s_bActivate = false;
    s_fFade = 0.0f;
    s_bMapMode = false;
    s_fMapMode = 0.0f;
    s_slider = -1;
    s_nFingers = 0;
    s_restartRow = ~0u;
    s_lastTime = SDL_GetTicksNS();
    s_vecBackground = s_vecBackgroundTarget = CVector2D(0.0f, 0.0f);

    // as wide as high on any screen
    CMenuManager& menu = Menu();
    menu.m_fMapWidthScale = (Height() / DEFAULT_SCREEN_HEIGHT) / (Width() / DEFAULT_SCREEN_WIDTH);
    menu.NEW_MAP_SCALE = MAP_MAX_SCALE;
    CRadar::SetMapCentreToPlayerCoords();
    LimitMap();
    StreamMap(true);
    return true;
}

void CMobileMenu::Close()
{
    for (auto& icons : s_aIcons)
    {
        for (CSprite2d& icon : icons)
            icon.Delete();
    }
    s_background.Delete();
    s_selector.Delete();
    s_sliderEmpty.Delete();
    s_sliderFull.Delete();
    s_sliderNub.Delete();
    for (CSprite2d& station : s_aStations)
        station.Delete();
    Menu().m_fMapWidthScale = 1.0f;
    s_bOpen = false;
    s_nFingers = 0;
}

bool CMobileMenu::IsOpen()
{
    return s_bOpen;
}
