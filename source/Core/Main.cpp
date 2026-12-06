#include "../Audio/AudioEngine.h"
#include "../Collision/CollisionPlugin.h"
#include "../Control/garages.h"
#include "../Control/pickups.h"
#include "../Effects/fx.h"
#include "../FrontEnd/Frontend.h"
#include "../FrontEnd/hud.h"
#include "../FrontEnd/loadingscreen.h"
#include "../GUI/gui.h"
#include "../Maths/Maths.h"
#include "../Maths/Rect.h"
#include "../Objects/BreakObject.h"
#include "../Peds/PlayerPed.h"
#include "../Peds/PopCycle.h"
#include "../Pipes/CarFXRenderer.h"
#include "../Pipes/CustomBuildingRenderer.h"
#include "../Renderer/2DEffect.h"
#include "../Renderer/Coronas.h"
#include "../Renderer/Draw.h"
#include "../Renderer/PostEffects.h"
#include "../Renderer/RealTimeShadow.h"
#include "../Renderer/Shadows.h"
#include "../Renderer/Sprite.h"
#include "../Renderer/birds.h"
#include "../Renderer/clouds.h"
#include "../Renderer/color.h"
#include "../Renderer/fluff.h"
#include "../Renderer/font.h"
#include "../Renderer/glass.h"
#include "../Renderer/pointlights.h"
#include "../Renderer/skidmarks.h"
#include "../Renderer/specialfx.h"
#include "../Renderer/sprite2d.h"
#include "../Renderer/watercannon.h"
#include "../Renderer/weather.h"
#include "../RwStuff/PipelinePlugin.h"
#include "../RwStuff/TxdStore.h"
#include "../RwStuff/VisibilityPlugins.h"
#include "../RwStuff/handy.h"
#include "../RwStuff/lights.h"
#include "../RwStuff/setup.h"
#include "../Scripts/ScriptState.h"
#include "../Text/messages.h"
#include "../Vehicles/Heli.h"
#include "../Vehicles/WaterLevel.h"
#include "../Weapons/WeaponEffects.h"
#include "../skeleton/skeleton.h"
#include "Camera.h"
#include "Debug.h"
#include "Game.h"
#include "Pad.h"
#include "Renderer.h"
#include "TimeCycle.h"
#include "Timer.h"
#include "World.h"
#include "player.h"
#include "ropes.h"
#include "user.h"

#include <rpanisot.h>
#include <rphanim.h>
#include <rpmatfx.h>
#include <rpskin.h>
#include <rpuvanim.h>
#include <rpworld.h>
#include <rtanim.h>
#include <rtbmp.h>
#include <rwcore.h>

#include <stdio.h>
#include <string.h>

class CWeapon_
{
public:
};
class CWorldPeds
{
public:
};

// d3d9.h for Terminate3D's device, its gamma ramp and D3DSGR_CALIBRATE
#ifdef PLATFORM_LINUX // the Linux port's stand-in (port/linux/include), until its GL renderer gives the ramp
#include <d3d9.h>
#else
#include "d3d9.h"
#endif

// savedGamma, the gamma ramp that was in use before the game changed it, and bGammaSaved, whether it has
#include "../Animation/RpAnimBlend.h"
#include "../Network/netgame.h"        // sa-mp
#include "../Objects/ObjectMaterial.h" // sa-mp
#include "../Renderer/StencilShadows.h"
#include "../RwStuff/NodeNamePlugin.h"
#include "../RwStuff/RwCam.h"
#include "../win/event.h"
#include "../win/osw.h"
#include "../win/protCheck.h"

// RenderScene's black borders around the sniper's and the rocket launcher's first-person scopes, in 640x448 units from
// the screen's centre: the clear area's half width, the sniper's half height, and the rocket's top and bottom
#define SCOPE_CLEAR_HALF_WIDTH 210.0f
#define SNIPER_SCOPE_CLEAR_HALF_HEIGHT 210.0f
#define ROCKET_SCOPE_CLEAR_TOP 180.0f
#define ROCKET_SCOPE_CLEAR_BOTTOM 170.0f
// DoFade: the fade in after a load's wait, and the fade rectangle's overlap past each screen edge
#define LOAD_FADE_IN_TIME 3.0f
#define FADE_RECT_MARGIN 5
// Idle: the least time (ms) between two frames
#define MIN_FRAME_TIME 2 // sa-mp: 14 -> 2 (0x53e94c)

