// the frame: its order, from the game's step to the present, and the app's events
#include "Frame.h"

#include "../Audio/AudioEngine.h"
#include "../Audio/ScriptAudioStream.h"
#include "../Core/Maths/Maths.h"
#include "../Core/Timer.h"
#include "../FrontEnd/Frontend.h"
#include "../FrontEnd/Hud.h"
#include "../FrontEnd/Radar.h"
#include "../GUI/Gui.h"
#include "../ModLoader/ModLoader.h"
#include "../Network/NetGame.h"
#include "../Peds/Input/Pad.h"
#include "../Peds/Input/PadState.h"
#include "../Plugins/PluginManager.h"
#include "../Renderer/Color.h"
#include "../Renderer/Draw.h"
#include "../Renderer/Font.h"
#include "../Renderer/Pipes/CustomPipelinesCommon.h"
#include "../Renderer/RwStuff/Handy.h"
#include "../Renderer/RwStuff/Lights.h"
#include "../Renderer/RwStuff/RwCam.h"
#include "../Renderer/RwStuff/RwPlugins.h"
#include "../Renderer/RwStuff/Setup.h"
#include "../Renderer/Sprite2d.h"
#include "../Renderer/World/Coronas.h"
#include "../Renderer/World/Effects/Fx.h"
#include "../Renderer/World/Effects/SpecialFX.h"
#include "../Renderer/World/Effects/WaterCannon.h"
#include "../Renderer/World/Frame.h"
#include "../Renderer/World/FrameView.h"
#include "../Renderer/World/GpuScene.h"
#include "../Renderer/World/Occlusion.h"
#include "../Renderer/World/PointLights.h"
#include "../Renderer/World/PostEffects.h"
#include "../Renderer/World/RealTimeShadow.h"
#include "../Renderer/World/Renderer.h"
#include "../Renderer/World/RtShadows.h"
#include "../Renderer/World/Shadows.h"
#include "../Renderer/World/StencilShadows.h"
#include "../Renderer/World/VisibilityPlugins.h"
#include "../Vehicles/Heli.h"
#include "../World/Camera/Camera.h"
#include "../World/Game.h"
#include "../World/Objects/ObjectMaterial.h"
#include "../World/World.h"
#include "App.h"
#include "Skeleton.h"

#include <SDL3/SDL_timer.h>
#include <tracy/Tracy.hpp>

static CRGBA gColourTop;

static FrameTimings s_frameTimings;
static uint64 s_netTime;

const FrameTimings& GetFrameTimings()
{
    return s_frameTimings;
}

void DoRWStuffEndOfFrame()
{
    ASSERT(!rw::vk::inList(), "nothing can be presented while a frame is built");
    ZoneScopedN("DoRWStuffEndOfFrame");
    Scene.camera->endUpdate();
    RsCameraShowRaster(Scene.camera);
    FrameMark;
}

static rw::bool32 Initialise3D(void* param)
{
    if (RsRwInitialize(param))
    {
        return CGame::InitialiseRenderWare();
    }
    return FALSE;
}

static void Terminate3D(void* param)
{
    CGame::ShutdownRenderWare();

    // no gamma ramp restore, brightness is a curve over the frame and the desktop's ramp is never changed
    RsRwTerminate();
}

void InitialiseGame()
{
    CGame::Initialise("DATA\\GTA.DAT");

    AudioEngine.Restart();
}

// what sa-mp and the plugins did in the d3d device's Present, the menu's frames run it too
static void ProcessPresentHook()
{
    uint64 netStart = SDL_GetTicksNS();
    NetGameProcessFrame();
    ScriptAudioStreamsProcess();
    s_netTime = SDL_GetTicksNS() - netStart;
    CPluginManager::Present();
}

static bool IsSceneSeen()
{
    return !FrontEndMenuManager.m_field5c && TheCamera.GetScreenFadeStatus() != DARK_SCREEN;
}

