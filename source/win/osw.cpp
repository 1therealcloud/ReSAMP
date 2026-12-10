// windows' types and messages, which the gui takes (windows.h itself on windows, which the device dialog needs)
#include "../platform/wintypes.h"

#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <SDL3/SDL.h>
// WinMain is the game's own, sdl only registers the window class
#define SDL_MAIN_HANDLED
#include <SDL3/SDL_main.h>
#if defined(_WIN32)
#include <commctrl.h>
#endif

// the original's file works out Camera.h and handlingMgr.h's constants at startup (855f00-855fa0, #383); Camera.h first
// for MIN_HORIZONTAL_ACCEL's place among them
#include "../Audio/AudioStream.h"
#include "../Core/Camera.h"
#include "../Core/Pad.h"
#include "../Core/controllerconfig.h"
#include "../skeleton/platform.h"
#include "../skeleton/skeleton.h"
#include "GameState.h"
#include "osw.h"
#include "win.h"
// libGTASA's line table for osw.cpp names Ped.h
#include "../Audio/AEAudioHardware.h"
#include "../Audio/AEAudioMixer.h"
#include "../Audio/AudioEngine.h"
#include "../Core/ExtraSettings.h"
#include "../Core/FileMgr.h"
#include "../Core/Game.h"
#include "../FrontEnd/Frontend.h"
#include "../FrontEnd/loadingscreen.h"
#include "../ModLoader/ModLoader.h"
#include "../GUI/gui.h"
#include "../GUI/DXUT/dxutgui.h"
#include "../GUI/ImGuiMenu.h"
#include "../GUI/screenshot.h"
#include "../Network/netgame.h"
#include "../Archive/ArchiveFiles.h"
#include "../Peds/Ped.h"
#include "../Renderer/PostEffects.h"
#include "../RwStuff/MemoryMgr.h"
#include "../RwStuff/setup.h"
#include "../Text/text.h"
#include "../platform/platform.h"

// The file's .bss (c8cf68-c92164). Under the precompiled header its plain globals come out in the reverse of the order
// they're first touched, so they're defined here, ahead of the code, from the original's last (c92118) to its first
// (c8cf68); the header constants, gamma and AllValidWinJoys follow them
rw::bool32 bMultipleMonitors; // real name unknown: named from its use in psSelectDevice (was unk_c92118)
static rw::bool32 multiMonitor;
// Android has these as GsubSysInfo, GnumSubSystems (not a monitor count, in spite of its label) and GcurSel
int32 uiAdapter;
int32 monitorCount;
// real name unknown: named from its use in WinMain's message loop and isForegroundWindow (was unk_c920ec)
rw::bool32 bWindowActive;
rw::bool32 bRWInitialised;
extern "C"
{
    char** arrayOfVideomode;
}
// libGTASA's int PC_Scratch[16384] (osw.cpp:142); PC's is 16384 bytes (c8e0c8-c920c8, MemoryMgr's scratch heap over it
// is that long), so 4096 ints. The bytes can't tell this from a byte array of 16384: Android's indices at four sites
// (Renderer's &PC_Scratch[24] and [8192], ClothesBuilder's [1024], entryexits' [256]) are PC's uint8 offsets, as a byte
// array with Android's text gives, while CollisionPlugin reads PC_Scratch[0] and [8] as ints (aud19)
int32 PC_Scratch[4096];
uint32 gGameState;
rw::SubSystemInfo subsystemInfo[16];
float padY1;
float padX1;
float padY2;
float padX2;
psGlobalType PsGlobal;
// MEMORYSTATUS's fields are SIZE_T, which a 64-bit build has 64 bits wide (#4471)
size_t dwAvailVirtualMemory;
size_t dwTotalVirtualMemory;
size_t dwAvailPhysMemory;
size_t dwTotalPhysMemory;
extern "C"
{
    uint32 DXVersion;
}
int windowsVersion;

// osw.cpp's .data (8d6214-8d624c), in the original's order
rw::bool32 ForegroundApp = TRUE;
static int32 GcurSelVM = -1;
static rw::bool32 s_bSaveDialogMode; // the device dialog chose a new mode
extern "C" char* AppClassName = "Grand theft auto San Andreas";
rw::MemoryFunctions memFuncs = {CMemoryMgr::Malloc, CMemoryMgr::Realloc, CMemoryMgr::Free, NULL, NULL};
// real name unknown: named from GetCPUVendor, which cpuid fills (was cpuVendor)
extern "C" char cpuVendor[16] = "UnknownVendr";
int32 nVideoModeListSubSystem = -1; // real name unknown: named from its use in FreeVideoModeList (was unk_8d6248)

// the sdl window librw's gl3 device draws into; PSGLOBAL(m_field0) keeps its win32 handle
static SDL_Window* s_window;

SDL_Window* OswGetWindow()
{
    return s_window;
}

// deviation: sdl in place of directinput. PSGLOBAL(m_field1c) is non-null while the mouse is open, m_field20 and
// m_field24 hold the pads' SDL_Gamepad, m_field18 is unused
static SDL_Gamepad** PadSlot(unsigned int padID)
{
    return padID == 0 ? (SDL_Gamepad**)&PSGLOBAL(m_field20) : (SDL_Gamepad**)&PSGLOBAL(m_field24);
}

extern "C" bool anisotropySupported;

CGamma GammaTable;

#include <new>

// after the constructor, which its static initialiser (855fd0) inlines
CJoySticks AllValidWinJoys;

#include "../Core/Main.h"

// libGTASA defines this in osw.cpp (:315, after CJoySticks' constructor), as Android does (:130), and exports it as a
// strong symbol, so it isn't `inline`. PC's osw.cpp has its own functions around it: the original's code for it (744dd0)
// comes between GetFirstByte's (744dc0) and OpenSettingsRegistryKey's (744df0), so the body is here, ahead of the
// constructor
void CJoySticks::ClearJoyInfo(int JoyNumber)
{
    JoyStickNum[JoyNumber].wDeviceID = 0;
    JoyStickNum[JoyNumber].bJoyAttachedToPort = false;
    JoyStickNum[JoyNumber].bZAxisPresent = false;
    JoyStickNum[JoyNumber].bZRotPresent = false;
}

char* InitUserDirectories()
{
    // the original has these after the file's .bss, each 8-aligned, as a function's statics are
    static char gUserTracksDir[256]; // real name unknown: named from its use here (was unk_c92168)
    static char gGalleryDir[256];    // real name unknown: named from its use here (was unk_c92268)
    static char gUserFilesDir[256];  // real name unknown: named from its use here (was unk_c92368)
    // deviation: the documents folder from sdl, the original read the shell folders' registry key; off windows the
    // user's data folder (~/.local/share)
    if (PlatGetUserDataDirectory(gUserFilesDir, sizeof(gUserFilesDir) - 32))
    {
        strcat(gUserFilesDir, PLAT_PATH_SEPARATOR_STRING "GTA San Andreas User Files");

        if (!PlatPathExists(gUserFilesDir))
            PlatCreateDirectory(gUserFilesDir);

        strcpy(gGalleryDir, gUserFilesDir);
        strcat(gGalleryDir, PLAT_PATH_SEPARATOR_STRING "Gallery");

        if (!PlatPathExists(gGalleryDir))
            PlatCreateDirectory(gGalleryDir);

        strcpy(gUserTracksDir, gUserFilesDir);
        strcat(gUserTracksDir, PLAT_PATH_SEPARATOR_STRING "User Tracks");

        if (!PlatPathExists(gUserTracksDir))
            PlatCreateDirectory(gUserTracksDir);

        return gUserFilesDir;
    }

    strcpy(gUserFilesDir, "data");

    return gUserFilesDir;
}

void psWindowSetText(const char* text)
{
    char title[256];

    PlatConvert(PlatGetSystemCharset(), "UTF-8", text, title, sizeof(title));
    SDL_SetWindowTitle(s_window, title);
}

void psErrorMessage(const char* message)
{
    PlatMessageBox(RsGlobal.appName, message, PLAT_MESSAGEBOX_ERROR);
}

void psWarningMessage(const char* message)
{
    PlatMessageBox(RsGlobal.appName, message, PLAT_MESSAGEBOX_WARNING);
}

rw::bool32 psCameraBeginUpdate(rw::Camera* pCamera)
{
    // librw's begin update can't fail, so the original's deactivation on a lost device never happens
    Scene.camera->beginUpdate();

    return TRUE;
}

void psCameraShowRaster(rw::Camera* camera)
{
    // sa-mp takes the f8 screenshot at the start of Present
    ClientProcessScreenshot();
    // the imgui menu's frame, the show draws it over this one
    CImGuiMenu::Frame();
    // no vsync, the frame limiter caps by time
    camera->showRaster(0);
}

uint32 psTimer()
{
    // deviation: sdl's millisecond clock in place of timeGetTime (sdl holds the 1ms timer period itself)
    return (uint32)PlatGetTicks();
}

// deviation: the frame being drawn, read back through librw's camera raster (gl's back buffer, bottom up rgb), in
// place of d3d9's front buffer; windowed, the original grabs the window's frame too
rw::Image* psGrabScreen(rw::Camera* camera)
{
    rw::Raster* raster = camera ? camera->frameBuffer : NULL;
    if (raster == NULL)
        return NULL;

    uint8* pixels = raster->lock(0, rw::Raster::LOCKREAD);
    if (pixels == NULL)
        return NULL;

    const int32 width = raster->width;
    const int32 height = raster->height;
    const int32 stride = raster->stride;
    rw::Image* image = rw::Image::create(width, height, 32);

    if (image)
    {
        image->allocate();

        for (int32 y = 0; y < height; y++)
        {
            const uint8* src = pixels + (height - 1 - y) * stride;
            uint8* dst = image->pixels + y * image->stride;

            for (int32 x = 0; x < width; x++)
            {
                dst[0] = src[0];
                dst[1] = src[1];
                dst[2] = src[2];
                dst[3] = 255;
                dst += 4;
                src += 3;
            }
        }
    }

    raster->unlock(0);
    return image;
}

static void ReleaseMouse();
// inside a drag of the window's border or title bar
static rw::bool32 s_inSizeMove;
// psMouseSetPos held the cursor, and whether it centred it in this frame
static rw::bool32 s_mouseClipped;
static rw::bool32 s_mouseCentred;
// frames in a row that didn't centre the cursor
static int s_framesNotCentred;
// focus came with the cursor on the frame: the mouse is held only after a click in the client area
static rw::bool32 s_awaitClientClick;
// the buttons pressed since the last DInput8_GetMouseState
static SDL_MouseButtonFlags s_mouseButtonsPressed;
// the mouse was opened exclusive (directinput's DISCL_EXCLUSIVE in the original): fullscreen play
static rw::bool32 s_mouseExclusive;
// the mouse's movement, wheel (in WHEEL_DELTA units) since the last DInput8_GetMouseState
static float s_mouseDeltaX;
static float s_mouseDeltaY;
static float s_mouseWheel;
// the cursor's last known point, which the movement outside the relative mode is taken from, so a warp's own
// motion event moves nothing wherever it lands
static float s_cursorX;
static float s_cursorY;
#if !defined(_WIN32)
// the relative mode was just taken
static rw::bool32 s_dropNextMotion;
#endif

static bool WindowHasFocus()
{
    return s_window && (SDL_GetWindowFlags(s_window) & SDL_WINDOW_INPUT_FOCUS) != 0;
}

// the cursor to a point of the client area
static void WarpMouse(float x, float y)
{
    s_cursorX = x;
    s_cursorY = y;
    SDL_WarpMouseInWindow(s_window, x, y);
}

// deviation: what directinput's exclusive mouse and the windowed ClipCursor did is sdl's relative mouse mode, the
// cursor hidden and held in the window with the movement from raw input
static void UpdateRelativeMouse()
{
    // the imgui menu has the cursor while it's open
    bool relative = (s_mouseExclusive || s_mouseClipped) && WindowHasFocus() && !s_inSizeMove && !s_awaitClientClick &&
                    !CImGuiMenu::IsOpen();

    if (!s_window || SDL_GetWindowRelativeMouseMode(s_window) == relative)
        return;
    // a refused grab is tried again on the next call (each frame's psMouseSetPos, focus)
    if (!SDL_SetWindowRelativeMouseMode(s_window, relative))
        return;
#if !defined(_WIN32)
    s_dropNextMotion = relative;
    s_mouseDeltaX = 0.0f;
    s_mouseDeltaY = 0.0f;
#endif
    // the cursor comes back where the game last put it, as it was after SetCursorPos
    if (!relative)
        WarpMouse(PSGLOBAL(lastMousePos).x, PSGLOBAL(lastMousePos).y);
}

void psMouseSetVisibility(rw::bool32 visible)
{
    if (visible)
        SDL_ShowCursor();
    else
        SDL_HideCursor();
}

void psMouseSetPos(rw::V2d* pos)
{
    POINT lastPos;

    // sa-mp: the game centres the cursor every frame, which mustn't take it from another window, nor from the imgui menu
    if (WindowHasFocus() && !CImGuiMenu::IsOpen())
    {
        if (!s_inSizeMove)
        {
            s_mouseClipped = TRUE;
            s_mouseCentred = TRUE;
            UpdateRelativeMouse();
        }
        // in a drag put where the game wants it, else held by the relative mode
#if defined(_WIN32)
        if (s_inSizeMove || !SDL_GetWindowRelativeMouseMode(s_window))
#else
        // deviation: no warp while the relative mode is refused or waits, as async warps (x11) undo the movement
        if (s_inSizeMove)
#endif
            WarpMouse(pos->x, pos->y);
    }

    lastPos.x = (LONG)pos->x;
    lastPos.y = (LONG)pos->y;

    PSGLOBAL(lastMousePos).x = (float)lastPos.x;
    PSGLOBAL(lastMousePos).y = (float)lastPos.y;
}

char* psPathnameCreate(const char* srcBuffer)
{
    char* dstBuffer;
    char* charToConvert;

    dstBuffer = (char*)CMemoryMgr::Malloc(strlen(srcBuffer) + 1, 0);

    if (dstBuffer)
    {
        strcpy(dstBuffer, srcBuffer);

        while (PLAT_PATH_SEPARATOR != '/' && (charToConvert = strchr(dstBuffer, '/')))
        {
            *charToConvert = PLAT_PATH_SEPARATOR;
        }
    }

    return dstBuffer;
}

void psPathnameDestroy(char* buffer)
{
    if (buffer)
    {
        rwFree(buffer);
    }
}

char psPathGetSeparator()
{
    return PLAT_PATH_SEPARATOR;
}