extern "C" uint8 g_bUsingAnimViewer;
uint8 g_bUsingAnimViewer;
float gHorZ;
CRGBA gColourTop;
CRGBA gColourBottom;
uint16 version_number;
char version_name[64];
bool DoRWStuffStartOfFrame_Horizon(int16 TopRed, int16 TopGreen, int16 TopBlue, int16 BottomRed, int16 BottomGreen, int16 BottomBlue, int16 alpha);

bool DoRWStuffStartOfFrame(int16 TopRed, int16 TopGreen, int16 TopBlue, int16 BottomRed, int16 BottomGreen, int16 BottomBlue, int16 alpha)
{
    CDraw::CalculateAspectRatio();
    CRGBA ColourTop;
    CRGBA ColourBottom;

    CFont::SetAlphaFade(255.0f);

    ColourTop.red = TopRed;
    ColourTop.green = TopGreen;
    ColourTop.blue = TopBlue;
    ColourTop.alpha = alpha;
    ColourBottom.red = BottomRed;
    ColourBottom.green = BottomGreen;
    ColourBottom.blue = BottomBlue;
    ColourBottom.alpha = alpha;

    float ViewWindow = CMaths::Tan(CDraw::GetFOV() * (PI / 360.0f));

    CameraSize(Scene.camera, NULL, ViewWindow, CDraw::GetAspectRatio());

    CVisibilityPlugins::SetRenderWareCamera(Scene.camera);

    RwCameraClear(Scene.camera, (RwRGBA*)&ColourTop, rwCAMERACLEARZ);

    if (!RsCameraBeginUpdate(Scene.camera))
        return false;

    CSprite2d::InitPerFrame();

    if (alpha != 0)
    {
        CSprite2d::DrawRect(CRect(0.0f, 0.0f, RsGlobal.screenWidth, RsGlobal.screenHeight), ColourBottom, ColourBottom, ColourTop, ColourTop);
    }

    return true;
}

bool DoRWStuffStartOfFrame_Horizon(int16 TopRed, int16 TopGreen, int16 TopBlue, int16 BottomRed, int16 BottomGreen, int16 BottomBlue, int16 alpha)
{
    float ViewWindow = CMaths::Tan((CDraw::GetFOV() * (PI / 360.0f)));

    CDraw::CalculateAspectRatio();

    CameraSize(Scene.camera, NULL, ViewWindow, CDraw::GetAspectRatio());

    CVisibilityPlugins::SetRenderWareCamera(Scene.camera);

    RwCameraClear(Scene.camera, (RwRGBA*)&gColourTop, rwCAMERACLEARZ | rwCAMERACLEARSTENCIL);

    if (!RsCameraBeginUpdate(Scene.camera))
        return false;

    DefinedState();
    TheCamera.UpdateViewMatrix();

    CClouds::RenderSkyPolys();

    return true;
}

void DoRWStuffEndOfFrame()
{
    CDebug::DebugDisplayTextBuffer();

    FlushObrsPrintfs();

    RwCameraEndUpdate(Scene.camera);

    RsCameraShowRaster(Scene.camera);
}