// the input, the world, the network, the plugins and the sound
static void ProcessGame(bool bDrawn)
{
    // nvidia reflex: the frame's markers, the device marks its submit and present
    rw::vk::reflexMarker(rw::vk::REFLEX_SIMULATION_START);

    CTimer::Update();

    // mod loader: the refresh asked for, before the world's processed and its render lists are built
    CModLoader::Process();

    UpdateRenderSettings();
    CustomPipeUpdateWind();
    CustomPipeUpdateTessellation();

    CSprite2d::InitPerFrame();
    CFont::InitPerFrame();

    CPointLights::InitForFrame();

    // the pads take the pumped input first thing
    rw::vk::reflexMarker(rw::vk::REFLEX_INPUT_SAMPLE);
    CGame::Process();

    if (bDrawn)
    {
        ProcessPresentHook();
        const bool bScene = IsSceneSeen();
        if (bScene)
        {
            rw::V2d pos = {RsGlobal.screenWidth * 0.5f, RsGlobal.screenHeight * 0.5f};
            RsMouseSetPos(&pos);
        }
        GuiProcess(bScene);
    }

    // the sounds' job reads the entities, the camera and the player from here on
    AudioEngine.Service(true);

    UpdateRenderEnv();
    SetLightsWithTimeOfDayColour(Scene.world);

    rw::vk::reflexMarker(rw::vk::REFLEX_SIMULATION_END);
}

// what the frame draws is found and copied, nothing is drawn yet
static void BuildScene()
{
    CRenderer::ConstructRenderList();

    CRenderer::PreRender();

    // the peds' shots come next: up to here nothing starts a sound, loads a bank, moves the camera or deletes an entity
    AudioEngine.FinishService();

    CWorld::ProcessPedsAfterPreRender();
    NetGameProcessPedsAfterPreRender();

    g_realTimeShadowMan.Update();

    // from here on the scene's drawing reads this, not the game's
    TakeFrameView();

    // before the mirror's pass, it draws them too
    CPointLights::BeforeRender();
    CGpuScene::Dispatch();
    COcclusion::CaptureDepth();

    // the objects are collected with what it changes
    ObjectMaterialsPreRender();
    StartSceneCollect();

    // what asks the world where to draw, splashes or makes a sound
    CCoronas::BeforeRender();
    CWaterCannons::BeforeRender();
    CShadows::BeforeRender();
    StencilShadowsBeforeRender();
    // after the coronas and the shadows, it gives them the next frame's
    CHeli::BeforeRender();
    CSpecialFX::BeforeRender();
    g_fx.BeforeRender();
    CPostEffects::BeforeRender();
    CHud::BeforeRender();
    CRadar::BeforeRender();
    GuiBeforeRender();
}

static void BuildMenu()
{
    AudioEngine.FinishService();
    CHud::BeforeRender();
    GuiBeforeRender();
}

static void RenderScenePasses()
{
    CMirrors::BeforeMainRender();

    if (g_view.weather.LightningFlash)
    {
        g_view.colours.m_nSkyBottomRed = g_view.colours.m_nSkyBottomGreen = g_view.colours.m_nSkyBottomBlue = 255;
        DoRWStuffStartOfFrame_Horizon(255, 255, 255, 255, 255, 255, 255);
    }
    else
        DoRWStuffStartOfFrame_Horizon(g_view.colours.m_nSkyTopRed, g_view.colours.m_nSkyTopGreen, g_view.colours.m_nSkyTopBlue, g_view.colours.m_nSkyBottomRed,
                                      g_view.colours.m_nSkyBottomGreen, g_view.colours.m_nSkyBottomBlue, 255);

    DefinedState();

    Scene.camera->setFarPlane(g_view.colours.m_fFarClip);
    Scene.camera->fogPlane = g_view.colours.m_fFogStart;

    CMirrors::RenderMirrorBuffer();

    RenderScene(true);
    RenderWeaponPeds();

    RenderEffects();

    if ((TheCamera.GetBlurType() == 0 || TheCamera.GetBlurType() == 2) && TheCamera.m_ScreenReductionPercentage > 0.0f)
        TheCamera.SetMotionBlurAlpha(150);

    TheCamera.RenderMotionBlur();

    Render2dStuff();
}

static void RenderMenuBackground()
{
    CDraw::CalculateAspectRatio(FrontEndMenuManager.m_PrefsUseWideScreen, TheCamera.m_WideScreenOn);
    CameraSize(Scene.camera, NULL, CMaths::Tan(CDraw::GetFOV() * (PI / 360.0f)), CDraw::GetAspectRatio());
    CVisibilityPlugins::SetRenderWareCamera(Scene.camera);
    Scene.camera->clear((rw::RGBA*)&gColourTop, rw::Camera::CLEARZ);
    RsCameraBeginUpdate(Scene.camera);
}