rw::MemoryFunctions* psGetMemoryFunctions()
{
    return &memFuncs;
}

rw::bool32 psInstallFileSystem()
{
    return TRUE;
}

rw::bool32 psNativeTextureSupport()
{
    // librw's gl3 device decompresses dxt itself where the driver lacks it
    return TRUE;
}

// deviation: sdl makes the window (hidden until librw has its context, as the original's had no WS_VISIBLE), and librw
// gets it through EngineOpenParams
void* InitInstance(void* instance)
{
#ifdef RW_VULKAN
    // librw's vulkan device makes its own d24s8 attachment
    SDL_WindowFlags api = SDL_WINDOW_VULKAN;
#else
    // the d3d9 device's d24s8 depth and stencil, sdl's default has no stencil and may be 16-bit depth
    SDL_GL_SetAttribute(SDL_GL_DEPTH_SIZE, 24);
    SDL_GL_SetAttribute(SDL_GL_STENCIL_SIZE, 8);
    SDL_WindowFlags api = SDL_WINDOW_OPENGL;
#endif

    // sa-mp's window title (subclass.cpp ClientInstallWindowProcedure)
    s_window = SDL_CreateWindow("GTA:SA:MP", RsGlobal.screenWidth, RsGlobal.screenHeight, SDL_WINDOW_HIDDEN | SDL_WINDOW_RESIZABLE | api);
    if (!s_window)
        return NULL;

    // WM_GETMINMAXINFO's minimum
    SDL_SetWindowMinimumSize(s_window, 320, 240);

    // the win32 handle on windows, which the gui takes
    return PlatGetNativeWindow(s_window);
}

// deviation: the original probes ddraw, d3d8, dpnhpast and d3d9; gl3 needs none of them, so this reports dx9 as the
// check after it wants
uint32 GetDirectXVersion()
{
    return 0x900;
}

void psTerminate() {}

rw::bool32 psAlwaysOnTop(rw::bool32 alwaysOnTop)
{
    return (rw::bool32)SDL_SetWindowAlwaysOnTop(s_window, alwaysOnTop != FALSE);
}

// (yoda, 2026-11-17) Matches with the flag test written constant-first. With the constant on the right, cl 13 narrows
// the load and fuses the mask into the test (`mov al, byte [esp+24h]; test al, 1`), and every scratch register after
// it is one turn off; constant-first keeps the original's dword load and `and ecx, 1` with a byte test (`test cl, cl`).
// `0 < x` gives the same code with `jle` for `je`, and `-x` gives `neg ecx` for the test. Steam's VC10 copy (779990)
// is a changed source (other aspect list, capital Xs), so it can't back a form here. The earlier attempts are in this
// comment's history (git log -p) and in #2978.
// (fm-2978, 2026-11-18) Still 222 bytes with the constant on the right: C-style locals at the top (with or without
// index), other local orders, nested ifs, a `continue` guard, `> 639`, a pointer to vm, SendMessageA's result passed
// straight on (221), a while loop (220). A style hint, not a row: Android's RW-derived pipeline code tests a flag mask
// constant-first too (`0 == (flags & rxGEOMETRY_PRELIT)`, CustomBuildingPipeline.cpp, CustomBuildingDNPipeline.cpp,
// CustomCarEnvMapPipeline.cpp), as does rpworld.h's own comment (`0 == (flags&rpMESHHEADERPRIMMASK)`); PC's matched
// pipeline code writes `!(flags & rxGEOMETRY_PRELIT)` where its source differs. (fmb, 2026-11-20) Was FAKEMATCH
// #2978, now a note: PC-only code with no row anywhere, constant-first is a plain spelling the game's authors use,
// and every other plain spelling measured differs, so it's taken as PC's own source. The same file's five plain
// tests of this flag (fm9) are in other statements, so they don't decide this one.
#if defined(_WIN32)
// the device dialog's list of modes (win32 only, as the dialog)
static void Resolutions(HWND wnd)
{
    int32 numModes = rw::Engine::getNumVideoModes();

    for (int32 i = 0; i < numModes; i++)
    {
        rw::VideoMode vm;
        char text[100];

        rw::Engine::getVideoModeInfo(&vm, i);

        // constant-first: the other order narrows the test (see above)
        if (0 != (vm.flags & rw::VIDEOMODEEXCLUSIVE) && vm.width >= 640 && vm.height >= 480)
        {
            // deviation: the resolution alone, the modes are all 32 bit
            sprintf(text, "%lux%lu", vm.width, vm.height);

            int32 index = (int32)SendMessageA(wnd, CB_ADDSTRING, 0, (LPARAM)text);

            SendMessageA(wnd, CB_SETITEMDATA, index, i);
        }
    }
}
#endif

int32 j__RwEngineGetNumVideoModes()
{
    return rw::Engine::getNumVideoModes();
}

rw::bool32 FreeVideoModeList()
{
    int32 numModes = rw::Engine::getNumVideoModes();

    if (arrayOfVideomode)
    {
        for (int32 i = 0; i < numModes; i++)
        {
            rwFree(arrayOfVideomode[i]);
        }

        rwFree(arrayOfVideomode);
        arrayOfVideomode = NULL;
    }

    return TRUE;
}

extern "C" char** GetVideoModeStringArray_()
{
    rw::VideoMode vm;

    if (arrayOfVideomode)
    {
        if (nVideoModeListSubSystem == rw::Engine::getCurrentSubSystem())
        {
            return arrayOfVideomode;
        }

        FreeVideoModeList();
    }

    nVideoModeListSubSystem = rw::Engine::getCurrentSubSystem();

    int32 numModes = rw::Engine::getNumVideoModes();

    arrayOfVideomode = (char**)CMemoryMgr::Calloc(numModes, sizeof(char*), 0);

    for (int32 i = 0; i < numModes; i++)
    {
        rw::Engine::getVideoModeInfo(&vm, i);

        if ((vm.flags & rw::VIDEOMODEEXCLUSIVE) && vm.width >= 640 && vm.height >= 480)
        {
            char* text = (char*)CMemoryMgr::Calloc(100, 1, 0);

            arrayOfVideomode[i] = text;
            sprintf(text, "%lux%lu", vm.width, vm.height);
        }
        else
        {
            arrayOfVideomode[i] = NULL;
        }
    }

    return arrayOfVideomode;
}

static void ResizeCameraToClient();

// RwD3D9ChangeVideoMode's part: librw's gl3 device leaves an external window's size and fullscreen to the app, so the
// window takes the mode here and the camera follows it
static void ApplyVideoMode(int32 Mode)
{
    rw::VideoMode vm;

    rw::Engine::getVideoModeInfo(&vm, Mode);
    rw::Engine::setVideoMode(Mode);

    if (vm.flags & rw::VIDEOMODEEXCLUSIVE)
    {
#if defined(_WIN32)
        SDL_DisplayMode mode;
        const SDL_DisplayID display = SDL_GetDisplayForWindow(s_window);

        // the desktop's refresh rate, as the closest mode to rate 0 may be a lower one, which flickered half the screen
        const SDL_DisplayMode* desktop = SDL_GetDesktopDisplayMode(display);

        if (SDL_GetClosestFullscreenDisplayMode(display, vm.width, vm.height, desktop ? desktop->refresh_rate : 0.0f, false, &mode))
        {
            // deviation: the desktop's own mode goes fullscreen without a mode set, which blanked the screen for half
            // a second to set the mode it already had
            if (desktop && mode.w == desktop->w && mode.h == desktop->h && mode.refresh_rate == desktop->refresh_rate)
                SDL_SetWindowFullscreenMode(s_window, NULL);
            else
                SDL_SetWindowFullscreenMode(s_window, &mode);
        }
#else
        // deviation: the desktop's mode, as x11 and wayland fake a mode change with a window of the desktop's size
        SDL_SetWindowFullscreenMode(s_window, NULL);
#endif
        SDL_SetWindowFullscreen(s_window, true);
    }
    else
    {
        SDL_SetWindowFullscreen(s_window, false);
        SDL_SetWindowFullscreenMode(s_window, NULL);
    }
    SDL_SyncWindow(s_window);
    ResizeCameraToClient();
}

extern "C" void CSettings__SetCurrentVideoMode(int32 Mode)
{
    if (Mode < 0 || Mode >= rw::Engine::getNumVideoModes())
        return;

    rw::VideoMode vm;
    rw::Engine::getVideoModeInfo(&vm, Mode);
    ApplyVideoMode(Mode);
    GcurSelVM = Mode;
    PSGLOBAL(fullScreen) = (vm.flags & rw::VIDEOMODEEXCLUSIVE) != 0;
    CPostEffects::SetupBackBufferVertex();
    RsGlobal.screenWidth = Scene.camera->frameBuffer->width;
    RsGlobal.screenHeight = Scene.camera->frameBuffer->height;
}

uint8 isCurrentModeFullscreen()
{
    rw::VideoMode vm;

    rw::Engine::getVideoModeInfo(&vm, GcurSelVM);

    return (vm.flags & rw::VIDEOMODEEXCLUSIVE) != 0;
}

// sa-mp: windowed mode, toggled with alt+enter

// the fullscreen mode alt+enter goes back to
static int32 s_fullscreenMode = -1;
// -w: starts windowed, with no device dialog
static rw::bool32 s_bStartWindowed;
// the windowed mode's client rect in screen coordinates, kept between toggles (w 0 until there is one)
static SDL_Rect s_windowedRect;
// inside ToggleWindowedMode, which sizes everything itself
static rw::bool32 s_toggling;
// the sounds WM_ACTIVATE paused
static rw::bool32 s_soundsPaused;

// the driver's windowed mode (rw's mode 0 on d3d9), or -1
static int32 FindWindowedMode()
{
    rw::VideoMode vm;

    for (int32 i = 0; i < rw::Engine::getNumVideoModes(); i++)
    {
        rw::Engine::getVideoModeInfo(&vm, i);
        if (!(vm.flags & rw::VIDEOMODEEXCLUSIVE))
            return i;
    }
    return -1;
}

// preferred if it's a usable fullscreen mode, else 800x600x32, else the first fullscreen one, or -1
static int32 FindFullscreenMode(int32 preferred)
{
    rw::VideoMode vm;
    int32 first = -1;

    if (preferred > 0 && preferred < rw::Engine::getNumVideoModes())
    {
        rw::Engine::getVideoModeInfo(&vm, preferred);
        if ((vm.flags & rw::VIDEOMODEEXCLUSIVE) && vm.width >= 640 && vm.height >= 480)
            return preferred;
    }

    for (int32 i = 0; i < rw::Engine::getNumVideoModes(); i++)
    {
        rw::Engine::getVideoModeInfo(&vm, i);
        if ((vm.flags & rw::VIDEOMODEEXCLUSIVE) && vm.width >= 640 && vm.height >= 480)
        {
            if (first < 0)
                first = i;
            if (vm.width == 800 && vm.height == 600 && vm.depth == 32)
                return i;
        }
    }
    return first;
}

rw::bool32 IsWindowedMode()
{
    return !PSGLOBAL(fullScreen);
}

float GetDisplayRefreshRate()
{
    if (!s_window)
        return 0.0f;
    const SDL_DisplayMode* mode = SDL_GetCurrentDisplayMode(SDL_GetDisplayForWindow(s_window));
    return mode ? mode->refresh_rate : 0.0f;
}

// sa-mp: windowed keeps the game running in the background, fullscreen stops
static bool RunsInBackground()
{
    return IsWindowedMode() && gGameState == GS_PLAYING_GAME;
}

// the stream thread services the radio while the game runs: in the background the mixer is muted
bool IsAudioForeground()
{
    return ForegroundApp || RunsInBackground();
}

// everything sized by the backbuffer after the camera raster changed size
static void ScreenSizeChanged(rw::bool32 fonts)
{
    if (!Scene.camera)
        return;
    // the second takes the raster the first may have recreated
    CPostEffects::SetupBackBufferVertex();
    CPostEffects::DoScreenModeDependentInitializations();
    if (fonts)
        GuiRecreateFonts();
}

// the camera raster at the window's client size
static void ResizeCameraToClient()
{
    int width = 0;
    int height = 0;
    rw::Rect rect;

    SDL_GetWindowSizeInPixels(s_window, &width, &height);
    rect.x = 0;
    rect.y = 0;
    rect.w = width > 0 ? width : 1;
    rect.h = height > 0 ? height : 1;
    RsEventHandler(rsCAMERASIZE, &rect);
}

static void SaveWindowedRect()
{
    SDL_Rect rect;

    if (!IsWindowedMode() || !s_window)
        return;

    // deviation: sdl has no restored rect of a maximized window (GetWindowPlacement's), so a maximized or minimized
    // window keeps the last normal one
    if (SDL_GetWindowFlags(s_window) & (SDL_WINDOW_MINIMIZED | SDL_WINDOW_MAXIMIZED))
        return;
    if (!SDL_GetWindowPosition(s_window, &rect.x, &rect.y) || !SDL_GetWindowSize(s_window, &rect.w, &rect.h))
        return;
    if (rect.w < 100 || rect.h < 100)
        return;

    // session only, never written to the registry
    s_windowedRect = rect;
}

// whether a rect is on one of the displays
static bool IsRectOnDisplay(const SDL_Rect* rect)
{
    int count = 0;
    SDL_DisplayID* displays = SDL_GetDisplays(&count);
    bool result = false;

    for (int i = 0; displays && i < count && !result; i++)
    {
        SDL_Rect bounds;
        if (SDL_GetDisplayBounds(displays[i], &bounds) && SDL_HasRectIntersection(rect, &bounds))
            result = true;
    }
    SDL_free(displays);
    return result;
}

static bool IsUnderDebugger()
{
    return PlatIsDebuggerPresent();
}

// the windowed client rect to use: the saved one if it's still on a display, else centred at half the fullscreen size
static SDL_Rect GetWindowedRect(int32 clientWidth, int32 clientHeight)
{
    SDL_Rect rect;
    SDL_Rect work;
    int top = 0, left = 0, bottom = 0, right = 0;

    if (s_windowedRect.w > 0 && IsRectOnDisplay(&s_windowedRect))
        return s_windowedRect;

    // deviation: the first window is half the fullscreen size, not all of it
    clientWidth /= 2;
    clientHeight /= 2;

    SDL_DisplayID display = SDL_GetDisplayForWindow(s_window);
    if (!display)
        display = SDL_GetPrimaryDisplay();
    if (!SDL_GetDisplayUsableBounds(display, &work))
    {
        work.x = 0;
        work.y = 0;
        work.w = clientWidth;
        work.h = clientHeight;
    }

    // the frame of a bordered window, which has to fit in the work area too; a borderless window doesn't know its
    // frame yet, windows' default one stands in for it
    if (!SDL_GetWindowBordersSize(s_window, &top, &left, &bottom, &right) || top == 0)
    {
        top = 31;
        left = right = bottom = 8;
    }

    int width = clientWidth + left + right;
    int height = clientHeight + top + bottom;
    if (width > work.w)
        width = work.w;
    if (height > work.h)
        height = work.h;

    rect.x = work.x + (work.w - width) / 2 + left;
    rect.y = work.y + (work.h - height) / 2 + top;
    rect.w = width - left - right;
    rect.h = height - top - bottom;
    return rect;
}