RwBool PluginAttach()
{
    if (!RpWorldPluginAttach())
        return FALSE;

    if (!RpSkinPluginAttach())
        return FALSE;

    if (!RtAnimInitialize())
        return FALSE;

    if (!RpHAnimPluginAttach())
        return FALSE;

    if (!NodeNamePluginAttach())
        return FALSE;

    if (!CVisibilityPlugins::PluginAttach())
        return FALSE;

    if (!RpAnimBlendPluginAttach())
        return FALSE;

    if (!CTxdStore::PluginAttach())
        return FALSE;

    if (!RpMatFXPluginAttach())
        return FALSE;

    if (!RpUVAnimPluginAttach())
        return FALSE;

    if (!CCustomBuildingRenderer::PluginAttach())
        return FALSE;

    if (!CCarFXRenderer::RegisterPlugins())
        return FALSE;

    RpAnisotPluginAttach();

    if (!BreakablePluginAttach())
        return FALSE;

    if (!CCollisionPlugin::PluginAttach())
        return FALSE;

    if (!C2dEffect::PluginAttach())
        return FALSE;

    if (!PipelinePluginAttach())
        return FALSE;

    return TRUE;
}

void Terminate3D(void* param)
{
    CGame::ShutdownRenderWare();

    if (bGammaSaved)
    {
        IDirect3DDevice9* pDevice = (IDirect3DDevice9*)RwD3D9GetCurrentD3DDevice();
        if (pDevice)
            pDevice->SetGammaRamp(0, D3DSGR_CALIBRATE, &savedGamma);
        bGammaSaved = false;
    }

    RsRwTerminate();
}

void LoadingScreen(const char* pMsg, const char* pMsg2, const char* pSplashName)
{
    if (pMsg)
        CLoadingScreen::SetLoadingBarMsg(pMsg, pMsg2);

    CLoadingScreen::NewChunkLoaded();
}

void RenderScene()
{
    bool bUnderWater = CWeather::UnderWaterness > 0.0f;

    static float gBufferFixAmount = 2.0f;
    static float smallestZUnit = 1.0f / 16777216.0f;

    RwRenderStateSet(rwRENDERSTATETEXTURERASTER, (void*)NULL);
    RwRenderStateSet(rwRENDERSTATEZTESTENABLE, (void*)FALSE);
    RwRenderStateSet(rwRENDERSTATEZWRITEENABLE, (void*)FALSE);
    RwRenderStateSet(rwRENDERSTATEVERTEXALPHAENABLE, (void*)FALSE);

    if (CMirrors::TypeOfMirror == CMirrors::MIRTYPE_NONE)
    {
        CMovingThings::Render_BeforeClouds();
        CClouds::Render();
    }

    RwRenderStateSet(rwRENDERSTATEZTESTENABLE, (void*)TRUE);
    RwRenderStateSet(rwRENDERSTATEZWRITEENABLE, (void*)TRUE);
    RwRenderStateSet(rwRENDERSTATESHADEMODE, (void*)rwSHADEMODEGOURAUD);

    DoRWRenderHorizon();

    CRenderer::RenderRoads();

    CCoronas::RenderReflections();

    CRenderer::RenderEverythingBarRoads();

    g_breakMan.Render(false);

    CRenderer::RenderFadingInUnderwaterEntities();

    if (!bUnderWater)
    {
        RwRenderStateSet(rwRENDERSTATECULLMODE, (void*)rwCULLMODECULLNONE);
        CWaterLevel::RenderWater();
        RwRenderStateSet(rwRENDERSTATECULLMODE, (void*)rwCULLMODECULLBACK);
    }

    CRenderer::RenderFadingInEntities();

    if (!CMirrors::bRenderingReflection)
    {
        float zFix = smallestZUnit * gBufferFixAmount;
        float clipNearOld = RwCameraGetNearClipPlane(Scene.camera);
        float lookDownAmount = TheCamera.Cams[TheCamera.ActiveCam].Front.z;
        lookDownAmount = lookDownAmount > 0.0f ? 0.0f : -lookDownAmount;
        float n = (zFix + (zFix * 0.25f - zFix) * lookDownAmount) * (RwCameraGetFarClipPlane(Scene.camera) - clipNearOld);

        RwCameraEndUpdate(Scene.camera);
        RwCameraSetNearClipPlane(Scene.camera, clipNearOld + n);
        RwCameraBeginUpdate(Scene.camera);

        CShadows::UpdateStaticShadows();
        CShadows::RenderStaticShadows();
        CShadows::RenderStoredShadows();

        RwCameraEndUpdate(Scene.camera);
        RwCameraSetNearClipPlane(Scene.camera, clipNearOld);
        RwCameraBeginUpdate(Scene.camera);
    }

    g_breakMan.Render(true);

    RwRenderStateSet(rwRENDERSTATECULLMODE, (void*)rwCULLMODECULLNONE);

    if (CMirrors::TypeOfMirror == CMirrors::MIRTYPE_NONE)
    {
        CClouds::RenderBottomFromHeight();
        CWeather::RenderRainStreaks();
        CCoronas::RenderSunReflection();
    }

    if (bUnderWater)
    {
        RwRenderStateSet(rwRENDERSTATECULLMODE, (void*)rwCULLMODECULLNONE);
        CWaterLevel::RenderWater();
        RwRenderStateSet(rwRENDERSTATECULLMODE, (void*)rwCULLMODECULLBACK);
    }

    RenderStencilShadows();
}

