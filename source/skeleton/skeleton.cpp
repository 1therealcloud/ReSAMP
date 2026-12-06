#include "skeleton.h"
#include "../win/osw.h"
#include <SDL3/SDL.h>

#include "../RwStuff/MemoryMgr.h"
#include "../RwStuff/setup.h"
#include "platform.h"
#include "../platform/platform.h"
#include "../Archive/ArchiveFiles.h"

#include <ctype.h>
#include <math.h>
#include <string.h>

// PC's tables are bytes, each key code cut to its low byte: kept whole here and cut where read
static const int32 KeysNormal[256] = {
    rsNULL,  rsNULL,    rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, 13,       rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL,
    rsNULL,  rsNULL,    rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL,   rsNULL, ' ',    '!',    '"',    '#',    '$',    '%',    '&',    '\'',
    '(',     ')',       '*',    '+',    ',',    '-',    '.',    '/',    '0',    '1',    '2',      '3',    '4',    '5',    '6',    '7',    '8',    '9',    ':',    ';',
    '<',     '=',       '>',    '?',    '@',    'A',    'B',    'C',    'D',    'E',    'F',      'G',    'H',    'I',    'J',    'K',    'L',    'M',    'N',    'O',
    'P',     'Q',       'R',    'S',    'T',    'U',    'V',    'W',    'X',    'Y',    'Z',      '[',    '\\',   ']',    '^',    '_',    '`',    'a',    'b',    'c',
    'd',     'e',       'f',    'g',    'h',    'i',    'j',    'k',    'l',    'm',    'n',      'o',    'p',    'q',    'r',    's',    't',    'u',    'v',    'w',
    'x',     'y',       'z',    '{',    '|',    '}',    '~',    127,    27,     rsF1,   rsF2,     rsF3,   rsF4,   rsF5,   rsF6,   rsF7,   rsF8,   rsF9,   rsF10,  rsF11,
    rsF12,   rsINS,     127,    rsHOME, rsEND,  rsPGUP, rsPGDN, rsUP,   rsDOWN, rsLEFT, rsRIGHT,  rsINS,  127,    rsHOME, rsEND,  rsPGUP, rsPGDN, rsUP,   rsDOWN, rsLEFT,
    rsRIGHT, rsNUMLOCK, '/',    '*',    '-',    '+',    13,     ' ',    8,      9,      rsCAPSLK, 13,     rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL,
    rsNULL,  rsNULL,    rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL,   rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL,
    rsNULL,  rsNULL,    rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL,   rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL,
    rsNULL,  rsNULL,    rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL,   rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL,
    rsNULL,  rsNULL,    rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL,   rsNULL, rsNULL, rsNULL, rsNULL, rsNULL,
};

static const int32 KeysShifted[256] = {
    rsNULL,  rsNULL,    rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, 13,       rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL,
    rsNULL,  rsNULL,    rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL,   rsNULL, ' ',    '!',    '"',    '#',    '$',    '%',    '&',    '"',
    '(',     ')',       '*',    '+',    '<',    '_',    '>',    '?',    ')',    '!',    '@',      '#',    '$',    '%',    '^',    '&',    '*',    '(',    ':',    ':',
    '<',     '+',       '>',    '?',    '@',    'A',    'B',    'C',    'D',    'E',    'F',      'G',    'H',    'I',    'J',    'K',    'L',    'M',    'N',    'O',
    'P',     'Q',       'R',    'S',    'T',    'U',    'V',    'W',    'X',    'Y',    'Z',      '{',    '|',    '}',    '^',    '_',    '~',    'A',    'B',    'C',
    'D',     'E',       'F',    'G',    'H',    'I',    'J',    'K',    'L',    'M',    'N',      'O',    'P',    'Q',    'R',    'S',    'T',    'U',    'V',    'W',
    'X',     'Y',       'Z',    '{',    '|',    '}',    '~',    127,    27,     rsF1,   rsF2,     rsF3,   rsF4,   rsF5,   rsF6,   rsF7,   rsF8,   rsF9,   rsF10,  rsF11,
    rsF12,   rsINS,     127,    rsHOME, rsEND,  rsPGUP, rsPGDN, rsUP,   rsDOWN, rsLEFT, rsRIGHT,  rsINS,  127,    rsHOME, rsEND,  rsPGUP, rsPGDN, rsUP,   rsDOWN, rsLEFT,
    rsRIGHT, rsNUMLOCK, '/',    '*',    '-',    '+',    13,     ' ',    8,      9,      rsCAPSLK, 13,     rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL,
    rsNULL,  rsNULL,    rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL,   rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL,
    rsNULL,  rsNULL,    rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL,   rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL,
    rsNULL,  rsNULL,    rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL,   rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL,
    rsNULL,  rsNULL,    rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL, rsNULL,   rsNULL, rsNULL, rsNULL, rsNULL, rsNULL,
};