static void ReleaseMouse()
{
    s_mouseClipped = FALSE;
    UpdateRelativeMouse();
    SDL_CaptureMouse(false);
}

// the cursor over the client area, in the window's own coordinates as wayland has no global ones
static bool IsCursorInClientArea()
{
    float cursorX, cursorY;
    int width, height;
    if (SDL_GetMouseFocus() != s_window)
        return false;
    SDL_GetMouseState(&cursorX, &cursorY);
    if (!SDL_GetWindowSize(s_window, &width, &height))
        return true;
    return cursorX >= 0 && cursorY >= 0 && cursorX < width && cursorY < height;
}

// windowed: the mouse is on the frame, or the window is being moved or sized, so the game gets no mouse input
rw::bool32 IsMouseOutsideGameWindow()
{
    if (!IsWindowedMode())
        return FALSE;
    if (s_inSizeMove)
        return TRUE;
    if (SDL_GetWindowRelativeMouseMode(s_window))
        return FALSE;

    // the free cursor before the click that takes the mouse moves nothing
    if (s_awaitClientClick)
        return TRUE;
    return !IsCursorInClientArea();
}

// alt+enter: fullscreen <-> windowed, through the same device reset the menu's resolution change uses
void ToggleWindowedMode()
{
    rw::VideoMode vm;

    if (!bRWInitialised || !Scene.camera || !s_window)
        return;

    s_toggling = TRUE;

    if (!IsWindowedMode())
    {
        int32 windowedMode = FindWindowedMode();
        if (windowedMode < 0)
        {
            s_toggling = FALSE;
            return;
        }

        s_fullscreenMode = GcurSelVM;
        rw::Engine::getVideoModeInfo(&vm, s_fullscreenMode);
        SDL_Rect rect = GetWindowedRect(vm.width, vm.height);

        CSettings__SetCurrentVideoMode(windowedMode);
        if (!IsWindowedMode())
        {
            s_toggling = FALSE;
            return;
        }

        // rw may have styled the window itself: ours wins
        SDL_SetWindowBordered(s_window, true);
        SDL_SetWindowResizable(s_window, true);
        // d3d9's exclusive mode left the window topmost, which sdl doesn't know about
        PlatClearWindowTopmost(s_window);
        SDL_SetWindowPosition(s_window, rect.x, rect.y);
        SDL_SetWindowSize(s_window, rect.w, rect.h);
        SDL_ShowWindow(s_window);
        SDL_RestoreWindow(s_window);
        SDL_SyncWindow(s_window);
    }
    else
    {
        SaveWindowedRect();

        int32 fullscreenMode = FindFullscreenMode(s_fullscreenMode >= 0 ? s_fullscreenMode : FrontEndMenuManager.m_PrefsResolution);
        if (fullscreenMode < 0)
        {
            s_toggling = FALSE;
            return;
        }

        ReleaseMouse();
        SDL_RestoreWindow(s_window);
        SDL_SetWindowBordered(s_window, false);
        SDL_SetWindowResizable(s_window, false);
        rw::Engine::getVideoModeInfo(&vm, fullscreenMode);
        SDL_SetWindowPosition(s_window, 0, 0);
        SDL_SetWindowSize(s_window, vm.width, vm.height);
        SDL_ShowWindow(s_window);
        SDL_SyncWindow(s_window);

        CSettings__SetCurrentVideoMode(fullscreenMode);
    }

#if defined(_WIN32)
    if (IsWindowedMode())
#endif
        ResizeCameraToClient();
#if defined(_WIN32)
    else
    {
        rw::Rect rect;

        rw::Engine::getVideoModeInfo(&vm, GcurSelVM);
        rect.x = 0;
        rect.y = 0;
        rect.w = vm.width;
        rect.h = vm.height;
        RsEventHandler(rsCAMERASIZE, &rect);
    }
#endif

    // sa-mp: exclusive mouse only in fullscreen, the pad makes it again with the new mode
    DIReleaseMouse();

    s_toggling = FALSE;
    ScreenSizeChanged(TRUE);
    FrontEndMenuManager.CentreMousePointer();
    CPad::GetPad(0)->Clear(false, true);
}

// real name unknown: named from its use: DialogFunc's WM_INITDIALOG (was sub_745cc0)

// silentpatch's: the device dialog's "remember this choice", kept in the user files as silentpatch keeps it
#define DEVICE_REMEMBERED_FILE "device_remembered.set"

static bool ShouldSkipDeviceSelection()
{
    char path[512];
    snprintf(path, sizeof(path), "%s" PLAT_PATH_SEPARATOR_STRING DEVICE_REMEMBERED_FILE, InitUserDirectories());

    bool bSkip = false;
    FILE* file = fopen(path, "r");
    if (file)
    {
        unsigned int value = 0;
        bSkip = fscanf(file, "%u", &value) == 1 && value != 0;
        fclose(file);
    }
    return bSkip;
}

static void RememberDeviceSelection(bool bDoNotShowAgain)
{
    char path[512];
    snprintf(path, sizeof(path), "%s" PLAT_PATH_SEPARATOR_STRING DEVICE_REMEMBERED_FILE, InitUserDirectories());

    FILE* file = fopen(path, "w");
    if (file)
    {
        fprintf(file, "%u", bDoNotShowAgain ? 1 : 0);
        fclose(file);
    }
}

// the device selection dialog (gta_sa.rc's 104), win32's
#if defined(_WIN32)
static void DialogInitDialog(HWND hDlg, UINT message, WPARAM wParam, LPARAM lParam)
{
    HWND hWndDevice = GetDlgItem(hDlg, 1000);
    HWND hWndVM = GetDlgItem(hDlg, 1001);
    // the subsystems are sdl's displays, named by sdl (the monitor's model where windows has it)
    for (int32 i = 0; i < monitorCount; i++)
    {
        SendMessageA(hWndDevice, CB_ADDSTRING, 0, (LPARAM)subsystemInfo[i].name);
        SendMessageA(hWndDevice, CB_SETITEMDATA, i, i);
    }

    SendMessageA(hWndDevice, CB_SETCURSEL, uiAdapter, 0);

    Resolutions(hWndVM);

    char** modes = GetVideoModeStringArray_();

    if (GcurSelVM == -1 && FrontEndMenuManager.m_PrefsResolutionDisp < rw::Engine::getNumVideoModes() && modes[FrontEndMenuManager.m_PrefsResolutionDisp])
    {
        for (int32 i = 0; i < rw::Engine::getNumVideoModes(); i++)
        {
            if (SendMessageA(hWndVM, CB_GETITEMDATA, i, 0) == FrontEndMenuManager.m_PrefsResolutionDisp)
            {
                GcurSelVM = i;
                break;
            }
        }
    }
    else
    {
        // sa-mp: the current mode is rw's windowed mode 0, which the list doesn't have: its first entry instead
        GcurSelVM = 0;
    }


    SendMessageA(hWndVM, CB_SETCURSEL, GcurSelVM, 0);
    SetFocus(hWndDevice);
}

// real name unknown: named from its use: DialogFunc's command 1000 (was sub_745dc0)
static void DialogCommandOk(HWND hDlg, UINT message, WPARAM wParam, LPARAM lParam)
{
    HWND hWndDevice = GetDlgItem(hDlg, 1000);
    HWND hWndVM = GetDlgItem(hDlg, 1001);
    int32 selection = (int32)SendMessageA(hWndDevice, CB_GETCURSEL, 0, 0);

    if (selection != uiAdapter)
    {
        uiAdapter = (int32)SendMessageA(hWndDevice, CB_GETITEMDATA, selection, 0);
        rw::Engine::setSubSystem(uiAdapter);

        hWndVM = GetDlgItem(hDlg, 1001);

        SendMessageA(hWndVM, CB_RESETCONTENT, 0, 0);

        Resolutions(hWndVM);

        GcurSelVM = rw::Engine::getCurrentVideoMode();
        SendMessageA(hWndVM, CB_SETCURSEL, GcurSelVM, 0);
    }
}

// silentpatch's: how to get the dialog back
static void AddRememberChoiceTooltip(HWND hDlg)
{
    HWND hCheckbox = GetDlgItem(hDlg, 1003);
    HWND hTip = CreateWindowExA(WS_EX_TOPMOST, TOOLTIPS_CLASSA, NULL, WS_POPUP | TTS_ALWAYSTIP, CW_USEDEFAULT, CW_USEDEFAULT, CW_USEDEFAULT, CW_USEDEFAULT, hDlg,
                                NULL, GetModuleHandleA(NULL), NULL);
    if (!hCheckbox || !hTip)
        return;

    TOOLINFOA toolInfo = {sizeof(toolInfo)};
    toolInfo.hwnd = hDlg;
    toolInfo.uFlags = TTF_IDISHWND | TTF_SUBCLASS;
    toolInfo.uId = (UINT_PTR)hCheckbox;
    toolInfo.lpszText = (LPSTR)"Delete '" DEVICE_REMEMBERED_FILE "' from GTA San Andreas User Files to show this dialog again.";
    SendMessageA(hTip, TTM_ADDTOOLA, 0, (LPARAM)&toolInfo);
}

// INT_PTR, DLGPROC's return type: int on Win32, as bool is, so the same code and name; x64's DLGPROC needs it (#4421)
INT_PTR CALLBACK DialogFunc(HWND hDlg, UINT message, WPARAM wParam, LPARAM lParam)
{
    switch (message)
    {
        case WM_INITDIALOG:
            DialogInitDialog(hDlg, message, wParam, lParam);
            // silentpatch: a remembered choice takes the saved adapter and mode as ok would, the dialog never shows
            if (ShouldSkipDeviceSelection())
            {
                DialogFunc(hDlg, WM_COMMAND, MAKEWPARAM(IDOK, BN_CLICKED), 0);
                return FALSE;
            }
            SendMessageA(hDlg, WM_SETICON, ICON_SMALL, (LPARAM)LoadIconA(GetModuleHandleA(NULL), MAKEINTRESOURCEA(100)));
            AddRememberChoiceTooltip(hDlg);
            // deviation: always on top, the game's window covered it
            SetWindowPos(hDlg, HWND_TOPMOST, 0, 0, 0, 0, SWP_NOMOVE | SWP_NOSIZE);
            SetForegroundWindow(hDlg);
            return FALSE;

        case WM_COMMAND:
            switch (LOWORD(wParam))
            {
                case 1000:
                    DialogCommandOk(hDlg, message, wParam, lParam);
                    return TRUE;

                case 1001:
                    if (HIWORD(wParam) == CBN_SELCHANGE)
                    {
                        HWND hWndVM = GetDlgItem(hDlg, 1001);
                        int32 selection = (int32)SendMessageA(hWndVM, CB_GETCURSEL, 0, 0);

                        GcurSelVM = (int32)SendMessageA(hWndVM, CB_GETITEMDATA, selection, 0);
                    }

                    return TRUE;


                case IDOK:
                    if (HIWORD(wParam) == BN_CLICKED)
                    {
                        // silentpatch: the adapter is saved with the settings, the next start picks it from there
                        if (IsDlgButtonChecked(hDlg, 1003) == BST_CHECKED)
                        {
                            RememberDeviceSelection(true);
                            s_bSaveDialogMode = TRUE;
                        }
                        HWND hWndVM = GetDlgItem(hDlg, 1001);
                        int32 selection = (int32)SendMessageA(hWndVM, CB_GETCURSEL, 0, 0);

                        GcurSelVM = (int32)SendMessageA(hWndVM, CB_GETITEMDATA, selection, 0);
                        EndDialog(hDlg, TRUE);
                    }

                    return TRUE;

                // silentpatch: escape and the close button cancel as well
                case IDCANCEL:
                case 1002:
                    if (HIWORD(wParam) == BN_CLICKED)
                    {
                        EndDialog(hDlg, FALSE);
                    }

                    return TRUE;
            }
    }

    return FALSE;
}
#endif

// the device dialog, false if it was cancelled
static rw::bool32 ShowDeviceDialog(void* instance, void* window)
{
#if defined(_WIN32)
    // silentpatch: dpi unaware, so windows scales the dialog up
    DPI_AWARENESS_CONTEXT oldDpiContext = SetThreadDpiAwarenessContext(DPI_AWARENESS_CONTEXT_UNAWARE);
    rw::bool32 result = DialogBoxParamA((HINSTANCE)instance, MAKEINTRESOURCE(104), (HWND)window, DialogFunc, 0) != 0;
    SetThreadDpiAwarenessContext(oldDpiContext);
    return result;
#else
    // deviation: no dialog off windows, the current display in the saved mode
    GcurSelVM = FindFullscreenMode(FrontEndMenuManager.m_PrefsResolutionDisp);
    return GcurSelVM >= 0;
#endif
}

bool IsForeground()
{
    return ForegroundApp;
}

bool isForegroundWindow()
{
    return bWindowActive;
}

// real name unknown: named from its use: cleared around RenderWare being started again (was unk_c920e8)

// the time-stamp counter's two halves, high first: nothing else reads them, and nothing says what they were called