// the menu, the fade and the gui, over the scene
static void RenderOverlays()
{
    drawMenu();

    rw::SetRenderStatePtr(rw::TEXTURERASTER, nullptr);
    DoFade();

    Render2dStuffAfterFade();

    // the gui changes the world
    WaitForSceneBuild();

    // samp: the gui overlay of its d3d9 present hook, over the fade
    GuiRender();
}

// all that a frame draws, in its order. it's put in here while the world stands still, and drawn from here alone
static rw::vk::FrameList* s_pFrameList;

static void BuildFrame()
{
    ZoneScopedN("BuildFrame");
    const bool bScene = IsSceneSeen();
    if (bScene)
    {
        BuildScene();
        // samp: textdraw model previews render to texture before the main camera update
        GuiPreRender();
        if (AreRtShadowsEnabled() || AreRtReflectionsEnabled())
            WaitForSceneCollect();
        RtShadowsBuild();
    }
    else
        BuildMenu();

    if (!s_pFrameList)
        s_pFrameList = rw::vk::createFrameList();
    rw::vk::beginFrameList(s_pFrameList);
    if (bScene)
        RenderScenePasses();
    else
        RenderMenuBackground();
    RenderOverlays();
    rw::vk::endFrameList(s_pFrameList);
}

static void DrawFrame()
{
    ZoneScopedN("DrawFrame");
    rw::vk::drawFrameList(s_pFrameList);
    EndSceneParts();
    rw::vk::deleteDrawn();
}

// a frame: the game, what is drawn of it, the drawing and the present, one after another
void Idle(void* param)
{
    ZoneScopedN("Idle");
    // no minimum frame time (sa-mp's 2 ms, the original's 14), the frame limiter in the menu caps instead

    const bool bDrawn = param != NULL;
    const uint64 frameStart = SDL_GetTicksNS();
    rw::vk::queueGpuWork(TRUE);
    ProcessGame(bDrawn);
    if (!bDrawn)
    {
        rw::vk::deleteDrawn();
        rw::vk::flushGpuWork();
        AudioEngine.FinishService();
        return;
    }
    const uint64 updated = SDL_GetTicksNS();

    // from here the frame is built and recorded, the present thread submits it
    rw::vk::reflexMarker(rw::vk::REFLEX_RENDERSUBMIT_START);

    BuildFrame();
    const uint64 built = SDL_GetTicksNS();
    DrawFrame();
    const uint64 drawn = SDL_GetTicksNS();
    DoRWStuffEndOfFrame();
    const uint64 frameEnd = SDL_GetTicksNS();

    s_frameTimings.update = updated - frameStart - s_netTime;
    s_frameTimings.build = built - updated;
    s_frameTimings.draw = drawn - built;
    s_frameTimings.net = s_netTime;
    s_frameTimings.present = frameEnd - drawn;
}

RsEventStatus AppEventHandler(RsEvent event, void* param)
{
    switch (event)
    {
        case rsINITIALIZE:
            CGame::InitialiseOnceBeforeRW();
            return RsInitialize() ? rsEVENTPROCESSED : rsEVENTERROR;

        case rsCAMERASIZE:
        {
            float ViewWindow = CMaths::Tan(CDraw::GetFOV() * (PI / 360.0f));
            CameraSize(Scene.camera, (rw::Rect*)param, ViewWindow, 4.0f / 3.0f);
            return rsEVENTPROCESSED;
        }

        case rsRWINITIALIZE:
        {
            rw::bool32 rt = Initialise3D(param);
            return rt ? rsEVENTPROCESSED : rsEVENTERROR;
        }

        case rsRWTERMINATE:
            Terminate3D(param);
            return rsEVENTPROCESSED;

        case rsTERMINATE:
            CGame::FinalShutdown();
            return rsEVENTPROCESSED;

        case rsPLUGINATTACH:
            return PluginAttach() ? rsEVENTPROCESSED : rsEVENTERROR;

        case rsINPUTDEVICEATTACH:
            AttachInputDevices();
            return rsEVENTPROCESSED;

        case rsIDLE:
            Idle(param);
            return rsEVENTPROCESSED;

        default:
            return rsEVENTNOTPROCESSED;
    }
}