// RsInitialize's window size and frame limit, before psInitialize and the video mode change them
#define RS_DEFAULT_SCREEN_WIDTH 640  // real name unknown
#define RS_DEFAULT_SCREEN_HEIGHT 480 // real name unknown
#define RS_DEFAULT_MAX_FPS 30        // real name unknown


// a line of the preset views file, and the numbers a view's line starts with (position, elevation, azimuth and the
// near and far clip planes; a description may follow)
#define PRESET_VIEW_LINE_LENGTH 1024 // real name unknown
#define PRESET_VIEW_NUM_VALUES 7     // real name unknown

typedef struct PresetView PresetView;

struct PresetView
{
    rw::V3d pos;           // 0x0
    float el;           // 0xc
    float az;           // 0x10
    float nearClip;     // 0x14
    float farClip;      // 0x18
    char* description; // 0x1c
    PresetView* next;    // 0x20
};

static rw::V3d Xaxis = {1.0f, 0.0f, 0.0f};
static rw::V3d Yaxis = {0.0f, 1.0f, 0.0f};
static rw::V3d Zaxis = {0.0f, 0.0f, 1.0f};

static char ViewsFileName[] = "./views.txt";

static PresetView* PresetViews = NULL;
static int32 NumPresetViews = 0;
static int32 CurrentPresetView = -1;

// PC only: the name is the asm's label. "-vms" on the command line clears it
rw::bool32 DefaultVideoMode = TRUE;

RsGlobalType RsGlobal;
float gfHudScaleX = 1.0f / DEFAULT_SCREEN_WIDTH;
float gfHudScaleY = 1.0f / DEFAULT_SCREEN_HEIGHT;
// Android's (its skeleton.cpp:92): under the precompiled header the plain globals come out last defined first, so
// Scene (c17038) is ahead of RsGlobal (c17040) in the file's .bss, as the original has it
GlobalScene Scene;

// PC-only stub with no name or use in any source (was FAKEMATCH #2923; closed as unimprovable, maintainer 2026-11-19)
// nullsub_415 is written as a free function with its placeholder name: nothing in
// the exe refers to it, so its class, name and parameters are unknown, and only its address puts it here.
void nullsub_415() {}

uint8 RsKeyFromScanCode(uint8 scan, rw::bool32 shiftKeyDown)
{
    return (uint8)(shiftKeyDown ? KeysShifted[scan] : KeysNormal[scan]);
}

uint32 RsTimer()
{
    return psTimer();
}

void RsWindowSetText(const char* text)
{
    psWindowSetText(text);
}

char RsPathGetSeparator()
{
    return psPathGetSeparator();
}

void RsCameraShowRaster(rw::Camera* camera)
{
    psCameraShowRaster(camera);
}

rw::bool32 RsCameraBeginUpdate(rw::Camera* camera)
{
    return psCameraBeginUpdate(camera);
}

rw::bool32 RsAlwaysOnTop(rw::bool32 alwaysOnTop)
{
    return psAlwaysOnTop(alwaysOnTop);
}

rw::bool32 RsRegisterImageLoader()
{
    return TRUE;
}

static rw::bool32 RsSetDebug()
{
    return TRUE;
}

void RsMouseSetVisibility(rw::bool32 visible)
{
    psMouseSetVisibility(visible);
}

bool gbMouseSetPosDisabled;