// PC's: Android's only returns TRUE. Picks the adapter (with the dialog when there's more than one) and the video
// mode, falling back to the first 800x600x32 exclusive mode when the saved one doesn't exist
rw::bool32 psSelectDevice()
{
    rw::VideoMode vm;
    int32 subSysNum;
    void* hWnd;
    void* hInstance;

    if (!multiMonitor)
    {
        hWnd = PSGLOBAL(m_field0);
        hInstance = PSGLOBAL(m_field4);

        monitorCount = rw::Engine::getNumSubSystems();
        if (!monitorCount)
            return FALSE;

        if (monitorCount > 16)
            monitorCount = 16;

        for (subSysNum = 0; subSysNum < monitorCount; subSysNum++)
            rw::Engine::getSubSystemInfo(&subsystemInfo[subSysNum], subSysNum);

        uiAdapter = rw::Engine::getCurrentSubSystem();

        // silentpatch: the dialog starts on the saved adapter; one that's gone brings the dialog back
        int32 savedAdapter = FrontEndMenuManager.m_PrefsSubSystem;
        if (savedAdapter > 0)
        {
            if (savedAdapter >= monitorCount || !rw::Engine::setSubSystem(savedAdapter))
            {
                RememberDeviceSelection(false);
                savedAdapter = 0;
            }
            uiAdapter = savedAdapter;
        }
    }

    // the windowed starts have no use for the device dialog, they take the default adapter
    if (monitorCount > 1 && !s_bStartWindowed && !IsUnderDebugger())
    {
        bMultipleMonitors = TRUE;

        if (!multiMonitor)
        {
            // optimisation: a remembered choice picks what the dialog's ok would without building it, the modal
            // loop of a dialog closed in its WM_INITDIALOG alone took seconds behind the game's window
            if (ShouldSkipDeviceSelection())
            {
                char** modes = GetVideoModeStringArray_();
                int32 numModes = rw::Engine::getNumVideoModes();
                if (GcurSelVM == -1 && FrontEndMenuManager.m_PrefsResolutionDisp < numModes && modes[FrontEndMenuManager.m_PrefsResolutionDisp])
                    GcurSelVM = FrontEndMenuManager.m_PrefsResolutionDisp;
                else
                {
                    // the dialog's first entry
                    GcurSelVM = -1;
                    for (int32 i = 0; i < numModes && GcurSelVM < 0; i++)
                    {
                        rw::Engine::getVideoModeInfo(&vm, i);
                        if ((vm.flags & rw::VIDEOMODEEXCLUSIVE) && vm.width >= 640 && vm.height >= 480)
                            GcurSelVM = i;
                    }
                }
            }
            else if (!ShowDeviceDialog(hInstance, hWnd))
                return FALSE;
        }

        if (!rw::Engine::setSubSystem(uiAdapter))
            return FALSE;

        // deviation: pc leaves the dialog's mode unsaved, so the next start offers the default again; saved by
        // WinMain once the controls are read back, as saving here would write the default controls
        if (!multiMonitor && GcurSelVM >= 0 && (FrontEndMenuManager.m_PrefsResolution != GcurSelVM || FrontEndMenuManager.m_PrefsResolutionDisp != GcurSelVM))
        {
            FrontEndMenuManager.m_PrefsResolution = FrontEndMenuManager.m_PrefsResolutionDisp = GcurSelVM;
            s_bSaveDialogMode = TRUE;
        }

        rw::Engine::getVideoModeInfo(&vm, GcurSelVM);
    }
    else
    {
        bMultipleMonitors = FALSE;

        if (!rw::Engine::setSubSystem(uiAdapter))
            return FALSE;

        if (!multiMonitor)
        {
            char** modes = GetVideoModeStringArray_();
            int32 numModes = rw::Engine::getNumVideoModes();
            int32 savedMode = FrontEndMenuManager.m_PrefsResolutionDisp;
            rw::VideoMode savedVideoMode;
            bool savedModeValid = savedMode > 0 && savedMode < numModes && modes[savedMode];
            if (savedModeValid)
            {
                rw::Engine::getVideoModeInfo(&savedVideoMode, savedMode);
                savedModeValid = (savedVideoMode.flags & rw::VIDEOMODEEXCLUSIVE) != 0;
            }

            if (savedModeValid)
            {
                FrontEndMenuManager.m_PrefsResolution = FrontEndMenuManager.m_PrefsResolutionDisp;
                GcurSelVM = savedMode;
            }
            else
            {
                int32 firstFullscreenMode = -1;
                int32 preferredMode = -1;
                for (int32 i = 0; i < numModes; i++)
                {
                    rw::Engine::getVideoModeInfo(&vm, i);
                    if ((vm.flags & rw::VIDEOMODEEXCLUSIVE) && vm.width >= 640 && vm.height >= 480)
                    {
                        if (firstFullscreenMode < 0)
                            firstFullscreenMode = i;
                        if (vm.width == 800 && vm.height == 600 && vm.depth == 32)
                        {
                            preferredMode = i;
                            break;
                        }
                    }
                }

                GcurSelVM = preferredMode >= 0 ? preferredMode : firstFullscreenMode;
                if (GcurSelVM < 0)
                    GcurSelVM = rw::Engine::getCurrentVideoMode();
                if (GcurSelVM < 0 || GcurSelVM >= numModes)
                    return FALSE;

                FrontEndMenuManager.m_PrefsResolution = GcurSelVM;
                FrontEndMenuManager.m_PrefsResolutionDisp = GcurSelVM;
                FrontEndMenuManager.SaveSettings();
            }
        }

        rw::Engine::getVideoModeInfo(&vm, GcurSelVM);
    }

    FrontEndMenuManager.CurrentOption = 0;

    // sa-mp: a start is always fullscreen (alt+enter goes windowed): never rw's windowed mode, whatever the dialog,
    // a restart or gta_sa.set left in GcurSelVM
    if (GcurSelVM < 0 || GcurSelVM >= rw::Engine::getNumVideoModes() || !(vm.flags & rw::VIDEOMODEEXCLUSIVE))
    {
        GcurSelVM = FindFullscreenMode(FrontEndMenuManager.m_PrefsResolutionDisp);
        if (GcurSelVM < 0)
            return FALSE;
        rw::Engine::getVideoModeInfo(&vm, GcurSelVM);
    }

    if (!rw::Engine::setVideoMode(GcurSelVM))
        return FALSE;

    if (vm.flags & rw::VIDEOMODEEXCLUSIVE)
    {
        RsGlobal.screenWidth = vm.width;
        RsGlobal.screenHeight = vm.height;
        PSGLOBAL(fullScreen) = TRUE;
        // optimisation: the hidden window takes the size it will be shown at (fullscreen, or the windowed start's
        // toggle) now, so the engine's start makes its swapchain at that size rather than again on the first frame
        if (!s_bStartWindowed && !IsUnderDebugger())
            SDL_SetWindowSize(s_window, vm.width, vm.height);
        else
        {
            SDL_Rect rect = GetWindowedRect(vm.width, vm.height);
            SDL_SetWindowSize(s_window, rect.w, rect.h);
        }
    }

    rw::Engine::setMultiSamplingLevels(FrontEndMenuManager.m_PrefsAntiAliasing);

    return TRUE;
}

static char** CommandLineToArgv(const char* cmdLine, int* argCount)
{
    int numArgs = 0;
    int len = (int)strlen(cmdLine);
    int inString = FALSE;
    int inArg = FALSE;
    int i;
    char* res;
    char* str;
    char** aptr;

    for (i = 0; i <= len; i++)
    {
        if (cmdLine[i] == '"')
        {
            inString = !inString;
        }

        if ((cmdLine[i] <= ' ' && !inString) || i == len)
        {
            if (inArg)
            {
                inArg = FALSE;
                numArgs++;
            }
        }
        else if (!inArg)
        {
            inArg = TRUE;
        }
    }

    res = (char*)malloc(sizeof(char*) * numArgs + len + 1);
    str = res + sizeof(char*) * numArgs;
    aptr = (char**)res;

    strcpy(str, cmdLine);

    inArg = FALSE;
    inString = FALSE;

    for (i = 0; i <= len; i++)
    {
        if (cmdLine[i] == '"')
        {
            inString = !inString;
        }

        if ((cmdLine[i] <= ' ' && !inString) || i == len)
        {
            if (inArg)
            {
                if (str[i - 1] == '"')
                {
                    str[i - 1] = '\0';
                }
                else
                {
                    str[i] = '\0';
                }

                inArg = FALSE;
            }
        }
        else if (!inArg && cmdLine[i] != '"')
        {
            inArg = TRUE;
            *aptr++ = &str[i];
        }
    }

    *argCount = numArgs;

    return (char**)res;
}

void InitialiseLanguage()
{
    uint16_t systemId, userId, layoutId;
    // GetSystemDefaultLCID's, GetUserDefaultLCID's and GetKeyboardLayout's
    PlatGetLanguageIds(&systemId, &userId, &layoutId);
    int systemLanguage = PRIMARYLANGID(systemId);
    int userLanguage = PRIMARYLANGID(userId);
    int layoutLanguage = PRIMARYLANGID(layoutId);
    int systemSubLanguage = SUBLANGID(systemId);
    int userSubLanguage = SUBLANGID(userId);
    int layoutSubLanguage = SUBLANGID(layoutId);
    int language;

    if (userLanguage == LANG_GERMAN)
    {
        language = userLanguage;
    }
    else if (userLanguage == LANG_FRENCH)
    {
        language = userLanguage;
    }
    else if (userLanguage == LANG_SPANISH)
    {
        language = userLanguage;
    }
    else if (userLanguage == LANG_ITALIAN)
    {
        language = userLanguage;
    }
    else
    {
        language = userSubLanguage == SUBLANG_ENGLISH_AUS ? -99 : LANG_ENGLISH;
    }

    FrontEndMenuManager.OS_Language = systemLanguage;

    switch (layoutLanguage)
    {
        case LANG_FRENCH:
            FrontEndMenuManager.m_PrefsKeyboardLanguage = LANGUAGE_FRENCH;
            break;

        case LANG_GERMAN:
            FrontEndMenuManager.m_PrefsKeyboardLanguage = LANGUAGE_GERMAN;
            break;

        case LANG_ITALIAN:
            FrontEndMenuManager.m_PrefsKeyboardLanguage = LANGUAGE_ITALIAN;
            break;

        case LANG_SPANISH:
            FrontEndMenuManager.m_PrefsKeyboardLanguage = LANGUAGE_SPANISH;
            break;

        default:
            FrontEndMenuManager.m_PrefsKeyboardLanguage = LANGUAGE_ENGLISH;
            break;
    }

    FrontEndMenuManager.m_PrefsLanguage = language == LANG_SPANISH ? LANGUAGE_SPANISH : LANGUAGE_ENGLISH;

    TheText.Unload();
    TheText.Load();
}

static void ProcessEvents();

// pumps the window's events
void MessageLoop()
{
    ProcessEvents();
}

rw::bool32 isAlreadyRunning()
{
    if (PlatAcquireSingleInstance(AppClassName))
        return FALSE;

    // the other copy's window to the front (sdl's window class is registered under AppClassName)
    PlatActivateOtherInstance(AppClassName, "GTA:SA:MP");

    return TRUE;
}

void isAnisotropySupported()
{
    // gl3 filters anisotropically where the driver has the extension
    anisotropySupported = TRUE;
}

// deviation: the mouse is sdl's. Exclusive (directinput's DISCL_EXCLUSIVE, fullscreen play) is sdl's relative mode,
// which hides the cursor and gives raw movement as the exclusive device did
long DInput_InitMouseDevice(bool exclusive)
{
    if (!s_window)
        return -1;

    PSGLOBAL(m_field1c) = s_window;
    s_mouseExclusive = exclusive;
    s_mouseDeltaX = 0.0f;
    s_mouseDeltaY = 0.0f;
    s_mouseWheel = 0.0f;
    UpdateRelativeMouse();

    return 0;
}

// a joystick axis in directinput's range, as diPadSetRanges set it
static LONG PadAxis(SDL_Gamepad* pad, SDL_GamepadAxis axis)
{
    return (LONG)SDL_GetGamepadAxis(pad, axis) * 2000 / 32767;
}

// deviation: the pad's state from sdl's gamepad in place of directinput's, laid out as a generic usb pad of the
// original's days: the buttons in the order InitDefaultControlConfigJoyPad's generic defaults expect (ps2 names), the
// right stick on z and z rotation, the d-pad on the pov hat. Bindings saved from a directinput pad may differ
static void ReadPadState(SDL_Gamepad* pad, JoyState* state)
{
    static const SDL_GamepadButton buttons[] = {
        SDL_GAMEPAD_BUTTON_EAST,           // 1: circle, fire
        SDL_GAMEPAD_BUTTON_SOUTH,          // 2: cross, sprint and accelerate
        SDL_GAMEPAD_BUTTON_WEST,           // 3: square, jump and brake
        SDL_GAMEPAD_BUTTON_NORTH,          // 4: triangle, enter and exit
        SDL_GAMEPAD_BUTTON_INVALID,        // 5: l2, the left trigger
        SDL_GAMEPAD_BUTTON_INVALID,        // 6: r2, the right trigger
        SDL_GAMEPAD_BUTTON_LEFT_SHOULDER,  // 7: l1
        SDL_GAMEPAD_BUTTON_RIGHT_SHOULDER, // 8: r1
        SDL_GAMEPAD_BUTTON_BACK,           // 9: select
        SDL_GAMEPAD_BUTTON_LEFT_STICK,     // 10: l3
        SDL_GAMEPAD_BUTTON_RIGHT_STICK,    // 11: r3
        SDL_GAMEPAD_BUTTON_START,          // 12: start
        SDL_GAMEPAD_BUTTON_GUIDE,          // 13
        SDL_GAMEPAD_BUTTON_MISC1,          // 14
    };

    memset(state, 0, sizeof(*state));

    state->lX = PadAxis(pad, SDL_GAMEPAD_AXIS_LEFTX);
    state->lY = PadAxis(pad, SDL_GAMEPAD_AXIS_LEFTY);
    state->lZ = PadAxis(pad, SDL_GAMEPAD_AXIS_RIGHTX);
    state->lRz = PadAxis(pad, SDL_GAMEPAD_AXIS_RIGHTY);

    for (int i = 0; i < (int)(sizeof(buttons) / sizeof(buttons[0])); i++)
    {
        if (buttons[i] != SDL_GAMEPAD_BUTTON_INVALID && SDL_GetGamepadButton(pad, buttons[i]))
            state->rgbButtons[i] = PAD_DI_BUTTON_DOWN;
    }
    // the triggers as buttons, past half way
    if (SDL_GetGamepadAxis(pad, SDL_GAMEPAD_AXIS_LEFT_TRIGGER) > 16384)
        state->rgbButtons[4] = PAD_DI_BUTTON_DOWN;
    if (SDL_GetGamepadAxis(pad, SDL_GAMEPAD_AXIS_RIGHT_TRIGGER) > 16384)
        state->rgbButtons[5] = PAD_DI_BUTTON_DOWN;

    // the hat: hundredths of a degree clockwise from up, 0xffff centred
    int x = (SDL_GetGamepadButton(pad, SDL_GAMEPAD_BUTTON_DPAD_RIGHT) ? 1 : 0) - (SDL_GetGamepadButton(pad, SDL_GAMEPAD_BUTTON_DPAD_LEFT) ? 1 : 0);
    int y = (SDL_GetGamepadButton(pad, SDL_GAMEPAD_BUTTON_DPAD_DOWN) ? 1 : 0) - (SDL_GetGamepadButton(pad, SDL_GAMEPAD_BUTTON_DPAD_UP) ? 1 : 0);
    static const uint32 hat[3][3] = {
        {31500, 0, 4500},      // up-left, up, up-right
        {27000, 0xffff, 9000}, // left, centre, right
        {22500, 18000, 13500}, // down-left, down, down-right
    };
    for (int i = 0; i < 4; i++)
        state->rgdwPOV[i] = 0xffff;
    state->rgdwPOV[0] = hat[y + 1][x + 1];
}