void RenderEffects()
{
    CBirds::Render();

    CSkidmarks::Render();

    CRopes::Render();

    CGlass::Render();

    CMovingThings::Render();

    CVisibilityPlugins::RenderReallyDrawLastObjects();

    CCoronas::Render();

    g_fx.Render(TheCamera.m_pRwCamera, false);

    CWaterCannons::Render();

    CWaterLevel::RenderWaterFog();

    CClouds::MovingFogRender();
    CClouds::VolumetricCloudsRender();

    if (CHeli::GetNumberOfHeliSearchLights() || CScriptState::GetNumberOfSearchLights())
    {
        CHeli::Pre_SearchLightCone();
        CHeli::RenderAllHeliSearchLights();
        CScriptState::RenderAllSearchLights();
        CHeli::Post_SearchLightCone();
    }

    CWeaponEffects::Render();

    if (!CPad::GetPad(0)->IsDisabled())
        FindPlayerPed()->DrawTriangleForMouseRecruitPed();

    CSpecialFX::Render();

    CPointLights::RenderFogEffect();

    CRenderer::RenderFirstPersonVehicle();

    CPostEffects::Render();
}

void Render2dStuff()
{
    RwRenderStateSet(rwRENDERSTATEZTESTENABLE, (void*)FALSE);
    RwRenderStateSet(rwRENDERSTATEZWRITEENABLE, (void*)FALSE);
    RwRenderStateSet(rwRENDERSTATEVERTEXALPHAENABLE, (void*)TRUE);
    RwRenderStateSet(rwRENDERSTATESRCBLEND, (void*)rwBLENDSRCALPHA);
    RwRenderStateSet(rwRENDERSTATEDESTBLEND, (void*)rwBLENDINVSRCALPHA);
    RwRenderStateSet(rwRENDERSTATEFOGENABLE, (void*)FALSE);

    RwRenderStateSet(rwRENDERSTATECULLMODE, (void*)rwCULLMODECULLNONE);

    CPopCycle::Display();

    CPickups::RenderPickUpText();

    if (TheCamera.m_WideScreenOn && !FrontEndMenuManager.m_PrefsUseWideScreen)
    {
        TheCamera.DrawBordersForWideScreen();
    }

    eWeaponType weaponType;
    CPed* pPed = FindPlayerPed();
    if (pPed)
        weaponType = pPed->GetWeapon()->m_eWeaponType;

    int16 mode = TheCamera.Cams[TheCamera.ActiveCam].Mode;
    bool bFirstPersonWeapon = false;
    if (mode == CCam::MODE_SNIPER || mode == CCam::MODE_SNIPER_RUNABOUT || mode == CCam::MODE_ROCKETLAUNCHER || mode == CCam::MODE_ROCKETLAUNCHER_RUNABOUT ||
        mode == CCam::MODE_CAMERA || mode == CCam::MODE_HELICANNON_1STPERSON)
        bFirstPersonWeapon = true;

    if ((weaponType == WEAPONTYPE_SNIPERRIFLE || weaponType == WEAPONTYPE_ROCKET) && bFirstPersonWeapon)
    {
        // the scope's black surround matches the hud's round scope sprite
        CRGBA black(0, 0, 0, 255);

        if (weaponType == WEAPONTYPE_ROCKET)
        {
            CSprite2d::DrawRect(CRect(0.0f, 0.0f, RsGlobal.screenWidth, RsGlobal.screenHeight / 2 - ScreenSizeY(ROCKET_SCOPE_CLEAR_TOP)), black);
            CSprite2d::DrawRect(CRect(0.0f, RsGlobal.screenHeight / 2 + ScreenSizeY(ROCKET_SCOPE_CLEAR_BOTTOM), RsGlobal.screenWidth, RsGlobal.screenHeight), black);
        }
        else
        {
            CSprite2d::DrawRect(CRect(0.0f, 0.0f, RsGlobal.screenWidth, RsGlobal.screenHeight / 2 - ScreenSizeY(SNIPER_SCOPE_CLEAR_HALF_HEIGHT)), black);
            CSprite2d::DrawRect(CRect(0.0f, RsGlobal.screenHeight / 2 + ScreenSizeY(SNIPER_SCOPE_CLEAR_HALF_HEIGHT), RsGlobal.screenWidth, RsGlobal.screenHeight), black);
        }
        CSprite2d::DrawRect(CRect(0.0f, 0.0f, RsGlobal.screenWidth / 2 - HUD_SCALE_SQUARE(SCOPE_CLEAR_HALF_WIDTH), RsGlobal.screenHeight), black);
        CSprite2d::DrawRect(CRect(RsGlobal.screenWidth / 2 + HUD_SCALE_SQUARE(SCOPE_CLEAR_HALF_WIDTH), 0.0f, RsGlobal.screenWidth, RsGlobal.screenHeight), black);
    }

    AudioEngine.DisplayRadioStationName();

    CHud::Draw();

    CSpecialFX::Render2DFXs();
    CMessages::Display(true);
    CGarages::PrintMessages();
    RenderFontBuffer();

    // samp: gui overlay on top of the hud
    GuiRender();
}