void RsMouseSetPos(rw::V2d* pos)
{
    if (!gbMouseSetPosDisabled)
        psMouseSetPos(pos);
}

rw::bool32 RsSelectDevice()
{
    return psSelectDevice();
}

rw::bool32 RsInputDeviceAttach(RsInputDeviceType inputDevice, RsInputEventHandler inputEventHandler)
{
    switch (inputDevice)
    {
        case rsKEYBOARD:
            RsGlobal.keyboard.inputEventHandler = inputEventHandler;
            RsGlobal.keyboard.used = TRUE;
            break;
        case rsMOUSE:
            RsGlobal.mouse.inputEventHandler = inputEventHandler;
            RsGlobal.mouse.used = TRUE;
            break;
        case rsPAD:
            RsGlobal.pad.inputEventHandler = inputEventHandler;
            RsGlobal.pad.used = TRUE;
            break;
        default:
            return FALSE;
    }

    return TRUE;
}

static rw::bool32 rsCommandLine(char* arg)
{
    RsEventHandler(rsFILELOAD, arg);

    return TRUE;
}

static rw::bool32 rsPreInitCommandLine(char* arg)
{
    if (!strcmp(arg, "-vms"))
    {
        DefaultVideoMode = FALSE;
        return TRUE;
    }

    return FALSE;
}

RsEventStatus RsKeyboardEventHandler(RsEvent event, void* param)
{
    if (RsGlobal.keyboard.used)
        return RsGlobal.keyboard.inputEventHandler(event, param);

    return rsEVENTNOTPROCESSED;
}

RsEventStatus RsMouseEventHandler(RsEvent event, void* param)
{
    if (RsGlobal.mouse.used)
        return RsGlobal.mouse.inputEventHandler(event, param);

    return rsEVENTNOTPROCESSED;
}

RsEventStatus RsPadEventHandler(RsEvent event, void* param)
{
    if (RsGlobal.pad.used)
        return RsGlobal.pad.inputEventHandler(event, param);

    return rsEVENTNOTPROCESSED;
}

void RsPathnameDestroy(char* buffer)
{
    psPathnameDestroy(buffer);
}

char* RsPathnameCreate(const char* srcBuffer)
{
    return psPathnameCreate(srcBuffer);
}

void RsRwTerminate()
{
    rw::Engine::stop();
    rw::Engine::close();
    rw::Engine::term();
}

void RsTerminate()
{
    psTerminate();
}

rw::bool32 RsInitialize()
{
    rw::bool32 result;

    RsGlobal.appName = "GTA: San Andreas";
    RsGlobal.screenWidth = RS_DEFAULT_SCREEN_WIDTH;
    RsGlobal.screenHeight = RS_DEFAULT_SCREEN_HEIGHT;
    RsGlobal.maxFPS = RS_DEFAULT_MAX_FPS;

    RsGlobal.quit = FALSE;

    RsGlobal.keyboard.inputDeviceType = rsKEYBOARD;
    RsGlobal.keyboard.inputEventHandler = NULL;
    RsGlobal.keyboard.used = FALSE;

    RsGlobal.mouse.inputDeviceType = rsMOUSE;
    RsGlobal.mouse.inputEventHandler = NULL;
    RsGlobal.mouse.used = FALSE;

    RsGlobal.pad.inputDeviceType = rsPAD;
    RsGlobal.pad.inputEventHandler = NULL;
    RsGlobal.pad.used = FALSE;

    result = psInitialize();

    return result;
}

rw::bool32 RsSetModelTexturePath(const char* objectPathName)
{
    char separator;
    char imagePath[1024];
    char texturesPath[1024];
    char temp[16];
    int32 i;

    separator = RsPathGetSeparator();
    strcpy(imagePath, objectPathName);

    i = (int32)strlen(imagePath) - 1;

    for (; i >= 0; i--)
    {
        if (imagePath[i] == '.')
        {
            imagePath[i] = separator;
            imagePath[i + 1] = ';';
            imagePath[i + 2] = '\0';
            break;
        }
    }

    strcpy(texturesPath, objectPathName);

    i = (int32)strlen(texturesPath) - 1;

    for (; i >= 0; i--)
    {
        if (texturesPath[i] == separator)
        {
            texturesPath[i + 1] = '\0';
            break;
        }
    }

    sprintf(temp, "textures%c", separator);

    strcat(imagePath, texturesPath);
    strcat(imagePath, temp);

    rw::Image::setSearchPath(imagePath);

    return TRUE;
}