int CapturePad(unsigned int padID)
{
    JoyState state;
    SDL_Gamepad** pad = NULL;

    if (padID == 0 || padID == 1)
    {
        pad = PadSlot(padID);
    }

    if (!pad || !*pad)
    {
        return 0;
    }

    // sdl updates the pads in its event pump
    ReadPadState(*pad, &state);

    if (ControlsManager.m_bJoyJustInitialised == true)
    {
        ControlsManager.m_OldJoyState = state;
        ControlsManager.m_NewJoyState = state;
        ControlsManager.m_bJoyJustInitialised = false;
    }
    else
    {
        ControlsManager.m_OldJoyState = ControlsManager.m_NewJoyState;
        ControlsManager.m_NewJoyState = state;
    }

    RsPadEventHandler(rsPADBUTTONUP, &padID);

    if (*pad)
    {
        padX1 = state.lX * 0.0005f;
        padY1 = state.lY * 0.0005f;

        uint32 pov = state.rgdwPOV[0];

        if (LOWORD(pov) != 0xffff)
        {
            float degrees = pov * 0.01f;
            float angle = degrees * 0.017453292f;

            padX1 = sinf(angle);
            padY1 = cosf(angle) * -1.0f;
        }

        if (AllValidWinJoys.JoyStickNum[padID].bZRotPresent && AllValidWinJoys.JoyStickNum[padID].bZAxisPresent)
        {
            padX2 = state.lZ * 0.0005f;
            padY2 = state.lRz * 0.0005f;
        }
    }

    padID = CPad::GetMapPadOneToPadTwo() != 0;

    RsPadEventHandler(rsPADBUTTONUP, &padID);
    RsPadEventHandler(rsPADBUTTONDOWN, &padID);

    padID = CPad::GetMapPadOneToPadTwo() != 0;

    CPad* pPad = CPad::GetPad(padID);

    if (fabs(padX1) > 0.3f)
    {
        if (FrontEndMenuManager.m_PrefsJoyLeftXInvert)
        {
            padX1 = -padX1;
        }

        if (!FrontEndMenuManager.m_PrefsJoyLeftAxisInvert)
        {
            pPad->PCTempJoyState.LeftStickX = padX1 * PAD_STICK_RANGE;
        }
        else
        {
            pPad->PCTempJoyState.LeftStickY = padX1 * PAD_STICK_RANGE;
        }
    }

    if (fabs(padY1) > 0.3f)
    {
        if (FrontEndMenuManager.m_PrefsJoyLeftYInvert)
        {
            padY1 = -padY1;
        }

        if (!FrontEndMenuManager.m_PrefsJoyLeftAxisInvert)
        {
            pPad->PCTempJoyState.LeftStickY = padY1 * PAD_STICK_RANGE;
        }
        else
        {
            pPad->PCTempJoyState.LeftStickX = padY1 * PAD_STICK_RANGE;
        }
    }

    if (fabs(padX2) > 0.3f)
    {
        if (FrontEndMenuManager.m_PrefsJoyRightXInvert)
        {
            padX2 = -padX2;
        }

        if (!FrontEndMenuManager.m_PrefsJoyRightAxisInvert)
        {
            pPad->PCTempJoyState.RightStickX = padX2 * PAD_STICK_RANGE;
        }
        else
        {
            pPad->PCTempJoyState.RightStickY = padX2 * PAD_STICK_RANGE;
        }
    }

    if (fabs(padY2) > 0.3f)
    {
        if (FrontEndMenuManager.m_PrefsJoyRightYInvert)
        {
            padY2 = -padY2;
        }

        if (!FrontEndMenuManager.m_PrefsJoyRightAxisInvert)
        {
            pPad->PCTempJoyState.RightStickY = padY2 * PAD_STICK_RANGE;
        }
        else
        {
            pPad->PCTempJoyState.RightStickX = padY2 * PAD_STICK_RANGE;
        }
    }

    return 0;
}

// the mouse's movement since the last call, the wheel in WHEEL_DELTA units and the buttons (left, right, middle, x1,
// x2), as directinput's DIMOUSESTATE2 had them
long DInput8_GetMouseState(MouseState* state)
{
    if (!PSGLOBAL(m_field1c))
    {
        return 1;
    }

    memset(state, 0, sizeof(*state));

    // the imgui menu takes the mouse while it's open
    if (CImGuiMenu::IsOpen())
    {
        s_mouseDeltaX = 0.0f;
        s_mouseDeltaY = 0.0f;
        s_mouseWheel = 0.0f;
        s_mouseButtonsPressed = 0;
        return 0;
    }

    state->lX = (LONG)s_mouseDeltaX;
    state->lY = (LONG)s_mouseDeltaY;
    state->lZ = (LONG)s_mouseWheel;
    // the fractions stay for the next frame
    s_mouseDeltaX -= (float)state->lX;
    s_mouseDeltaY -= (float)state->lY;
    s_mouseWheel -= (float)state->lZ;

    // a press released within one pump still counts for a frame
    // sdl keeps a button down that was let go in another window, unfocused none are
    SDL_MouseButtonFlags buttons = WindowHasFocus() ? SDL_GetMouseState(NULL, NULL) | s_mouseButtonsPressed : 0;
    s_mouseButtonsPressed = 0;
    state->rgbButtons[0] = (buttons & SDL_BUTTON_LMASK) ? PAD_DI_BUTTON_DOWN : 0;
    state->rgbButtons[1] = (buttons & SDL_BUTTON_RMASK) ? PAD_DI_BUTTON_DOWN : 0;
    state->rgbButtons[2] = (buttons & SDL_BUTTON_MMASK) ? PAD_DI_BUTTON_DOWN : 0;
    state->rgbButtons[3] = (buttons & SDL_BUTTON_X1MASK) ? PAD_DI_BUTTON_DOWN : 0;
    state->rgbButtons[4] = (buttons & SDL_BUTTON_X2MASK) ? PAD_DI_BUTTON_DOWN : 0;

    return 0;
}

void DIReleaseMouse()
{
    if (PSGLOBAL(m_field1c))
    {
        PSGLOBAL(m_field1c) = NULL;
        s_mouseExclusive = FALSE;
        UpdateRelativeMouse();
    }
}

// closes the pads
void diRelease()
{
    for (unsigned int i = 0; i < 2; i++)
    {
        SDL_Gamepad** pad = PadSlot(i);
        if (*pad)
        {
            SDL_CloseGamepad(*pad);
            *pad = NULL;
        }
    }
}

// a pad into the first free of the two slots
static bool OpenPad(SDL_JoystickID id)
{
    for (unsigned int i = 0; i < 2; i++)
    {
        SDL_Gamepad** pad = PadSlot(i);
        if (*pad && SDL_GetGamepadID(*pad) == id)
            return false;
    }
    for (unsigned int i = 0; i < 2; i++)
    {
        SDL_Gamepad** pad = PadSlot(i);
        if (!*pad)
        {
            *pad = SDL_OpenGamepad(id);
            return *pad != NULL;
        }
    }
    return false;
}

// Defined here, ahead of init: the original has them at 747160 and 747170, among osw.cpp's own functions right ahead of
// init, where an inline's copy in the header would come out at the head of the object instead
CGamma::CGamma() {}

CGamma::~CGamma() {}

// deviation: the ramp is librw's curve over the finished frame, which also takes in a window, where the original's
// ramp only did in fullscreen. the desktop's ramp is never touched. the gl device has no such pass, so there m_field0
// stays 0, the original's own state for a device that can't take a ramp
void CGamma::init()
{
#ifdef RW_VULKAN
    m_field0 = 1;
#else
    m_field0 = 0;
#endif
    m_field4 = 0.5f;
    m_field8 = -1000.0f;
}

void CGamma::setGamma(float fGamma, bool bApply)
{
    fGamma *= 0.7f;

    if (!m_field0)
        return;
    if (fGamma != m_field8)
        m_field8 = fGamma;
    else if (!bApply)
        return;

    // each channel's ramp entry i is ((i + 1) / 256) ^ (1 - gamma + 0.2)
#ifdef RW_VULKAN
    rw::vk::setGamma(1.0f - fGamma + 0.2f);
#endif
}

char* getDvdGamePath()
{
    char root[5];
    char* result = NULL;

    PlatSuppressCriticalErrorBoxes(true);

    // the drive whose disc is the game's
    if (PlatFindCdromVolume("GTA_SAN_ANDREAS", root, sizeof(root)))
    {
        result = new char[strlen(root) + 33];
        strcpy(result, root);
    }

    return result;
}

CJoySticks::CJoySticks()
{
    for (int JoyNumber = 0; JoyNumber < 2; JoyNumber++)
    {
        ClearJoyInfo(JoyNumber);
    }
}

#if defined(_WIN32)
// optimisation: sdl lists a display's modes the first time they're asked for, close to a second on windows (a dxgi
// lookup per mode), the engine's open asks for the first display's. this thread asks for them as soon as sdl's video is
// up and the engine waits on it, nothing else reads the display's modes meanwhile
static SDL_Thread* s_displayModesThread;

static int SDLCALL ListDisplayModes(void*)
{
    int count;
    SDL_DisplayID* displays = SDL_GetDisplays(&count);

    if (displays && count > 0)
        SDL_free(SDL_GetFullscreenDisplayModes(displays[0], NULL));

    SDL_free(displays);
    return 0;
}
#endif

rw::bool32 psInitialize()
{
    uint32 platformId, majorVersion, minorVersion;
    PlatMemoryStatus memory;

    PsGlobal.lastMousePos.y = 0.0f;
    PsGlobal.lastMousePos.x = 0.0f;
    PsGlobal.fullScreen = FALSE;
    PsGlobal.m_field1c = NULL;
    PsGlobal.m_field20 = NULL;
    PsGlobal.m_field24 = NULL;
    RsGlobal.ps = &PsGlobal;

    // deviation: the window, input and timers are sdl's (the original's were win32 and directinput)
    SDL_SetMainReady();
#if defined(_WIN32)
    // the window class keeps the original's name (isAlreadyRunning finds the other copy by it) and its icon
    SDL_RegisterApp(AppClassName, 0, NULL); // sdl takes the exe's module for NULL
    SDL_SetHint(SDL_HINT_WINDOWS_INTRESOURCE_ICON, "100");
    SDL_SetHint(SDL_HINT_WINDOWS_INTRESOURCE_ICON_SMALL, "100");
#endif
    // letters keep their latin keycodes on other layouts (MapVirtualKey's), the french number row keeps its own
    SDL_SetHint(SDL_HINT_KEYCODE_OPTIONS, "latin_letters");
#if defined(_WIN32)
    // fullscreen goes away on focus loss as d3d9's exclusive mode did, sdl gives the desktop its mode back meanwhile
    SDL_SetHint(SDL_HINT_VIDEO_MINIMIZE_ON_FOCUS_LOSS, "1");
#else
    // fullscreen is the game's own, sdl mustn't minimize the window on focus loss for it
    SDL_SetHint(SDL_HINT_VIDEO_MINIMIZE_ON_FOCUS_LOSS, "0");
#endif
    if (!SDL_Init(SDL_INIT_VIDEO))
    {
        PlatMessageBox(RsGlobal.appName, SDL_GetError(), PLAT_MESSAGEBOX_ERROR);
        return FALSE;
    }

#if defined(_WIN32)
    s_displayModesThread = SDL_CreateThread(ListDisplayModes, "ListDisplayModes", NULL);
#endif

    if (!SDL_InitSubSystem(SDL_INIT_GAMEPAD))
    {
        PlatMessageBox(RsGlobal.appName, SDL_GetError(), PLAT_MESSAGEBOX_ERROR);
        return FALSE;
    }

    CFileMgr::Initialise();
    // mod loader: before the game loads anything, its files can come from the mods
    CModLoader::Init();
    InitUserDirectories();
    InitialiseLanguage();

    gGameState = GS_START_UP;

    // cpuid: the vendor (the feature bits the original read went unused)
    PlatGetCpuVendor(cpuVendor);

    windowsVersion = 0;

    PlatGetOsVersion(&platformId, &majorVersion, &minorVersion);

    if (platformId == PLAT_OS_WIN32_NT)
    {
        if (majorVersion == 4)
        {
            windowsVersion = 2;
        }
        else if (majorVersion == 5)
        {
            windowsVersion = 3;
        }
        else if (majorVersion > 5)
        {
            windowsVersion = 4;
        }
    }
    else if (platformId == PLAT_OS_WIN32_WINDOWS)
    {
        if (majorVersion > 4 || (majorVersion == 4 && minorVersion > 0))
        {
            windowsVersion = 1;
        }
        else
        {
            windowsVersion = 0;
        }
    }

    FrontEndMenuManager.LoadSettings();
    // extra graphics settings: extrasettings.ini, before the device needs them
    CExtraSettings::Load();

    DXVersion = GetDirectXVersion();

    if (windowsVersion == 0)
    {
        PlatMessageBox(TheText.Get("WIN_TTL"), TheText.Get("WIN_95"), PLAT_MESSAGEBOX_INFORMATION);
        return FALSE;
    }

    if (DXVersion < 0x900)
    {
        PlatMessageBox(TheText.Get("WIN_TTL"), TheText.Get("WIN_DX"), PLAT_MESSAGEBOX_INFORMATION);
        return FALSE;
    }

    PlatGetMemoryStatus(&memory);

    dwTotalPhysMemory = memory.totalPhys;
    dwAvailPhysMemory = memory.availPhys;
    dwTotalVirtualMemory = memory.totalVirtual;
    dwAvailVirtualMemory = memory.availVirtual;

    // deviation: no directsound check for a sound card (WIN_NSC), the audio's own start reports its failure

    TheText.Unload();

    return TRUE;
}

// the pads sdl has, into the two slots; 0 when the first is there, as the original's
long initPads()
{
    int count = 0;
    SDL_JoystickID* pads = SDL_GetGamepads(&count);

    for (int i = 0; pads && i < count; i++)
    {
        OpenPad(pads[i]);
    }
    SDL_free(pads);

    return PSGLOBAL(m_field20) ? 0 : 1;
}

