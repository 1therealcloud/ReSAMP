#include <windows.h>

#include <ddraw.h>
#include <rwcore.h>
#include <rwplcore.h>

#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
// Direct3D 9 (the DirectX 9.0b SDK's)
#include <SDL3/SDL.h>
#include <d3d9.h>
// WinMain is the game's own, sdl only registers the window class
#define SDL_MAIN_HANDLED
#include <SDL3/SDL_main.h>

// the original's file works out Camera.h and handlingMgr.h's constants at startup (855f00-855fa0, #383); Camera.h first
// for MIN_HORIZONTAL_ACCEL's place among them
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
#include "../Audio/AudioEngine.h"
#include "../Core/FileMgr.h"
#include "../Core/Game.h"
#include "../FrontEnd/Frontend.h"
#include "../FrontEnd/loadingscreen.h"
#include "../GUI/gui.h"
#include "../GUI/screenshot.h"
#include "../Network/netgame.h"
#include "../Peds/Ped.h"
#include "../Renderer/PostEffects.h"
#include "../RwStuff/MemoryMgr.h"
#include "../RwStuff/setup.h"
#include "../Text/text.h"
#include "../platform/platform.h"

// The file's .bss (c8cf68-c92164). Under the precompiled header its plain globals come out in the reverse of the order
// they're first touched, so they're defined here, ahead of the code, from the original's last (c92118) to its first
// (c8cf68); the header constants, gamma and AllValidWinJoys follow them
RwBool bMultipleMonitors; // real name unknown: named from its use in psSelectDevice (was unk_c92118)
RwUInt32 dwTimeStampLow;  // real name unknown: named from its use in psSelectDevice (was unk_c92108)
RwUInt32 dwTimeStampHigh; // real name unknown: named from its use in psSelectDevice (was unk_c92104)
static RwBool multiMonitor;
// Android has these as GsubSysInfo, GnumSubSystems (not a monitor count, in spite of its label) and GcurSel
RwInt32 uiAdapter;
RwInt32 monitorCount;
// real name unknown: named from its use in WinMain's message loop and isForegroundWindow (was unk_c920ec)
RwBool bWindowActive;
RwBool bRWInitialised;
extern "C"
{
    char** arrayOfVideomode;
}
bool bGammaSaved; // real name unknown: named from its use in CGamma::setGamma (was unk_c920c8)
// libGTASA's int PC_Scratch[16384] (osw.cpp:142); PC's is 16384 bytes (c8e0c8-c920c8, MemoryMgr's scratch heap over it
// is that long), so 4096 ints. The bytes can't tell this from a byte array of 16384: Android's indices at four sites
// (Renderer's &PC_Scratch[24] and [8192], ClothesBuilder's [1024], entryexits' [256]) are PC's uint8 offsets, as a byte
// array with Android's text gives, while CollisionPlugin reads PC_Scratch[0] and [8] as ints (aud19)
int32 PC_Scratch[4096];
extern "C"
{
    D3DGAMMARAMP gammaTable;
    D3DGAMMARAMP savedGamma;
}
uint32 gGameState;
RwSubSystemInfo subsystemInfo[16];
float padY1;
float padX1;
float padY2;
float padX2;
psGlobalType PsGlobal;
#if defined(GTA_PORT)
// MEMORYSTATUS's fields are SIZE_T, which a 64-bit build has 64 bits wide (#4471)
SIZE_T dwAvailVirtualMemory;
SIZE_T dwTotalVirtualMemory;
SIZE_T dwAvailPhysMemory;
SIZE_T dwTotalPhysMemory;
#else
uint32 dwAvailVirtualMemory;
uint32 dwTotalVirtualMemory;
uint32 dwAvailPhysMemory;
uint32 dwTotalPhysMemory;
#endif
extern "C"
{
    uint32 DXVersion;
}
int windowsVersion;

// osw.cpp's .data (8d6214-8d624c), in the original's order
int nCodeCheckEnabled = 32; // real name unknown: named from its use in CheckCodeSum (was unk_8d6214)
RwBool ForegroundApp = TRUE;
static RwInt32 GcurSelVM = -1;
static RwBool s_bSaveDialogMode; // the device dialog chose a new mode
extern "C" char* AppClassName = "Grand theft auto San Andreas";
RwMemoryFunctions memFuncs = {CMemoryMgr::Malloc, CMemoryMgr::Free, CMemoryMgr::Realloc, CMemoryMgr::Calloc};
// real name unknown: named from GetCPUVendor, which cpuid fills (was cpuVendor)
extern "C" char cpuVendor[16] = "UnknownVendr";
RwInt32 nVideoModeListSubSystem = -1; // real name unknown: named from its use in FreeVideoModeList (was unk_8d6248)

// the sdl window; PSGLOBAL(m_field0) keeps its win32 handle for renderware's d3d9 driver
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

CGamma gamma;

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

HKEY OpenSettingsRegistryKey() // real name unknown: named from what it does (PC only) (was sub_744DF0)
{
    HKEY game = NULL;
    HKEY software = NULL;
    HKEY company = NULL;
    DWORD disposition;

    if (RegOpenKeyExA(HKEY_CURRENT_USER, "SOFTWARE", 0, KEY_READ | KEY_WRITE, &software) == ERROR_SUCCESS &&
        RegCreateKeyExA(software, "Rockstar North Ltd", 0, NULL, 0, KEY_READ | KEY_WRITE, NULL, &company, &disposition) == ERROR_SUCCESS)
    {
        RegCreateKeyExA(company, "GTA:San Andreas", 0, NULL, 0, KEY_READ | KEY_WRITE, NULL, &game, &disposition);
    }

    if (software)
    {
        RegCloseKey(software);
    }

    if (company)
    {
        RegCloseKey(company);
    }

    return game;
}

// real name unknown: named from what it does (PC only) (was sub_744EA0)
LONG ReadRegistryValue(const char* name, void* data, DWORD* type, DWORD size)
{
    HKEY key = OpenSettingsRegistryKey();

    if (key)
    {
        LONG result = RegQueryValueExA(key, name, NULL, type, (LPBYTE)data, &size);

        RegCloseKey(key);

        return result;
    }

    return -1;
}

// real name unknown: named from what it does (PC only) (was sub_744EE0)
LONG WriteRegistryString(const char* name, const char* value)
{
    HKEY key = OpenSettingsRegistryKey();

    if (key)
    {
        LONG result = RegSetValueExA(key, name, 0, REG_SZ, (const uint8*)value, (uint32)strlen(value) + 1);

        RegCloseKey(key);

        return result;
    }

    return -1;
}

// real name unknown: named from what it does (PC only) (was sub_744F30)
LONG WriteRegistryDword(const char* name, uint32 value)
{
    HKEY key = OpenSettingsRegistryKey();

    if (key)
    {
        LONG result = RegSetValueExA(key, name, 0, REG_DWORD, (const uint8*)&value, sizeof(value));

        RegCloseKey(key);

        return result;
    }

    return -1;
}

