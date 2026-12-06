// Partial: declarations are added as decompiled units need them.
#pragma once


enum RsInputDeviceType
{
    rsKEYBOARD,
    rsMOUSE,
    rsPAD,
};

enum RsEventStatus
{
    rsEVENTERROR,
    rsEVENTPROCESSED,
    rsEVENTNOTPROCESSED,
};

enum RsEvent
{
    rsCAMERASIZE,
    rsCOMMANDLINE,
    rsFILELOAD,
    rsINITDEBUG,
    rsINPUTDEVICEATTACH,
    rsLEFTBUTTONDOWN,
    rsLEFTBUTTONUP,
    rsMOUSEMOVE,
    rsMOUSEWHEELMOVE,
    rsPLUGINATTACH,
    rsREGISTERIMAGELOADER,
    rsRIGHTBUTTONDOWN,
    rsRIGHTBUTTONUP,
    rsMIDDLEBUTTONDOWN,
    rsMIDDLEBUTTONUP,
    rsMOUSEWHEELMOVEDUP,
    rsMOUSEWHEELMOVEDDOWN,
    rsFIRST_XBUTTONUP,
    rsSECOND_XBUTTONUP,
    rsFIRST_XBUTTONDOWN,
    rsSECOND_XBUTTONDOWN,
    rsRWINITIALIZE,
    rsRWTERMINATE,
    rsSELECTDEVICE,
    rsINITIALIZE,
    rsTERMINATE,
    rsIDLE,
    rsFRONTENDIDLE,
    rsKEYDOWN,
    rsKEYUP,
    rsQUITAPP,
    rsPADBUTTONDOWN,
    rsPADBUTTONUP,
    rsPADANALOGUELEFT,
    rsPADANALOGUELEFTRESET,
    rsPADANALOGUERIGHT,
    rsPADANALOGUERIGHTRESET,
    rsPREINITCOMMANDLINE,
    rsACTIVATE,
    rsSETMEMORYFUNCS,
};

typedef RsEventStatus (*RsInputEventHandler)(RsEvent, void*);

struct RsInputDevice
{
    RsInputDeviceType inputDeviceType;     // 0x0
    rw::bool32 used;                           // 0x4
    RsInputEventHandler inputEventHandler; // 0x8
};

struct RsGlobalType
{
    const char* appName;  // 0x0
    int32 screenWidth;    // 0x4
    int32 screenHeight;   // 0x8
    int32 maxFPS;         // 0xc
    rw::bool32 quit;            // 0x10
    void* ps;               // 0x14: the platform's globals (psGlobalType)
    RsInputDevice keyboard; // 0x18
    RsInputDevice mouse;    // 0x24
    RsInputDevice pad;      // 0x30
};

extern RsGlobalType RsGlobal;

// the screen the HUD's, the front end's and the scripts' coordinates are written for (the PS2's 640 x 448)
#define DEFAULT_SCREEN_WIDTH 640.0f
#define DEFAULT_SCREEN_HEIGHT 448.0f

// a size on a 640 x 448 screen scaled to this one
#define SCREEN_SCALE_X(a) ((a) * ((float)RsGlobal.screenWidth / DEFAULT_SCREEN_WIDTH))
#define SCREEN_SCALE_Y(a) ((a) * ((float)RsGlobal.screenHeight / DEFAULT_SCREEN_HEIGHT))

// deviation: the fixed 2d ui (hud, radar, menu, loading screen, big messages) looks like sa-mp's hud stretched over a
// 16:9 screen at any aspect instead of stretching further: a 640 x 448 unit is SCREEN_UNIT_ASPECT times wider than
// high, the whole scaled by the largest ScreenScale that fits, with places anchored to the screen's left, right, top,
// bottom or centre; full-screen things and sa-mp's textdraws keep SCREEN_SCALE_X / SCREEN_SCALE_Y

// a 640 x 448 unit's width over its height on a 16:9 screen
#define SCREEN_UNIT_ASPECT ((16.0f / 9.0f) / (DEFAULT_SCREEN_WIDTH / DEFAULT_SCREEN_HEIGHT))

// pixels per vertical unit (a horizontal unit is SCREEN_UNIT_ASPECT of them)
inline float ScreenScale()
{
    float x = (float)RsGlobal.screenWidth / (DEFAULT_SCREEN_WIDTH * SCREEN_UNIT_ASPECT);
    float y = (float)RsGlobal.screenHeight / DEFAULT_SCREEN_HEIGHT;
    return x < y ? x : y;
}

// a width or a height on the 640 x 448 screen
inline float ScreenSizeX(float a)
{
    return a * ScreenScale() * SCREEN_UNIT_ASPECT;
}

inline float ScreenSizeY(float a)
{
    return a * ScreenScale();
}

// an x on the 640 x 448 screen kept at the same distance from the left, the right or the centre
inline float ScreenLeft(float x)
{
    return ScreenSizeX(x);
}

inline float ScreenRight(float x)
{
    return (float)RsGlobal.screenWidth - ScreenSizeX(DEFAULT_SCREEN_WIDTH - x);
}

inline float ScreenCentreX(float x)
{
    return (float)RsGlobal.screenWidth * 0.5f + ScreenSizeX(x - DEFAULT_SCREEN_WIDTH * 0.5f);
}