void drawMenu()
{
    if (FrontEndMenuManager.m_field5c)
        FrontEndMenuManager.DrawFrontEnd();
}

void Render2dStuffAfterFade()
{
    CHud::DrawAfterFade();

    // Suppress the single-player upper-left brief-message window; big mission messages remain separate.
    RenderFontBuffer();
}

// unused
void InitialiseGame()
{
    char* MultiPlayerMapDatFiles[8];

    version_number = 78;

    CGame::Initialise("DATA\\GTA.DAT");

    AudioEngine.Restart();
}

void DoFade()
{
    if (TIMER_PAUSED)
        return;

    if (CDraw::FadeValue != 0)
    {
        CRGBA FadeColour;
        int32 FadeVal32 = CDraw::FadeValue;
        CRect ScreenRect;

        if (TheCamera.m_FadeTargetIsSplashScreen)
            FadeVal32 = 0;

        if (FadeVal32 == 0)
        {
            FadeColour.alpha = 0;
            FadeColour.blue = 0;
            FadeColour.green = 0;
            FadeColour.red = 0;
        }
        else
        {
            FadeColour.red = CDraw::FadeRed * FadeVal32 / FadeVal32;
            FadeColour.green = CDraw::FadeGreen * FadeVal32 / FadeVal32;
            FadeColour.blue = CDraw::FadeBlue * FadeVal32 / FadeVal32;
            FadeColour.alpha = FadeVal32 < 0 ? 0 : FadeVal32;
        }

        ScreenRect.left = -FADE_RECT_MARGIN;
        ScreenRect.right = RsGlobal.screenWidth + FADE_RECT_MARGIN;
        ScreenRect.top = -FADE_RECT_MARGIN;
        ScreenRect.bottom = RsGlobal.screenHeight + FADE_RECT_MARGIN;

        CSprite2d::DrawRect(ScreenRect, FadeColour);
    }
}