// deviation: from sdl's key events in place of WM_KEYDOWN's virtual keys. The keypad's keys are always the keypad's, as
// the original gave them with num lock off too; the shifts go through gtaTranslateShiftKey
static bool gtaTranslateKey(RsKeyCodes* ck, SDL_Scancode scancode, SDL_Keycode key)
{
    *ck = rsNULL;

    switch (scancode)
    {
        case SDL_SCANCODE_LSHIFT:
        case SDL_SCANCODE_RSHIFT:
            if (windowsVersion == 1)
            {
                *ck = rsSHIFT;
            }

            break;

        case SDL_SCANCODE_RETURN:
            *ck = rsENTER;
            return true;

        case SDL_SCANCODE_KP_ENTER:
            *ck = rsNUMPAD_ENTER;
            return true;

        case SDL_SCANCODE_LCTRL:
            *ck = rsLCTRL;
            return true;

        case SDL_SCANCODE_RCTRL:
            *ck = rsRCTRL;
            return true;

        case SDL_SCANCODE_LALT:
            *ck = rsLALT;
            return true;

        case SDL_SCANCODE_RALT:
            *ck = rsRALT;
            return true;

        case SDL_SCANCODE_APPLICATION:
            *ck = rsRIGHT_CLICK_MENU;
            return true;

        case SDL_SCANCODE_PAUSE:
            *ck = rsPAUSE_BREAK;
            return true;

        case SDL_SCANCODE_CAPSLOCK:
            *ck = rsCAPSLK;
            return true;

        case SDL_SCANCODE_ESCAPE:
            *ck = rsESC;
            return true;

        case SDL_SCANCODE_PAGEUP:
            *ck = rsPGUP;
            return true;

        case SDL_SCANCODE_PAGEDOWN:
            *ck = rsPGDN;
            return true;

        case SDL_SCANCODE_END:
            *ck = rsEND;
            return true;

        case SDL_SCANCODE_HOME:
            *ck = rsHOME;
            return true;

        case SDL_SCANCODE_LEFT:
            *ck = rsLEFT;
            return true;

        case SDL_SCANCODE_UP:
            *ck = rsUP;
            return true;

        case SDL_SCANCODE_RIGHT:
            *ck = rsRIGHT;
            return true;

        case SDL_SCANCODE_DOWN:
            *ck = rsDOWN;
            return true;

        case SDL_SCANCODE_INSERT:
            *ck = rsINS;
            return true;

        case SDL_SCANCODE_DELETE:
            *ck = rsDEL;
            return true;

        case SDL_SCANCODE_LGUI:
            *ck = rsLEFT_WINDOW_KEY;
            return true;

        case SDL_SCANCODE_RGUI:
            *ck = rsRIGHT_WINDOW_KEY;
            return true;

        case SDL_SCANCODE_KP_0:
            *ck = rsNUMPAD_ZERO;
            return true;

        case SDL_SCANCODE_KP_1:
            *ck = rsNUMPAD_ONE;
            return true;

        case SDL_SCANCODE_KP_2:
            *ck = rsNUMPAD_TWO;
            return true;

        case SDL_SCANCODE_KP_3:
            *ck = rsNUMPAD_THREE;
            return true;

        case SDL_SCANCODE_KP_4:
            *ck = rsNUMPAD_FOUR;
            return true;

        case SDL_SCANCODE_KP_5:
            *ck = rsNUMPAD_FIVE;
            return true;

        case SDL_SCANCODE_KP_6:
            *ck = rsNUMPAD_SIX;
            return true;

        case SDL_SCANCODE_KP_7:
            *ck = rsNUMPAD_SEVEN;
            return true;

        case SDL_SCANCODE_KP_8:
            *ck = rsNUMPAD_EIGHT;
            return true;

        case SDL_SCANCODE_KP_9:
            *ck = rsNUMPAD_NINE;
            return true;

        case SDL_SCANCODE_KP_MULTIPLY:
            *ck = rsNUMPAD_STAR;
            return true;

        case SDL_SCANCODE_KP_DIVIDE:
            *ck = rsNUMPAD_FRW_SLASH;
            return true;

        case SDL_SCANCODE_KP_PLUS:
            *ck = rsNUMPAD_PLUS_SIGN;
            return true;

        case SDL_SCANCODE_KP_MINUS:
            *ck = rsNUMPAD_MINUS;
            return true;

        case SDL_SCANCODE_KP_PERIOD:
            *ck = rsNUMPAD_DOT;
            return true;

        case SDL_SCANCODE_F1:
            *ck = rsF1;
            return true;

        case SDL_SCANCODE_F2:
            *ck = rsF2;
            return true;

        case SDL_SCANCODE_F3:
            *ck = rsF3;
            return true;

        case SDL_SCANCODE_F4:
            *ck = rsF4;
            return true;

        case SDL_SCANCODE_F5:
            *ck = rsF5;
            return true;

        case SDL_SCANCODE_F6:
            *ck = rsF6;
            return true;

        case SDL_SCANCODE_F7:
            *ck = rsF7;
            return true;

        case SDL_SCANCODE_F8:
            *ck = rsF8;
            return true;

        case SDL_SCANCODE_F9:
            *ck = rsF9;
            return true;

        case SDL_SCANCODE_F10:
            *ck = rsF10;
            return true;

        case SDL_SCANCODE_F11:
            *ck = rsF11;
            return true;

        case SDL_SCANCODE_F12:
            *ck = rsF12;
            return true;

        case SDL_SCANCODE_NUMLOCKCLEAR:
            *ck = rsNUMLOCK;
            return true;

        case SDL_SCANCODE_SCROLLLOCK:
            *ck = rsSCROLL_LOCK;
            return true;

        case SDL_SCANCODE_BACKSPACE:
            *ck = rsBACKSP;
            return true;

        case SDL_SCANCODE_TAB:
            *ck = rsTAB;
            return true;

        default:
            // MapVirtualKey's character: the layout's unshifted one, letters in capitals
            if (key > 0 && key < 255)
            {
                if (key >= 'a' && key <= 'z')
                {
                    key -= 'a' - 'A';
                }

                *ck = (RsKeyCodes)key;
            }
    }

    if (*ck == rsNULL)
    {
        return false;
    }

    return true;
}

extern "C" void gtaTranslateShiftKey(RsKeyCodes* ck, int down)
{
    const bool* keys = SDL_GetKeyboardState(NULL);

    if (windowsVersion == 1)
    {
        return;
    }

    *ck = rsNULL;

    if (keys[SDL_SCANCODE_LSHIFT])
    {
        *ck = rsLSHIFT;
    }

    if (*ck != rsNULL)
    {
        RsKeyboardEventHandler(rsKEYDOWN, ck);
    }

    *ck = rsNULL;

    if (keys[SDL_SCANCODE_RSHIFT])
    {
        *ck = rsRSHIFT;
    }

    if (*ck != rsNULL)
    {
        RsKeyboardEventHandler(rsKEYDOWN, ck);
    }

    *ck = rsNULL;

    if (!keys[SDL_SCANCODE_LSHIFT])
    {
        *ck = rsLSHIFT;
    }

    if (*ck != rsNULL)
    {
        RsKeyboardEventHandler(rsKEYUP, ck);
    }

    *ck = rsNULL;

    if (!keys[SDL_SCANCODE_RSHIFT])
    {
        *ck = rsRSHIFT;
    }

    if (*ck != rsNULL)
    {
        RsKeyboardEventHandler(rsKEYUP, ck);
    }
}

// The window's events, which were MainWndProc's messages (its matching notes are in this file's history). sa-mp's gui
// still takes windows' messages, so the events it wants are handed to it as those (deviation: from sdl's events)

// the window was resized inside a drag of its frame
static rw::bool32 s_resizedInSizeMove;
// inside ProcessEvents' pump
static rw::bool32 s_inPump;

static bool SendGuiMessage(UINT message, WPARAM wParam, LPARAM lParam)
{
    return GuiWndProc((HWND)PSGLOBAL(m_field0), message, wParam, lParam);
}

// the MK_ flags of a mouse message
static WPARAM MouseMessageFlags()
{
    SDL_MouseButtonFlags buttons = SDL_GetMouseState(NULL, NULL);
    SDL_Keymod mod = SDL_GetModState();
    WPARAM flags = 0;

    if (buttons & SDL_BUTTON_LMASK)
        flags |= MK_LBUTTON;
    if (buttons & SDL_BUTTON_RMASK)
        flags |= MK_RBUTTON;
    if (buttons & SDL_BUTTON_MMASK)
        flags |= MK_MBUTTON;
    if (buttons & SDL_BUTTON_X1MASK)
        flags |= MK_XBUTTON1;
    if (buttons & SDL_BUTTON_X2MASK)
        flags |= MK_XBUTTON2;
    if (mod & SDL_KMOD_SHIFT)
        flags |= MK_SHIFT;
    if (mod & SDL_KMOD_CTRL)
        flags |= MK_CONTROL;
    return flags;
}

static LPARAM PointParam(float x, float y)
{
    return MAKELPARAM((short)x, (short)y);
}

// the client size into the camera, as WM_SIZE did
static void WindowSized(int width, int height)
{
    rw::Rect rect;

    rect.x = 0;
    rect.y = 0;
    rect.w = width;
    rect.h = height;

    if (bRWInitialised && rect.h > 0 && rect.w > 0 && !(SDL_GetWindowFlags(s_window) & SDL_WINDOW_MINIMIZED))
    {
        RsEventHandler(rsCAMERASIZE, &rect);

        // sa-mp: windowed, the post effects' buffers follow the client size (the fonts once the drag ends)
        // deviation: and fullscreen too, where a compositor can size the window after the mode change returned
        if (!s_toggling)
        {
            ScreenSizeChanged(!s_inSizeMove);
            if (s_inSizeMove)
                s_resizedInSizeMove = TRUE;
        }
    }
}

static bool s_keysDownInPump[SDL_SCANCODE_COUNT];
static RsKeyCodes s_deferredKeyUps[16];
static unsigned int s_deferredKeyUpCount;

// the game was told of the focus loss, and when the window lost it if not yet told (0 none)
static bool s_appInactive = true;
static Uint64 s_focusLostTicks;

static void WindowFocused(bool focused)
{
    s_appInactive = !focused;
    if (!focused)
    {
        // sa-mp: windowed lets go of the mouse
        if (IsWindowedMode())
        {
            ReleaseMouse();
            // the normal arrow over an unfocused window (WM_SETCURSOR's)
            SDL_ShowCursor();
        }
        // every sound goes silent while unfocused
        AEAudioMixer.SetMuted(true);
        // fullscreen stops the loop, so its sounds pause where they are. windowed runs on, and the next frame's
        // RescaleChannelVolumes would resume them, so it is only muted
        if (!s_soundsPaused && !RunsInBackground())
        {
            AudioEngine.PauseAllSounds();
            s_soundsPaused = TRUE;
        }
        ForegroundApp = FALSE;
        RsEventHandler(rsACTIVATE, (void*)FALSE);
        // fullscreen stops the loop, so the stream is silenced here (sa-mp's mutes it on its next foreground check)
        AudioStreamProcess();
    }
    else
    {
        if (s_soundsPaused)
        {
            AudioEngine.ResumeAllSounds();
            s_soundsPaused = FALSE;
        }
        AEAudioMixer.SetMuted(false);
        SDL_HideCursor();
        RsEventHandler(rsACTIVATE, (void*)TRUE);
        ForegroundApp = TRUE;
    }

    CPad::GetPad(0)->Clear(false, true);
    CPad::GetPad(1)->Clear(false, true);
    // what was held or moved when the focus went is dropped, so nothing stays pressed or keeps turning
    s_mouseDeltaX = 0.0f;
    s_mouseDeltaY = 0.0f;
    s_mouseWheel = 0.0f;
    s_mouseButtonsPressed = 0;
    s_deferredKeyUpCount = 0;

    UpdateRelativeMouse();
}

// a key into the gui, as WM_KEYDOWN/WM_KEYUP (WM_SYSKEY* with alt held) and the WM_CHAR TranslateMessage made of the
// control keys; true if the gui took the key
static bool KeyToGui(const SDL_KeyboardEvent& key)
{
    int vk = PlatScancodeToVirtualKey(key.scancode);
    bool alt = (key.mod & SDL_KMOD_ALT) != 0;
    bool ctrl = (key.mod & SDL_KMOD_CTRL) != 0;

    if (!vk)
        return false;

    LPARAM lParam = 1 | ((LPARAM)(key.raw & 0xff) << 16);
    if (PlatIsExtendedScancode(key.scancode))
        lParam |= 1 << 24;
    if (alt)
        lParam |= 1 << 29;
    if (key.repeat || !key.down)
        lParam |= 1 << 30;
    if (!key.down)
        lParam |= 1u << 31;

    bool system = (alt && !ctrl) || vk == VK_F10;
    UINT message = key.down ? (system ? WM_SYSKEYDOWN : WM_KEYDOWN) : (system ? WM_SYSKEYUP : WM_KEYUP);

    bool taken = SendGuiMessage(message, vk, lParam);

    // the characters text input doesn't give: enter, escape, backspace, tab and ctrl's letters. TranslateMessage made
    // them ahead of the key's message, whether the gui took the key or not
    if (key.down && !system && !(ctrl && alt))
    {
        WPARAM character = 0;

        if (vk == VK_RETURN)
            character = ctrl ? 10 : 13;
        else if (vk == VK_ESCAPE)
            character = 27;
        else if (vk == VK_BACK)
            character = 8;
        else if (vk == VK_TAB)
            character = 9;
        else if (ctrl && vk >= 'A' && vk <= 'Z')
            character = vk - 'A' + 1;

        if (character)
            SendGuiMessage(WM_CHAR, character, lParam);
    }

    return taken;
}

// the keys pressed in this pump, and the releases held for the next