// a y on the 640 x 448 screen kept at the same distance from the top, the bottom or the centre
inline float ScreenTop(float y)
{
    return ScreenSizeY(y);
}

inline float ScreenBottom(float y)
{
    return (float)RsGlobal.screenHeight - ScreenSizeY(DEFAULT_SCREEN_HEIGHT - y);
}

inline float ScreenCentreY(float y)
{
    return (float)RsGlobal.screenHeight * 0.5f + ScreenSizeY(y - DEFAULT_SCREEN_HEIGHT * 0.5f);
}

// the hud's and radar's 1 / 640 and 1 / 448 as variables (the exe's 859520 and 859524); sa-mp's textdraws scale by
// them
extern float gfHudScaleX;
extern float gfHudScaleY;
// deviation: the hud and radar scale by ScreenSizeX and ScreenSizeY (the code's `screenWidth - HUD_SCALE_X(a)` and
// `screenHeight - HUD_SCALE_Y(a)` places then stay anchored to the right and the bottom)
#define HUD_SCALE_X(a) ScreenSizeX(a)
#define HUD_SCALE_Y(a) ScreenSizeY(a)
// a width as many pixels as the same height, for what stays round (the radar, its blips, the crosshair, the scope)
#define HUD_SCALE_SQUARE(a) ScreenSizeY(a)

enum RsKeyCodes
{
    rsESC = 1000,
    rsF1,
    rsF2,
    rsF3,
    rsF4,
    rsF5,
    rsF6,
    rsF7,
    rsF8,
    rsF9,
    rsF10,
    rsF11,
    rsF12,
    rsINS,
    rsDEL,
    rsHOME,
    rsEND,
    rsPGUP,
    rsPGDN,
    rsUP,
    rsDOWN,
    rsLEFT,
    rsRIGHT,
    rsNUMPAD_FRW_SLASH,
    rsNUMPAD_STAR,
    rsNUMPAD_PLUS_SIGN,
    rsNUMPAD_MINUS,
    rsNUMPAD_DOT,
    rsNUMPAD_ONE,
    rsNUMPAD_TWO,
    rsNUMPAD_THREE,
    rsNUMPAD_FOUR,
    rsNUMPAD_FIVE,
    rsNUMLOCK,
    rsNUMPAD_SIX,
    rsNUMPAD_SEVEN,
    rsNUMPAD_EIGHT,
    rsNUMPAD_NINE,
    rsNUMPAD_ZERO,
    rsNUMPAD_ENTER,
    rsSCROLL_LOCK,
    rsPAUSE_BREAK,
    rsBACKSP,
    rsTAB,
    rsCAPSLK,
    rsENTER,
    rsLSHIFT,
    rsRSHIFT,
    rsSHIFT,
    rsLCTRL,
    rsRCTRL,
    rsLALT,
    rsRALT,
    rsLEFT_WINDOW_KEY,
    rsRIGHT_WINDOW_KEY,
    rsRIGHT_CLICK_MENU,
    rsNULL,
};

struct RsKeyStatus
{
    int32 keyCharCode;
};

RsEventStatus RsEventHandler(RsEvent event, void* param);

uint8 RsKeyFromScanCode(uint8 scan, rw::bool32 shiftKeyDown);

rw::bool32 RsInputDeviceAttach(RsInputDeviceType inputDevice, RsInputEventHandler inputEventHandler);
uint32 RsTimer();
void RsCameraShowRaster(rw::Camera* camera);
rw::Image* RsGrabScreen(rw::Camera* camera);

// defined in Core/Main.cpp
RsEventStatus AppEventHandler(RsEvent event, void* param);

void RsWindowSetText(const char* text);
void RsErrorMessage(const char* text);
void RsWarningMessage(const char* text);
char RsPathGetSeparator();
rw::bool32 RsCameraBeginUpdate(rw::Camera* camera);
rw::bool32 RsAlwaysOnTop(rw::bool32 alwaysOnTop);
rw::bool32 RsRegisterImageLoader();
void RsMouseSetVisibility(rw::bool32 visible);
void RsMouseSetPos(rw::V2d* pos);
// sa-mp: its cursor modes turn RsMouseSetPos into a ret (0x6194a0)
extern bool gbMouseSetPosDisabled;
rw::bool32 RsSelectDevice();
RsEventStatus RsKeyboardEventHandler(RsEvent event, void* param);
RsEventStatus RsMouseEventHandler(RsEvent event, void* param);
RsEventStatus RsPadEventHandler(RsEvent event, void* param);
void RsPathnameDestroy(char* buffer);
char* RsPathnameCreate(const char* srcBuffer);
void RsRwTerminate();
rw::bool32 RsRwInitialize(void* displayID);
void RsTerminate();
rw::bool32 RsInitialize();
rw::bool32 RsSetModelTexturePath(const char* objectPathName);
rw::bool32 RsSetPresetView(rw::Camera* camera, int32 viewNum);
rw::bool32 RsSetNextPresetView(rw::Camera* camera);
rw::bool32 RsSetPreviousPresetView(rw::Camera* camera);
rw::bool32 RsDestroyPresetViews();
rw::bool32 RsLoadPresetViews();
char* RsGetPresetViewDescription();
rw::bool32 RsSavePresetView(rw::Camera* camera);