char* InitUserDirectories()
{
    // the original has these after the file's .bss, each 8-aligned, as a function's statics are
    static char gUserTracksDir[256]; // real name unknown: named from its use here (was unk_c92168)
    static char gGalleryDir[256];    // real name unknown: named from its use here (was unk_c92268)
    static char gUserFilesDir[256];  // real name unknown: named from its use here (was unk_c92368)
    // deviation: the documents folder from sdl, the original read the shell folders' registry key
    if (PlatGetDocumentsDirectory(gUserFilesDir, sizeof(gUserFilesDir) - 32))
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

void psWindowSetText(const RwChar* text)
{
    char title[256];

    PlatConvert(PlatGetSystemCharset(), "UTF-8", text, title, sizeof(title));
    SDL_SetWindowTitle(s_window, title);
}

void psErrorMessage(const RwChar* message)
{
    PlatMessageBox(RsGlobal.appName, message, PLAT_MESSAGEBOX_ERROR);
}

void psWarningMessage(const RwChar* message)
{
    PlatMessageBox(RsGlobal.appName, message, PLAT_MESSAGEBOX_WARNING);
}

RwBool psCameraBeginUpdate(RwCamera* pCamera)
{
    if (!RwCameraBeginUpdate(Scene.camera))
    {
        RsEventHandler(rsACTIVATE, (void*)FALSE);

        return FALSE;
    }

    return TRUE;
}

void psCameraShowRaster(RwCamera* camera)
{
    // sa-mp takes the f8 screenshot at the start of Present
    ClientProcessScreenshot();
    // no vsync, the frame limiter caps by time
    RwCameraShowRaster(camera, PSGLOBAL(m_field0), 0);
}

RwUInt32 psTimer()
{
    // deviation: sdl's millisecond clock in place of timeGetTime (sdl holds the 1ms timer period itself)
    return (RwUInt32)PlatGetTicks();
}

// here, after psTimer, as the original has it (7452b0, ahead of psMouseSetVisibility): cl lists a function's imports
// after it, so defined here osw.cpp asks for GetWindowRect between MessageBoxA and ShowCursor, the original's IAT
// order (#3736)
#if defined(GTASA_RENDER_SETS)
// modern.py --link's renderers (tools/modernrender.py): the one in use
extern "C" const char* PortRenderSetSelected();

// The clang-built exe's OpenGL (and RWMBR's other renderers, #4725): no D3D9 front buffer to read. The camera raster's
// pixels instead, which RWMBR's camera lock reads back from the frame being drawn (as D3D9's X8R8G8B8, #4579), as the
// Linux port's psGrabScreen (port/linux/platform/osw_linux.cpp) takes them
static RwImage* GrabCameraRaster(RwCamera* camera)
{
    RwRaster* raster = camera ? RwCameraGetRaster(camera) : NULL;
    RwImage* image;

    if (raster == NULL || RwRasterGetWidth(raster) <= 0 || RwRasterGetHeight(raster) <= 0)
        return NULL;
    image = RwImageCreate(RwRasterGetWidth(raster), RwRasterGetHeight(raster), 32);
    if (image == NULL)
        return NULL;
    RwImageAllocatePixels(image);
    if (!RwImageSetFromRaster(image, raster))
    {
        RwImageDestroy(image);
        return NULL;
    }
    return image;
}
#endif

RwImage* psGrabScreen(RwCamera* camera)
{
    IDirect3DDevice9* device = (IDirect3DDevice9*)RwD3D9GetCurrentD3DDevice();
    D3DDISPLAYMODE mode;
    IDirect3DSurface9* surface;
    D3DLOCKED_RECT locked;
    RECT rect;
    RwImage* image;

#if defined(GTASA_RENDER_SETS)
    if (strcmp(PortRenderSetSelected(), "d3d9") != 0)
        return GrabCameraRaster(camera);
#endif

    device->GetDisplayMode(0, &mode);
    device->CreateOffscreenPlainSurface(mode.Width, mode.Height, D3DFMT_A8R8G8B8, D3DPOOL_SYSTEMMEM, &surface, NULL);
    device->GetFrontBufferData(0, surface);

    if (!PSGLOBAL(fullScreen))
    {
        // GetWindowRect's: the client area grown by the frame
        int x = 0, y = 0, w = 0, h = 0, top = 0, left = 0, bottom = 0, right = 0;
        SDL_GetWindowPosition(s_window, &x, &y);
        SDL_GetWindowSize(s_window, &w, &h);
        SDL_GetWindowBordersSize(s_window, &top, &left, &bottom, &right);
        rect.left = x - left;
        rect.top = y - top;
        rect.right = x + w + right;
        rect.bottom = y + h + bottom;
        mode.Width = rect.right - rect.left;
        mode.Height = rect.bottom - rect.top;
        surface->LockRect(&locked, &rect, D3DLOCK_READONLY);
    }
    else
    {
        surface->LockRect(&locked, NULL, D3DLOCK_READONLY);
    }

    image = RwImageCreate(mode.Width, mode.Height, 32);

    if (image)
    {
        RwImageAllocatePixels(image);

        RwUInt8* dst = image->cpPixels;

        for (UINT y = 0; y < mode.Height; y++)
        {
            RwUInt8* src = (RwUInt8*)locked.pBits;

            for (UINT x = 0; x < mode.Width; x++)
            {
                dst[0] = src[2];
                dst[1] = src[1];
                dst[2] = src[0];
                dst[3] = 255;
                dst += 4;
                src += 4;
            }

            locked.pBits = (RwUInt8*)locked.pBits + locked.Pitch;
        }
        return image;
    }

    return NULL;
}

static void ReleaseMouse();
// inside a drag of the window's border or title bar
static RwBool s_inSizeMove;
// psMouseSetPos held the cursor, and whether it centred it in this frame
static RwBool s_mouseClipped;
static RwBool s_mouseCentred;
// the mouse was opened exclusive (directinput's DISCL_EXCLUSIVE in the original): fullscreen play
static RwBool s_mouseExclusive;
// the mouse's movement, wheel (in WHEEL_DELTA units) since the last DInput8_GetMouseState
static float s_mouseDeltaX;
static float s_mouseDeltaY;
static float s_mouseWheel;
// a warp's own motion event, which isn't the mouse moving
static RwBool s_warpPending;
static float s_warpX;
static float s_warpY;

static bool WindowHasFocus()
{
    return s_window && (SDL_GetWindowFlags(s_window) & SDL_WINDOW_INPUT_FOCUS) != 0;
}

// the cursor to a point of the client area
static void WarpMouse(float x, float y)
{
    s_warpPending = TRUE;
    s_warpX = x;
    s_warpY = y;
    SDL_WarpMouseInWindow(s_window, x, y);
}

// deviation: what directinput's exclusive mouse and the windowed ClipCursor did is sdl's relative mouse mode, the
// cursor hidden and held in the window with the movement from raw input
static void UpdateRelativeMouse()
{
    bool relative = (s_mouseExclusive || s_mouseClipped) && WindowHasFocus() && !s_inSizeMove;

    if (!s_window || SDL_GetWindowRelativeMouseMode(s_window) == relative)
        return;
    SDL_SetWindowRelativeMouseMode(s_window, relative);
    // the cursor comes back where the game last put it, as it was after SetCursorPos
    if (!relative)
        WarpMouse(PSGLOBAL(lastMousePos).x, PSGLOBAL(lastMousePos).y);
}

void psMouseSetVisibility(RwBool visible)
{
    if (visible)
        SDL_ShowCursor();
    else
        SDL_HideCursor();
}

void psMouseSetPos(RwV2d* pos)
{
    POINT lastPos;

    // sa-mp: the game centres the cursor every frame, which mustn't take it from another window
    if (WindowHasFocus())
    {
        if (!s_inSizeMove)
        {
            s_mouseClipped = TRUE;
            s_mouseCentred = TRUE;
            UpdateRelativeMouse();
        }
        // held by the relative mode, else put where the game wants it
        if (!SDL_GetWindowRelativeMouseMode(s_window))
            WarpMouse(pos->x, pos->y);
    }

    lastPos.x = (LONG)pos->x;
    lastPos.y = (LONG)pos->y;

    PSGLOBAL(lastMousePos).x = (RwReal)lastPos.x;
    PSGLOBAL(lastMousePos).y = (RwReal)lastPos.y;
}

RwChar* psPathnameCreate(const RwChar* srcBuffer)
{
    RwChar* dstBuffer;
    RwChar* charToConvert;

    dstBuffer = (RwChar*)CMemoryMgr::Malloc(rwstrlen(srcBuffer) + 1, 0);

    if (dstBuffer)
    {
        rwstrcpy(dstBuffer, srcBuffer);

        while (PLAT_PATH_SEPARATOR != '/' && (charToConvert = rwstrchr(dstBuffer, '/')))
        {
            *charToConvert = PLAT_PATH_SEPARATOR;
        }
    }

    return dstBuffer;
}

void psPathnameDestroy(RwChar* buffer)
{
    if (buffer)
    {
        RwFree(buffer);
    }
}

RwChar psPathGetSeparator()
{
    return PLAT_PATH_SEPARATOR;
}

RwMemoryFunctions* psGetMemoryFunctions()
{
    return &memFuncs;
}

RwBool psInstallFileSystem()
{
    return TRUE;
}

RwBool psNativeTextureSupport()
{
    return RwD3D9DeviceSupportsDXTTexture();
}

// deviation: sdl makes the window (hidden until renderware has its device, as the original's had no WS_VISIBLE), and
// renderware gets its win32 handle
HWND InitInstance(HANDLE instance)
{
    // sa-mp's window title (subclass.cpp ClientInstallWindowProcedure)
    s_window = SDL_CreateWindow("GTA:SA:MP", RsGlobal.screenWidth, RsGlobal.screenHeight, SDL_WINDOW_HIDDEN | SDL_WINDOW_RESIZABLE);
    if (!s_window)
        return NULL;

    // WM_GETMINMAXINFO's minimum
    SDL_SetWindowMinimumSize(s_window, 320, 240);

    return (HWND)SDL_GetPointerProperty(SDL_GetWindowProperties(s_window), SDL_PROP_WINDOW_WIN32_HWND_POINTER, NULL);
}

uint32 GetDirectXVersion()
{
    HINSTANCE ddrawDll;
    HINSTANCE d3d8Dll;
    HINSTANCE dpnhpastDll;
    HINSTANCE d3d9Dll;
    typedef HRESULT(WINAPI * DirectDrawCreateExFunc)(GUID*, void**, REFIID, IUnknown*);
    DirectDrawCreateExFunc create;
    LPDIRECTDRAW7 ddraw;

    ddrawDll = LoadLibraryA("DDRAW.DLL");

    if (!ddrawDll)
    {
        OutputDebugStringA("Please check you have installed Direct X 9 correctly : Couldn't LoadLibrary DDraw\r\n");
        return 0;
    }

    create = (DirectDrawCreateExFunc)GetProcAddress(ddrawDll, "DirectDrawCreateEx");

    if (!create)
    {
        FreeLibrary(ddrawDll);
        OutputDebugStringA("Please check you have installed Direct X 9 correctly : Couldn't GetProcAddress DirectDrawCreateEx\r\n");
        return 0;
    }

    if (FAILED(create(NULL, (void**)&ddraw, IID_IDirectDraw7, NULL)))
    {
        FreeLibrary(ddrawDll);
        OutputDebugStringA("Please check you have installed Direct X 9 correctly : Couldn't DirectDrawCreateEx\r\n");
        return 0;
    }

    ddraw->Release();

    d3d8Dll = LoadLibraryA("D3D8.DLL");

    if (!d3d8Dll)
    {
        FreeLibrary(ddrawDll);
        OutputDebugStringA("Please check you have installed Direct X 9 correctly : Couldn't LoadLibrary D3D8.DLL\r\n");
        return 0x700;
    }

    dpnhpastDll = LoadLibraryA("dpnhpast.dll");

    if (!dpnhpastDll)
    {
        FreeLibrary(dpnhpastDll);
        FreeLibrary(ddrawDll);
        FreeLibrary(d3d8Dll);
        OutputDebugStringA("Please check you have installed Direct X 9 correctly : Couldn't LoadLibrary dpnhpast.dll\r\n");
        return 0x800;
    }

    d3d9Dll = LoadLibraryA("D3D9.DLL");

    FreeLibrary(dpnhpastDll);
    FreeLibrary(ddrawDll);
    FreeLibrary(d3d8Dll);

    if (!d3d9Dll)
    {
        OutputDebugStringA("Please check you have installed Direct X 9 correctly : Couldn't LoadLibrary D3D9.DLL\r\n");
        return 0x801;
    }

    FreeLibrary(d3d9Dll);

    return 0x900;
}

void psTerminate() {}

RwBool psAlwaysOnTop(RwBool alwaysOnTop)
{
    return (RwBool)SDL_SetWindowAlwaysOnTop(s_window, alwaysOnTop != FALSE);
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
static void Resolutions(HWND wnd)
{
    RwInt32 numModes = RwEngineGetNumVideoModes();

    for (RwInt32 i = 0; i < numModes; i++)
    {
        RwVideoMode vm;
        float aspect;
        RwChar text[100];

        RwEngineGetVideoModeInfo(&vm, i);

        // constant-first: the other order narrows the test (see above)
        if (0 != (vm.flags & rwVIDEOMODEEXCLUSIVE) && vm.width >= 640 && vm.height >= 480)
        {
            aspect = (float)vm.height / vm.width;

            if (aspect < 0.7f)
                rwsprintf(text, "%lu x %lu x %lu %s", vm.width, vm.height, vm.depth, "(WIDESCREEN)");
            else
                rwsprintf(text, "%lu x %lu x %lu %s", vm.width, vm.height, vm.depth, "(FULLSCREEN)");

            RwInt32 index = (RwInt32)SendMessageA(wnd, CB_ADDSTRING, 0, (LPARAM)text);

            SendMessageA(wnd, CB_SETITEMDATA, index, i);
        }
    }
}

RwInt32 j__RwEngineGetNumVideoModes()
{
    return RwEngineGetNumVideoModes();
}

RwBool FreeVideoModeList()
{
    RwInt32 numModes = RwEngineGetNumVideoModes();

    if (arrayOfVideomode)
    {
        for (RwInt32 i = 0; i < numModes; i++)
        {
            RwFree(arrayOfVideomode[i]);
        }

        RwFree(arrayOfVideomode);
        arrayOfVideomode = NULL;
    }

    return TRUE;
}

extern "C" char** GetVideoModeStringArray_()
{
    RwVideoMode vm;

    if (arrayOfVideomode)
    {
        if (nVideoModeListSubSystem == RwEngineGetCurrentSubSystem())
        {
            return arrayOfVideomode;
        }

        FreeVideoModeList();
    }

    nVideoModeListSubSystem = RwEngineGetCurrentSubSystem();

    RwInt32 numModes = RwEngineGetNumVideoModes();

    arrayOfVideomode = (char**)CMemoryMgr::Calloc(numModes, sizeof(char*), 0);

    for (RwInt32 i = 0; i < numModes; i++)
    {
        RwEngineGetVideoModeInfo(&vm, i);

        if ((vm.flags & rwVIDEOMODEEXCLUSIVE) && vm.width >= 640 && vm.height >= 480)
        {
            char* text = (char*)CMemoryMgr::Calloc(100, 1, 0);

            arrayOfVideomode[i] = text;
            rwsprintf(text, "%lu X %lu X %lu (FULLSCREEN)", vm.width, vm.height, vm.depth);
        }
        else
        {
            arrayOfVideomode[i] = NULL;
        }
    }

    return arrayOfVideomode;
}

extern "C" void CSettings__SetCurrentVideoMode(RwInt32 Mode)
{
    if (Mode < 0 || Mode >= RwEngineGetNumVideoModes())
        return;

    RwVideoMode vm;
    RwEngineGetVideoModeInfo(&vm, Mode);
    RwD3D9ChangeVideoMode(Mode);
    GcurSelVM = Mode;
    PSGLOBAL(fullScreen) = (vm.flags & rwVIDEOMODEEXCLUSIVE) != 0;
    CPostEffects::SetupBackBufferVertex();
    RsGlobal.screenWidth = RwRasterGetWidth(RwCameraGetRaster(Scene.camera));
    RsGlobal.screenHeight = RwRasterGetHeight(RwCameraGetRaster(Scene.camera));
}

RwUInt8 isCurrentModeFullscreen()
{
    RwVideoMode vm;

    RwEngineGetVideoModeInfo(&vm, GcurSelVM);

    return (vm.flags & rwVIDEOMODEEXCLUSIVE) != 0;
}

// sa-mp: windowed mode, toggled with alt+enter

// the fullscreen mode alt+enter goes back to
static RwInt32 s_fullscreenMode = -1;
// the windowed mode's client rect in screen coordinates, kept between toggles (w 0 until there is one)
static SDL_Rect s_windowedRect;
// inside ToggleWindowedMode, which sizes everything itself
static RwBool s_toggling;
// the sounds WM_ACTIVATE paused
static RwBool s_soundsPaused;

// the driver's windowed mode (rw's mode 0 on d3d9), or -1
static RwInt32 FindWindowedMode()
{
    RwVideoMode vm;

    for (RwInt32 i = 0; i < RwEngineGetNumVideoModes(); i++)
    {
        RwEngineGetVideoModeInfo(&vm, i);
        if (!(vm.flags & rwVIDEOMODEEXCLUSIVE))
            return i;
    }
    return -1;
}

// preferred if it's a usable fullscreen mode, else 800x600x32, else the first fullscreen one, or -1
static RwInt32 FindFullscreenMode(RwInt32 preferred)
{
    RwVideoMode vm;
    RwInt32 first = -1;

    if (preferred > 0 && preferred < RwEngineGetNumVideoModes())
    {
        RwEngineGetVideoModeInfo(&vm, preferred);
        if ((vm.flags & rwVIDEOMODEEXCLUSIVE) && vm.width >= 640 && vm.height >= 480)
            return preferred;
    }

    for (RwInt32 i = 0; i < RwEngineGetNumVideoModes(); i++)
    {
        RwEngineGetVideoModeInfo(&vm, i);
        if ((vm.flags & rwVIDEOMODEEXCLUSIVE) && vm.width >= 640 && vm.height >= 480)
        {
            if (first < 0)
                first = i;
            if (vm.width == 800 && vm.height == 600 && vm.depth == 32)
                return i;
        }
    }
    return first;
}

RwBool IsWindowedMode()
{
    return !PSGLOBAL(fullScreen);
}

bool IsAudioForeground()
{
    // deviation: sa-mp's windowed keeps playing in the background
    return ForegroundApp;
}

// everything sized by the backbuffer after the camera raster changed size
static void ScreenSizeChanged(RwBool fonts)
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
    RwRect rect;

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
#if defined(_WIN32)
    return IsDebuggerPresent() != FALSE;
#else
    return false;
#endif
}

// the windowed client rect to use: the saved one if it's still on a display, else centred with the given client size
static SDL_Rect GetWindowedRect(RwInt32 clientWidth, RwInt32 clientHeight)
{
    SDL_Rect rect;
    SDL_Rect work;
    int top = 0, left = 0, bottom = 0, right = 0;

    // under a debugger: a fixed 1600x900 window instead of the saved rect
    if (IsUnderDebugger())
    {
        clientWidth = 1600;
        clientHeight = 900;
    }
    else if (s_windowedRect.w > 0 && IsRectOnDisplay(&s_windowedRect))
        return s_windowedRect;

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

// windowed: the mouse is on the frame, or the window is being moved or sized, so the game gets no mouse input
RwBool IsMouseOutsideGameWindow()
{
    if (!IsWindowedMode())
        return FALSE;
    if (s_inSizeMove)
        return TRUE;
    if (SDL_GetWindowRelativeMouseMode(s_window))
        return FALSE;

    float cursorX, cursorY;
    int x, y, width, height;
    SDL_GetGlobalMouseState(&cursorX, &cursorY);
    if (!SDL_GetWindowPosition(s_window, &x, &y) || !SDL_GetWindowSize(s_window, &width, &height))
        return FALSE;
    return cursorX < x || cursorY < y || cursorX >= x + width || cursorY >= y + height;
}

// alt+enter: fullscreen <-> windowed, through the same device reset the menu's resolution change uses
void ToggleWindowedMode()
{
    RwVideoMode vm;

    if (!bRWInitialised || !Scene.camera || !s_window)
        return;

    s_toggling = TRUE;

    if (!IsWindowedMode())
    {
        RwInt32 windowedMode = FindWindowedMode();
        if (windowedMode < 0)
            return;

        s_fullscreenMode = GcurSelVM;
        RwEngineGetVideoModeInfo(&vm, s_fullscreenMode);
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
#if defined(_WIN32)
        // d3d9's exclusive mode left the window topmost, which sdl doesn't know about
        SetWindowPos((HWND)PSGLOBAL(m_field0), HWND_NOTOPMOST, 0, 0, 0, 0, SWP_NOMOVE | SWP_NOSIZE | SWP_NOACTIVATE);
#endif
        SDL_SetWindowPosition(s_window, rect.x, rect.y);
        SDL_SetWindowSize(s_window, rect.w, rect.h);
        SDL_ShowWindow(s_window);
        SDL_RestoreWindow(s_window);
        SDL_SyncWindow(s_window);
    }
    else
    {
        SaveWindowedRect();

        RwInt32 fullscreenMode = FindFullscreenMode(s_fullscreenMode >= 0 ? s_fullscreenMode : FrontEndMenuManager.m_PrefsResolution);
        if (fullscreenMode < 0)
        {
            s_toggling = FALSE;
            return;
        }

        ReleaseMouse();
        SDL_RestoreWindow(s_window);
        SDL_SetWindowBordered(s_window, false);
        SDL_SetWindowResizable(s_window, false);
        RwEngineGetVideoModeInfo(&vm, fullscreenMode);
        SDL_SetWindowPosition(s_window, 0, 0);
        SDL_SetWindowSize(s_window, vm.width, vm.height);
        SDL_ShowWindow(s_window);
        SDL_SyncWindow(s_window);

        CSettings__SetCurrentVideoMode(fullscreenMode);
    }

    if (IsWindowedMode())
        ResizeCameraToClient();
    else
    {
        RwRect rect;

        RwEngineGetVideoModeInfo(&vm, GcurSelVM);
        rect.x = 0;
        rect.y = 0;
        rect.w = vm.width;
        rect.h = vm.height;
        RsEventHandler(rsCAMERASIZE, &rect);
    }

    // sa-mp: exclusive mouse only in fullscreen, the pad makes it again with the new mode
    DIReleaseMouse();

    s_toggling = FALSE;
    ScreenSizeChanged(TRUE);
    FrontEndMenuManager.CentreMousePointer();
    CPad::GetPad(0)->Clear(false, true);
}

// real name unknown: named from its use: DialogFunc's WM_INITDIALOG (was sub_745cc0)
#if defined(NONMATCHING)
// The non-matching builds' renderer choice (#4685, #4686): a third list in the device selection dialog (gta_sa.rc's
// NONMATCHING resource 104, control 1003), saved as the registry's "Renderer" beside the adapter's "Adapter". Windows
// offers D3D9, OpenGL and Vulkan. The clang-built exe links RWMBR's renderer beside RenderWare's D3D9 driver
// (tools/modernrender.py, #4688), whose PortRenderSetLinked says which it has and PortRenderSetSelect picks one
// before RwEngineInit (GTASA_RENDER_SETS); any other build has D3D9 only (the forms below)
static const struct
{
    const char* name; // the registry's value, and the renderer's for PortRenderSetSelect
    const char* label;
} rendererOptions[] = {
    {"d3d9", "Direct3D 9"},
    {"opengl", "OpenGL"},
    {"vulkan", "Vulkan"},
};

#if defined(GTASA_RENDER_SETS)
// modern.py --link's dispatcher between the renderers (tools/modernrender.py)
extern "C" int PortRenderSetLinked(const char* name);
extern "C" int PortRenderSetSelect(const char* name);
extern "C" const char* PortRenderSetFailure();
#else
static int PortRenderSetLinked(const char* name)
{
    return strcmp(name, "d3d9") == 0;
}

static int PortRenderSetSelect(const char* name)
{
    return strcmp(name, "d3d9") == 0;
}

static const char* PortRenderSetFailure()
{
    return "";
}
#endif

#define RENDERER_AVAILABLE(i) PortRenderSetLinked(rendererOptions[i].name)

static RwInt32 selectedRenderer;
// the renderer RenderWare's driver is (SelectSavedRenderer's), which a different choice in the dialog restarts the
// game for: a driver is chosen before RwEngineInit, which registers its plugins
static RwInt32 activeRenderer;
// psSelectDevice was reached: RenderWare's driver opened
static RwBool rendererOpened;
// psSelectDevice took the dialog's choices (not EXIT, nor a restart for another renderer): what fails from here on
// (the subsystem, the mode, RwEngineStart) is the renderer's
static RwBool deviceSelected;

// What the last start's renderer said, shown under the dialog's lists (control 1007), as the Linux port's selection
// window shows settings.ini's RendererNote (#4745): why it didn't start, or that it stopped the game while starting.
// The renderer stays chosen; the player picks another (the user's ruling, 2026-12-01: no renderer is taken in the
// place of one that can't start). Kept in the registry beside "Renderer"
#define RENDERER_NOTE "RendererNote"
// the renderer a start is opening, while RenderWare opens and starts it (not while the dialog is up): still there at
// the next start, it stopped the game (a crash in its driver, say)
#define RENDERER_STARTING "RendererStarting"
static char rendererNote[256];

// the registry's string, or "" (its buffer holds size - 1 characters)
static void ReadRegistryString(const char* name, char* value, uint32 size)
{
    DWORD type;

    if (ReadRegistryValue(name, value, &type, size - 1) != ERROR_SUCCESS || type != REG_SZ)
        value[0] = '\0';
    value[size - 1] = '\0';
}

// the saved renderer, if this build has it, else the first it has
static void ReadRendererChoice()
{
    char name[32];

    selectedRenderer = 0;
    ReadRegistryString("Renderer", name, sizeof(name));
    for (RwInt32 i = 0; i < (RwInt32)(sizeof(rendererOptions) / sizeof(rendererOptions[0])); i++)
    {
        if (RENDERER_AVAILABLE(i) && strcmp(rendererOptions[i].name, name) == 0)
            selectedRenderer = i;
    }
}

// the last start's note, or that its renderer never finished starting (sprintf: RenderWare's rwsprintf isn't there
// before RwEngineInit)
static void ReadRendererNote()
{
    char starting[32];

    ReadRegistryString(RENDERER_NOTE, rendererNote, sizeof(rendererNote));
    ReadRegistryString(RENDERER_STARTING, starting, sizeof(starting));
    for (RwInt32 i = 0; i < (RwInt32)(sizeof(rendererOptions) / sizeof(rendererOptions[0])); i++)
    {
        if (strcmp(rendererOptions[i].name, starting) == 0)
            sprintf(rendererNote, "%s stopped the game while starting (a crash in its driver?)", rendererOptions[i].label);
    }
}

// From WinMain, before RenderWare starts: the saved renderer's driver
static void SelectSavedRenderer()
{
    ReadRendererChoice();
    if (!PortRenderSetSelect(rendererOptions[selectedRenderer].name))
    {
        selectedRenderer = 0;
        PortRenderSetSelect(rendererOptions[0].name);
    }
    activeRenderer = selectedRenderer;

    ReadRendererNote();
    WriteRegistryString(RENDERER_STARTING, rendererOptions[activeRenderer].name);
}

// From WinMain: RenderWare started, so the next dialog has nothing to say
static void RendererStarted()
{
    WriteRegistryString(RENDERER_NOTE, "");
    WriteRegistryString(RENDERER_STARTING, "");
}

// From WinMain: RenderWare didn't start. If its renderer is why, the reason is said and kept for the next start's
// dialog, where that renderer stays chosen; the game ends either way, as PC's does
static void RendererStartFailed()
{
    WriteRegistryString(RENDERER_STARTING, "");
    if (rendererOpened && !deviceSelected)
        return; // EXIT, or a restart for another renderer

    const char* label = rendererOptions[activeRenderer].label;
    const char* why = PortRenderSetFailure();
    char text[1024];

    if (!why || !why[0])
        why = "(no reason given)";
    sprintf(rendererNote, "%s didn't start: %.200s", label, why);
    WriteRegistryString(RENDERER_NOTE, rendererNote);
    sprintf(text,
            "The %s renderer could not start.\n\n%.700s\n\nIt stays chosen: the next start's device selection says "
            "why, and another renderer can be chosen there.",
            label, why);
    // the game's window is gone (WinMain destroyed it, so it can't cover the message), and its WM_DESTROY posted
    // WM_QUIT, which would end the message box before it showed
    MSG quit;
    PeekMessageA(&quit, NULL, WM_QUIT, WM_QUIT, PM_REMOVE);
    PlatMessageBox("GTA: San Andreas", text, PLAT_MESSAGEBOX_WARNING);
}

// The dialog's note (control 1007, hidden in the resource): shown when there is one, the buttons and the dialog moved
// down by its height, as the Linux port's window grows by its note
static void ShowRendererNote(HWND hDlg)
{
    static const int buttons[] = {IDOK, 1002};
    RECT shift = {0, 0, 0, 36}; // the note's four lines, and a gap
    RECT rect;
    HWND note = GetDlgItem(hDlg, 1007);

    if (!rendererNote[0] || !note)
        return;

    MapDialogRect(hDlg, &shift);
    SetWindowTextA(note, rendererNote);
    ShowWindow(note, SW_SHOW);
    for (RwInt32 i = 0; i < (RwInt32)(sizeof(buttons) / sizeof(buttons[0])); i++)
    {
        HWND button = GetDlgItem(hDlg, buttons[i]);

        GetWindowRect(button, &rect);
        MapWindowPoints(NULL, hDlg, (POINT*)&rect, 2);
        SetWindowPos(button, NULL, rect.left, rect.top + shift.bottom, 0, 0, SWP_NOSIZE | SWP_NOZORDER);
    }
    GetWindowRect(hDlg, &rect);
    SetWindowPos(hDlg, NULL, rect.left, rect.top - shift.bottom / 2, rect.right - rect.left, rect.bottom - rect.top + shift.bottom, SWP_NOZORDER);
}

// The environment a restart for another renderer gives the new process (RestartForRenderer): the old one's id, which
// it waits for (isAlreadyRunning's event is the old one's until it ends), and the mode chosen in the dialog, which it
// takes without showing it again
#define RESTART_PROCESS "GTASA_RENDERER_RESTART_PROCESS"
#define RESTART_MODE "GTASA_RENDERER_RESTART_MODE"

// The dialog chose another renderer than RenderWare's driver is: the game starts again with it, in the mode chosen
static RwBool RestartForRenderer(RwInt32 mode)
{
    RwVideoMode vm;
    char value[64];
    char path[MAX_PATH];
    STARTUPINFOA startup;
    PROCESS_INFORMATION process;

    RwEngineGetVideoModeInfo(&vm, mode);
    rwsprintf(value, "%dx%dx%d", vm.width, vm.height, vm.depth);
    SetEnvironmentVariableA(RESTART_MODE, value);
    rwsprintf(value, "%lu", GetCurrentProcessId());
    SetEnvironmentVariableA(RESTART_PROCESS, value);
    GetModuleFileNameA(NULL, path, sizeof(path));
    memset(&startup, 0, sizeof(startup));
    startup.cb = sizeof(startup);
    if (!CreateProcessA(path, GetCommandLineA(), NULL, NULL, FALSE, 0, NULL, NULL, &startup, &process))
        return FALSE;
    CloseHandle(process.hThread);
    CloseHandle(process.hProcess);
    return TRUE;
}

// In the new process, before isAlreadyRunning: the old one gone
static void WaitForRestartedProcess()
{
    char value[32];
    HANDLE process;

    if (!GetEnvironmentVariableA(RESTART_PROCESS, value, sizeof(value)))
        return;
    SetEnvironmentVariableA(RESTART_PROCESS, NULL);
    process = OpenProcess(SYNCHRONIZE, FALSE, strtoul(value, NULL, 10));
    if (process)
    {
        WaitForSingleObject(process, 30000);
        CloseHandle(process);
    }
}

// In the new process, for the dialog: the mode chosen before the restart, in this driver's list, or -1
static RwInt32 RestartedMode()
{
    char value[64];
    RwInt32 width, height, depth;
    RwVideoMode vm;

    if (!GetEnvironmentVariableA(RESTART_MODE, value, sizeof(value)))
        return -1;
    SetEnvironmentVariableA(RESTART_MODE, NULL);
    if (sscanf(value, "%dx%dx%d", &width, &height, &depth) != 3)
        return -1;
    for (RwInt32 i = 0; i < RwEngineGetNumVideoModes(); i++)
    {
        RwEngineGetVideoModeInfo(&vm, i);
        if (vm.width == width && vm.height == height && vm.depth == depth && (vm.flags & rwVIDEOMODEEXCLUSIVE))
            return i;
    }
    return -1;
}

static void RendererList(HWND hWndRenderer)
{
    for (RwInt32 i = 0; i < (RwInt32)(sizeof(rendererOptions) / sizeof(rendererOptions[0])); i++)
    {
        RwChar text[64];

        rwsprintf(text, "%s%s", rendererOptions[i].label, RENDERER_AVAILABLE(i) ? "" : " (not in this build)");
        RwInt32 index = (RwInt32)SendMessageA(hWndRenderer, CB_ADDSTRING, 0, (LPARAM)text);
        SendMessageA(hWndRenderer, CB_SETITEMDATA, index, i);
    }

    SendMessageA(hWndRenderer, CB_SETCURSEL, selectedRenderer, 0);
}

// the list's choice: one this build hasn't got goes back to the one before
static void RendererChanged(HWND hWndRenderer)
{
    RwInt32 selection = (RwInt32)SendMessageA(hWndRenderer, CB_GETCURSEL, 0, 0);
    RwInt32 option = (RwInt32)SendMessageA(hWndRenderer, CB_GETITEMDATA, selection, 0);

    if (option >= 0 && option < (RwInt32)(sizeof(rendererOptions) / sizeof(rendererOptions[0])) && RENDERER_AVAILABLE(option))
    {
        selectedRenderer = option;
    }
    else
    {
        MessageBeep(MB_ICONEXCLAMATION);
        SendMessageA(hWndRenderer, CB_SETCURSEL, selectedRenderer, 0);
    }
}
#endif

#ifndef EDD_GET_DEVICE_INTERFACE_NAME
#define EDD_GET_DEVICE_INTERFACE_NAME 0x00000001
#endif

// the monitor's model from its EDID ("PG27UCDM"), instead of the video card's name, which every output of a card shares
static bool GetMonitorName(IDirect3D9* direct3d, UINT adapter, char* name, size_t nameSize)
{
    MONITORINFOEXA monitorInfo;
    DISPLAY_DEVICEA monitorDevice;
    char registryPath[256] = "SYSTEM\\CurrentControlSet\\Enum\\";
    HKEY registryKey;
    uint8 edid[512];
    DWORD edidSize = sizeof(edid);
    DWORD valueType = 0;
    LONG result;
    HMONITOR monitor = direct3d ? direct3d->GetAdapterMonitor(adapter) : NULL;

    ZeroMemory(&monitorInfo, sizeof(monitorInfo));
    monitorInfo.cbSize = sizeof(monitorInfo);
    ZeroMemory(&monitorDevice, sizeof(monitorDevice));
    monitorDevice.cb = sizeof(monitorDevice);

    if (!monitor || !GetMonitorInfoA(monitor, &monitorInfo) || !EnumDisplayDevicesA(monitorInfo.szDevice, 0, &monitorDevice, EDD_GET_DEVICE_INTERFACE_NAME))
    {
        return false;
    }

    // "\\?\DISPLAY#AUS27F5#5&14b0cd61&0&UID4355#{guid}" is the key "DISPLAY\AUS27F5\5&14b0cd61&0&UID4355"
    const char* id = monitorDevice.DeviceID;
    size_t length = strlen(registryPath);

    if (strncmp(id, "\\\\?\\", 4) == 0)
    {
        id += 4;
    }

    for (; *id && *id != '{' && length < sizeof(registryPath) - 20; id++)
    {
        registryPath[length++] = *id == '#' ? '\\' : *id;
    }

    strcpy(registryPath + length, "Device Parameters");

    if (RegOpenKeyExA(HKEY_LOCAL_MACHINE, registryPath, 0, KEY_READ, &registryKey) != ERROR_SUCCESS)
    {
        return false;
    }

    result = RegQueryValueExA(registryKey, "EDID", NULL, &valueType, edid, &edidSize);
    RegCloseKey(registryKey);

    if (result != ERROR_SUCCESS || valueType != REG_BINARY || edidSize < 128)
    {
        return false;
    }

    // four 18-byte descriptors from byte 54: the one that starts 00 00 00 FC holds the name, ended by 0A
    for (int offset = 54; offset <= 108; offset += 18)
    {
        const uint8* descriptor = edid + offset;
        size_t count = 0;

        if (descriptor[0] || descriptor[1] || descriptor[2] || descriptor[3] != 0xFC)
        {
            continue;
        }

        for (int i = 5; i < 18 && descriptor[i] != 0x0A && count + 1 < nameSize; i++)
        {
            name[count++] = (char)descriptor[i];
        }

        while (count > 0 && name[count - 1] == ' ')
        {
            count--;
        }

        name[count] = '\0';

        return count > 0;
    }

    return false;
}

static void DialogInitDialog(HWND hDlg, UINT message, WPARAM wParam, LPARAM lParam)
{
    HWND hWndDevice = GetDlgItem(hDlg, 1000);
    HWND hWndVM = GetDlgItem(hDlg, 1001);
    IDirect3D9* direct3d = Direct3DCreate9(D3D_SDK_VERSION);

    for (RwInt32 i = 0; i < monitorCount; i++)
    {
        char monitorName[64];

        SendMessageA(hWndDevice, CB_ADDSTRING, 0, (LPARAM)(GetMonitorName(direct3d, (UINT)i, monitorName, sizeof(monitorName)) ? monitorName : subsystemInfo[i].name));
        SendMessageA(hWndDevice, CB_SETITEMDATA, i, i);
    }

    if (direct3d)
    {
        direct3d->Release();
    }

    SendMessageA(hWndDevice, CB_SETCURSEL, uiAdapter, 0);

    Resolutions(hWndVM);

    char** modes = GetVideoModeStringArray_();

    if (GcurSelVM == -1 && FrontEndMenuManager.m_PrefsResolutionDisp < RwEngineGetNumVideoModes() && modes[FrontEndMenuManager.m_PrefsResolutionDisp])
    {
        for (RwInt32 i = 0; i < RwEngineGetNumVideoModes(); i++)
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

#if defined(NONMATCHING)
    // no saved resolution (the menu's 0, a first start): 800x600x32, psSelectDevice's own choice without the dialog
    if (FrontEndMenuManager.m_PrefsResolutionDisp == 0)
    {
        RwInt32 count = (RwInt32)SendMessageA(hWndVM, CB_GETCOUNT, 0, 0);

        for (RwInt32 i = 0; i < count; i++)
        {
            RwVideoMode vm;

            RwEngineGetVideoModeInfo(&vm, (RwInt32)SendMessageA(hWndVM, CB_GETITEMDATA, i, 0));
            if (vm.width == 800 && vm.height == 600 && vm.depth == 32)
            {
                GcurSelVM = i;
                break;
            }
        }
    }
#endif

    SendMessageA(hWndVM, CB_SETCURSEL, GcurSelVM, 0);
#if defined(NONMATCHING)
    RendererList(GetDlgItem(hDlg, 1003));
    ShowRendererNote(hDlg);
#endif
    SetFocus(hWndDevice);
}

// real name unknown: named from its use: DialogFunc's command 1000 (was sub_745dc0)
static void DialogCommandOk(HWND hDlg, UINT message, WPARAM wParam, LPARAM lParam)
{
    HWND hWndDevice = GetDlgItem(hDlg, 1000);
    HWND hWndVM = GetDlgItem(hDlg, 1001);
    RwInt32 selection = (RwInt32)SendMessageA(hWndDevice, CB_GETCURSEL, 0, 0);

    if (selection != uiAdapter)
    {
        uiAdapter = (RwInt32)SendMessageA(hWndDevice, CB_GETITEMDATA, selection, 0);
        RwEngineSetSubSystem(uiAdapter);

        hWndVM = GetDlgItem(hDlg, 1001);

        SendMessageA(hWndVM, CB_RESETCONTENT, 0, 0);

        Resolutions(hWndVM);

        GcurSelVM = RwEngineGetCurrentVideoMode();
        SendMessageA(hWndVM, CB_SETCURSEL, GcurSelVM, 0);
    }
}

// INT_PTR, DLGPROC's return type: int on Win32, as bool is, so the same code and name; x64's DLGPROC needs it (#4421)
INT_PTR CALLBACK DialogFunc(HWND hDlg, UINT message, WPARAM wParam, LPARAM lParam)
{
    switch (message)
    {
        case WM_INITDIALOG:
            DialogInitDialog(hDlg, message, wParam, lParam);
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
                        RwInt32 selection = (RwInt32)SendMessageA(hWndVM, CB_GETCURSEL, 0, 0);

                        GcurSelVM = (RwInt32)SendMessageA(hWndVM, CB_GETITEMDATA, selection, 0);
                    }

                    return TRUE;

#if defined(NONMATCHING)
                case 1003:
                    if (HIWORD(wParam) == CBN_SELCHANGE)
                        RendererChanged(GetDlgItem(hDlg, 1003));

                    return TRUE;
#endif

                case IDOK:
                    if (HIWORD(wParam) == BN_CLICKED)
                    {
                        HWND hWndVM = GetDlgItem(hDlg, 1001);
                        RwInt32 selection = (RwInt32)SendMessageA(hWndVM, CB_GETCURSEL, 0, 0);

                        GcurSelVM = (RwInt32)SendMessageA(hWndVM, CB_GETITEMDATA, selection, 0);
#if defined(NONMATCHING)
                        WriteRegistryString("Renderer", rendererOptions[selectedRenderer].name);
                        WriteRegistryDword("Adapter", uiAdapter);
#endif
                        EndDialog(hDlg, TRUE);
                    }

                    return TRUE;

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
RwBool psSelectDevice()
{
    RwVideoMode vm;
    RwInt32 subSysNum;
    HWND hWnd;
    HINSTANCE hInstance;

    if (!multiMonitor)
    {
        hWnd = (HWND)PSGLOBAL(m_field0);
        hInstance = (HINSTANCE)PSGLOBAL(m_field4);

        monitorCount = RwEngineGetNumSubSystems();
        if (!monitorCount)
            return FALSE;

        if (monitorCount > 16)
            monitorCount = 16;

        for (subSysNum = 0; subSysNum < monitorCount; subSysNum++)
            RwEngineGetSubSystemInfo(&subsystemInfo[subSysNum], subSysNum);

        uiAdapter = RwEngineGetCurrentSubSystem();

        __asm
        {
            mov edx, dword ptr dwTimeStampHigh
            mov eax, dword ptr dwTimeStampLow
            rdtsc
            mov dword ptr dwTimeStampHigh, edx
            mov dword ptr dwTimeStampLow, eax
        }
    }

#if defined(NONMATCHING)
    // the non-matching builds show the dialog on every start, with the renderer's list (#4686), where PC shows it
    // only with more than one adapter; its adapter and renderer are the saved ones, its mode the menu's (gta_sa.set),
    // and the choices are saved again on OK
    if (!multiMonitor)
    {
        uint32 adapter;
        DWORD type;

        selectedRenderer = activeRenderer; // the one WinMain selected (SelectSavedRenderer)
        if (ReadRegistryValue("Adapter", &adapter, &type, sizeof(adapter)) == ERROR_SUCCESS && type == REG_DWORD && (RwInt32)adapter < monitorCount &&
            (RwInt32)adapter != uiAdapter && RwEngineSetSubSystem(adapter))
        {
            uiAdapter = adapter;
        }
    }

    if (TRUE)
    {
        RwInt32 restartedMode = multiMonitor ? -1 : RestartedMode();

        rendererOpened = TRUE;
        bMultipleMonitors = monitorCount > 1;
        if (!multiMonitor)
            WriteRegistryString(RENDERER_STARTING, ""); // opened; nothing to say if the game ends in the dialog

        if (restartedMode >= 0)
            GcurSelVM = restartedMode; // chosen in the dialog before the restart
        else if (!multiMonitor && !DialogBoxParamA(hInstance, MAKEINTRESOURCE(104), hWnd, DialogFunc, 0))
            return FALSE;

        if (selectedRenderer != activeRenderer)
        {
            // another renderer than RenderWare's driver: the game starts again with it (its choice is saved)
            RestartForRenderer(GcurSelVM);
            return FALSE;
        }

        deviceSelected = TRUE;
        if (!multiMonitor)
            WriteRegistryString(RENDERER_STARTING, rendererOptions[activeRenderer].name); // RwEngineStart next

        if (!RwEngineSetSubSystem(uiAdapter))
            return FALSE;

        if (!multiMonitor && GcurSelVM >= 0 && (FrontEndMenuManager.m_PrefsResolution != GcurSelVM || FrontEndMenuManager.m_PrefsResolutionDisp != GcurSelVM))
        {
            // the menu's resolution, which gta_sa.set keeps for the next start
            FrontEndMenuManager.m_PrefsResolution = FrontEndMenuManager.m_PrefsResolutionDisp = GcurSelVM;
            FrontEndMenuManager.SaveSettings();
        }

        RwEngineGetVideoModeInfo(&vm, GcurSelVM);
    }
#else
    if (monitorCount > 1)
    {
        bMultipleMonitors = TRUE;

        if (!multiMonitor && !DialogBoxParamA(hInstance, MAKEINTRESOURCE(104), hWnd, DialogFunc, 0))
            return FALSE;

        if (!RwEngineSetSubSystem(uiAdapter))
            return FALSE;

        // deviation: pc leaves the dialog's mode unsaved, so the next start offers the default again; saved by
        // WinMain once the controls are read back, as saving here would write the default controls
        if (!multiMonitor && GcurSelVM >= 0 && (FrontEndMenuManager.m_PrefsResolution != GcurSelVM || FrontEndMenuManager.m_PrefsResolutionDisp != GcurSelVM))
        {
            FrontEndMenuManager.m_PrefsResolution = FrontEndMenuManager.m_PrefsResolutionDisp = GcurSelVM;
            s_bSaveDialogMode = TRUE;
        }

        RwEngineGetVideoModeInfo(&vm, GcurSelVM);
    }
#endif
    else
    {
        bMultipleMonitors = FALSE;

        if (!RwEngineSetSubSystem(uiAdapter))
            return FALSE;

        if (!multiMonitor)
        {
            char** modes = GetVideoModeStringArray_();
            RwInt32 numModes = RwEngineGetNumVideoModes();
            RwInt32 savedMode = FrontEndMenuManager.m_PrefsResolutionDisp;
            RwVideoMode savedVideoMode;
            bool savedModeValid = savedMode > 0 && savedMode < numModes && modes[savedMode];
            if (savedModeValid)
            {
                RwEngineGetVideoModeInfo(&savedVideoMode, savedMode);
                savedModeValid = (savedVideoMode.flags & rwVIDEOMODEEXCLUSIVE) != 0;
            }

            if (savedModeValid)
            {
                FrontEndMenuManager.m_PrefsResolution = FrontEndMenuManager.m_PrefsResolutionDisp;
                GcurSelVM = savedMode;
            }
            else
            {
                RwInt32 firstFullscreenMode = -1;
                RwInt32 preferredMode = -1;
                for (RwInt32 i = 0; i < numModes; i++)
                {
                    RwEngineGetVideoModeInfo(&vm, i);
                    if ((vm.flags & rwVIDEOMODEEXCLUSIVE) && vm.width >= 640 && vm.height >= 480)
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
                    GcurSelVM = RwEngineGetCurrentVideoMode();
                if (GcurSelVM < 0 || GcurSelVM >= numModes)
                    return FALSE;

                FrontEndMenuManager.m_PrefsResolution = GcurSelVM;
                FrontEndMenuManager.m_PrefsResolutionDisp = GcurSelVM;
                FrontEndMenuManager.SaveSettings();
            }
        }

        RwEngineGetVideoModeInfo(&vm, GcurSelVM);
    }

    FrontEndMenuManager.CurrentOption = 0;

    // sa-mp: a start is always fullscreen (alt+enter goes windowed): never rw's windowed mode, whatever the dialog,
    // a restart or gta_sa.set left in GcurSelVM
    if (GcurSelVM < 0 || GcurSelVM >= RwEngineGetNumVideoModes() || !(vm.flags & rwVIDEOMODEEXCLUSIVE))
    {
        GcurSelVM = FindFullscreenMode(FrontEndMenuManager.m_PrefsResolutionDisp);
        if (GcurSelVM < 0)
            return FALSE;
        RwEngineGetVideoModeInfo(&vm, GcurSelVM);
    }

    if (!RwEngineSetVideoMode(GcurSelVM))
        return FALSE;

    if (vm.flags & rwVIDEOMODEEXCLUSIVE)
        RwD3D9EngineSetRefreshRate(0); // let driver decide

    if (vm.flags & rwVIDEOMODEEXCLUSIVE)
    {
        RsGlobal.screenWidth = vm.width;
        RsGlobal.screenHeight = vm.height;
        PSGLOBAL(fullScreen) = TRUE;
    }

    RwD3D9EngineSetMultiSamplingLevels(FrontEndMenuManager.m_PrefsAntiAliasing);

    return TRUE;
}

static char** CommandLineToArgv(char* cmdLine, int* argCount)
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
    int systemLanguage = PRIMARYLANGID(GetSystemDefaultLCID());
    int userLanguage = PRIMARYLANGID(GetUserDefaultLCID());
    int layoutLanguage = PRIMARYLANGID(GetKeyboardLayout(0));
    int systemSubLanguage = SUBLANGID(GetSystemDefaultLCID());
    int userSubLanguage = SUBLANGID(GetUserDefaultLCID());
    int layoutSubLanguage = SUBLANGID(GetKeyboardLayout(0));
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

    TheText.Unload(false);
    TheText.Load(false);
}

// PC-only, with no name anywhere: adds up the low 24 bits of each dword in [start, end), which CheckCodeSum points at its
// own code
// real name unknown: named from what it does (PC only) (was sub_7467D0)
uint32 SumCodeDwords(uint32* start, uint32* end)
{
    uint32 sum = 0;

    for (; start < end; start++)
        sum += *start & 0xFFFFFF;

    return sum;
}

static void ProcessEvents();

// pumps the window's events
void MessageLoop()
{
    ProcessEvents();
}

RwBool isAlreadyRunning()
{
    if (PlatAcquireSingleInstance(AppClassName))
        return FALSE;

#if defined(_WIN32)
    // the other copy's window to the front (sdl's window class is registered under AppClassName)
    HWND window = FindWindowA(AppClassName, "GTA:SA:MP");

    if (window)
    {
        SetForegroundWindow(window);
    }
#endif

    return TRUE;
}

void isAnisotropySupported()
{
    anisotropySupported = (((D3DCAPS9*)RwD3D9GetCaps())->RasterCaps >> 17) & 1;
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

    state->lX = (LONG)s_mouseDeltaX;
    state->lY = (LONG)s_mouseDeltaY;
    state->lZ = (LONG)s_mouseWheel;
    // the fractions stay for the next frame
    s_mouseDeltaX -= (float)state->lX;
    s_mouseDeltaY -= (float)state->lY;
    s_mouseWheel -= (float)state->lZ;

    SDL_MouseButtonFlags buttons = SDL_GetMouseState(NULL, NULL);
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

void CGamma::init()
{
    D3DCAPS9 caps;

    m_field0 = 1;
    m_field4 = 0.5f;
    m_field8 = -1000.0f;
    m_fieldc = 1000.0f;

    IDirect3DDevice9* device = (IDirect3DDevice9*)RwD3D9GetCurrentD3DDevice();
    int count = 0;

    device->GetDeviceCaps(&caps);

    D3DCAPS9* deviceCaps = (D3DCAPS9*)RwD3D9GetCaps();

    if (deviceCaps->DeclTypes & D3DDTCAPS_DEC3N)
    {
        deviceCaps->DeclTypes &= ~D3DDTCAPS_DEC3N;
    }

    if (caps.Caps2 & D3DCAPS2_FULLSCREENGAMMA)
    {
        count = 1;
    }

    if (caps.Caps2 & D3DCAPS2_CANCALIBRATEGAMMA)
    {
        count++;
    }

    if (!count)
    {
        m_field0 = count;
    }
}

void CGamma::setGamma(float fGamma, bool bApply)
{
    fGamma *= 0.7f;

    if (m_field0)
    {
        m_fieldc = fGamma;

        if (fGamma != m_field8)
        {
            m_field8 = fGamma;
        }
        else if (!bApply)
        {
            return;
        }

        IDirect3DDevice9* device = (IDirect3DDevice9*)RwD3D9GetCurrentD3DDevice();

        if (device)
        {
            float exponent = 1.0f - fGamma + 0.2f;

            if (!bGammaSaved)
            {
                bGammaSaved = true;
                ((IDirect3DDevice9*)RwD3D9GetCurrentD3DDevice())->GetGammaRamp(0, &savedGamma);
            }

            for (int i = 0; i < 256; i++)
            {
                uint16 value = (uint16)(pow((i + 1) * (1.0f / 256.0f), exponent) * 65535.0);

                gammaTable.blue[i] = value;
                gammaTable.green[i] = value;
                gammaTable.red[i] = value;
            }

            device->SetGammaRamp(0, D3DSGR_CALIBRATE, &gammaTable);
        }
    }
}

char* getDvdGamePath()
{
    char root[5];
    char* result = NULL;
    uint32 size;
    char volume[256];
    int length = 0;

    SetErrorMode(SEM_FAILCRITICALERRORS);

    uint32 needed = GetLogicalDriveStringsA(0, NULL);
    char* drives = new char[needed];

    size = GetLogicalDriveStringsA(needed, drives);

    for (uint32 i = 0; i < size; i++)
    {
        root[length] = drives[i];
        length++;

        if (drives[i] == '\0')
        {
            if (GetDriveTypeA(root) == DRIVE_CDROM && GetVolumeInformationA(root, volume, 255, NULL, NULL, NULL, NULL, 0) && strcmp(volume, "GTA_SAN_ANDREAS") == 0)
            {
                result = new char[lstrlenA(root) + 33];
                lstrcpyA(result, root);
                break;
            }

            length = 0;
        }
    }

    delete[] drives;

    return result;
}

CJoySticks::CJoySticks()
{
    for (int JoyNumber = 0; JoyNumber < 2; JoyNumber++)
    {
        ClearJoyInfo(JoyNumber);
    }
}

RwBool psInitialize()
{
    uint32 features;
    OSVERSIONINFOA version;
    MEMORYSTATUS memory;

    PsGlobal.lastMousePos.y = 0.0f;
    PsGlobal.lastMousePos.x = 0.0f;
    PsGlobal.fullScreen = FALSE;
    PsGlobal.m_field18 = NULL;
    PsGlobal.m_field1c = NULL;
    PsGlobal.m_field20 = NULL;
    PsGlobal.m_field24 = NULL;
    RsGlobal.ps = &PsGlobal;

    // deviation: the window, input and timers are sdl's (the original's were win32 and directinput)
    SDL_SetMainReady();
#if defined(_WIN32)
    // the window class keeps the original's name (isAlreadyRunning finds the other copy by it) and its icon
    SDL_RegisterApp(AppClassName, 0, GetModuleHandleA(NULL));
    SDL_SetHint(SDL_HINT_WINDOWS_INTRESOURCE_ICON, "100");
    SDL_SetHint(SDL_HINT_WINDOWS_INTRESOURCE_ICON_SMALL, "100");
#endif
    // letters keep their latin keycodes on other layouts (MapVirtualKey's), the french number row keeps its own
    SDL_SetHint(SDL_HINT_KEYCODE_OPTIONS, "latin_letters");
    // the d3d9 device owns fullscreen, sdl mustn't minimize the window on focus loss for it
    SDL_SetHint(SDL_HINT_VIDEO_MINIMIZE_ON_FOCUS_LOSS, "0");
    if (!SDL_Init(SDL_INIT_VIDEO | SDL_INIT_GAMEPAD))
    {
        PlatMessageBox(RsGlobal.appName, SDL_GetError(), PLAT_MESSAGEBOX_ERROR);
        return FALSE;
    }

    CFileMgr::Initialise();
    InitUserDirectories();
    InitialiseLanguage();

    gGameState = GS_START_UP;

    __asm
        {
        mov eax, 1
        cpuid
        mov features, edx
        mov eax, 0x80000000
        cpuid
        cmp eax, 0x80000000
        jbe noExtended
        mov eax, 0x80000001
        cpuid
        mov features, edx
        jmp done
    noExtended:
        xor eax, eax
        mov features, eax
    done:
        xor eax, eax
        cpuid
        mov dword ptr cpuVendor, ebx
        mov dword ptr cpuVendor + 4, edx
        mov dword ptr cpuVendor + 8, ecx
        }

    windowsVersion = 0;

#if defined(_WIN32)
    version.dwOSVersionInfoSize = sizeof(version);
    GetVersionExA(&version);

    if (version.dwPlatformId == VER_PLATFORM_WIN32_NT)
    {
        if (version.dwMajorVersion == 4)
        {
            windowsVersion = 2;
        }
        else if (version.dwMajorVersion == 5)
        {
            windowsVersion = 3;
        }
        else if (version.dwMajorVersion > 5)
        {
            windowsVersion = 4;
        }
    }
    else if (version.dwPlatformId == VER_PLATFORM_WIN32_WINDOWS)
    {
        if (version.dwMajorVersion > 4 || (version.dwMajorVersion == 4 && version.dwMinorVersion > 0))
        {
            windowsVersion = 1;
        }
        else
        {
            windowsVersion = 0;
        }
    }
#else
    // an nt of today's
    windowsVersion = 4;
#endif

    FrontEndMenuManager.LoadSettings();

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

#if defined(_WIN32)
    GlobalMemoryStatus(&memory);

    dwTotalPhysMemory = memory.dwTotalPhys;
    dwAvailPhysMemory = memory.dwAvailPhys;
    dwTotalVirtualMemory = memory.dwTotalVirtual;
    dwAvailVirtualMemory = memory.dwAvailVirtual;
#else
#pragma todo("the memory figures off windows (nothing reads them yet)")
#endif

    // deviation: no directsound check for a sound card (WIN_NSC), the audio's own start reports its failure

    TheText.Unload(false);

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
static RwBool s_resizedInSizeMove;
// inside ProcessEvents' pump
static RwBool s_inPump;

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
    RwRect rect;

    rect.x = 0;
    rect.y = 0;
    rect.w = width;
    rect.h = height;

    if (bRWInitialised && rect.h > 0 && rect.w > 0 && !(SDL_GetWindowFlags(s_window) & SDL_WINDOW_MINIMIZED))
    {
        RsEventHandler(rsCAMERASIZE, &rect);

        // sa-mp: windowed, the post effects' buffers follow the client size (the fonts once the drag ends)
        if (IsWindowedMode() && !s_toggling)
        {
            ScreenSizeChanged(!s_inSizeMove);
            if (s_inSizeMove)
                s_resizedInSizeMove = TRUE;
        }
    }
}

static void WindowFocused(bool focused)
{
    if (!focused)
    {
        // sa-mp: windowed lets go of the mouse
        if (IsWindowedMode())
        {
            ReleaseMouse();
            // the normal arrow over an unfocused window (WM_SETCURSOR's)
            SDL_ShowCursor();
        }
        // deviation: sa-mp's windowed keeps its sound in the background, here it pauses as fullscreen's
        if (!s_soundsPaused)
        {
            AudioEngine.PauseAllSounds();
            s_soundsPaused = TRUE;
        }
        ForegroundApp = FALSE;
        RsEventHandler(rsACTIVATE, (void*)FALSE);
    }
    else
    {
        if (s_soundsPaused)
        {
            AudioEngine.ResumeAllSounds();
            s_soundsPaused = FALSE;
        }
        SDL_HideCursor();
        RsEventHandler(rsACTIVATE, (void*)TRUE);
        ForegroundApp = TRUE;
    }

    CPad::GetPad(0)->Clear(false, true);
    CPad::GetPad(1)->Clear(false, true);

    // WM_ACTIVATEAPP's: the desktop gets its gamma back while the game is away
    if (bGammaSaved)
    {
        IDirect3DDevice9* device = (IDirect3DDevice9*)RwD3D9GetCurrentD3DDevice();

        if (device)
        {
            device->SetGammaRamp(0, D3DSGR_CALIBRATE, focused ? &gammaTable : &savedGamma);
        }
    }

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
        RsKeyboardEventHandler(key.down ? rsKEYDOWN : rsKEYUP, &ck);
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
            message = button.down ? WM_LBUTTONDOWN : WM_LBUTTONUP;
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

    // the window keeps the mouse through a drag out of it (SetCapture's): sdl's auto capture does it
    if (message)
        SendGuiMessage(message, MouseMessageFlags() | extra, PointParam(button.x, button.y));
}

static void HandleMouseMotion(const SDL_MouseMotionEvent& motion)
{
    // a warp's own event isn't the mouse moving
    if (s_warpPending && motion.x == s_warpX && motion.y == s_warpY)
    {
        s_warpPending = FALSE;
    }
    else
    {
        s_mouseDeltaX += motion.xrel;
        s_mouseDeltaY += motion.yrel;
    }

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

static void HandleEvent(const SDL_Event& event)
{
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
            WindowFocused(true);
            break;

        case SDL_EVENT_WINDOW_FOCUS_LOST:
            SendGuiMessage(WM_ACTIVATE, WA_INACTIVE, 0);
            SendGuiMessage(WM_ACTIVATEAPP, FALSE, 0);
            SendGuiMessage(WM_KILLFOCUS, 0, 0);
            WindowFocused(false);
            break;

        case SDL_EVENT_KEY_DOWN:
        case SDL_EVENT_KEY_UP:
            HandleKey(event.key);
            break;

        case SDL_EVENT_TEXT_INPUT:
            HandleText(event.text);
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

#if defined(_WIN32)
// windows runs a drag of the frame in a modal loop of its own, which the pump doesn't come back from until the drag ends
static bool SDLCALL WindowsMessageHook(void* userdata, MSG* msg)
{
    if (msg->message == WM_ENTERSIZEMOVE)
    {
        s_inSizeMove = TRUE;
        s_resizedInSizeMove = FALSE;
        UpdateRelativeMouse();
    }
    return true;
}
#endif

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

    s_inPump = TRUE;
    while (SDL_PollEvent(&event))
    {
        s_inPump = FALSE;
        HandleEvent(event);
        s_inPump = TRUE;
    }
    s_inPump = FALSE;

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

// What isn't the obvious text here (ch2, 2026-11-13): InitApplication takes the instance in esi (see there), which put
// instance, argc, the loop counters, the constant 1 and SystemParametersInfoA in the original's registers; `rect` is
// scoped to its block (it shares its slot with GetMouseSetUp's result: the frame was 0x10 bigger); the two early tests
// are two ifs (the first return then pops ebx alone, ahead of the other pushes); the command line is in a local
// (GetCommandLineA is called before &argc is pushed); and GetAltJustDown/GetTabJustDown return bool (`test al, al`).
// The original calls SetWindowLongA in two places sharing one SetWindowPos call, as the if/else below gives.
int WINAPI WinMain(HINSTANCE instance, HINSTANCE prevInstance, LPSTR cmdLine, int cmdShow)
{
    int argc;
    char** argv;
    RwV2d pos;
    STICKYKEYS savedStickyKeys;
    STICKYKEYS stickyKeys;
    int i;

    SystemParametersInfoA(0x2001, 0, 0, SPIF_SENDCHANGE);
    // 1ms sleeps for the frame limiter: sdl holds the 1ms timer period from its start

#if defined(NONMATCHING)
    // a restart for another renderer (#4688): the old process gone first
    WaitForRestartedProcess();
#endif

    if (isAlreadyRunning())
    {
        return FALSE;
    }

    // the known fix for the mouse that moves but neither clicks nor turns the camera, which comes with several cores:
    // the game on one
    {
        DWORD_PTR processMask, systemMask;

        if (GetProcessAffinityMask(GetCurrentProcess(), &processMask, &systemMask) && processMask)
        {
            SetProcessAffinityMask(GetCurrentProcess(), processMask & (~processMask + 1));
        }
    }

    if (RsEventHandler(rsINITIALIZE, NULL) == rsEVENTERROR)
    {
        return FALSE;
    }

    char* commandLine = GetCommandLineA();

    argv = CommandLineToArgv(commandLine, &argc);

    for (i = 1; i < argc; i++)
    {
        RsEventHandler(rsPREINITCOMMANDLINE, argv[i]);
    }

    if (NetIsNetworkLaunch() && !NetCheckClientFiles())
        return FALSE;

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
#if defined(_WIN32)
    SDL_SetWindowsMessageHook(WindowsMessageHook, NULL);
#endif
    SDL_AddEventWatch(EventWatch, NULL);
    // the gui's typing: sdl's text input, on for as long as the game runs as TranslateMessage's WM_CHARs were
    SDL_StartTextInput(s_window);

    ControlsManager.InitDefaultControlConfigMouse(MousePointerStateHelper.GetMouseSetUp(), FrontEndMenuManager.m_ControlMethod == CONTROL_METHOD_MOUSE_KEYBOARD);

#if defined(NONMATCHING)
    // the saved renderer's driver, before RenderWare starts (#4688)
    SelectSavedRenderer();
#endif

    if (!RsEventHandler(rsRWINITIALIZE, PSGLOBAL(m_field0)))
    {
        SDL_DestroyWindow(s_window);
        s_window = NULL;
#if defined(NONMATCHING)
        // a renderer that didn't start (no OpenGL 4.1, say): why, now and in the next start's dialog; after the
        // window's gone, which would hide the message
        RendererStartFailed();
#endif
        RsEventHandler(rsTERMINATE, NULL);
        return FALSE;
    }
#if defined(NONMATCHING)
    RendererStarted();
#endif

    // WS_POPUP's
    if (!bMultipleMonitors || PSGLOBAL(fullScreen))
    {
        SDL_SetWindowBordered(s_window, false);
        SDL_SetWindowResizable(s_window, false);
    }

    for (i = 1; i < argc; i++)
    {
        RsEventHandler(rsCOMMANDLINE, argv[i]);
    }

    {
        RwRect rect;

        rect.x = 0;
        rect.y = 0;
        rect.w = RsGlobal.screenWidth;
        rect.h = RsGlobal.screenHeight;

        RsEventHandler(rsCAMERASIZE, &rect);
    }

#if defined(_WIN32)
    SystemParametersInfoA(0x11, 0, 0, SPIF_SENDCHANGE);
    SystemParametersInfoA(0x56, 0, 0, SPIF_SENDCHANGE);
    SystemParametersInfoA(0x55, 0, 0, SPIF_SENDCHANGE);

    savedStickyKeys.cbSize = sizeof(STICKYKEYS);
    stickyKeys.cbSize = sizeof(STICKYKEYS);

    SystemParametersInfoA(SPI_GETSTICKYKEYS, sizeof(STICKYKEYS), &savedStickyKeys, SPIF_SENDCHANGE);

    stickyKeys.dwFlags = 0x100;

    SystemParametersInfoA(SPI_SETSTICKYKEYS, sizeof(STICKYKEYS), &stickyKeys, SPIF_SENDCHANGE);
#endif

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

    SetErrorMode(SEM_FAILCRITICALERRORS);

    pos.x = RsGlobal.screenWidth * 0.5f;
    pos.y = RsGlobal.screenHeight * 0.5f;

    bRWInitialised = TRUE;

    RsMouseSetPos(&pos);

    gamma.init();

    // boot goes straight from engine init to the world, no frontend or restart
    // under a debugger the game goes windowed right away, so a crash leaves the debugger reachable
    RwBool bDebugWindowed = IsUnderDebugger();

    while (!RsGlobal.quit)
    {
        if (bDebugWindowed && bRWInitialised && Scene.camera)
        {
            bDebugWindowed = FALSE;
            if (!IsWindowedMode())
                ToggleWindowedMode();
        }

        ProcessEvents();
        if (RsGlobal.quit)
        {
            break;
        }
        // sa-mp's window mode patches ForegroundApp's clear out (windowmode.cpp SetKeepRunning), fullscreen still stops
        else if (ForegroundApp || (IsWindowedMode() && gGameState == GS_PLAYING_GAME))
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
                    float cycles = (float)CTimer::GetCurrentTimeInCycles();
                    float ms = cycles / (float)CTimer::GetCyclesPerMillisecond();

                    if (bRWInitialised)
                    {
                        // sa-mp's /fpslimit: the menu frame limiter caps at RsGlobal.maxFPS, off is uncapped
                        float period = 1000.0f / RsGlobal.maxFPS;
                        if (!FrontEndMenuManager.m_PrefsFrameLimiter || period <= ms)
                        {
                            RsEventHandler(rsIDLE, (void*)TRUE);
                            // a frame that didn't centre the cursor (menu, chat, dialogs) lets it go
                            if (s_mouseClipped && !s_mouseCentred)
                            {
                                ReleaseMouse();
                                s_mouseClipped = FALSE;
                            }
                            s_mouseCentred = FALSE;
                        }
                        else if (period - ms > 2.0f)
                            PlatSleep((uint32_t)(period - ms) - 1);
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
    RsEventHandler(rsRWTERMINATE, NULL);
    SDL_DestroyWindow(s_window);
    s_window = NULL;
    RsEventHandler(rsTERMINATE, NULL);
    free(argv);
    SDL_ShowCursor();
#if defined(_WIN32)
    SystemParametersInfoA(SPI_SETSTICKYKEYS, sizeof(STICKYKEYS), &savedStickyKeys, SPIF_SENDCHANGE);
    SystemParametersInfoA(0x56, 1, 0, SPIF_SENDCHANGE);
    SystemParametersInfoA(0x55, 1, 0, SPIF_SENDCHANGE);
    SystemParametersInfoA(0x11, 1, 0, SPIF_SENDCHANGE);
#endif
    CMemoryMgr::Shutdown();
#if defined(_WIN32)
    SetErrorMode(0);
#endif
    SDL_Quit();
#if defined(_WIN32)
    SDL_UnregisterApp();
#endif

    return 0;
}