rw::bool32 RsSetPresetView(rw::Camera* camera, int32 viewNum)
{
    rw::Frame* frame;
    rw::Matrix* matrix;
    rw::V3d* pos;
    PresetView* view;
    int32 count;

    if (!camera || !NumPresetViews || viewNum >= NumPresetViews || viewNum < 0)
    {
        return FALSE;
    }

    CurrentPresetView = viewNum;

    frame = camera->getFrame();

    view = PresetViews;
    count = NumPresetViews - viewNum;
    while (--count > 0 && view)
        view = view->next;

    frame->matrix.setIdentity();
    frame->updateObjects();
    frame->rotate(&Xaxis, -view->el, rw::COMBINEREPLACE);
    frame->rotate(&Yaxis, view->az, rw::COMBINEPOSTCONCAT);
    frame->translate(&view->pos, rw::COMBINEPOSTCONCAT);
    frame->updateObjects();

    camera->setNearPlane(view->nearClip);
    camera->setFarPlane(view->farClip);

    return TRUE;
}

rw::bool32 RsSetNextPresetView(rw::Camera* camera)
{
    if (!camera || !NumPresetViews)
    {
        return FALSE;
    }

    if (++CurrentPresetView >= NumPresetViews)
    {
        CurrentPresetView = 0;
    }

    if (!RsSetPresetView(camera, CurrentPresetView))
    {
        return FALSE;
    }

    return TRUE;
}

rw::bool32 RsSetPreviousPresetView(rw::Camera* camera)
{
    if (!camera || !NumPresetViews)
    {
        return FALSE;
    }

    if (--CurrentPresetView < 0)
    {
        CurrentPresetView = NumPresetViews - 1;
    }

    if (!RsSetPresetView(camera, CurrentPresetView))
    {
        return FALSE;
    }

    return TRUE;
}

rw::bool32 RsDestroyPresetViews()
{
    PresetView *view, *ptr;

    // libGTASA loads PresetViews and tests it at 1046:9 (an if at depth 1), the loop's latch is at 1049:9 (depth 2) and
    // its body at depth 3, with the description's Free at depth 4 (1054:17)
    if (PresetViews)
    {
        view = PresetViews;
        while (view)
        {
            ptr = view->next;
            if (view->description)
            {
                CMemoryMgr::Free(view->description);
            }
            CMemoryMgr::Free(view);
            view = ptr;
        }
    }

    PresetViews = NULL;
    NumPresetViews = 0;

    return TRUE;
}

static void CameraElAzPosFromLTM(rw::Camera* camera, float* elevation, float* azimuth, rw::V3d* pos)
{
    rw::Matrix* matrix;
    rw::V3d *at, projAt;
    float dot;
    rw::Frame* frame;

    frame = camera->getFrame();
    matrix = frame->getLTM();
    at = (&matrix->at);

    *pos = *(&matrix->pos);

    dot = rw::dot(*at, Yaxis);
    if (dot > 1.0f)
        dot = 1.0f;
    else if (dot < -1.0f)
        dot = -1.0f;

    // the product is a float one (fmul dword by 180 / pi), so acos's result is a float here
    *elevation = -(float)acos(dot) * 180.0f / ((float)M_PI) + 90.0f;

    projAt = rw::scale(Yaxis, dot);
    projAt = rw::sub(*at, projAt);

    V3dNormalize(&projAt, &projAt);

    dot = rw::dot(projAt, Zaxis);
    if (dot > 1.0f)
        dot = 1.0f;
    else if (dot < -1.0f)
        dot = -1.0f;

    *azimuth = (float)acos(dot) * 180.0f / ((float)M_PI);
    if (rw::dot(projAt, Xaxis) < 0.0f)
        *azimuth = -*azimuth;
}