static void HandleKey(const SDL_KeyboardEvent& key)
{
    int vk = PlatScancodeToVirtualKey(key.scancode);

    if (key.down && vk)
    {
        PlatNoteKeyPressed(vk);
        // the left and right ones as well, for GetAsyncKeyState's tests of them
        if (key.scancode == SDL_SCANCODE_LSHIFT)
            PlatNoteKeyPressed(VK_LSHIFT);
        else if (key.scancode == SDL_SCANCODE_RSHIFT)
            PlatNoteKeyPressed(VK_RSHIFT);
        else if (key.scancode == SDL_SCANCODE_LCTRL)
            PlatNoteKeyPressed(VK_LCONTROL);
        else if (key.scancode == SDL_SCANCODE_RCTRL)
            PlatNoteKeyPressed(VK_RCONTROL);
        else if (key.scancode == SDL_SCANCODE_LALT)
            PlatNoteKeyPressed(VK_LMENU);
        else if (key.scancode == SDL_SCANCODE_RALT)
            PlatNoteKeyPressed(VK_RMENU);
    }

    // sa-mp: alt+enter switches between fullscreen and windowed, ahead of everything else
    if (key.down && !key.repeat && key.scancode == SDL_SCANCODE_RETURN && (key.mod & SDL_KMOD_ALT))
    {
        ToggleWindowedMode();
        return;
    }

    // samp: chat, dialogs and other gui elements take keyboard input first
    if (KeyToGui(key))
        return;

    RsKeyCodes ck;

    if (gtaTranslateKey(&ck, key.scancode, key.key))
    {
        // deviation: a release in the pump of its press waits for the next one, so the game sees the press for a frame
        if (!key.down && s_keysDownInPump[key.scancode] && s_deferredKeyUpCount < SDL_arraysize(s_deferredKeyUps))
            s_deferredKeyUps[s_deferredKeyUpCount++] = ck;
        else
        {
            // pressed again in the pump, so the waiting release is dropped and the key stays held
            if (key.down)
            {
                unsigned int kept = 0;
                for (unsigned int i = 0; i < s_deferredKeyUpCount; i++)
                    if (s_deferredKeyUps[i] != ck)
                        s_deferredKeyUps[kept++] = s_deferredKeyUps[i];
                s_deferredKeyUpCount = kept;
            }
            RsKeyboardEventHandler(key.down ? rsKEYDOWN : rsKEYUP, &ck);
        }
        if (key.down)
            s_keysDownInPump[key.scancode] = true;
    }

    if (key.scancode == SDL_SCANCODE_LSHIFT || key.scancode == SDL_SCANCODE_RSHIFT)
    {
        gtaTranslateShiftKey(&ck, key.down);
    }
}

// typed text into the gui as utf-16 WM_CHARs (the gui works in unicode)
static void HandleText(const SDL_TextInputEvent& text)
{
    const char* input = text.text;
    size_t left = input ? strlen(input) : 0;

    while (left > 0)
    {
        Uint32 codepoint = SDL_StepUTF8(&input, &left);
        if (codepoint == 0)
            break;
        if (codepoint >= 0x10000)
        {
            codepoint -= 0x10000;
            SendGuiMessage(WM_CHAR, 0xD800 + (codepoint >> 10), 1);
            SendGuiMessage(WM_CHAR, 0xDC00 + (codepoint & 0x3FF), 1);
        }
        else
            SendGuiMessage(WM_CHAR, codepoint, 1);
    }
}

static void HandleMouseButton(const SDL_MouseButtonEvent& button)
{
    UINT message = 0;
    WPARAM extra = 0;

    switch (button.button)
    {
        case SDL_BUTTON_LEFT:
            // the second press of a double click, as a window class with CS_DBLCLKS sends it
            message = button.down ? (button.clicks == 2 ? WM_LBUTTONDBLCLK : WM_LBUTTONDOWN) : WM_LBUTTONUP;
            if (button.down)
                PlatNoteKeyPressed(VK_LBUTTON);
            break;
        case SDL_BUTTON_RIGHT:
            message = button.down ? WM_RBUTTONDOWN : WM_RBUTTONUP;
            if (button.down)
                PlatNoteKeyPressed(VK_RBUTTON);
            break;
        case SDL_BUTTON_MIDDLE:
            message = button.down ? WM_MBUTTONDOWN : WM_MBUTTONUP;
            if (button.down)
                PlatNoteKeyPressed(VK_MBUTTON);
            break;
        case SDL_BUTTON_X1:
            message = button.down ? WM_XBUTTONDOWN : WM_XBUTTONUP;
            extra = (WPARAM)XBUTTON1 << 16;
            if (button.down)
                PlatNoteKeyPressed(VK_XBUTTON1);
            break;
        case SDL_BUTTON_X2:
            message = button.down ? WM_XBUTTONDOWN : WM_XBUTTONUP;
            extra = (WPARAM)XBUTTON2 << 16;
            if (button.down)
                PlatNoteKeyPressed(VK_XBUTTON2);
            break;
    }

    if (button.down)
    {
        s_mouseButtonsPressed |= SDL_BUTTON_MASK(button.button);
        // a click in the client area takes the mouse
        if (s_awaitClientClick && IsCursorInClientArea())
        {
            s_awaitClientClick = FALSE;
            UpdateRelativeMouse();
        }
    }

    // the window keeps the mouse through a drag out of it (SetCapture's): sdl's auto capture does it
    if (message)
        SendGuiMessage(message, MouseMessageFlags() | extra, PointParam(button.x, button.y));
}

static void HandleMouseMotion(const SDL_MouseMotionEvent& motion)
{
#if defined(_WIN32)
    if (SDL_GetWindowRelativeMouseMode(s_window))
    {
        s_mouseDeltaX += motion.xrel;
        s_mouseDeltaY += motion.yrel;
    }
    else
    {
        s_mouseDeltaX += motion.x - s_cursorX;
        s_mouseDeltaY += motion.y - s_cursorY;
    }
#else
    // deviation: sdl's own movement, which skips warps however late their motion comes; the first one after the
    // relative mode is taken is dropped, as x11 (xwayland) gives it the jump from wherever the pointer last was
    if (s_dropNextMotion)
        s_dropNextMotion = FALSE;
    else
    {
        s_mouseDeltaX += motion.xrel;
        s_mouseDeltaY += motion.yrel;
    }
#endif
    s_cursorX = motion.x;
    s_cursorY = motion.y;

    if (SDL_GetWindowRelativeMouseMode(s_window))
        return;

    LPARAM point = PointParam(motion.x, motion.y);

    if (SendGuiMessage(WM_MOUSEMOVE, MouseMessageFlags(), point))
        return;

    FrontEndMenuManager.WinMousePosX = (short)LOWORD(point);
    FrontEndMenuManager.WinMousePosY = (short)HIWORD(point);
}

static void HandleMouseWheel(const SDL_MouseWheelEvent& wheel)
{
    float y = wheel.direction == SDL_MOUSEWHEEL_FLIPPED ? -wheel.y : wheel.y;
    short delta = (short)(y * WHEEL_DELTA);

    s_mouseWheel += y * WHEEL_DELTA;

    // WM_MOUSEWHEEL's point is on the screen
    float x = 0.0f, cursorY = 0.0f;
    SDL_GetGlobalMouseState(&x, &cursorY);
    SendGuiMessage(WM_MOUSEWHEEL, MAKEWPARAM(MouseMessageFlags(), delta), PointParam(x, cursorY));
}

static void FillPadInfo();

#pragma todo("WM_DEVICECHANGE: the dvd's removal and return (the original paused on a missing disc) has no sdl event")

// the imgui menu was open after the last pump
static bool s_menuWasOpen;

// the imgui menu opened or closed: what the game held is let go, and the cursor is free while it's open
static void MenuToggled()
{
    s_menuWasOpen = CImGuiMenu::IsOpen();
    PlatSetKeysBlocked(s_menuWasOpen);

    CPad::GetPad(0)->Clear(false, true);
    CPad::GetPad(1)->Clear(false, true);
    s_mouseDeltaX = 0.0f;
    s_mouseDeltaY = 0.0f;
    s_mouseWheel = 0.0f;
    s_mouseButtonsPressed = 0;
    s_deferredKeyUpCount = 0;

    if (WindowHasFocus())
    {
        if (s_menuWasOpen)
            SDL_ShowCursor();
        else
            SDL_HideCursor();
    }
    UpdateRelativeMouse();
}

static void HandleEvent(const SDL_Event& event)
{
    // the imgui menu's key, and while it's open the keyboard and the mouse, go to it ahead of sa-mp's gui and the game
    if (CImGuiMenu::ProcessEvent(event))
        return;

    switch (event.type)
    {
        case SDL_EVENT_QUIT:
        case SDL_EVENT_WINDOW_CLOSE_REQUESTED:
            // WM_CLOSE's
            SaveWindowedRect();
            ReleaseMouse();
            diRelease();
            RsGlobal.quit = TRUE;
            break;

        case SDL_EVENT_WINDOW_PIXEL_SIZE_CHANGED:
            // sized in a drag it was already taken by the watch
            if (!s_inSizeMove)
                WindowSized(event.window.data1, event.window.data2);
            break;

        case SDL_EVENT_WINDOW_FOCUS_GAINED:
            SendGuiMessage(WM_ACTIVATE, WA_ACTIVE, 0);
            SendGuiMessage(WM_ACTIVATEAPP, TRUE, 0);
            SendGuiMessage(WM_SETFOCUS, 0, 0);
            s_focusLostTicks = 0;
#if !defined(_WIN32)
            // a click on the frame (no size move callback here) mustn't grab the mouse
            s_awaitClientClick = !IsCursorInClientArea();
#endif
            if (s_appInactive)
                WindowFocused(true);
            else
                UpdateRelativeMouse();
            break;

        case SDL_EVENT_WINDOW_FOCUS_LOST:
            SendGuiMessage(WM_ACTIVATE, WA_INACTIVE, 0);
            SendGuiMessage(WM_ACTIVATEAPP, FALSE, 0);
            SendGuiMessage(WM_KILLFOCUS, 0, 0);
#if defined(_WIN32)
            WindowFocused(false);
#else
            // deviation: the game is told only if the focus stays lost, as grabs make it flap on x11 and wayland
            s_focusLostTicks = SDL_GetTicks() | 1;
            s_awaitClientClick = FALSE;
            UpdateRelativeMouse();
#endif
            break;

        case SDL_EVENT_KEY_DOWN:
        case SDL_EVENT_KEY_UP:
            HandleKey(event.key);
            break;

        case SDL_EVENT_TEXT_INPUT:
            HandleText(event.text);
            break;

#if !defined(_WIN32)
        case SDL_EVENT_TEXT_EDITING:
            InputImeEditing(event.edit.text, event.edit.start, event.edit.length);
            break;

        case SDL_EVENT_TEXT_EDITING_CANDIDATES:
            InputImeCandidates(event.edit_candidates.candidates, event.edit_candidates.num_candidates, event.edit_candidates.selected_candidate,
                               event.edit_candidates.horizontal);
            break;

#endif

        // the input language changed: sdl takes WM_INPUTLANGCHANGE, so the ime box learns it from here
        case SDL_EVENT_KEYMAP_CHANGED:
#if defined(_WIN32)
            SendGuiMessage(WM_INPUTLANGCHANGE, 0, (LPARAM)GetKeyboardLayout(0));
#else
            InputImeKeymapChanged();
#endif
            break;

        case SDL_EVENT_MOUSE_MOTION:
            HandleMouseMotion(event.motion);
            break;

        case SDL_EVENT_MOUSE_BUTTON_DOWN:
        case SDL_EVENT_MOUSE_BUTTON_UP:
            HandleMouseButton(event.button);
            break;

        case SDL_EVENT_MOUSE_WHEEL:
            HandleMouseWheel(event.wheel);
            break;

        case SDL_EVENT_GAMEPAD_ADDED:
            // deviation: a pad plugged in while the game runs is taken too, directinput's were only enumerated at start
            if (OpenPad(event.gdevice.which))
                FillPadInfo();
            break;

        case SDL_EVENT_GAMEPAD_REMOVED:
            for (unsigned int i = 0; i < 2; i++)
            {
                SDL_Gamepad** pad = PadSlot(i);
                if (*pad && SDL_GetGamepadID(*pad) == event.gdevice.which)
                {
                    SDL_CloseGamepad(*pad);
                    *pad = NULL;
                    AllValidWinJoys.ClearJoyInfo(i);
                }
            }
            break;
    }
}

// windows runs a drag of the frame in a modal loop of its own, which the pump doesn't come back from until the drag ends
// (WM_ENTERSIZEMOVE's)
static void SizeMoveStarted()
{
    s_inSizeMove = TRUE;
    s_resizedInSizeMove = FALSE;
    UpdateRelativeMouse();
}

// inside the drag sdl sends the window's expose on a timer: the game (and the netcode) keeps running on it, as the
// original's WM_TIMER did
static bool SDLCALL EventWatch(void* userdata, SDL_Event* event)
{
    if (!s_inPump || !s_inSizeMove || !s_window || event->window.windowID != SDL_GetWindowID(s_window))
        return true;

    if (event->type == SDL_EVENT_WINDOW_PIXEL_SIZE_CHANGED)
        WindowSized(event->window.data1, event->window.data2);
    else if (event->type == SDL_EVENT_WINDOW_EXPOSED && bRWInitialised && gGameState == GS_PLAYING_GAME)
        RsEventHandler(rsIDLE, (void*)TRUE);
    return true;
}

static void ProcessEvents()
{
    SDL_Event event;

    for (unsigned int i = 0; i < s_deferredKeyUpCount; i++)
        RsKeyboardEventHandler(rsKEYUP, &s_deferredKeyUps[i]);
    s_deferredKeyUpCount = 0;
    SDL_zeroa(s_keysDownInPump);

    s_inPump = TRUE;
    while (SDL_PollEvent(&event))
    {
        s_inPump = FALSE;
        HandleEvent(event);
        s_inPump = TRUE;
    }
    s_inPump = FALSE;

    // its key, esc or its window's close button
    if (CImGuiMenu::IsOpen() != s_menuWasOpen)
        MenuToggled();

    if (s_focusLostTicks && SDL_GetTicks() - s_focusLostTicks >= 150)
    {
        s_focusLostTicks = 0;
        if (!WindowHasFocus())
            WindowFocused(false);
    }

    // the drag ended (WM_EXITSIZEMOVE's)
    if (s_inSizeMove)
    {
        s_inSizeMove = FALSE;
        if (IsWindowedMode() && bRWInitialised)
        {
            if (s_resizedInSizeMove)
                ScreenSizeChanged(TRUE);
            SaveWindowedRect();
        }
        s_resizedInSizeMove = FALSE;
        UpdateRelativeMouse();
    }
}

// the open pads' details into AllValidWinJoys
static void FillPadInfo()
{
    for (unsigned int i = 0; i < 2; i++)
    {
        SDL_Gamepad* pad = *PadSlot(i);

        AllValidWinJoys.ClearJoyInfo(i);
        if (!pad)
            continue;
        AllValidWinJoys.JoyStickNum[i].bJoyAttachedToPort = true;
        // diPadSetRanges': sdl's pads have both right stick axes
        AllValidWinJoys.JoyStickNum[i].bZAxisPresent = true;
        AllValidWinJoys.JoyStickNum[i].bZRotPresent = true;
        AllValidWinJoys.JoyStickNum[i].wVendorID = SDL_GetGamepadVendor(pad);
        AllValidWinJoys.JoyStickNum[i].wProductID = SDL_GetGamepadProduct(pad);
    }
    ControlsManager.m_bJoyJustInitialised = true;
}

