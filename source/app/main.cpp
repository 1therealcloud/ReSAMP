// the game's start, its main loop and what renderware's skeleton asks of the platform
// windows' types and messages, which the gui takes (windows.h itself on windows)
#include "../platform/wintypes.h"

#include <SDL3/SDL.h>
// WinMain is the game's own, sdl only registers the window class
#define SDL_MAIN_HANDLED
#include "../Archive/ArchiveFiles.h"
#include "../Audio/AEAudioHardware.h"
#include "../Audio/AEAudioMixer.h"
#include "../Audio/AudioEngine.h"
#include "../Core/Camera.h"
#include "../Core/ExtraSettings.h"
#include "../Core/FileMgr.h"
#include "../Core/Game.h"
#include "../Core/Main.h"
#include "../Core/Pad.h"
#include "../Core/controllerconfig.h"
#include "../FrontEnd/Frontend.h"
#include "../FrontEnd/loadingscreen.h"
#include "../GUI/DXUT/dxutgui.h"
#include "../GUI/ImGuiMenu.h"
#include "../GUI/console.h"
#include "../GUI/screenshot.h"
#include "../ModLoader/ModLoader.h"
#include "../Plugins/PluginManager.h"
#include "../Network/netgame.h"
#include "../Peds/Ped.h"
#include "../Renderer/PostEffects.h"
#include "../RwStuff/MemoryMgr.h"
#include "../RwStuff/setup.h"
#include "../Text/text.h"
#include "../platform/platform.h"
#include "skeleton.h"
#include "app.h"
#include "internal.h"
#include "startuplog.h"

#include <SDL3/SDL_main.h>
#include <tracy/Tracy.hpp>

#include <string.h>
#include <string>

extern bool anisotropySupported;

rw::bool32 gbSaveDialogMode; // the device dialog chose a new mode
static const char* AppClassName = "Grand theft auto San Andreas";

rw::bool32 ForegroundApp = TRUE;

psGlobalType PsGlobal;

uint32 gGameState;

// 16384 bytes, the size of MemoryMgr's scratch heap over it
int32 PC_Scratch[4096];

rw::bool32 bRWInitialised;

rw::bool32 bWindowActive;

char* InitUserDirectories()
{
    static char gUserTracksDir[256];
    static char gGalleryDir[256];
    static char gUserFilesDir[256];
    // built once, other threads read it while the main thread keeps calling this
    if (gUserFilesDir[0])
        return gUserFilesDir;

    // the documents folder from sdl, the original read the shell folders' registry key; off windows the
    // user's data folder (~/.local/share)
    if (GetUserDataDirectory(gUserFilesDir, sizeof(gUserFilesDir) - 32))
    {
        StrCat(gUserFilesDir, PATH_SEPARATOR_STRING "GTA San Andreas User Files");

        if (!PathExists(gUserFilesDir))
            MakeDirectory(gUserFilesDir);

        StrCopy(gGalleryDir, gUserFilesDir);
        StrCat(gGalleryDir, PATH_SEPARATOR_STRING "Gallery");

        if (!PathExists(gGalleryDir))
            MakeDirectory(gGalleryDir);

        StrCopy(gUserTracksDir, gUserFilesDir);
        StrCat(gUserTracksDir, PATH_SEPARATOR_STRING "User Tracks");

        if (!PathExists(gUserTracksDir))
            MakeDirectory(gUserTracksDir);

        return gUserFilesDir;
    }

    StrCopy(gUserFilesDir, "data");

    return gUserFilesDir;
}

rw::bool32 RsCameraBeginUpdate(rw::Camera* pCamera)
{
    // librw's begin update can't fail, so the original's deactivation on a lost device never happens
    Scene.camera->beginUpdate();

    return TRUE;
}

void RsCameraShowRaster(rw::Camera* camera)
{
    ZoneScopedN("RsCameraShowRaster");
    // sa-mp takes the f8 screenshot at the start of Present
    ClientProcessScreenshot();
    // the imgui menu's frame, the show draws it over this one
    CImGuiMenu::Frame();
    // no vsync, the frame limiter caps by time
    camera->showRaster(0);
}

uint32 RsTimer()
{
    // sdl's millisecond clock in place of timeGetTime (sdl holds the 1ms timer period itself)
    return (uint32)SDL_GetTicks();
}