char* RsGetPresetViewDescription()
{
    PresetView* view;
    int32 count;

    if (!NumPresetViews || CurrentPresetView == -1)
    {
        return NULL;
    }

    view = PresetViews;
    count = NumPresetViews - CurrentPresetView;

    while (--count > 0 && view)
    {
        view = view->next;
    }

    return view->description;
}

rw::Image* RsGrabScreen(rw::Camera* camera)
{
    return psGrabScreen(camera);
}

void RsErrorMessage(const char* text)
{
    RsKeyStatus ks;

    ks.keyCharCode = rsNULL;
    RsKeyboardEventHandler(rsKEYUP, &ks);

    psErrorMessage(text);
}

void RsWarningMessage(const char* text)
{
    RsKeyStatus ks;

    ks.keyCharCode = rsNULL;
    RsKeyboardEventHandler(rsKEYUP, &ks);

    psWarningMessage(text);
}

RsEventStatus RsEventHandler(RsEvent event, void* param)
{
    RsEventStatus result;
    RsEventStatus es;

    es = AppEventHandler(event, param);

    if (event == rsQUITAPP)
        RsGlobal.quit = TRUE;

    if (es == rsEVENTNOTPROCESSED)
    {
        switch (event)
        {
            case rsSELECTDEVICE:
                result = (RsSelectDevice() ? rsEVENTPROCESSED : rsEVENTERROR);
                break;
            case rsCOMMANDLINE:
                result = (rsCommandLine((char*)param) ? rsEVENTPROCESSED : rsEVENTERROR);
                break;
            case rsPREINITCOMMANDLINE:
                result = (rsPreInitCommandLine((char*)param) ? rsEVENTPROCESSED : rsEVENTERROR);
                break;
            case rsINITDEBUG:
                result = (RsSetDebug() ? rsEVENTPROCESSED : rsEVENTERROR);
                break;
            case rsREGISTERIMAGELOADER:
                result = (RsRegisterImageLoader() ? rsEVENTPROCESSED : rsEVENTERROR);
                break;
            case rsRWTERMINATE:
                RsRwTerminate();
                result = rsEVENTPROCESSED;
                break;
            case rsRWINITIALIZE:
                result = (RsRwInitialize(param) ? rsEVENTPROCESSED : rsEVENTERROR);
                break;
            case rsTERMINATE:
                RsTerminate();
                result = rsEVENTPROCESSED;
                break;
            case rsINITIALIZE:
                result = (RsInitialize() ? rsEVENTPROCESSED : rsEVENTERROR);
                break;
            default:
                result = es;
                break;
        }
    }
    else
        result = es;

    return result;
}

// renderware's fopen
static void* RwFileOpen(const char* path, const char* mode)
{
    // sa-mp: samp.saa's file first (vehicle.txd, loadscs.txd), as its hooked CreateFileA served rw's fopen
    return ArchiveFOpen(path, mode);
}

rw::bool32 RsRwInitialize(void* displayID)
{
    rw::EngineOpenParams openParams;

    // librw has no resource arena, the original asked for 4 mb
    if (!rw::Engine::init(psGetMemoryFunctions()))
        return FALSE;

    RsEventHandler(rsINITDEBUG, NULL);

    psInstallFileSystem();

    if (RsEventHandler(rsPLUGINATTACH, NULL) == rsEVENTERROR)
        return FALSE;

    if (RsEventHandler(rsINPUTDEVICEATTACH, NULL) == rsEVENTERROR)
        return FALSE;

    // deviation: the platform's sdl window in place of the win32 handle (displayID), librw's gl3 device makes its
    // context in it and leaves its size and fullscreen to the platform
    static SDL_Window* window;
    window = OswGetWindow();
    openParams.window = &window;
    openParams.fullscreen = FALSE;
    openParams.width = RsGlobal.screenWidth;
    openParams.height = RsGlobal.screenHeight;
    openParams.windowtitle = RsGlobal.appName;

    if (!rw::Engine::open(&openParams))
    {
        rw::Engine::term();
        return FALSE;
    }

    // renderware's files open by the game's paths: looked up off windows (PlatFOpen), fopen's on windows
    rw::engine->filefuncs.rwfopen = RwFileOpen;

    if (RsEventHandler(rsSELECTDEVICE, displayID) == rsEVENTERROR)
    {
        rw::Engine::close();
        rw::Engine::term();
        return FALSE;
    }

    if (!rw::Engine::start())
    {
        rw::Engine::close();
        rw::Engine::term();
        return FALSE;
    }

    RsEventHandler(rsREGISTERIMAGELOADER, NULL);

    psNativeTextureSupport();

    rw::Texture::setMipmapping(TRUE);
    rw::Texture::setAutoMipmapping(FALSE);

    return TRUE;
}