int OswPadButtonCount()
{
    // ReadPadState's layout
    return 14;
}

// The loop is a while: as a for, initPads inlines (weighted=61 against inlT=74, and 84 after a while), where the
// original calls it
void diPadInit()
{
    // Accepted as the original's: class P1, maintainer 2026-11-20 on #3296 (was FAKEMATCH #1803). PC-only code (no
    // Android text, rows or DWARF); the while is plain, and the for inlines initPads, where the original calls it
    int i = 0;
    while (i < 2)
    {
        AllValidWinJoys.ClearJoyInfo(i);
        i++;
    }

    initPads();

    if (PSGLOBAL(m_field20))
    {
        SDL_Gamepad* pad = (SDL_Gamepad*)PSGLOBAL(m_field20);

        AllValidWinJoys.JoyStickNum[0].bJoyAttachedToPort = true;
        // diPadSetRanges': sdl's pads have both right stick axes
        AllValidWinJoys.JoyStickNum[0].bZAxisPresent = true;
        AllValidWinJoys.JoyStickNum[0].bZRotPresent = true;
        AllValidWinJoys.JoyStickNum[0].wVendorID = SDL_GetGamepadVendor(pad);
        AllValidWinJoys.JoyStickNum[0].wProductID = SDL_GetGamepadProduct(pad);

        ControlsManager.InitDefaultControlConfigJoyPad(32);
    }

    if (PSGLOBAL(m_field24))
    {
        SDL_Gamepad* pad = (SDL_Gamepad*)PSGLOBAL(m_field24);

        AllValidWinJoys.JoyStickNum[1].bZAxisPresent = true;
        AllValidWinJoys.JoyStickNum[1].bZRotPresent = true;
        AllValidWinJoys.JoyStickNum[1].wVendorID = SDL_GetGamepadVendor(pad);
        AllValidWinJoys.JoyStickNum[1].wProductID = SDL_GetGamepadProduct(pad);
        AllValidWinJoys.JoyStickNum[1].bJoyAttachedToPort = true;
    }
}

// the cursor for the gui and the menu, in client coordinates
void OswWarpMouse(float x, float y)
{
    WarpMouse(x, y);
}

void OswReleaseMouse()
{
    ReleaseMouse();
}

// the frame limiter's cap in fps, 0 for none: the menu's sa-mp /fpslimit (RsGlobal.maxFPS), off is uncapped. the menu
// runs at the refresh rate at most, windowed in the background at 60, except when profiled
static float GetFrameLimit()
{
    float fps = 0.0f;
    if (FrontEndMenuManager.m_PrefsFrameLimiter == FRAME_LIMITER_FPSLIMIT)
        fps = (float)RsGlobal.maxFPS;
    if (FrontEndMenuManager.IsField5cSet())
    {
        float refresh = GetDisplayRefreshRate();
        if (refresh > 0.0f && (fps <= 0.0f || fps > refresh))
            fps = refresh;
    }
#ifndef TRACY_ENABLE
    if (IsWindowedMode() && !WindowHasFocus() && (fps <= 0.0f || fps > 60.0f))
        fps = 60.0f;
#endif
    return fps;
}

// nvidia reflex: its sleep starts the frame, before the frame's input is pumped, and keeps to the frame limiter's cap
// in place of the limiter. false if it didn't sleep, the limiter goes on as without it
static bool ReflexSleep()
{
#ifdef RW_VULKAN
    int32 mode = CExtraSettings::Get(EXTRA_SETTING_REFLEX);
    float fps = GetFrameLimit();
    rw::vk::setReflexMode(mode, fps > 0.0f ? (uint32)(1000000.0f / fps) : 0);
    return mode != rw::vk::REFLEX_OFF && rw::vk::reflexSleep();
#else
    return false;
#endif
}

// What isn't the obvious text here (ch2, 2026-11-13): InitApplication takes the instance in esi (see there), which put
// instance, argc, the loop counters, the constant 1 and SystemParametersInfoA in the original's registers; `rect` is
// scoped to its block (it shares its slot with GetMouseSetUp's result: the frame was 0x10 bigger); the two early tests
// are two ifs (the first return then pops ebx alone, ahead of the other pushes); the command line is in a local
// (GetCommandLineA is called before &argc is pushed); and GetAltJustDown/GetTabJustDown return bool (`test al, al`).
// The original calls SetWindowLongA in two places sharing one SetWindowPos call, as the if/else below gives.
#if defined(_WIN32)
int WINAPI WinMain(HINSTANCE instance, HINSTANCE prevInstance, LPSTR cmdLine, int cmdShow)
#else
// WinMain off windows (main is below): no instance, the command line is main's arguments
static int GameMain(void* instance)
#endif
{
    int argc;
    char** argv;
    rw::V2d pos;
    int i;

    PlatClearForegroundLockTimeout();
    // 1ms sleeps for the frame limiter: sdl holds the 1ms timer period from its start


    if (isAlreadyRunning())
    {
        return FALSE;
    }

    if (RsEventHandler(rsINITIALIZE, NULL) == rsEVENTERROR)
    {
        return FALSE;
    }

    const char* commandLine = PlatGetCommandLine();

    argv = CommandLineToArgv(commandLine, &argc);

    for (i = 1; i < argc; i++)
    {
        if (strcmp(argv[i], "-w") == 0)
            s_bStartWindowed = TRUE;
    }

    for (i = 1; i < argc; i++)
    {
        RsEventHandler(rsPREINITCOMMANDLINE, argv[i]);
    }

    if (NetIsNetworkLaunch() && !NetCheckClientFiles())
        return FALSE;

    // sa-mp's dllmain loads samp.saa before the game starts, its files come ahead of the disk's from then on.
    // deviation: a message and out where the original stopped at a breakpoint (int 3)
    if (NetIsNetworkLaunch() && !ArchiveLoad())
    {
        PlatMessageBox("SA-MP", "samp.saa couldn't be loaded.", PLAT_MESSAGEBOX_ERROR);
        return FALSE;
    }

    PSGLOBAL(m_field0) = InitInstance(instance);

    if (!PSGLOBAL(m_field0))
    {
        return FALSE;
    }

    PSGLOBAL(m_field4) = instance;

    ControlsManager.MakeControllerActionsBlank();
    ControlsManager.InitDefaultControlConfiguration();

    DInput_InitMouseDevice(false);
    diPadInit();
    PlatSetSizeMoveCallback(SizeMoveStarted);
    SDL_AddEventWatch(EventWatch, NULL);
    // the gui's typing: sdl's text input, on for as long as the game runs as TranslateMessage's WM_CHARs were
    SDL_StartTextInput(s_window);

    ControlsManager.InitDefaultControlConfigMouse(MousePointerStateHelper.GetMouseSetUp(), FrontEndMenuManager.m_ControlMethod == CONTROL_METHOD_MOUSE_KEYBOARD);


#if defined(_WIN32)
    SDL_WaitThread(s_displayModesThread, NULL);
    s_displayModesThread = NULL;
#endif
    if (!RsEventHandler(rsRWINITIALIZE, PSGLOBAL(m_field0)))
    {
        SDL_DestroyWindow(s_window);
        s_window = NULL;
        RsEventHandler(rsTERMINATE, NULL);
        return FALSE;
    }

    CImGuiMenu::Init(s_window);

    // WS_POPUP's
    if (!bMultipleMonitors || PSGLOBAL(fullScreen))
    {
        SDL_SetWindowBordered(s_window, false);
        SDL_SetWindowResizable(s_window, false);
    }
    // the exclusive mode RwD3D9's device creation took, which the gl3 device leaves to the window
    // with -w or under a debugger the game goes windowed right away, the latter so a crash leaves the debugger reachable
    rw::bool32 bStartWindowed = IsUnderDebugger() || s_bStartWindowed;

    // optimisation: a windowed start leaves the window hidden and out of fullscreen until the toggle below shows it
    // windowed, the display's mode change there and back took near a second
    if (PSGLOBAL(fullScreen) && !bStartWindowed)
        ApplyVideoMode(GcurSelVM);

    for (i = 1; i < argc; i++)
    {
        RsEventHandler(rsCOMMANDLINE, argv[i]);
    }

    {
        rw::Rect rect;

        rect.x = 0;
        rect.y = 0;
        rect.w = RsGlobal.screenWidth;
        rect.h = RsGlobal.screenHeight;

        RsEventHandler(rsCAMERASIZE, &rect);
    }

    // the screen saver, the monitor's power saving and the sticky keys hotkey off while the game runs
    PlatDisableSystemSettings();

    if (!bStartWindowed)
        SDL_ShowWindow(s_window);
    SDL_HideCursor();

    CFileMgr::SetDirMyDocuments();

    s_native file = CFileMgr::OpenFile("gta_sa.set", "rb");

    if (file)
    {
        if (!ControlsManager.LoadSettings(file))
        {
            ControlsManager.ReinitControls();
        }

        CFileMgr::CloseFile(file);
    }

    CFileMgr::SetDir("");

    if (s_bSaveDialogMode)
        FrontEndMenuManager.SaveSettings();

    PlatSuppressCriticalErrorBoxes(true);

    pos.x = RsGlobal.screenWidth * 0.5f;
    pos.y = RsGlobal.screenHeight * 0.5f;

    bRWInitialised = TRUE;

    RsMouseSetPos(&pos);

    GammaTable.init();

    // boot goes straight from engine init to the world, no frontend or restart
    while (!RsGlobal.quit)
    {
        if (bStartWindowed && bRWInitialised && Scene.camera)
        {
            bStartWindowed = FALSE;
            if (!IsWindowedMode())
                ToggleWindowedMode();
            // no windowed mode to go to: the fullscreen start the toggle skipped
            if (!IsWindowedMode())
            {
                ApplyVideoMode(GcurSelVM);
                SDL_ShowWindow(s_window);
            }
        }

        // nvidia reflex: the playing game's frame waits before its events are pumped. the menu's and the background's
        // frames are the limiter's: the driver doesn't hold the menu to the cap, nor wake the background in time
        bool bReflexPaced = bRWInitialised && gGameState == GS_PLAYING_GAME && ForegroundApp &&
                            !FrontEndMenuManager.IsField5cSet() && ReflexSleep();

        ProcessEvents();
        if (RsGlobal.quit)
        {
            break;
        }
        // sa-mp's window mode patches ForegroundApp's clear out (windowmode.cpp SetKeepRunning), fullscreen still stops
        else if (ForegroundApp || RunsInBackground())
        {
            switch (gGameState)
            {
                case GS_START_UP:
                    // sa-mp: remove startup movies and logo playback
                    gGameState = GS_INIT_ONCE;
                    break;

                case GS_INIT_ONCE:
                    // sa-mp: no loading title during startup
                    if (!CGame::InitialiseEssentialsAfterRW())
                    {
                        RsGlobal.quit = TRUE;
                    }

                    CGame::InitialiseCoreDataAfterRW();

                    isAnisotropySupported();

                    FrontEndMenuManager.m_field33 = false;
                    FrontEndMenuManager.m_field5c = false;
                    FrontEndMenuManager.DoSettingsBeforeStartingAGame();

                    CPad::StopPadsShaking();
                    CTimer::Stop();

                    gGameState = GS_INIT_PLAYING_GAME;
                    break;

                case GS_INIT_PLAYING_GAME:
                    // sa-mp: show title only for game load; disable loading music
                    CLoadingScreen::Init(false, false);
                    CLoadingScreen::DoPCTitleFadeIn();
                    InitialiseGame();
                    gGameState = GS_PLAYING_GAME;
                    AudioEngine.InitialisePostLoading();
                    break;

                case GS_PLAYING_GAME:
                {
                    // since the last frame began, on a clock of its own: the game's stands still in the menu, which
                    // ran it uncapped
                    static uint64 s_frameStartNs;
                    uint64 nowNs = SDL_GetTicksNS();
                    float ms = (float)(nowNs - s_frameStartNs) / 1000000.0f;

                    if (bRWInitialised)
                    {
                        // the menu frame limiter, reflex's sleep caps instead when it paced the frame
                        float fps = bReflexPaced ? 0.0f : GetFrameLimit();
                        float period = fps > 0.0f ? 1000.0f / fps : 0.0f;
                        if (period <= ms)
                        {
                            s_frameStartNs = nowNs;
                            RsEventHandler(rsIDLE, (void*)TRUE);
                            // frames that don't centre the cursor (menu, chat, dialogs) let it go
                            // deviation: only after a few, so a single one doesn't drop and retake the grab
                            s_framesNotCentred = s_mouseCentred ? 0 : s_framesNotCentred + 1;
#if defined(_WIN32)
                            if (s_mouseClipped && s_framesNotCentred >= 1)
#else
                            if (s_mouseClipped && s_framesNotCentred >= 3)
#endif
                            {
                                ReleaseMouse();
                                s_mouseClipped = FALSE;
                            }
                            s_mouseCentred = FALSE;
                        }
                        // deviation: wait out the rest of the period instead of spinning the last ms
                        else
                            PlatSleepPrecise((uint64_t)((period - ms) * 1000000.0f));
                    }

                    break;
                }
            }

            if (!bWindowActive)
            {
                bWindowActive = TRUE;
            }
        }
        else
        {
            if (bWindowActive == TRUE)
            {
                bWindowActive = FALSE;
            }

            PlatSleep(100);
        }
    }

    bRWInitialised = FALSE;

    FrontEndMenuManager.UnloadTextures();

    if (gGameState == GS_PLAYING_GAME)
    {
        CGame::Shutdown();
    }

    AudioEngine.Shutdown();
    FreeVideoModeList();
    CImGuiMenu::Shutdown();
    RsEventHandler(rsRWTERMINATE, NULL);
    SDL_DestroyWindow(s_window);
    s_window = NULL;
    RsEventHandler(rsTERMINATE, NULL);
    free(argv);
    SDL_ShowCursor();
    PlatRestoreSystemSettings();
    CModLoader::Shutdown(); // mod loader
    CMemoryMgr::Shutdown();
    PlatSuppressCriticalErrorBoxes(false);
    SDL_Quit();
#if defined(_WIN32)
    SDL_UnregisterApp();
#endif

    return 0;
}

#if !defined(_WIN32)
int main(int argc, char** argv)
{
    PlatSetCommandLine(argc, argv);
    return GameMain(NULL);
}
#endif