// the frame being drawn, read back through librw's camera raster (gl's back buffer, bottom up rgb), in
// place of d3d9's front buffer; windowed, the original grabs the window's frame too
rw::Image* RsGrabScreen(rw::Camera* camera)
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

void InitialiseLanguage()
{
    uint16_t systemId, userId, layoutId;
    // GetSystemDefaultLCID's, GetUserDefaultLCID's and GetKeyboardLayout's
    GetLanguageIds(&systemId, &userId, &layoutId);
    int systemLanguage = PRIMARYLANGID(systemId);
    int userLanguage = PRIMARYLANGID(userId);
    int layoutLanguage = PRIMARYLANGID(layoutId);
    int userSubLanguage = SUBLANGID(userId);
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

rw::bool32 isAlreadyRunning()
{
    if (AcquireSingleInstance(AppClassName))
        return FALSE;

#if defined(PLATFORM_WINDOWS)
    // the other copy's window to the front (sdl's window class is registered under AppClassName)
    if (HWND window = FindWindowA(AppClassName, "GTA:SA:MP"))
        SetForegroundWindow(window);
#endif

    return TRUE;
}

void isAnisotropySupported()
{
    // gl3 filters anisotropically where the driver has the extension
    anisotropySupported = TRUE;
}

#if defined(PLATFORM_WINDOWS)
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

// the window size and frame limit before the video mode changes them
#define RS_DEFAULT_SCREEN_WIDTH 640
#define RS_DEFAULT_SCREEN_HEIGHT 480
#define RS_DEFAULT_MAX_FPS 30

rw::bool32 RsInitialize()
{
    RsGlobal.appName = "GTA: San Andreas";
    RsGlobal.screenWidth = RS_DEFAULT_SCREEN_WIDTH;
    RsGlobal.screenHeight = RS_DEFAULT_SCREEN_HEIGHT;
    RsGlobal.maxFPS = RS_DEFAULT_MAX_FPS;
    RsGlobal.quit = FALSE;

    PsGlobal.lastMousePos.y = 0.0f;
    PsGlobal.lastMousePos.x = 0.0f;
    PsGlobal.fullScreen = FALSE;
    PsGlobal.m_field1c = NULL;
    PsGlobal.m_field20 = NULL;
    PsGlobal.m_field24 = NULL;
    RsGlobal.ps = &PsGlobal;

    // the window, input and timers are sdl's (the original's were win32 and directinput)
    SDL_SetMainReady();
#if defined(PLATFORM_WINDOWS)
    // the window class keeps the original's name (isAlreadyRunning finds the other copy by it) and its icon
    SDL_RegisterApp(AppClassName, 0, NULL); // sdl takes the exe's module for NULL
    SDL_SetHint(SDL_HINT_WINDOWS_INTRESOURCE_ICON, "100");
    SDL_SetHint(SDL_HINT_WINDOWS_INTRESOURCE_ICON_SMALL, "100");
#endif
    // letters keep their latin keycodes on other layouts (MapVirtualKey's), the french number row keeps its own
    SDL_SetHint(SDL_HINT_KEYCODE_OPTIONS, "latin_letters");
#if defined(PLATFORM_WINDOWS)
    // fullscreen goes away on focus loss as d3d9's exclusive mode did, sdl gives the desktop its mode back meanwhile
    SDL_SetHint(SDL_HINT_VIDEO_MINIMIZE_ON_FOCUS_LOSS, "1");
#else
    // fullscreen is the game's own, sdl mustn't minimize the window on focus loss for it
    SDL_SetHint(SDL_HINT_VIDEO_MINIMIZE_ON_FOCUS_LOSS, "0");
#endif
    if (!SDL_Init(SDL_INIT_VIDEO))
    {
        CConsole::Print("! sdl video didn't start: %s", SDL_GetError());
        ShowMessageBox(RsGlobal.appName, SDL_GetError(), MESSAGEBOX_ERROR);
        return FALSE;
    }

#if defined(PLATFORM_WINDOWS)
    s_displayModesThread = SDL_CreateThread(ListDisplayModes, "ListDisplayModes", NULL);
#endif

    if (!SDL_InitSubSystem(SDL_INIT_GAMEPAD))
    {
        CConsole::Print("! sdl gamepad didn't start: %s", SDL_GetError());
        ShowMessageBox(RsGlobal.appName, SDL_GetError(), MESSAGEBOX_ERROR);
        return FALSE;
    }

    CFileMgr::Initialise();
    // mod loader: before the game loads anything, its files can come from the mods
    CModLoader::Init();
    InitUserDirectories();
    InitialiseLanguage();

    gGameState = GS_START_UP;

    FrontEndMenuManager.LoadSettings();
    // extra graphics settings: extrasettings.ini, before the device needs them
    CExtraSettings::Load();

    // no directsound check for a sound card (WIN_NSC), the audio's own start reports its failure

    TheText.Unload();

    return TRUE;
}

#if defined(PLATFORM_WINDOWS)
static STICKYKEYS s_savedStickyKeys;

// the screen saver, the monitor's power saving and the sticky keys hotkey off while the game runs
static void DisableSystemSettings()
{
    STICKYKEYS stickyKeys;

    SystemParametersInfoA(SPI_SETSCREENSAVEACTIVE, 0, 0, SPIF_SENDCHANGE);
    SystemParametersInfoA(SPI_SETPOWEROFFACTIVE, 0, 0, SPIF_SENDCHANGE);
    SystemParametersInfoA(SPI_SETLOWPOWERACTIVE, 0, 0, SPIF_SENDCHANGE);

    s_savedStickyKeys.cbSize = sizeof(STICKYKEYS);
    stickyKeys.cbSize = sizeof(STICKYKEYS);

    SystemParametersInfoA(SPI_GETSTICKYKEYS, sizeof(STICKYKEYS), &s_savedStickyKeys, SPIF_SENDCHANGE);

    // SKF_HOTKEYACTIVE off, and sticky keys with it
    stickyKeys.dwFlags = 0x100;

    SystemParametersInfoA(SPI_SETSTICKYKEYS, sizeof(STICKYKEYS), &stickyKeys, SPIF_SENDCHANGE);
}

static void RestoreSystemSettings()
{
    SystemParametersInfoA(SPI_SETSTICKYKEYS, sizeof(STICKYKEYS), &s_savedStickyKeys, SPIF_SENDCHANGE);
    SystemParametersInfoA(SPI_SETPOWEROFFACTIVE, 1, 0, SPIF_SENDCHANGE);
    SystemParametersInfoA(SPI_SETLOWPOWERACTIVE, 1, 0, SPIF_SENDCHANGE);
    SystemParametersInfoA(SPI_SETSCREENSAVEACTIVE, 1, 0, SPIF_SENDCHANGE);
}
#endif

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

// a start that failed, the mod loader's watcher thread mustn't outlive it
static int StartFailed()
{
    CModLoader::Shutdown();
    return FALSE;
}

#if defined(PLATFORM_WINDOWS)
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

#if defined(PLATFORM_WINDOWS)
    SystemParametersInfoA(SPI_SETFOREGROUNDLOCKTIMEOUT, 0, 0, SPIF_SENDCHANGE);
#endif
    // 1ms sleeps for the frame limiter: sdl holds the 1ms timer period from its start

    // console.ini, before the single instance check its multiprocess option skips and the log its start opens
    CConsole::Init();
    // sampfuncs' multiprocess lets another copy run
    if (!CConsole::GetOption(CONSOLE_MULTIPROCESS) && isAlreadyRunning())
    {
        CConsole::Print("! the game is already running, this copy quits");
        return FALSE;
    }
    CConsole::Start();

    if (RsEventHandler(rsINITIALIZE, NULL) == rsEVENTERROR)
    {
        CConsole::Print("! the platform didn't initialise");
        return StartFailed();
    }

    argv = GetCommandLineArgs(&argc);
    LogStartup(argc, argv);

    for (i = 1; i < argc; i++)
    {
        if (strcmp(argv[i], "-w") == 0)
            gbStartWindowed = TRUE;
    }
    // sampfuncs' window mode
    if (CConsole::GetOption(CONSOLE_WINDOW_MODE))
        gbStartWindowed = TRUE;

    if (NetIsNetworkLaunch() && !NetCheckClientFiles())
    {
        CConsole::Print("! sa-mp's client files are missing or wrong");
        return StartFailed();
    }

    // sa-mp's dllmain loads samp.saa before the game starts, its files come ahead of the disk's from then on.
    // a message and out where the original stopped at a breakpoint (int 3)
    if (NetIsNetworkLaunch() && !ArchiveLoad())
    {
        CConsole::Print("! samp.saa couldn't be loaded");
        ShowMessageBox("SA-MP", "samp.saa couldn't be loaded.", MESSAGEBOX_ERROR);
        return StartFailed();
    }

    // mod loader: a merged data file starts from samp.saa's version (its gta.dat has sa-mp's images, ides and ipl)
    CModLoader::InitData();

    PSGLOBAL(m_field0) = InitInstance(instance);

    if (!PSGLOBAL(m_field0))
    {
        std::string error = SDL_GetError();
        CConsole::Print("! the window couldn't be created: %s", error.c_str());
        ShowMessageBox(RsGlobal.appName, ("Couldn't create the game's window.\n\n" + error).c_str(), MESSAGEBOX_ERROR);
        return StartFailed();
    }

    PSGLOBAL(m_field4) = instance;

    ControlsManager.MakeControllerActionsBlank();
    ControlsManager.InitDefaultControlConfiguration();

    DInput_InitMouseDevice(false);
    diPadInit();
#if defined(PLATFORM_WINDOWS)
    SDL_SetWindowsMessageHook(SizeMoveHook, NULL);
#endif
    SDL_AddEventWatch(EventWatch, NULL);
    // the gui's typing: sdl's text input, on for as long as the game runs as TranslateMessage's WM_CHARs were
    SDL_StartTextInput(gWindow);

    ControlsManager.InitDefaultControlConfigMouse(MousePointerStateHelper.GetMouseSetUp(), FrontEndMenuManager.m_ControlMethod == CONTROL_METHOD_MOUSE_KEYBOARD);

#if defined(PLATFORM_WINDOWS)
    SDL_WaitThread(s_displayModesThread, NULL);
    s_displayModesThread = NULL;
#endif
    if (!RsEventHandler(rsRWINITIALIZE, PSGLOBAL(m_field0)))
    {
        // the driver's reason from librw, empty when the failure came after the device started
        const char* reason = rw::getErrorText();
#ifdef RW_VULKAN
        const char* api = "Vulkan 1.3";
#else
        const char* api = "OpenGL 3.3";
#endif
        CConsole::Print("! renderer failed to start (%s): %s", api, *reason ? reason : "unknown error");
        char message[1024];
        snprintf(message, sizeof(message),
                 "Couldn't start the renderer.\n\nThe game needs a graphics card and driver with %s support, update your graphics driver.\n\n%s", api,
                 *reason ? reason : "");
        ShowMessageBox(RsGlobal.appName, message, MESSAGEBOX_ERROR);
        SDL_DestroyWindow(gWindow);
        gWindow = NULL;
        RsEventHandler(rsTERMINATE, NULL);
        return StartFailed();
    }

    CImGuiMenu::Init(gWindow);

    // WS_POPUP's
    if (!bMultipleMonitors || PSGLOBAL(fullScreen))
    {
        SDL_SetWindowBordered(gWindow, false);
        SDL_SetWindowResizable(gWindow, false);
    }
    // the exclusive mode RwD3D9's device creation took, which the gl3 device leaves to the window
    // with -w or under a debugger the game goes windowed right away, the latter so a crash leaves the debugger reachable
    rw::bool32 bStartWindowed = DebuggerAttached() || gbStartWindowed;

    // optimisation: a windowed start leaves the window hidden and out of fullscreen until the toggle below shows it
    // windowed, the display's mode change there and back took near a second
    if (PSGLOBAL(fullScreen) && !bStartWindowed)
        ApplyVideoMode(GcurSelVM);

    {
        rw::Rect rect;

        rect.x = 0;
        rect.y = 0;
        rect.w = RsGlobal.screenWidth;
        rect.h = RsGlobal.screenHeight;

        RsEventHandler(rsCAMERASIZE, &rect);
    }

#if defined(PLATFORM_WINDOWS)
    DisableSystemSettings();
#endif

    if (!bStartWindowed)
        SDL_ShowWindow(gWindow);
    SDL_HideCursor();

    CFileMgr::SetDirMyDocuments();

    s_native file = CFileMgr::OpenFile("gta_sa.set", "rb", true);

    if (file)
    {
        if (!ControlsManager.LoadSettings(file))
        {
            ControlsManager.ReinitControls();
        }

        CFileMgr::CloseFile(file);
    }

    CFileMgr::SetDir("");

    if (gbSaveDialogMode)
        FrontEndMenuManager.SaveSettings();

    pos.x = RsGlobal.screenWidth * 0.5f;
    pos.y = RsGlobal.screenHeight * 0.5f;

    bRWInitialised = TRUE;

    RsMouseSetPos(&pos);

    GammaTable.init();
    CPluginManager::Initialise();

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
                SDL_ShowWindow(gWindow);
            }
        }

        // nvidia reflex: the playing game's frame waits before its events are pumped. the menu's and the background's
        // frames are the limiter's: the driver doesn't hold the menu to the cap, nor wake the background in time
        bool bReflexPaced = bRWInitialised && gGameState == GS_PLAYING_GAME && ForegroundApp && !FrontEndMenuManager.IsField5cSet() && ReflexSleep();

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
                    CConsole::Print("* init: essentials");
                    if (!CGame::InitialiseEssentialsAfterRW())
                    {
                        CConsole::Print("! init: essentials failed, the game quits");
                        RsGlobal.quit = TRUE;
                    }

                    CConsole::Print("* init: core data");
                    CGame::InitialiseCoreDataAfterRW();

                    isAnisotropySupported();

                    FrontEndMenuManager.m_field33 = false;
                    FrontEndMenuManager.m_field5c = false;
                    FrontEndMenuManager.DoSettingsBeforeStartingAGame();
                    CPluginManager::NewGame();

                    CTimer::Stop();

                    gGameState = GS_INIT_PLAYING_GAME;
                    break;

                case GS_INIT_PLAYING_GAME:
                    // sa-mp: show title only for game load; disable loading music
                    CLoadingScreen::Init(false, false);
                    CLoadingScreen::DoPCTitleFadeIn();
                    CConsole::Print("* init: game");
                    InitialiseGame();
                    CConsole::Print("* init: done");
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
                            // only after a few, so a single one doesn't drop and retake the grab
                            gFramesNotCentred = gMouseCentred ? 0 : gFramesNotCentred + 1;
