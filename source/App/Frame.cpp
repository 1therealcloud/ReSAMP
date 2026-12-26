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
    ZoneScopedN("DoRWStuffEndOfFrame");
    Scene.camera->endUpdate();

    // sa-mp's Present hook, so the menu's frames run it too
    uint64 netStart = SDL_GetTicksNS();
    NetGameProcessFrame();
    ScriptAudioStreamsProcess();
    s_netTime = SDL_GetTicksNS() - netStart;
    CPluginManager::Present();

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

void Idle(void* param)
{
    ZoneScopedN("Idle");
    // no minimum frame time (sa-mp's 2 ms, the original's 14), the frame limiter in the menu caps instead

    uint64 frameStart = SDL_GetTicksNS();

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

    AudioEngine.Service(true);

    UpdateRenderEnv();
    SetLightsWithTimeOfDayColour(Scene.world);

    rw::vk::reflexMarker(rw::vk::REFLEX_SIMULATION_END);

    if (param == NULL)
    {
        AudioEngine.FinishService();
        return;
    }

    uint64 updated = SDL_GetTicksNS();

    // from here the frame is built and recorded, the present thread submits it
    rw::vk::reflexMarker(rw::vk::REFLEX_RENDERSUBMIT_START);

    if (!FrontEndMenuManager.m_field5c && TheCamera.GetScreenFadeStatus() != DARK_SCREEN)
    {
        rw::V2d pos;
        pos.x = RsGlobal.screenWidth * 0.5f;
        pos.y = RsGlobal.screenHeight * 0.5f;
        RsMouseSetPos(&pos);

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

        CMirrors::BeforeMainRender();

        // samp: textdraw model previews render to texture before the main camera update
        GuiPreRender();

        // optimisation: before the camera's update, whose pass the build would otherwise end and begin again,
        // resolving its multisampled colour for nothing
        if (AreRtShadowsEnabled() || AreRtReflectionsEnabled())
            WaitForSceneCollect();
        RtShadowsBuild();

        if (g_view.weather.LightningFlash)
        {
            g_view.colours.m_nSkyBottomRed = g_view.colours.m_nSkyBottomGreen = g_view.colours.m_nSkyBottomBlue = 255;
            if (!DoRWStuffStartOfFrame_Horizon(255, 255, 255, 255, 255, 255, 255))
            {
                WaitForSceneParts();
                return;
            }
        }
        else
        {
            if (!DoRWStuffStartOfFrame_Horizon(g_view.colours.m_nSkyTopRed, g_view.colours.m_nSkyTopGreen, g_view.colours.m_nSkyTopBlue, g_view.colours.m_nSkyBottomRed,
                                               g_view.colours.m_nSkyBottomGreen, g_view.colours.m_nSkyBottomBlue, 255))
            {
                WaitForSceneParts();
                return;
            }
        }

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
    else
    {
        AudioEngine.FinishService();
        CHud::BeforeRender();
        GuiBeforeRender();
        CDraw::CalculateAspectRatio(FrontEndMenuManager.m_PrefsUseWideScreen, TheCamera.m_WideScreenOn);
        CameraSize(Scene.camera, NULL, CMaths::Tan(CDraw::GetFOV() * (PI / 360.0f)), CDraw::GetAspectRatio());
        CVisibilityPlugins::SetRenderWareCamera(Scene.camera);
        Scene.camera->clear((rw::RGBA*)&gColourTop, rw::Camera::CLEARZ);
        if (!RsCameraBeginUpdate(Scene.camera))
            return;
    }

    uint64 rendered = SDL_GetTicksNS();

    drawMenu();

    rw::SetRenderStatePtr(rw::TEXTURERASTER, nullptr);
    DoFade();

    Render2dStuffAfterFade();

    // the gui and the net change the world
    WaitForSceneParts();

    // samp: the gui overlay of its d3d9 present hook, over the fade
    GuiRender();

    uint64 drawn = SDL_GetTicksNS();
    DoRWStuffEndOfFrame();
    uint64 frameEnd = SDL_GetTicksNS();

    s_frameTimings.update = updated - frameStart;
    s_frameTimings.scene = rendered - updated;
    s_frameTimings.ui = drawn - rendered;
    s_frameTimings.net = s_netTime;
    s_frameTimings.present = frameEnd - drawn - s_netTime;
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