rw::bool32 RsLoadPresetViews()
{
    char* path;
    char line[PRESET_VIEW_LINE_LENGTH];
    FILE* fp;
    float el, az;
    rw::V3d pos;
    float farClip;
    float nearClip;
    PresetView* view;
    char description[64];
    int32 result;
    int32 length;

    RsDestroyPresetViews();

    CurrentPresetView = -1;

    // deviation: stdio in place of renderware's file functions
    {
        path = RsPathnameCreate(ViewsFileName);
        fp = PlatFOpen(path, "r");
        RsPathnameDestroy(path);

        if (fp)
        {
            while (fgets(line, PRESET_VIEW_LINE_LENGTH - 1, fp))
            {
                char *dst, *src;

                length = (int32)strlen(line);

                src = dst = line;
                while (*src)
                {
                    if (isprint(*src))
                        *dst++ = *src;
                    src++;
                }
                *dst = '\0';

                result = sscanf(line, "%f%f%f%f%f%f%f %[^\0]", &pos.x, &pos.y, &pos.z, &el, &az, &nearClip, &farClip, description);
                if (result >= PRESET_VIEW_NUM_VALUES)
                {
                    if (result == PRESET_VIEW_NUM_VALUES)
                        sprintf(description, "%s%d", "View", NumPresetViews);

                    view = (PresetView*)CMemoryMgr::Malloc(sizeof(PresetView), 0);
                    if (!view)
                    {
                        RsErrorMessage("Out of memory - not all preset views loaded");
                        return FALSE;
                    }

                    view->pos = pos;
                    view->el = el;
                    view->az = az;
                    view->nearClip = nearClip;
                    view->farClip = farClip;

                    view->description = (char*)CMemoryMgr::Malloc(strlen(description) + 1, 0);
                    if (!view->description)
                    {
                        RsErrorMessage("Out of memory - not all preset views loaded");
                        CMemoryMgr::Free(view);
                        return FALSE;
                    }

                    strcpy(view->description, description);

                    view->next = PresetViews;
                    PresetViews = view;
                    NumPresetViews++;
                }
            }

            fclose(fp);
        }
    }

    return NumPresetViews != 0 ? TRUE : FALSE;
}

rw::bool32 RsSavePresetView(rw::Camera* camera)
{
    char* path;
    char line[PRESET_VIEW_LINE_LENGTH];
    FILE* fp;
    float el, az;
    rw::V3d pos;
    uint32 length;
    rw::bool32 result = FALSE;

    // deviation: stdio in place of renderware's file functions
    {
        path = RsPathnameCreate(ViewsFileName);
        fp = PlatFOpen(path, "a");
        RsPathnameDestroy(path);

        if (fp)
        {
            CameraElAzPosFromLTM(camera, &el, &az, &pos);

            sprintf(line, "%0.6f %0.6f %0.6f  %0.6f %0.6f  %0.6f %0.6f %s%d\n", pos.x, pos.y, pos.z, el, az, camera->nearPlane, camera->farPlane,
                      "View", NumPresetViews);

            length = (uint32)strlen(line);

            if (fputs(line, fp) > 0)
            {
                result = RsLoadPresetViews();
                if (result)
                    RsSetPresetView(camera, NumPresetViews - 1);
            }
            else
            {
                // PC doesn't set result to FALSE again here, as Android does: the original reads it back from the stack
                RsErrorMessage("Cannot write to preset view file");
            }

            fclose(fp);
        }
        else
            RsErrorMessage("Cannot open preset view file");
    }

    return result;
}