#if defined(PLATFORM_WINDOWS)
                            if (gMouseClipped && gFramesNotCentred >= 1)
#else
                            if (gMouseClipped && gFramesNotCentred >= 3)
#endif
                            {
                                ReleaseMouse();
                                gMouseClipped = FALSE;
                            }
                            gMouseCentred = FALSE;
                        }
                        // wait out the rest of the period instead of spinning the last ms
                        else
                            SDL_DelayPrecise((uint64_t)((period - ms) * 1000000.0f));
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

            SDL_Delay(100);
        }
    }

    bRWInitialised = FALSE;

    FrontEndMenuManager.UnloadTextures();

    CPluginManager::Shutdown();

    if (gGameState == GS_PLAYING_GAME)
    {
        CGame::Shutdown();
    }

    AudioEngine.Shutdown();
    FreeVideoModeList();
    CImGuiMenu::Shutdown();
    CConsole::Shutdown();
    RsEventHandler(rsRWTERMINATE, NULL);
    SDL_DestroyWindow(gWindow);
    gWindow = NULL;
    RsEventHandler(rsTERMINATE, NULL);
    SDL_ShowCursor();
#if defined(PLATFORM_WINDOWS)
    RestoreSystemSettings();
#endif
    CModLoader::Shutdown(); // mod loader
    SDL_Quit();
#if defined(PLATFORM_WINDOWS)
    SDL_UnregisterApp();
#endif

    return 0;
}

#if !defined(PLATFORM_WINDOWS)
int main(int argc, char** argv)
{
    SetCommandLineArgs(argc, argv);
#if defined(PLATFORM_MACOS)
    SetAppDefaults();
    // the finder starts it in the home folder, the game's files are next to it
    const char* folder = SDL_GetBasePath();
    if (folder && !PathExists("models/gta3.img"))
        SetWorkingDirectory(folder);
#ifdef RW_VULKAN
    // vulkan is moltenvk's, next to the game; without it sdl looks for an installed one
    std::string vulkan = std::string(folder ? folder : "./") + "libMoltenVK.dylib";
    if (PathExists(vulkan.c_str()))
        SDL_SetHint(SDL_HINT_VULKAN_LIBRARY, vulkan.c_str());
#endif
#endif
    return GameMain(NULL);
}
#endif