void Idle(void* param)
{
    static uint32 lastTickTime;
    uint32 timeNow = CTimer::GetCurrentTimeInMilleseconds();

    while (CTimer::GetCurrentTimeInMilleseconds() - lastTickTime < MIN_FRAME_TIME)
        ;
    lastTickTime = CTimer::GetCurrentTimeInMilleseconds();

    CTimer::Update();

    CSprite2d::InitPerFrame();
    CFont::InitPerFrame();

    CPointLights::InitForFrame();

    CGame::Process();

    AudioEngine.Service();

    SetLightsWithTimeOfDayColour(Scene.world);

    if (param == NULL)
        return;

    if (!FrontEndMenuManager.m_field5c && TheCamera.GetScreenFadeStatus() != DARK_SCREEN)
    {
        RwV2d pos;
        pos.x = RsGlobal.screenWidth * 0.5f;
        pos.y = RsGlobal.screenHeight * 0.5f;
        RsMouseSetPos(&pos);

        CRenderer::ConstructRenderList();

        CRenderer::PreRender();
        CWorld::ProcessPedsAfterPreRender();

        CMirrors::BeforeMainRender();

        // samp: textdraw model previews render to texture before the main camera update
        GuiPreRender();
        ObjectMaterialsPreRender();

        if (CWeather::LightningFlash)
        {
            CTimeCycle::SetFogRed(255);
            CTimeCycle::SetFogGreen(255);
            CTimeCycle::SetFogBlue(255);
            if (!DoRWStuffStartOfFrame_Horizon(255, 255, 255, 255, 255, 255, 255))
                return;
        }
        else
        {
            if (!DoRWStuffStartOfFrame_Horizon(CTimeCycle::m_CurrentColours.m_nSkyTopRed, CTimeCycle::m_CurrentColours.m_nSkyTopGreen, CTimeCycle::m_CurrentColours.m_nSkyTopBlue,
                                               CTimeCycle::m_CurrentColours.m_nSkyBottomRed, CTimeCycle::m_CurrentColours.m_nSkyBottomGreen,
                                               CTimeCycle::m_CurrentColours.m_nSkyBottomBlue, 255))
                return;
        }

        DefinedState();

        RwCameraSetFarClipPlane(Scene.camera, CTimeCycle::GetFarClip());
        Scene.camera->fogPlane = CTimeCycle::GetFogStart();

        CMirrors::RenderMirrorBuffer();

        // sa-mp runs the network in place of RenderScene's call (53eb13): not while the menu is up or the screen is
        // faded out, so the server sees a paused player
        NetGameProcess();

        RenderScene();

        CVisibilityPlugins::RenderWeaponPedsForPC();
        CVisibilityPlugins::ResetWeaponPedsForPC();

        RenderEffects();

        if ((TheCamera.GetBlurType() == 0 || TheCamera.GetBlurType() == 2) && TheCamera.m_ScreenReductionPercentage > 0.0f)
            TheCamera.SetMotionBlurAlpha(150);

        TheCamera.RenderMotionBlur();

        Render2dStuff();
    }
    else
    {
        CDraw::CalculateAspectRatio();
        CameraSize(Scene.camera, NULL, CMaths::Tan(CDraw::GetFOV() * (PI / 360.0f)), CDraw::GetAspectRatio());
        CVisibilityPlugins::SetRenderWareCamera(Scene.camera);
        RwCameraClear(Scene.camera, (RwRGBA*)&gColourTop, rwCAMERACLEARZ);
        if (!RsCameraBeginUpdate(Scene.camera))
            return;
    }

    drawMenu();

    RwRenderStateSet(rwRENDERSTATETEXTURERASTER, (void*)NULL);
    DoFade();

    Render2dStuffAfterFade();

    DoRWStuffEndOfFrame();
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
            CameraSize(Scene.camera, (RwRect*)param, ViewWindow, 4.0f / 3.0f);
            return rsEVENTPROCESSED;
        }

        case rsRWINITIALIZE:
        {
            RwBool rt = Initialise3D(param);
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

        case rsACTIVATE:
            return rsEVENTPROCESSED;

        default:
            return rsEVENTNOTPROCESSED;
    }
}
