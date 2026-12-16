#include "PostEffects.h"

#include "../Core/Camera.h"
#include "../Core/Debug.h"
#include "../Core/ExtraSettings.h"
#include "../Core/FileMgr.h"
#include "../Core/Game.h"
#include "../Core/General.h"
#include "../Core/Globals.h"
#include "../Core/TimeCycle.h"
#include "../Core/Timer.h"
#include "../Core/player.h"
#include "../Effects/fx.h"
#include "../Effects/fxManager.h"
#include "../FrontEnd/Frontend.h"
#include "../Maths/Maths.h"
#include "../ModelInfo/VehicleModelInfo.h"
#include "../Peds/Ped.h"
#include "../Peds/PlayerPed.h"
#include "../Pipes/CustomBuildingRenderer.h"
#include "../Pipes/MBR/CustomBuildingDNPipeline.h"
#include "../RwStuff/VisibilityPlugins.h"
#include "../RwStuff/handy.h"
#include "../RwStuff/lights.h"
#include "../RwStuff/setup.h"
#include "../Vehicles/Automobile.h"
#include "../Vehicles/WaterLevel.h"
#include "../Vehicles/handlingMgr.h"
#include "../Weapons/Weapon.h"
#include "../jpeg/jpeg.h"
#include "../platform/platform.h"
#include "../skeleton/skeleton.h"
#include "RenderZone.h"
#include "Sprite.h"
#include "clouds.h"
#include "color.h"
#include "specialfx.h"
#include "weather.h"
#include "zonecull.h"

#include <tracy/Tracy.hpp>

#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

// the globals set at startup (their static initialisers)
float CPostEffects::m_fNightVisionSwitchOnFXCount = m_fNightVisionSwitchOnFXTime;
int32 CPostEffects::m_HeatHazeFXScanSizeX = SCREEN_SCALE_X(24.0f);
int32 CPostEffects::m_HeatHazeFXScanSizeY = SCREEN_SCALE_Y(24.0f);
int32 CPostEffects::m_HeatHazeFXRenderSizeX = SCREEN_SCALE_X(24.0f);
int32 CPostEffects::m_HeatHazeFXRenderSizeY = SCREEN_SCALE_Y(24.0f);
int32 CPostEffects::m_RadiosityPixelsX = RsGlobal.screenWidth;
int32 CPostEffects::m_RadiosityPixelsY = RsGlobal.screenHeight;

int32 CPostEffects::m_grainStrength = 64;
float CPostEffects::m_VisionFXDayNightBalance = 1.0f;
int32 CPostEffects::m_NightVisionGrainStrength = 48;
rw::RGBA CPostEffects::m_NightVisionMainCol = {0, 130, 0, 255};
float CPostEffects::m_fNightVisionSwitchOnFXTime = 50.0f;
int32 CPostEffects::m_InfraredVisionGrainStrength = 64;
float CPostEffects::m_fInfraredVisionFilterRadius = 0.003f;
rw::RGBAf CPostEffects::m_fInfraredVisionHeatObjectCol = {1.0f, 0.0f, 0.0f, 1.0f};
rw::RGBA CPostEffects::m_InfraredVisionCol = {110, 40, 60, 255};
rw::RGBA CPostEffects::m_InfraredVisionMainCol = {100, 0, 200, 255};
int CPostEffects::m_HeatHazeFXHourOfDayStart = 10;
int CPostEffects::m_HeatHazeFXHourOfDayEnd = 19;
float CPostEffects::m_fHeatHazeFXFadeSpeed = 0.05f;
float CPostEffects::m_fHeatHazeFXInsideBuildingFadeSpeed = 0.5f;
int32 CPostEffects::m_HeatHazeFXTypeLast = -1;
int32 CPostEffects::m_HeatHazeFXIntensity = 150;
int32 CPostEffects::m_HeatHazeFXSpeedMin = 6;
int32 CPostEffects::m_HeatHazeFXSpeedMax = 10;

int32 CPostEffects::m_DarknessFilterAlphaDefault = 170;
bool CPostEffects::m_bRadiosityLinearFilter = true;
bool CPostEffects::m_bRadiosityStripCopyMode = true;
int32 CPostEffects::m_RadiosityFilterPasses = 2;
int32 CPostEffects::m_RadiosityRenderPasses = 1;
int32 CPostEffects::m_RadiosityIntensityLimit = 220;
int32 CPostEffects::m_RadiosityIntensity = 35;
int32 CPostEffects::m_RadiosityFilterUCorrection = 2;
int32 CPostEffects::m_RadiosityFilterVCorrection = 2;
int32 CPostEffects::m_waterStrength = 64;
float CPostEffects::m_xoffset = 4.0f;
float CPostEffects::m_yoffset = 24.0f;
float CPostEffects::m_waterSpeed = 0.0015f;
float CPostEffects::m_waterFreq = 0.04f;
rw::RGBA CPostEffects::m_waterCol = {64, 64, 64, 64};
bool CPostEffects::m_bWaterDepthDarkness = true;
float CPostEffects::m_fWaterFullDarknessDepth = 90.0f;
float CPostEffects::m_fWaterFXStartUnderWaterness = 0.535f;
float CPostEffects::m_colour1Multiplier = 1.0f;
float CPostEffects::m_colour2Multiplier = 1.0f;
float CPostEffects::SCREEN_EXTRA_MULT_CHANGE_RATE = 0.0005f;
float CPostEffects::SCREEN_EXTRA_MULT_BASE_CAP = 0.35f;
float CPostEffects::SCREEN_EXTRA_MULT_BASE_MULT = 1.0f;

CPostEffects::imf CPostEffects::ms_imf;
rw::Raster* CPostEffects::m_pGrainRaster = NULL;
bool CPostEffects::m_bGrainEnable = false;
bool CPostEffects::m_bNightVision = false;
bool CPostEffects::m_bInfraredVision = false;
bool CPostEffects::m_bHeatHazeFX = false;
bool CPostEffects::m_bHeatHazeMaskModeTest = false;
int32 CPostEffects::m_HeatHazeFXType = 0;
int32 CPostEffects::m_HeatHazeFXRandomShift = 0;

bool CPostEffects::m_bDarknessFilter = false;
bool CPostEffects::m_bRadiosity = false;
bool CPostEffects::m_bRadiosityDebug = false;
bool CPostEffects::m_bRadiosityBypassTimeCycleIntensityLimit = false;
bool CPostEffects::m_bDisableAllPostEffect = false;
bool CPostEffects::m_bRainEnable = false;
bool CPostEffects::m_waterEnable = false;
rw::Raster* CPostEffects::pRasterFrontBuffer = NULL;

static rw::RWDEVICE::Im2DVertex pe_vertex[4];
static uint16 pe_index[6] = {0, 1, 2, 0, 2, 3};
// nothing reads it
uint16 pe_indexCopy[6] = {0, 1, 2, 0, 2, 3};

bool CPostEffects::m_bColorEnable = true;

int32 CPostEffects::m_SpeedFXAlpha = 36;
bool CPostEffects::m_bSpeedFXUserFlagCurrentFrame = true;
float CPostEffects::m_fSpeedFXManualSpeedCurrentFrame = 0.0f;

struct fxSpeedSettings
{
    float fSpeedThreshHold;
    int nLoops;
    int nShift;
    int nShake;
};

fxSpeedSettings FX_SPEED_VARS[7] = {
    {0.6f, 1, 4, 0}, {0.7f, 2, 4, 0}, {0.8f, 3, 4, 0}, {0.9f, 3, 4, 0}, {0.93f, 4, 4, 1}, {0.96f, 4, 4, 2}, {1.0f, 5, 4, 3},
};

// the speed SpeedFX runs at this frame, 0 for none: the manual speed, a car's nos boost or the player vehicle's speed
static float GetSpeedFXSpeedForThisFrame()
{
    if (!CPostEffects::m_bSpeedFXUserFlagCurrentFrame)
        return 0.0f;

    if (CPostEffects::m_fSpeedFXManualSpeedCurrentFrame != 0.0f)
        return CPostEffects::m_fSpeedFXManualSpeedCurrentFrame;

    CVehicle* pVehicle = FindPlayerVehicle();
    if (!pVehicle)
        return 0.0f;

    switch (pVehicle->GetVehicleType())
    {
        case VEHICLE_TYPE_PLANE:
        case VEHICLE_TYPE_HELI:
        case VEHICLE_TYPE_BOAT:
        case VEHICLE_TYPE_TRAIN:
            return 0.0f;
        case VEHICLE_TYPE_CAR:
        {
            CAutomobile* pCar = (CAutomobile*)pVehicle;
            if ((pVehicle->hFlagsLocal & HF_NOS_INSTALLED) && pCar->m_fTyreTemp < 0.0f && CExtraSettings::Get(EXTRA_SETTING_NITRO_BLUR) != 0)
            {
                float fFwdSpeed = DotProduct(pCar->m_vecMoveSpeed, pCar->GetMatrix().GetForward());
                if (fFwdSpeed > 0.2f)
                    return MIN(fFwdSpeed * (pCar->GetGasPedal() + 1.0f) * 2.0f, 1.0f);
            }
            break;
        }
        default:
            break;
    }

    if (CExtraSettings::Get(EXTRA_SETTING_SPEED_BLUR) == 0)
        return 0.0f;
    return FindPlayerSpeed().Magnitude();
}

int32 CPostEffects::m_DarknessFilterAlpha = 170;

static int32 hpX[NUM_HEAT_HAZE_PARTICLES];
static int32 hpY[NUM_HEAT_HAZE_PARTICLES];
static int32 hpS[NUM_HEAT_HAZE_PARTICLES];

static float fDayNightBalanceParamOld;

static const float gfFogAngle = 0.0f;
static const float gfFogRadius = 0.0f;

rw::Raster* CPostEffects::RasterCreatePostEffects(rw::Rect rect)
{
    return rw::Raster::create(rect.w, rect.h, Scene.camera->frameBuffer->depth, rw::Raster::CAMERATEXTURE);
}

void CPostEffects::SetupBackBufferVertex()
{
    rw::Rect rect;
    int32 logWidth, logHeight;

    rect.w = Scene.camera->frameBuffer->width;
    rect.h = Scene.camera->frameBuffer->height;
    logWidth = (uint32)(log((float)rect.w) / log(2.0f));
    rect.w = (uint32)pow(2.0f, (float)(logWidth + 1));
    logHeight = (uint32)(log((float)rect.h) / log(2.0f));
    rect.h = (uint32)pow(2.0f, (float)(logHeight + 1));

    if (pRasterFrontBuffer && (rect.w != pRasterFrontBuffer->width || rect.h != pRasterFrontBuffer->height))
    {
        pRasterFrontBuffer->destroy();
        pRasterFrontBuffer = NULL;
    }

    if (!pRasterFrontBuffer)
    {
        rect.x = 0;
        rect.y = 0;
        pRasterFrontBuffer = RasterCreatePostEffects(rect);
        if (!pRasterFrontBuffer)
        {
            printf("Error subrastering\n");
            pRasterFrontBuffer->destroy();
            pRasterFrontBuffer = NULL;
        }
    }

    float w = rect.w;
    float h = rect.h;
    float u, v, U, V;
    // the original's half texel (0.5f) lined d3d9's texels up with its pixel centres, gl's already sit
    // on whole pixel corners and the half texel puts the colour filter's point sampling on texel edges
    const float texelOffset = 0.0f;
    V = (texelOffset + h) / rect.h;
    v = texelOffset / rect.h;
    U = (w + texelOffset) / rect.w;
    u = texelOffset / rect.w;
    float zero = 0.0f;

    pe_vertex[0].setScreenX(zero);
    pe_vertex[0].setScreenY(zero);
    pe_vertex[0].setScreenZ(rw::im2d::GetNearZ());
    pe_vertex[0].setRecipCameraZ(1.0f / Scene.camera->nearPlane);
    pe_vertex[0].setU(u, 1.0f / Scene.camera->nearPlane);
    pe_vertex[0].setV(v, 1.0f / Scene.camera->nearPlane);

    pe_vertex[1].setScreenX(zero);
    pe_vertex[1].setScreenY(h);
    pe_vertex[1].setScreenZ(rw::im2d::GetNearZ());
    pe_vertex[1].setRecipCameraZ(1.0f / Scene.camera->nearPlane);
    pe_vertex[1].setU(u, 1.0f / Scene.camera->nearPlane);
    pe_vertex[1].setV(V, 1.0f / Scene.camera->nearPlane);

    pe_vertex[2].setScreenX(w);
    pe_vertex[2].setScreenY(h);
    pe_vertex[2].setScreenZ(rw::im2d::GetNearZ());
    pe_vertex[2].setRecipCameraZ(1.0f / Scene.camera->nearPlane);
    pe_vertex[2].setU(U, 1.0f / Scene.camera->nearPlane);
    pe_vertex[2].setV(V, 1.0f / Scene.camera->nearPlane);

    pe_vertex[3].setScreenX(w);
    pe_vertex[3].setScreenY(zero);
    pe_vertex[3].setScreenZ(rw::im2d::GetNearZ());
    pe_vertex[3].setRecipCameraZ(1.0f / Scene.camera->nearPlane);
    pe_vertex[3].setU(U, 1.0f / Scene.camera->nearPlane);
    pe_vertex[3].setV(v, 1.0f / Scene.camera->nearPlane);

    if (pRasterFrontBuffer)
    {
        ImmediateModeFilterStuffInitialize();
        HeatHazeFXInit();
    }
}

void CPostEffects::Initialise()
{
    SetupBackBufferVertex();
    m_pGrainRaster = rw::Raster::create(GRAIN_RASTER_SIZE, GRAIN_RASTER_SIZE, 32, rw::Raster::TEXTURE | rw::Raster::C8888);
    if (m_pGrainRaster)
    {
        uint8* pPixels = m_pGrainRaster->lock(0, rw::Raster::LOCKWRITE | rw::Raster::LOCKNOFETCH);
        for (int32 i = 0; i < GRAIN_RASTER_SIZE * GRAIN_RASTER_SIZE * 4; i += 4)
            pPixels[i] = pPixels[i + 1] = pPixels[i + 2] = pPixels[i + 3] = rand();
        m_pGrainRaster->unlock(0);
    }
}

void CPostEffects::Update()
{
    ZoneScopedN("CPostEffects::Update");
    m_bRainEnable = CWeather::Rain > 0.0f;
    if (!pRasterFrontBuffer)
        SetupBackBufferVertex();
}

void CPostEffects::DoScreenModeDependentInitializations()
{
    ImmediateModeFilterStuffInitialize();
    HeatHazeFXInit();
}

void CPostEffects::ImmediateModeFilterStuffInitialize()
{
    uint8 r, g, b, a;

    ms_imf.screenZ = rw::im2d::GetNearZ();
    ms_imf.recipCameraZ = 1.0f / Scene.camera->nearPlane;
    ms_imf.vMinTri = 0.0f;
    ms_imf.vMaxTri = 2.0f;
    ms_imf.pRasterDrawBuffer = pRasterFrontBuffer;
    ms_imf.sizeDrawBufferX = ms_imf.pRasterDrawBuffer->width;
    ms_imf.sizeDrawBufferY = ms_imf.pRasterDrawBuffer->height;

    float fScreenSizeX = (float)ms_imf.sizeDrawBufferX;
    float fScreenSizeY = (float)ms_imf.sizeDrawBufferY;
    int32 iScreenSizeX;
    int32 iScreenSizeY;

    ms_imf.triangle[0].setScreenX(0.0f);
    ms_imf.triangle[0].setScreenY(0.0f);
    ms_imf.triangle[0].setScreenZ(ms_imf.screenZ);
    ms_imf.triangle[0].setU(0.0f, ms_imf.recipCameraZ);
    ms_imf.triangle[0].setV(0.0f, ms_imf.recipCameraZ);
    ms_imf.triangle[0].setRecipCameraZ(ms_imf.recipCameraZ);

    ms_imf.triangle[1].setScreenX(2.0f * fScreenSizeX);
    ms_imf.triangle[1].setScreenY(0.0f);
    ms_imf.triangle[1].setScreenZ(ms_imf.screenZ);
    ms_imf.triangle[1].setU(2.0f, ms_imf.recipCameraZ);
    ms_imf.triangle[1].setV(0.0f, ms_imf.recipCameraZ);
    ms_imf.triangle[1].setRecipCameraZ(ms_imf.recipCameraZ);

    ms_imf.triangle[2].setScreenX(0.0f);
    ms_imf.triangle[2].setScreenY(2.0f * fScreenSizeY);
    ms_imf.triangle[2].setScreenZ(ms_imf.screenZ);
    ms_imf.triangle[2].setU(0.0f, ms_imf.recipCameraZ);
    ms_imf.triangle[2].setV(2.0f, ms_imf.recipCameraZ);
    ms_imf.triangle[2].setRecipCameraZ(ms_imf.recipCameraZ);

    r = 0;
    g = 200;
    b = 0;
    a = 255;

    ms_imf.quad[0].setScreenX(0.0f);
    ms_imf.quad[0].setScreenY(0.0f);
    ms_imf.quad[0].setScreenZ(ms_imf.screenZ);
    ms_imf.quad[0].setU(0.0f, ms_imf.recipCameraZ);
    ms_imf.quad[0].setV(0.0f, ms_imf.recipCameraZ);
    ms_imf.quad[0].setRecipCameraZ(ms_imf.recipCameraZ);
    ms_imf.quad[0].setColor(r, g, b, a);

    ms_imf.quad[1].setScreenX(0.0f);
    ms_imf.quad[1].setScreenY(0.0f);
    ms_imf.quad[1].setScreenZ(ms_imf.screenZ);
    ms_imf.quad[1].setU(0.0f, ms_imf.recipCameraZ);
    ms_imf.quad[1].setV(0.0f, ms_imf.recipCameraZ);
    ms_imf.quad[1].setRecipCameraZ(ms_imf.recipCameraZ);
    ms_imf.quad[1].setColor(r, g, b, a);

    ms_imf.quad[2].setScreenX(0.0f);
    ms_imf.quad[2].setScreenY(0.0f);
    ms_imf.quad[2].setScreenZ(ms_imf.screenZ);
    ms_imf.quad[2].setU(0.0f, ms_imf.recipCameraZ);
    ms_imf.quad[2].setV(0.0f, ms_imf.recipCameraZ);
    ms_imf.quad[2].setRecipCameraZ(ms_imf.recipCameraZ);
    ms_imf.quad[2].setColor(r, g, b, a);

    ms_imf.quad[3].setScreenX(0.0f);
    ms_imf.quad[3].setScreenY(0.0f);
    ms_imf.quad[3].setScreenZ(ms_imf.screenZ);
    ms_imf.quad[3].setU(0.0f, ms_imf.recipCameraZ);
    ms_imf.quad[3].setV(0.0f, ms_imf.recipCameraZ);
    ms_imf.quad[3].setRecipCameraZ(ms_imf.recipCameraZ);
    ms_imf.quad[3].setColor(r, g, b, a);

    DrawQuadSetDefaultUVs();

    rw::Raster* pRaster = Scene.camera->frameBuffer;
    iScreenSizeX = pRaster->width;
    iScreenSizeY = pRaster->height;
    int32 logWidth, logHeight;
    int32 w;
    int32 h;
    logWidth = (uint32)(log((float)iScreenSizeX) / log(2.0f));
    logHeight = (uint32)(log((float)iScreenSizeY) / log(2.0f));
    w = (uint32)pow(2.0f, (float)(logWidth + 1));
    h = (uint32)pow(2.0f, (float)(logHeight + 1));

    ms_imf.fFrontBufferU1 = 0.0f;
    ms_imf.fFrontBufferV1 = 0.0f;
    ms_imf.fFrontBufferU2 = (float)RsGlobal.screenWidth / (float)w;
    ms_imf.fFrontBufferV2 = (float)RsGlobal.screenHeight / (float)h;
}

void CPostEffects::ImmediateModeRenderStatesStore()
{
    ms_imf.blendSrc = (rw::BlendFunction)rw::GetRenderState(rw::SRCBLEND);
    ms_imf.blendDst = (rw::BlendFunction)rw::GetRenderState(rw::DESTBLEND);
    ms_imf.bFog = rw::GetRenderState(rw::FOGENABLE);
    ms_imf.cullMode = (rw::CullMode)rw::GetRenderState(rw::CULLMODE);
    ms_imf.bZTest = rw::GetRenderState(rw::ZTESTENABLE);
    ms_imf.bZWrite = rw::GetRenderState(rw::ZWRITEENABLE);
    ms_imf.bVertexAlpha = rw::GetRenderState(rw::VERTEXALPHA);
    ms_imf.textureAddress = (rw::Texture::Addressing)rw::GetRenderState(rw::TEXTUREADDRESS);
    ms_imf.textureFilter = (rw::Texture::FilterMode)rw::GetRenderState(rw::TEXTUREFILTER);
}

void CPostEffects::ImmediateModeRenderStatesSet()
{
    rw::SetRenderState(rw::SRCBLEND, rw::BLENDSRCALPHA);
    rw::SetRenderState(rw::DESTBLEND, rw::BLENDINVSRCALPHA);
    rw::SetRenderState(rw::FOGENABLE, FALSE);
    rw::SetRenderState(rw::CULLMODE, rw::CULLNONE);
    rw::SetRenderState(rw::ZTESTENABLE, FALSE);
    rw::SetRenderState(rw::ZWRITEENABLE, FALSE);
    rw::SetRenderState(rw::VERTEXALPHA, TRUE);
    rw::SetRenderState(rw::TEXTUREADDRESS, rw::Texture::CLAMP);
    rw::SetRenderState(rw::TEXTUREFILTER, rw::Texture::NEAREST);
}

void CPostEffects::ImmediateModeRenderStatesReStore()
{
    rw::SetRenderState(rw::SRCBLEND, ms_imf.blendSrc);
    rw::SetRenderState(rw::DESTBLEND, ms_imf.blendDst);
    rw::SetRenderState(rw::FOGENABLE, ms_imf.bFog);
    rw::SetRenderState(rw::CULLMODE, ms_imf.cullMode);
    rw::SetRenderState(rw::ZTESTENABLE, ms_imf.bZTest);
    rw::SetRenderState(rw::ZWRITEENABLE, ms_imf.bZWrite);
    rw::SetRenderState(rw::VERTEXALPHA, ms_imf.bVertexAlpha);
    rw::SetRenderState(rw::TEXTUREADDRESS, ms_imf.textureAddress);
    rw::SetRenderState(rw::TEXTUREFILTER, ms_imf.textureFilter);
}

void CPostEffects::DrawQuad(float xPos, float yPos, float xSize, float ySize, uint8 r, uint8 g, uint8 b, uint8 a, rw::Raster* pRaster)
{
    rw::SetRenderStatePtr(rw::TEXTURERASTER, pRaster);

    ms_imf.quad[0].setScreenX(xPos);
    ms_imf.quad[0].setScreenY(yPos);
    ms_imf.quad[0].setScreenZ(ms_imf.screenZ);
    ms_imf.quad[0].setColor(r, g, b, a);

    ms_imf.quad[1].setScreenX(xPos + xSize);
    ms_imf.quad[1].setScreenY(yPos);
    ms_imf.quad[1].setScreenZ(ms_imf.screenZ);
    ms_imf.quad[1].setColor(r, g, b, a);

    ms_imf.quad[2].setScreenX(xPos);
    ms_imf.quad[2].setScreenY(yPos + ySize);
    ms_imf.quad[2].setScreenZ(ms_imf.screenZ);
    ms_imf.quad[2].setColor(r, g, b, a);

    ms_imf.quad[3].setScreenX(xPos + xSize);
    ms_imf.quad[3].setScreenY(yPos + ySize);
    ms_imf.quad[3].setScreenZ(ms_imf.screenZ);
    ms_imf.quad[3].setColor(r, g, b, a);

    rw::im2d::RenderPrimitive(rw::PRIMTYPETRISTRIP, ms_imf.quad, 4);
}

void CPostEffects::DrawQuadSetUVs(float u1, float v1, float u2, float v2, float u3, float v3, float u4, float v4)
{
    ms_imf.quad[0].setU(u1, ms_imf.recipCameraZ);
    ms_imf.quad[0].setV(v1, ms_imf.recipCameraZ);
    ms_imf.quad[1].setU(u2, ms_imf.recipCameraZ);
    ms_imf.quad[1].setV(v2, ms_imf.recipCameraZ);
    ms_imf.quad[2].setU(u4, ms_imf.recipCameraZ);
    ms_imf.quad[2].setV(v4, ms_imf.recipCameraZ);
    ms_imf.quad[3].setU(u3, ms_imf.recipCameraZ);
    ms_imf.quad[3].setV(v3, ms_imf.recipCameraZ);
}

void CPostEffects::DrawQuadSetDefaultUVs()
{
    DrawQuadSetUVs(0.0f, 0.0f, 1.0f, 0.0f, 1.0f, 1.0f, 0.0f, 1.0f);
}

void CPostEffects::Close()
{
    m_pGrainRaster->destroy();
    if (pRasterFrontBuffer)
    {
        pRasterFrontBuffer->destroy();
        pRasterFrontBuffer = NULL;
    }
}

void CPostEffects::EffectsOff()
{
    m_bNightVision = false;
    m_bInfraredVision = false;
    m_bHeatHazeFX = false;
    CWaterLevel::ScriptWaterFogToggle(true);
}

void CPostEffects::ScriptNightVisionSwitch(bool n)
{
    if (n != false)
    {
        m_bNightVision = true;
        m_bInfraredVision = false;
    }
    else
        m_bNightVision = false;
}

void CPostEffects::ScriptInfraredVisionSwitch(bool n)
{
    if (n != false)
    {
        m_bInfraredVision = true;
        m_bNightVision = false;
    }
    else
        m_bInfraredVision = false;
}

void CPostEffects::ScriptHeatHazeFXSwitch(bool n)
{
    m_bHeatHazeFX = n;
}

void CPostEffects::ScriptDarknessFilterSwitch(bool n, int32 alpha)
{
    m_bDarknessFilter = n;
    if (alpha == -1)
        m_DarknessFilterAlpha = m_DarknessFilterAlphaDefault;
    else
    {
        if (alpha < 0)
            alpha = 0;
        else if (alpha > 255)
            alpha = 255;
        m_DarknessFilterAlpha = alpha;
    }
}

void CPostEffects::Render()
{
    CRenderZone zone("CPostEffects::Render");
    if (m_bDisableAllPostEffect)
        return;

    rw::SetRenderState(rw::TEXTUREADDRESS, rw::Texture::CLAMP);

    // optimisation: the frame is copied only for the effects that sample it, the colour filter blends without it
    bool bUnderWater = m_waterEnable || CWeather::UnderWaterness >= GetWaterFXStartUnderWaterness();
    float fSpeedFX = GetSpeedFXSpeedForThisFrame();
    bool bSpeedFX = fSpeedFX >= FX_SPEED_VARS[0].fSpeedThreshHold;
    if (m_bNightVision || m_bInfraredVision || m_bRadiosity || bUnderWater || bSpeedFX)
    {
        Scene.camera->endUpdate();
        rw::Raster::pushContext(pRasterFrontBuffer);
        Scene.camera->frameBuffer->renderFast(0, 0);
        rw::Raster::popContext();
        RsCameraBeginUpdate(Scene.camera);
    }

    static float extraMultiplierLocal = SCREEN_EXTRA_MULT_BASE_CAP;
    static int32 currentStrength;
    float extraMultiplier = 1.0f;
    float multiplier;

    rw::RGBA col;
    rw::RGBA col2;
    col.red = CTimeCycle::GetPostFx1Red();
    col.green = CTimeCycle::GetPostFx1Green();
    col.blue = CTimeCycle::GetPostFx1Blue();
    col.alpha = CTimeCycle::GetPostFx1Alpha();
    col2.red = CTimeCycle::GetPostFx2Red();
    col2.green = CTimeCycle::GetPostFx2Green();
    col2.blue = CTimeCycle::GetPostFx2Blue();
    col2.alpha = CTimeCycle::GetPostFx2Alpha();

    if (m_bNightVision)
    {
        col.red = 64;
        col.green = 64;
        col.blue = 64;
        col2.red = 64;
        col2.green = 64;
        col2.blue = 64;
    }
    if (m_bInfraredVision)
    {
        col.red = 64;
        col.green = 64;
        col.blue = 64;
        col2.red = 64;
        col2.green = 64;
        col2.blue = 64;
    }

    col.red *= gfLaRiotsLightMult;
    col.green *= gfLaRiotsLightMult;
    col.blue *= gfLaRiotsLightMult;

    if (FindPlayerPed())
    {
        float extraMultiplierChangeRate = SCREEN_EXTRA_MULT_CHANGE_RATE * CTimer::GetTimeStep();
        if (CMaths::Abs(FindPlayerPed()->GetLightingFromCol(false) - extraMultiplierLocal) < extraMultiplierChangeRate)
            extraMultiplierLocal = FindPlayerPed()->GetLightingFromCol(false);
        else if (FindPlayerPed()->GetLightingFromCol(false) > extraMultiplierLocal)
            extraMultiplierLocal += extraMultiplierChangeRate;
        else
            extraMultiplierLocal -= extraMultiplierChangeRate;

        if (extraMultiplierLocal > SCREEN_EXTRA_MULT_BASE_CAP)
            extraMultiplierLocal = SCREEN_EXTRA_MULT_BASE_CAP;
        extraMultiplier = SCREEN_EXTRA_MULT_BASE_MULT * (1.0f - extraMultiplierLocal / SCREEN_EXTRA_MULT_BASE_CAP) + 1.0f;
    }

    multiplier = m_colour1Multiplier * extraMultiplier;
    col.red = MAX(MIN(multiplier * col.red, 255.0f), 0.0f);
    col.green = MAX(MIN(multiplier * col.green, 255.0f), 0.0f);
    col.blue = MAX(MIN(multiplier * col.blue, 255.0f), 0.0f);
    multiplier = m_colour2Multiplier * extraMultiplier;
    col2.red = MAX(MIN(multiplier * col2.red, 255.0f), 0.0f);
    col2.green = MAX(MIN(multiplier * col2.green, 255.0f), 0.0f);
    col2.blue = MAX(MIN(multiplier * col2.blue, 255.0f), 0.0f);

    col.red = MAX(MIN(col.red, 255.0f), 0.0f);
    col.green = MAX(MIN(col.green, 255.0f), 0.0f);
    col.blue = MAX(MIN(col.blue, 255.0f), 0.0f);
    col2.red = MAX(MIN(col2.red, 255.0f), 0.0f);
    col2.green = MAX(MIN(col2.green, 255.0f), 0.0f);
    col2.blue = MAX(MIN(col2.blue, 255.0f), 0.0f);

    if (m_bColorEnable)
        ColourFilter(col, col2);

    if (bSpeedFX)
        SpeedFX(fSpeedFX);
    m_fSpeedFXManualSpeedCurrentFrame = 0.0f;
    m_bSpeedFXUserFlagCurrentFrame = true;

    if (m_bNightVision)
    {
        NightVision(m_NightVisionMainCol);
        Grain(m_NightVisionGrainStrength, true);
    }
    else
        m_fNightVisionSwitchOnFXCount = m_fNightVisionSwitchOnFXTime;

    if (m_bInfraredVision)
    {
        InfraredVision(m_InfraredVisionCol, m_InfraredVisionMainCol);
        Grain(m_InfraredVisionGrainStrength, true);
    }

    if (m_bRadiosity)
    {
        if (!m_bRadiosityBypassTimeCycleIntensityLimit)
            Radiosity(CTimeCycle::GetHighLightMinIntensity(), m_RadiosityFilterPasses, m_RadiosityRenderPasses, m_RadiosityIntensity);
        else
            Radiosity(m_RadiosityIntensityLimit, m_RadiosityFilterPasses, m_RadiosityRenderPasses, m_RadiosityIntensity);
    }

    if (m_bRainEnable || currentStrength)
    {
        if (currentStrength < CWeather::Rain * 128.0f)
            currentStrength++;
        if (currentStrength > CWeather::Rain * 128.0f)
            currentStrength--;
        currentStrength = currentStrength < 0 ? 0 : currentStrength;
        if (!CCullZones::CamNoRain() && !CCullZones::PlayerNoRain() && CWeather::UnderWaterness <= 0.0f && CGame::currArea == AREA_MAIN_MAP &&
            TheCamera.GetPosition().z <= WEATHER_NO_RAIN_HEIGHT)
            Grain(currentStrength / 4, true);
    }

    if (m_bGrainEnable)
        Grain(m_grainStrength, true);

    if (m_bHeatHazeFX || CWeather::HeatHaze > 0.0f || g_fxMan.m_foundHeatHazeInfo || CWeather::UnderWaterness >= GetWaterFXStartUnderWaterness())
    {
        if (m_bHeatHazeFX)
            HeatHazeFX(1.0f, false);
        else if (CWeather::UnderWaterness >= GetWaterFXStartUnderWaterness())
            HeatHazeFX(1.0f, false);
        else if (CWeather::HeatHaze > 0.0f)
            HeatHazeFX(CWeather::HeatHazeFXControl, false);
        else if (g_fxMan.m_foundHeatHazeInfo)
            HeatHazeFX(1.0f, true);
    }

    static float gfWaterGreen;
    float fWaterGreenMax = 24.0f;

    if (bUnderWater)
    {
        float fDarknessMult = 1.0f;

        if (m_bWaterDepthDarkness)
        {
            float fCurrentDepth = CWeather::WaterDepth;
            if (fCurrentDepth > m_fWaterFullDarknessDepth)
                fCurrentDepth = m_fWaterFullDarknessDepth;

            fDarknessMult = 1.0f - fCurrentDepth / m_fWaterFullDarknessDepth;
        }

        rw::RGBA col;
        float fXoffsetFactor = 1.0f;
        int32 r = m_waterCol.red;
        int32 g = m_waterCol.green;
        int32 b = m_waterCol.blue;

        int32 plusR = 184;
        int32 plusG = 184 + gfWaterGreen;
        int32 plusB = 184;

        r += plusR;
        if (r > 255)
            r = 255;
        g += plusG;
        if (g > 255)
            g = 255;
        b += plusB;
        if (b > 255)
            b = 255;

        col.red = (float)r * fDarknessMult;
        col.green = (float)g * fDarknessMult;
        col.blue = (float)b * fDarknessMult;

        gfWaterGreen += CTimer::GetTimeStep();
        if (gfWaterGreen > fWaterGreenMax)
            gfWaterGreen = fWaterGreenMax;

        fXoffsetFactor = gfWaterGreen / fWaterGreenMax;

        UnderWaterRipple(col, m_xoffset * fXoffsetFactor * (RsGlobal.screenWidth / DEFAULT_SCREEN_WIDTH), m_yoffset * (RsGlobal.screenHeight / DEFAULT_SCREEN_HEIGHT),
                         m_waterStrength, m_waterSpeed, m_waterFreq);
    }
    else
        gfWaterGreen = 0.0f;

    static bool m_SavePhotoInGallery;
    static bool done_wait_one_frame;
    if (done_wait_one_frame == false)
    {
        if (CWeapon::ms_bTakePhoto)
        {
            if (FrontEndMenuManager.m_PrefsSavePhotosToGallery)
                m_SavePhotoInGallery = true;
            done_wait_one_frame = true;
        }
    }
    else if (CWeapon::ms_bTakePhoto)
    {
        done_wait_one_frame = false;
        CTimer::Suspend();
        if (m_SavePhotoInGallery)
        {
            CVisibilityPlugins::RenderWeaponPedsForPC();
            CVisibilityPlugins::ResetWeaponPedsForPC();
            CFileMgr::SetDirMyDocuments();
            uint32 file_count = 1;
            StrPrintf(gString, "Gallery\\gallery%d.jpg", file_count);
            FILE* fp;
            while ((fp = GameFOpen(gString, "r")))
            {
                file_count++;
                StrPrintf(gString, "Gallery\\gallery%d.jpg", file_count);
                fclose(fp);
            }
            JPegCompressScreenToFile(TheCamera, gString);
            CFileMgr::SetDir("");
        }
        CTimer::Resume();
        m_SavePhotoInGallery = false;
        CWeapon::ms_bTakePhoto = false;
    }
}

void CPostEffects::NightVision(rw::RGBA colour)
{
    rw::Raster* pDrawBuffer = ms_imf.pRasterDrawBuffer;

    if (m_fNightVisionSwitchOnFXCount > 0.0f)
    {
        m_fNightVisionSwitchOnFXCount -= CTimer::GetTimeStep();
        if (m_fNightVisionSwitchOnFXCount <= 0.0f)
            m_fNightVisionSwitchOnFXCount = 0.0f;

        ImmediateModeRenderStatesStore();
        ImmediateModeRenderStatesSet();
        rw::SetRenderState(rw::SRCBLEND, rw::BLENDONE);
        rw::SetRenderState(rw::DESTBLEND, rw::BLENDONE);

        int32 fxLoop = m_fNightVisionSwitchOnFXCount;
        for (int32 i = 0; i < fxLoop; i++)
            DrawQuad(0.0f, 0.0f, ms_imf.sizeDrawBufferX, ms_imf.sizeDrawBufferY, 8, 8, 8, 255, pDrawBuffer);

        ImmediateModeRenderStatesReStore();
    }

    ImmediateModeRenderStatesStore();
    ImmediateModeRenderStatesSet();
    rw::SetRenderState(rw::SRCBLEND, rw::BLENDZERO);
    rw::SetRenderState(rw::DESTBLEND, rw::BLENDSRCCOLOR);
    DrawQuad(0.0f, 0.0f, RsGlobal.screenWidth, RsGlobal.screenHeight, 32, 255, 32, 255, NULL);
    ImmediateModeRenderStatesReStore();
}

void CPostEffects::NightVisionSetLights()
{
    if (m_bNightVision)
        SetLightsForNightVision();
}

void CPostEffects::InfraredVision(rw::RGBA colour, rw::RGBA colourMain)
{
    rw::Raster* pDrawBuffer = ms_imf.pRasterDrawBuffer;

    ImmediateModeRenderStatesStore();
    ImmediateModeRenderStatesSet();

    uint8 r, g, b, a;
    float shift = m_fInfraredVisionFilterRadius;

    rw::SetRenderState(rw::SRCBLEND, rw::BLENDONE);
    rw::SetRenderState(rw::DESTBLEND, rw::BLENDONE);

    r = colour.red;
    g = colour.green;
    b = colour.blue;
    a = 255;

    for (int32 i = 0; i < 4; i++)
    {
        DrawQuadSetUVs(ms_imf.fFrontBufferU1, ms_imf.fFrontBufferV1, ms_imf.fFrontBufferU2, ms_imf.fFrontBufferV1, ms_imf.fFrontBufferU2, ms_imf.fFrontBufferV2,
                       ms_imf.fFrontBufferU1, ms_imf.fFrontBufferV2);
        float n = i + 1;
        float m = shift * 100.0f;
        DrawQuad(-m * n, -m * n, m * n * 2.0f + RsGlobal.screenWidth, m * n * 2.0f + RsGlobal.screenHeight, r, g, b, a, ms_imf.pRasterDrawBuffer);
    }

    r = 255;
    g = 64;
    b = 255;

    DrawQuadSetDefaultUVs();
    rw::SetRenderState(rw::SRCBLEND, rw::BLENDZERO);
    rw::SetRenderState(rw::DESTBLEND, rw::BLENDSRCCOLOR);
    DrawQuad(0.0f, 0.0f, RsGlobal.screenWidth, RsGlobal.screenHeight, r, g, b, a, NULL);
    ImmediateModeRenderStatesReStore();

    SetFilterMainColour(pDrawBuffer, colourMain);
}

void CPostEffects::InfraredVisionStoreAndSetLightsForHeatObjects(CPed* pPed)
{
    if (!m_bInfraredVision)
        return;

    rw::RGBAf fOriginalColor = m_fInfraredVisionHeatObjectCol;

    if (pPed->GetPedState() == PED_DEAD)
    {
        int32 deathTime = CTimer::GetTimeInMilliseconds() - pPed->m_nTimeOfDeath;
        if (deathTime < 0)
            deathTime = -deathTime;
        float fColorChanger = deathTime / INFRARED_DEATH_FADE_TIME;
        m_fInfraredVisionHeatObjectCol.red -= fColorChanger;
        if (m_fInfraredVisionHeatObjectCol.red < 0.0f)
            m_fInfraredVisionHeatObjectCol.red = 0.0f;
        m_fInfraredVisionHeatObjectCol.green = 0.0f;
        m_fInfraredVisionHeatObjectCol.blue += fColorChanger;
        if (m_fInfraredVisionHeatObjectCol.blue > 1.0f)
            m_fInfraredVisionHeatObjectCol.blue = 1.0f;
    }

    StoreAndSetLightsForInfraredVisionHeatObjects();
    m_fInfraredVisionHeatObjectCol = fOriginalColor;
}

void CPostEffects::InfraredVisionRestoreLightsForHeatObjects()
{
    if (m_bInfraredVision)
        RestoreLightsForInfraredVisionHeatObjects();
}

void CPostEffects::InfraredVisionSetLightsForDefaultObjects()
{
    if (m_bInfraredVision)
        SetLightsForInfraredVisionDefaultObjects();
}

void CPostEffects::HeatHazeFXInit()
{
    if (m_HeatHazeFXType == m_HeatHazeFXTypeLast)
        return;

    switch (m_HeatHazeFXType)
    {
        case 0:
            m_HeatHazeFXIntensity = 80;
            m_HeatHazeFXRandomShift = 0;
            m_HeatHazeFXSpeedMin = 12;
            m_HeatHazeFXSpeedMax = 18;
            m_HeatHazeFXScanSizeX = SCREEN_SCALE_X(47.0f);
            m_HeatHazeFXScanSizeY = SCREEN_SCALE_Y(47.0f);
            m_HeatHazeFXRenderSizeX = SCREEN_SCALE_X(50.0f);
            m_HeatHazeFXRenderSizeY = SCREEN_SCALE_Y(50.0f);
            break;
        case 1:
            m_HeatHazeFXIntensity = 32;
            m_HeatHazeFXRandomShift = 0;
            m_HeatHazeFXSpeedMin = 6;
            m_HeatHazeFXSpeedMax = 10;
            m_HeatHazeFXScanSizeX = SCREEN_SCALE_X(100.0f);
            m_HeatHazeFXScanSizeY = SCREEN_SCALE_Y(52.0f);
            m_HeatHazeFXRenderSizeX = SCREEN_SCALE_X(100.0f);
            m_HeatHazeFXRenderSizeY = SCREEN_SCALE_Y(60.0f);
            break;
        case 2:
            m_HeatHazeFXIntensity = 32;
            m_HeatHazeFXRandomShift = 0;
            m_HeatHazeFXSpeedMin = 4;
            m_HeatHazeFXSpeedMax = 8;
            m_HeatHazeFXScanSizeX = SCREEN_SCALE_X(70.0f);
            m_HeatHazeFXScanSizeY = SCREEN_SCALE_Y(70.0f);
            m_HeatHazeFXRenderSizeX = SCREEN_SCALE_X(80.0f);
            m_HeatHazeFXRenderSizeY = SCREEN_SCALE_Y(80.0f);
            break;
        case 3:
            m_HeatHazeFXIntensity = 150;
            m_HeatHazeFXRandomShift = 0;
            m_HeatHazeFXSpeedMin = 5;
            m_HeatHazeFXSpeedMax = 8;
            m_HeatHazeFXScanSizeX = SCREEN_SCALE_X(60.0f);
            m_HeatHazeFXScanSizeY = SCREEN_SCALE_Y(24.0f);
            m_HeatHazeFXRenderSizeX = SCREEN_SCALE_X(62.0f);
            m_HeatHazeFXRenderSizeY = SCREEN_SCALE_Y(24.0f);
            break;
        case 4:
            m_HeatHazeFXIntensity = 150;
            m_HeatHazeFXRandomShift = 1;
            m_HeatHazeFXSpeedMin = 5;
            m_HeatHazeFXSpeedMax = 8;
            m_HeatHazeFXScanSizeX = SCREEN_SCALE_X(60.0f);
            m_HeatHazeFXScanSizeY = SCREEN_SCALE_Y(24.0f);
            m_HeatHazeFXRenderSizeX = SCREEN_SCALE_X(62.0f);
            m_HeatHazeFXRenderSizeY = SCREEN_SCALE_Y(24.0f);
            break;
    }

    m_HeatHazeFXTypeLast = m_HeatHazeFXType;

    for (int32 i = 0; i < NUM_HEAT_HAZE_PARTICLES; i++)
    {
        hpX[i] = CGeneral::GetRandomNumberInRange(0, pRasterFrontBuffer->width - m_HeatHazeFXScanSizeX);
        hpY[i] = CGeneral::GetRandomNumberInRange(0, pRasterFrontBuffer->height - m_HeatHazeFXScanSizeY);
        hpS[i] = CGeneral::GetRandomNumberInRange(m_HeatHazeFXSpeedMin, m_HeatHazeFXSpeedMax);
    }
}

void CPostEffects::HeatHazeFX(float fIntensity, bool bAlphaMaskMode)
{
    bool bStencil = true;

    if (Scene.camera->frameBuffer->depth == 16)
        bStencil = false;

    if (bAlphaMaskMode)
    {
        rw::RGBA colDummy = {0, 0, 0, 0};
        Scene.camera->clear(&colDummy, rw::Camera::CLEARZ);
        ImmediateModeRenderStatesStore();
        ImmediateModeRenderStatesSet();
        rw::SetRenderState(rw::SRCBLEND, rw::BLENDSRCALPHA);
        rw::SetRenderState(rw::DESTBLEND, rw::BLENDONE);
        if (bStencil)
        {
            rw::SetRenderState(rw::STENCILENABLE, TRUE);
            rw::SetRenderState(rw::STENCILFAIL, rw::STENCILKEEP);
            rw::SetRenderState(rw::STENCILZFAIL, rw::STENCILKEEP);
            rw::SetRenderState(rw::STENCILPASS, rw::STENCILREPLACE);
            rw::SetRenderState(rw::STENCILFUNCTIONREF, 0);
            rw::SetRenderState(rw::STENCILFUNCTION, rw::STENCILALWAYS);
        }
        DrawQuad(0.0f, 0.0f, RsGlobal.screenWidth, RsGlobal.screenHeight, 0, 0, 0, 255, NULL);
        if (bStencil)
            rw::SetRenderState(rw::STENCILFUNCTIONREF, 1);
        g_fx.Render(TheCamera.m_pRwCamera, true);
        ImmediateModeRenderStatesReStore();
    }
    else
        m_bHeatHazeMaskModeTest = false;

    if (fIntensity < 0.0f)
        fIntensity = 0.0f;
    if (fIntensity > 1.0f)
        fIntensity = 1.0f;

    HeatHazeFXInit();

    rw::SetRenderState(rw::TEXTUREADDRESS, rw::Texture::CLAMP);
    Scene.camera->endUpdate();
    rw::Raster::pushContext(pRasterFrontBuffer);
    Scene.camera->frameBuffer->renderFast(0, 0);
    rw::Raster::popContext();
    RsCameraBeginUpdate(Scene.camera);

    TempBufferVerticesStored = 0;
    TempBufferIndicesStored = 0;
    rw::SetRenderState(rw::FOGENABLE, FALSE);
    rw::SetRenderState(rw::VERTEXALPHA, TRUE);

    float u, v;
    int32 intensity = m_HeatHazeFXIntensity * fIntensity;
    TempBufferVerticesStored = 0;

    if (bStencil)
    {
        rw::SetRenderState(rw::STENCILPASS, rw::STENCILKEEP);
        rw::SetRenderState(rw::STENCILFUNCTIONREF, 1);
        rw::SetRenderState(rw::STENCILFUNCTION, rw::STENCILEQUAL);
    }

    rw::SetRenderState(rw::ZTESTENABLE, FALSE);
    rw::SetRenderState(rw::ZWRITEENABLE, FALSE);
    rw::SetRenderStatePtr(rw::TEXTURERASTER, pRasterFrontBuffer);
    rw::SetRenderState(rw::TEXTUREFILTER, rw::Texture::LINEAR);
    rw::SetRenderState(rw::SRCBLEND, rw::BLENDSRCALPHA);
    rw::SetRenderState(rw::DESTBLEND, rw::BLENDINVSRCALPHA);

    if (!m_bHeatHazeMaskModeTest)
    {
        int32 numHeatParticles = NUM_HEAT_HAZE_PARTICLES;
        int32 scanSizeX = m_HeatHazeFXScanSizeX;
        int32 scanSizeY = m_HeatHazeFXScanSizeY;
        int32 renderSizeX = m_HeatHazeFXRenderSizeX;
        int32 renderSizeY = m_HeatHazeFXRenderSizeY;
        int32 renderCenterShiftX = (renderSizeX - scanSizeX) / 2;
        int32 renderCenterShiftY = (renderSizeY - scanSizeY) / 2;

        for (int32 i = 0; i < numHeatParticles; i++)
        {
            int32 scanX = hpX[i];
            int32 scanY = hpY[i];
            int32 renderX = scanX - renderCenterShiftX;
            int32 renderY = scanY - renderCenterShiftY;

            if (m_HeatHazeFXRandomShift > 0)
            {
                renderX += CGeneral::GetRandomNumberInRange(-m_HeatHazeFXRandomShift, m_HeatHazeFXRandomShift);
                renderY += CGeneral::GetRandomNumberInRange(-m_HeatHazeFXRandomShift, m_HeatHazeFXRandomShift);
            }

            if (renderX < 0)
            {
                renderX = 0;
                scanX += renderCenterShiftX;
            }
            if (renderX > pRasterFrontBuffer->width - renderSizeX)
            {
                renderX = pRasterFrontBuffer->width - renderSizeX;
                scanX -= renderCenterShiftX;
            }
            if (renderY < 0)
            {
                renderY = 0;
                scanY += renderCenterShiftY;
            }
            if (renderY > pRasterFrontBuffer->height - renderSizeY)
            {
                renderY = pRasterFrontBuffer->height - renderSizeY;
                scanY -= renderCenterShiftY;
            }

            u = (float)scanX / pRasterFrontBuffer->width;
            v = (float)scanY / pRasterFrontBuffer->height;
            TempVertexBuffer.m_2d[TempBufferVerticesStored].setU(u, 1.0f);
            TempVertexBuffer.m_2d[TempBufferVerticesStored].setV(v, 1.0f);
            TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenX(renderX);
            TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenY(renderY);
            TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenZ(rw::im2d::GetNearZ());
            TempVertexBuffer.m_2d[TempBufferVerticesStored].setRecipCameraZ(1.0f / Scene.camera->nearPlane);

            u = (float)(scanX + scanSizeX) / pRasterFrontBuffer->width;
            v = (float)scanY / pRasterFrontBuffer->height;
            TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setU(u, 1.0f);
            TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setV(v, 1.0f);
            TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenX(renderX + renderSizeX);
            TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenY(renderY);
            TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenZ(rw::im2d::GetNearZ());
            TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setRecipCameraZ(1.0f / Scene.camera->nearPlane);

            u = (float)scanX / pRasterFrontBuffer->width;
            v = (float)(scanY + scanSizeY) / pRasterFrontBuffer->height;
            TempVertexBuffer.m_2d[TempBufferVerticesStored + 2].setU(u, 1.0f);
            TempVertexBuffer.m_2d[TempBufferVerticesStored + 2].setV(v, 1.0f);
            TempVertexBuffer.m_2d[TempBufferVerticesStored + 2].setScreenX(renderX);
            TempVertexBuffer.m_2d[TempBufferVerticesStored + 2].setScreenY(renderY + renderSizeY);
            TempVertexBuffer.m_2d[TempBufferVerticesStored + 2].setScreenZ(rw::im2d::GetNearZ());
            TempVertexBuffer.m_2d[TempBufferVerticesStored + 2].setRecipCameraZ(1.0f / Scene.camera->nearPlane);

            u = (float)(scanX + scanSizeX) / pRasterFrontBuffer->width;
            v = (float)(scanY + scanSizeY) / pRasterFrontBuffer->height;
            TempVertexBuffer.m_2d[TempBufferVerticesStored + 3].setU(u, 1.0f);
            TempVertexBuffer.m_2d[TempBufferVerticesStored + 3].setV(v, 1.0f);
            TempVertexBuffer.m_2d[TempBufferVerticesStored + 3].setScreenX(renderX + renderSizeX);
            TempVertexBuffer.m_2d[TempBufferVerticesStored + 3].setScreenY(renderY + renderSizeY);
            TempVertexBuffer.m_2d[TempBufferVerticesStored + 3].setScreenZ(rw::im2d::GetNearZ());
            TempVertexBuffer.m_2d[TempBufferVerticesStored + 3].setRecipCameraZ(1.0f / Scene.camera->nearPlane);

            TempVertexBuffer.m_2d[TempBufferVerticesStored].setColor(255, 255, 255, intensity);
            TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setColor(255, 255, 255, intensity);
            TempVertexBuffer.m_2d[TempBufferVerticesStored + 2].setColor(255, 255, 255, intensity);
            TempVertexBuffer.m_2d[TempBufferVerticesStored + 3].setColor(255, 255, 255, intensity);
            TempBufferRenderIndexList[TempBufferIndicesStored + 0] = TempBufferVerticesStored + 0;
            TempBufferRenderIndexList[TempBufferIndicesStored + 1] = TempBufferVerticesStored + 2;
            TempBufferRenderIndexList[TempBufferIndicesStored + 2] = TempBufferVerticesStored + 1;
            TempBufferRenderIndexList[TempBufferIndicesStored + 3] = TempBufferVerticesStored + 1;
            TempBufferRenderIndexList[TempBufferIndicesStored + 4] = TempBufferVerticesStored + 2;
            TempBufferRenderIndexList[TempBufferIndicesStored + 5] = TempBufferVerticesStored + 3;
            TempBufferVerticesStored += 4;
            TempBufferIndicesStored += 6;

            hpY[i] -= (int32)(hpS[i] * (CTimer::GetTimeStep() * 0.5f));
            if (hpY[i] < 0)
            {
                hpX[i] = CGeneral::GetRandomNumberInRange(0, pRasterFrontBuffer->width - scanSizeX);
                hpY[i] = pRasterFrontBuffer->height - scanSizeY;
                hpS[i] = CGeneral::GetRandomNumberInRange(m_HeatHazeFXSpeedMin, m_HeatHazeFXSpeedMax);
            }
        }
    }
    else
    {
        int32 debugR = 255;
        int32 debugG = 0;
        int32 debugB = 0;

        TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenX(0.0f);
        TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenY(0.0f);
        TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenZ(rw::im2d::GetNearZ());
        TempVertexBuffer.m_2d[TempBufferVerticesStored].setRecipCameraZ(1.0f / Scene.camera->nearPlane);
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenX(pRasterFrontBuffer->width);
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenY(0.0f);
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenZ(rw::im2d::GetNearZ());
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setRecipCameraZ(1.0f / Scene.camera->nearPlane);
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 2].setScreenX(0.0f);
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 2].setScreenY(pRasterFrontBuffer->height);
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 2].setScreenZ(rw::im2d::GetNearZ());
        TempVertexBuffer.m_2d[TempBufferVerticesStored].setRecipCameraZ(1.0f / Scene.camera->nearPlane);
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 3].setScreenX(pRasterFrontBuffer->width);
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 3].setScreenY(pRasterFrontBuffer->height);
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 3].setScreenZ(rw::im2d::GetNearZ());
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setRecipCameraZ(1.0f / Scene.camera->nearPlane);
        TempVertexBuffer.m_2d[TempBufferVerticesStored].setColor(debugR, debugG, debugB, intensity);
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setColor(debugR, debugG, debugB, intensity);
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 2].setColor(debugR, debugG, debugB, intensity);
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 3].setColor(debugR, debugG, debugB, intensity);
        TempBufferRenderIndexList[TempBufferIndicesStored + 0] = TempBufferVerticesStored + 0;
        TempBufferRenderIndexList[TempBufferIndicesStored + 1] = TempBufferVerticesStored + 2;
        TempBufferRenderIndexList[TempBufferIndicesStored + 2] = TempBufferVerticesStored + 1;
        TempBufferRenderIndexList[TempBufferIndicesStored + 3] = TempBufferVerticesStored + 1;
        TempBufferRenderIndexList[TempBufferIndicesStored + 4] = TempBufferVerticesStored + 2;
        TempBufferRenderIndexList[TempBufferIndicesStored + 5] = TempBufferVerticesStored + 3;
        TempBufferVerticesStored += 4;
        TempBufferIndicesStored += 6;
    }

    rw::SetRenderStatePtr(rw::TEXTURERASTER, pRasterFrontBuffer);
    if (TempBufferVerticesStored)
        rw::im2d::RenderIndexedPrimitive(rw::PRIMTYPETRILIST, TempVertexBuffer.m_2d, TempBufferVerticesStored, TempBufferRenderIndexList, TempBufferIndicesStored);
    TempBufferVerticesStored = 0;

    rw::SetRenderState(rw::FOGENABLE, FALSE);
    rw::SetRenderState(rw::ZTESTENABLE, TRUE);
    rw::SetRenderState(rw::ZWRITEENABLE, TRUE);
    rw::SetRenderStatePtr(rw::TEXTURERASTER, nullptr);
    rw::SetRenderState(rw::VERTEXALPHA, FALSE);
    rw::SetRenderState(rw::SRCBLEND, rw::BLENDSRCALPHA);
    rw::SetRenderState(rw::DESTBLEND, rw::BLENDINVSRCALPHA);
    if (bStencil)
        rw::SetRenderState(rw::STENCILENABLE, FALSE);
}

void CPostEffects::Radiosity(int32 intensityLimit, int32 filterPasses, int32 renderPasses, int32 intensity)
{
    int32 i = 0;
    float u, v;
    int32 downsampleSizeX = m_RadiosityPixelsX;
    int32 downsampleSizeY = m_RadiosityPixelsY;
    int32 downsampleSizeLastX;
    int32 downsampleSizeLastY;
    int32 finalSizeX;
    int32 finalSizeY;
    int32 quadSizeX;
    int32 quadSizeY;
    int32 quadPosX = 0;
    int32 quadPosY = 0;

    rw::SetRenderState(rw::TEXTUREFILTER, rw::Texture::NEAREST);
    rw::SetRenderState(rw::FOGENABLE, FALSE);
    rw::SetRenderState(rw::ZTESTENABLE, TRUE);
    rw::SetRenderState(rw::ZWRITEENABLE, FALSE);
    rw::SetRenderStatePtr(rw::TEXTURERASTER, pRasterFrontBuffer);
    rw::SetRenderState(rw::VERTEXALPHA, FALSE);
    rw::SetRenderState(rw::SRCBLEND, rw::BLENDSRCALPHA);
    rw::SetRenderState(rw::DESTBLEND, rw::BLENDINVSRCALPHA);

    // the near z where the original had 0.0f, d3d's near plane; gl's is -1, and 0 fails the z test
    TempBufferVerticesStored = 0;
    if (!m_bRadiosityStripCopyMode)
    {
        TempVertexBuffer.m_2d[TempBufferVerticesStored].setU(0.0f, 1.0f);
        TempVertexBuffer.m_2d[TempBufferVerticesStored].setV(0.0f, 1.0f);
        TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenX(0.0f);
        TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenY(0.0f);
        TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenZ(rw::im2d::GetNearZ());
        TempVertexBuffer.m_2d[TempBufferVerticesStored].setRecipCameraZ(1.0f / Scene.camera->nearPlane);
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setU(1.0f, 1.0f);
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setV(1.0f, 1.0f);
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenX(downsampleSizeX);
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenY(downsampleSizeY);
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenZ(rw::im2d::GetNearZ());
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setRecipCameraZ(1.0f / Scene.camera->nearPlane);
    }
    else
    {
        TempVertexBuffer.m_2d[TempBufferVerticesStored].setU(0.0f, 1.0f);
        TempVertexBuffer.m_2d[TempBufferVerticesStored].setV(0.0f, 1.0f);
        TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenX(0.0f);
        TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenY(0.0f);
        TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenZ(rw::im2d::GetNearZ());
        TempVertexBuffer.m_2d[TempBufferVerticesStored].setRecipCameraZ(1.0f / Scene.camera->nearPlane);
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setU(1.0f, 1.0f);
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setV(1.0f, 1.0f);
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenX(RsGlobal.screenWidth);
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenY(RsGlobal.screenHeight);
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenZ(rw::im2d::GetNearZ());
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setRecipCameraZ(1.0f / Scene.camera->nearPlane);
    }

    TempBufferVerticesStored = 0;
    rw::SetRenderState(rw::ZTESTENABLE, TRUE);

    if (filterPasses > 0)
    {
        rw::SetRenderState(rw::TEXTUREFILTER, rw::Texture::LINEAR);

        for (i = 0; i < filterPasses; i++)
        {
            downsampleSizeLastX = downsampleSizeX;
            downsampleSizeLastY = downsampleSizeY;
            downsampleSizeX /= 2;
            downsampleSizeY /= 2;

            u = m_RadiosityFilterUCorrection / (float)pRasterFrontBuffer->width;
            v = m_RadiosityFilterVCorrection / (float)pRasterFrontBuffer->height;
            TempVertexBuffer.m_2d[TempBufferVerticesStored].setU(u, 1.0f);
            TempVertexBuffer.m_2d[TempBufferVerticesStored].setV(v, 1.0f);
            TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenX(0.0f);
            TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenY(0.0f);
            TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenZ(rw::im2d::GetNearZ());
            TempVertexBuffer.m_2d[TempBufferVerticesStored].setRecipCameraZ(1.0f / Scene.camera->nearPlane);

            u = downsampleSizeLastX / (float)pRasterFrontBuffer->width;
            v = downsampleSizeLastY / (float)pRasterFrontBuffer->height;
            TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setU(u, 1.0f);
            TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setV(v, 1.0f);
            TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenX(1 + downsampleSizeX);
            TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenY(1 + downsampleSizeY);
            TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenZ(rw::im2d::GetNearZ());
            TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setRecipCameraZ(1.0f / Scene.camera->nearPlane);
            TempVertexBuffer.m_2d[TempBufferVerticesStored].setColor(255, 255, 255, 255);
            TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setColor(255, 255, 255, 255);
            TempBufferVerticesStored += 2;
        }
    }

    rw::SetRenderState(rw::SRCBLEND, rw::BLENDSRCALPHA);
    rw::SetRenderState(rw::DESTBLEND, rw::BLENDINVSRCALPHA);

    finalSizeX = downsampleSizeX;
    finalSizeY = downsampleSizeY;

    TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenX(0.0f);
    TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenY(0.0f);
    TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenZ(rw::im2d::GetNearZ());
    TempVertexBuffer.m_2d[TempBufferVerticesStored].setRecipCameraZ(1.0f / Scene.camera->nearPlane);
    TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenX(finalSizeX + 1);
    TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenY(finalSizeY + 1);
    TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenZ(rw::im2d::GetNearZ());
    TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setRecipCameraZ(1.0f / Scene.camera->nearPlane);
    TempVertexBuffer.m_2d[TempBufferVerticesStored].setColor(intensityLimit, intensityLimit, intensityLimit, 128);
    TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setColor(intensityLimit, intensityLimit, intensityLimit, 128);
    TempBufferVerticesStored += 2;

    if (renderPasses > 0)
    {
        if (TempBufferVerticesStored > 2)
            rw::im2d::RenderPrimitive(rw::PRIMTYPETRISTRIP, TempVertexBuffer.m_2d, TempBufferVerticesStored);
        TempBufferVerticesStored = 0;

        if (m_bRadiosityLinearFilter)
            rw::SetRenderState(rw::TEXTUREFILTER, rw::Texture::LINEAR);
        else
            rw::SetRenderState(rw::TEXTUREFILTER, rw::Texture::MIPNEAREST);

        quadSizeX = RsGlobal.screenWidth;
        quadSizeY = RsGlobal.screenHeight;

        if (!m_bRadiosityStripCopyMode)
        {
            for (i = 0; i < renderPasses; i++, TempBufferVerticesStored += 2)
            {
                TempVertexBuffer.m_2d[TempBufferVerticesStored].setU(0.0f, 1.0f);
                TempVertexBuffer.m_2d[TempBufferVerticesStored].setV(0.0f, 1.0f);
                TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenX(quadPosX);
                TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenY(quadPosY);
                TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenZ(rw::im2d::GetNearZ());
                TempVertexBuffer.m_2d[TempBufferVerticesStored].setRecipCameraZ(1.0f / Scene.camera->nearPlane);

                u = finalSizeX / (float)pRasterFrontBuffer->width;
                v = finalSizeY / (float)pRasterFrontBuffer->height;
                TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setU(u, 1.0f);
                TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setV(v, 1.0f);
                TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenX(quadSizeX);
                TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenY(quadSizeY);
                TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenZ(rw::im2d::GetNearZ());
                TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setRecipCameraZ(1.0f / Scene.camera->nearPlane);
                if (m_bRadiosityDebug)
                {
                    TempVertexBuffer.m_2d[TempBufferVerticesStored].setColor(255, 255, 255, 255);
                    TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setColor(255, 255, 255, 255);
                }
                else
                {
                    TempVertexBuffer.m_2d[TempBufferVerticesStored].setColor(0, 0, 0, intensity);
                    TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setColor(0, 0, 0, intensity);
                }
            }
        }
        else
        {
            for (i = 0; i < renderPasses; i++)
            {
                TempVertexBuffer.m_2d[TempBufferVerticesStored].setU(0.0f, 1.0f);
                TempVertexBuffer.m_2d[TempBufferVerticesStored].setV(0.0f, 1.0f);
                TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenX(quadPosX);
                TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenY(quadPosY);
                TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenZ(rw::im2d::GetNearZ());
                TempVertexBuffer.m_2d[TempBufferVerticesStored].setRecipCameraZ(1.0f / Scene.camera->nearPlane);

                u = finalSizeX / (float)pRasterFrontBuffer->width;
                v = finalSizeY / (float)pRasterFrontBuffer->height;
                TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setU(u, 1.0f);
                TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setV(v, 1.0f);
                TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenX(RsGlobal.screenWidth);
                TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenY(RsGlobal.screenHeight);
                TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenZ(rw::im2d::GetNearZ());
                TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setRecipCameraZ(1.0f / Scene.camera->nearPlane);
                TempVertexBuffer.m_2d[TempBufferVerticesStored].setColor(0, 0, 0, intensity);
                TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setColor(0, 0, 0, intensity);
                TempBufferVerticesStored += 2;
            }
        }
    }

    if (TempBufferVerticesStored > 2)
        rw::im2d::RenderPrimitive(rw::PRIMTYPETRISTRIP, TempVertexBuffer.m_2d, TempBufferVerticesStored);
    TempBufferVerticesStored = 0;

    rw::SetRenderState(rw::FOGENABLE, FALSE);
    rw::SetRenderState(rw::ZTESTENABLE, TRUE);
    rw::SetRenderState(rw::ZWRITEENABLE, TRUE);
    rw::SetRenderStatePtr(rw::TEXTURERASTER, nullptr);
    rw::SetRenderState(rw::VERTEXALPHA, FALSE);
    rw::SetRenderState(rw::SRCBLEND, rw::BLENDSRCALPHA);
    rw::SetRenderState(rw::DESTBLEND, rw::BLENDINVSRCALPHA);
}

void CPostEffects::SpeedFX(float speed)
{
    bool bLeftView = false;
    bool bRightView = false;
    if (TheCamera.Cams[TheCamera.ActiveCam].DirectionWasLooking == LOOKING_LEFT)
        bLeftView = true;
    if (TheCamera.Cams[TheCamera.ActiveCam].DirectionWasLooking == LOOKING_RIGHT)
        bRightView = true;
    // the counts stay 0, which returns below
    int32 fxLoop = 0, shift = 0, speedFXShake = 0;

    for (int32 i = 6; i >= 0; i--)
    {
        if (speed >= FX_SPEED_VARS[i].fSpeedThreshHold)
        {
            fxLoop = FX_SPEED_VARS[i].nLoops;
            shift = FX_SPEED_VARS[i].nShift;
            speedFXShake = FX_SPEED_VARS[i].nShake;
            break;
        }
    }

    if (bLeftView || bRightView)
    {
        shift = shift / 2;
        speedFXShake = 0;
    }

    if (fxLoop <= 0)
        return;

    ImmediateModeRenderStatesStore();
    ImmediateModeRenderStatesSet();

    float fU1Rand = 0.0f;
    float fV1Rand = 0.0f;
    float fU2Rand = 0.0f;
    float fV2Rand = 0.0f;
    if (speedFXShake > 0)
    {
        float fShakeTweak = 250.0f;
        float fShakeRange = speedFXShake / fShakeTweak;
        float fShakeRangeU = fShakeRange * ms_imf.fFrontBufferU2;
        float fShakeRangeV = fShakeRange * ms_imf.fFrontBufferV2;
        fU1Rand = CGeneral::GetRandomNumberInRange(0.0f, fShakeRangeU);
        fV1Rand = CGeneral::GetRandomNumberInRange(0.0f, fShakeRangeV);
        fU2Rand = fU1Rand;
        fV2Rand = fV1Rand;
    }

    float fShiftTweak = 400.0f;
    float fShiftU = shift * ms_imf.fFrontBufferU2 / fShiftTweak;
    float fShiftV = shift * ms_imf.fFrontBufferV2 / fShiftTweak;
    float fv1uShift = fShiftU;
    float fv1vShift = fShiftV;
    float fv2uShift = -fShiftU;
    float fv2vShift = fShiftV;
    float fv3uShift = -fShiftU;
    float fv3vShift = -fShiftV;
    float fv4uShift = fShiftU;
    float fv4vShift = -fShiftV;

    for (int32 i = 0; i < fxLoop; i++)
    {
        if (bLeftView)
        {
            fU1Rand = 0.0f;
            fU2Rand = 0.0f;
            fV1Rand = 0.0f;
            fV2Rand = 0.0f;
            fv1vShift = 0.0f;
            fv2uShift = 0.0f;
            fv2vShift = 0.0f;
            fv3uShift = 0.0f;
            fv3vShift = 0.0f;
            fv4vShift = 0.0f;
        }
        if (bRightView)
        {
            fU1Rand = 0.0f;
            fU2Rand = 0.0f;
            fV1Rand = 0.0f;
            fV2Rand = 0.0f;
            fv1uShift = 0.0f;
            fv1vShift = 0.0f;
            fv2vShift = 0.0f;
            fv3vShift = 0.0f;
            fv4uShift = 0.0f;
            fv4vShift = 0.0f;
        }

        DrawQuadSetUVs(ms_imf.fFrontBufferU1 + fv1uShift + fU1Rand, ms_imf.fFrontBufferV1 + fv1vShift + fV1Rand, ms_imf.fFrontBufferU2 + fv2uShift - fU2Rand,
                       ms_imf.fFrontBufferV1 + fv2vShift + fV1Rand, ms_imf.fFrontBufferU2 + fv3uShift - fU2Rand, ms_imf.fFrontBufferV2 + fv3vShift - fV2Rand,
                       ms_imf.fFrontBufferU1 + fv4uShift + fU1Rand, ms_imf.fFrontBufferV2 + fv4vShift - fV2Rand);
        DrawQuad(0.0f, 0.0f, RsGlobal.screenWidth, RsGlobal.screenHeight, 255, 255, 255, m_SpeedFXAlpha, pRasterFrontBuffer);
        fv1uShift += fShiftU;
        fv1vShift += fShiftV;
        fv2uShift -= fShiftU;
        fv2vShift += fShiftV;
        fv3uShift -= fShiftU;
        fv3vShift -= fShiftV;
        fv4uShift += fShiftU;
        fv4vShift -= fShiftV;
    }

    DrawQuadSetDefaultUVs();
    ImmediateModeRenderStatesReStore();
}

void CPostEffects::FilterFX_StoreAndSetDayNightBalance()
{
    fDayNightBalanceParamOld = cbrGetDayNightBalanceParam();
    cbrSetDayNightBalanceParam(m_VisionFXDayNightBalance);
}

void CPostEffects::FilterFX_RestoreDayNightBalance()
{
    cbrSetDayNightBalanceParam(fDayNightBalanceParamOld);
}

bool CPostEffects::IsVisionFXActive()
{
    if (m_bNightVision || m_bInfraredVision)
        return true;
    return false;
}

void CPostEffects::SetFilterMainColour(rw::Raster* pRaster, rw::RGBA colour)
{
    rw::SetRenderState(rw::TEXTUREFILTER, rw::Texture::NEAREST);
    rw::SetRenderState(rw::FOGENABLE, FALSE);
    rw::SetRenderState(rw::ZTESTENABLE, FALSE);
    rw::SetRenderState(rw::ZWRITEENABLE, FALSE);
    rw::SetRenderStatePtr(rw::TEXTURERASTER, pRasterFrontBuffer);
    rw::SetRenderState(rw::VERTEXALPHA, TRUE);

    pe_vertex[0].setColor(colour.red, colour.green, colour.blue, colour.alpha);
    pe_vertex[1].setColor(colour.red, colour.green, colour.blue, colour.alpha);
    pe_vertex[2].setColor(colour.red, colour.green, colour.blue, colour.alpha);
    pe_vertex[3].setColor(colour.red, colour.green, colour.blue, colour.alpha);

    rw::SetRenderState(rw::SRCBLEND, rw::BLENDONE);
    rw::SetRenderState(rw::DESTBLEND, rw::BLENDDESTALPHA);
    rw::im2d::RenderIndexedPrimitive(rw::PRIMTYPETRILIST, pe_vertex, 4, pe_index, 6);

    rw::SetRenderState(rw::FOGENABLE, FALSE);
    rw::SetRenderState(rw::ZTESTENABLE, TRUE);
    rw::SetRenderState(rw::ZWRITEENABLE, TRUE);
    rw::SetRenderStatePtr(rw::TEXTURERASTER, nullptr);
    rw::SetRenderState(rw::VERTEXALPHA, FALSE);
    rw::SetRenderState(rw::SRCBLEND, rw::BLENDSRCALPHA);
    rw::SetRenderState(rw::DESTBLEND, rw::BLENDINVSRCALPHA);
}

void CPostEffects::ColourFilter(rw::RGBA col1, rw::RGBA col2)
{
    // optimisation: the frame plus the frame times each colour's alpha-scaled rgb, as the two additive quads over a copy
    // of the frame did, now dest-colour blended: a quad scales by 1+q, q up to 1, so one quad does 1+k1+k2 up to 2
    // and a second the rest
    uint8 c1[3], c2[3];
    bool bSecond = false;
    const uint8 rgb1[3] = {col1.red, col1.green, col1.blue};
    const uint8 rgb2[3] = {col2.red, col2.green, col2.blue};
    for (int32 i = 0; i < 3; i++)
    {
        float k = (rgb1[i] * col1.alpha + rgb2[i] * col2.alpha) / (255.0f * 255.0f);
        float q1 = CMaths::Min(k, 1.0f);
        float q2 = (k - q1) / (1.0f + q1);
        c1[i] = (uint8)(q1 * 255.0f + 0.5f);
        c2[i] = (uint8)(q2 * 255.0f + 0.5f);
        bSecond |= c2[i] != 0;
    }

    rw::SetRenderState(rw::FOGENABLE, FALSE);
    rw::SetRenderState(rw::ZTESTENABLE, FALSE);
    rw::SetRenderState(rw::ZWRITEENABLE, FALSE);
    rw::SetRenderStatePtr(rw::TEXTURERASTER, nullptr);
    rw::SetRenderState(rw::VERTEXALPHA, TRUE);
    rw::SetRenderState(rw::SRCBLEND, rw::BLENDDESTCOLOR);
    rw::SetRenderState(rw::DESTBLEND, rw::BLENDONE);

    for (int32 i = 0; i < 4; i++)
        pe_vertex[i].setColor(c1[0], c1[1], c1[2], 255);
    rw::im2d::RenderIndexedPrimitive(rw::PRIMTYPETRILIST, pe_vertex, 4, pe_index, 6);

    if (bSecond)
    {
        for (int32 i = 0; i < 4; i++)
            pe_vertex[i].setColor(c2[0], c2[1], c2[2], 255);
        rw::im2d::RenderIndexedPrimitive(rw::PRIMTYPETRILIST, pe_vertex, 4, pe_index, 6);
    }

    rw::SetRenderState(rw::TEXTUREFILTER, rw::Texture::LINEAR);
    rw::SetRenderState(rw::ZTESTENABLE, TRUE);
    rw::SetRenderState(rw::ZWRITEENABLE, TRUE);
    rw::SetRenderStatePtr(rw::TEXTURERASTER, nullptr);
    rw::SetRenderState(rw::SRCBLEND, rw::BLENDSRCALPHA);
    rw::SetRenderState(rw::DESTBLEND, rw::BLENDINVSRCALPHA);
}

// m_pGrainRaster, refilled with noise when update is set, tiled over the screen
void CPostEffects::Grain(int32 strengthMask, bool update)
{
    static int32 grainSeed;

    if (update)
    {
        // nofetch, every pixel is written; gl3 would read the texture back first, stalling on the gpu
        uint8* pPixels = m_pGrainRaster->lock(0, rw::Raster::LOCKWRITE | rw::Raster::LOCKNOFETCH);
        uint32 count = 0;
        srand((unsigned int)(time(NULL) + CTimer::GetTimeInMilliseconds()));
        srand(CTimer::GetCurrentTimeInMilleseconds());
        for (int32 i = 0; i < GRAIN_RASTER_SIZE * GRAIN_RASTER_SIZE * 4; i += 4)
        {
            if (++count >= 100)
            {
                count = 0;
                grainSeed++;
                srand((unsigned int)(time(NULL) + grainSeed + CTimer::GetTimeInMilliseconds()));
            }
            pPixels[i] = pPixels[i + 1] = pPixels[i + 2] = pPixels[i + 3] = rand();
        }
        m_pGrainRaster->unlock(0);
    }

    ImmediateModeRenderStatesStore();
    ImmediateModeRenderStatesSet();
    rw::SetRenderState(rw::TEXTUREADDRESS, rw::Texture::WRAP);
    rw::SetRenderState(rw::TEXTUREFILTER, rw::Texture::LINEAR);

    float scale = 1.5f;
    if (RsGlobal.screenWidth > 640)
        scale = SCREEN_SCALE_X(1.5f);
    float h = RsGlobal.screenHeight;
    float w = RsGlobal.screenWidth;
    float v = h / w * scale;
    DrawQuadSetUVs(0.0f, 0.0f, scale, 0.0f, scale, v, 0.0f, v);
    DrawQuad(0.0f, 0.0f, w, h, 255, 255, 255, strengthMask, m_pGrainRaster);
    DrawQuadSetDefaultUVs();
    ImmediateModeRenderStatesReStore();
}

void CPostEffects::UnderWaterRipple(rw::RGBA col, float xoffset, float yoffset, int32 strength, float speed, float freq)
{
    int32 r = col.red;
    int32 g = col.green;
    int32 b = col.blue;

    Scene.camera->endUpdate();
    RsCameraBeginUpdate(Scene.camera);

    TempBufferVerticesStored = 0;
    TempBufferIndicesStored = 0;

    ImmediateModeRenderStatesStore();
    ImmediateModeRenderStatesSet();
    rw::SetRenderStatePtr(rw::TEXTURERASTER, pRasterFrontBuffer);

    int32 y;
    float xofs, u, v;

    int32 xCorrect = xoffset * 2.0f;

    for (y = 0; y < pRasterFrontBuffer->height; y += yoffset)
    {
        xofs = xoffset * CMaths::Sin(CTimer::GetTimeAngle(speed) + y * freq);
        u = (xofs + xoffset) / pRasterFrontBuffer->width;
        v = (float)y / pRasterFrontBuffer->height;

        TempVertexBuffer.m_2d[TempBufferVerticesStored].setU(u, 1.0f);
        TempVertexBuffer.m_2d[TempBufferVerticesStored].setV(v, 1.0f);
        TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenX(0.0f);
        TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenY(y);
        TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenZ(rw::im2d::GetNearZ());
        TempVertexBuffer.m_2d[TempBufferVerticesStored].setRecipCameraZ(1.0f / Scene.camera->nearPlane);

        u = (xofs + pRasterFrontBuffer->width - xoffset) / pRasterFrontBuffer->width;
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setU(u, 1.0f);
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setV(v, 1.0f);
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenX(pRasterFrontBuffer->width + xCorrect);
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenY(y);
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenZ(rw::im2d::GetNearZ());
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setRecipCameraZ(1.0f / Scene.camera->nearPlane);

        TempVertexBuffer.m_2d[TempBufferVerticesStored].setColor(r, g, b, 255);
        TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setColor(r, g, b, 255);
        TempBufferVerticesStored += 2;
    }

    xofs = CMaths::Sin(CTimer::GetTimeAngle(speed) + y * freq);

    u = (xofs + xoffset) / pRasterFrontBuffer->width;
    v = (float)y / pRasterFrontBuffer->height;

    TempVertexBuffer.m_2d[TempBufferVerticesStored].setU(u, 1.0f);
    TempVertexBuffer.m_2d[TempBufferVerticesStored].setV(v, 1.0f);
    TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenX(0.0f);
    TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenY(y);
    TempVertexBuffer.m_2d[TempBufferVerticesStored].setScreenZ(rw::im2d::GetNearZ());
    TempVertexBuffer.m_2d[TempBufferVerticesStored].setRecipCameraZ(1.0f / Scene.camera->nearPlane);

    u = (xofs + pRasterFrontBuffer->width - xoffset) / pRasterFrontBuffer->width;
    TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setU(u, 1.0f);
    TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setV(v, 1.0f);
    TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenX(pRasterFrontBuffer->width + xCorrect);
    TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenY(y);
    TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setScreenZ(rw::im2d::GetNearZ());
    TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setRecipCameraZ(1.0f / Scene.camera->nearPlane);

    TempVertexBuffer.m_2d[TempBufferVerticesStored].setColor(r, g, b, 255);
    TempVertexBuffer.m_2d[TempBufferVerticesStored + 1].setColor(r, g, b, 255);
    TempBufferVerticesStored += 2;

    if (TempBufferVerticesStored > 2)
        rw::im2d::RenderPrimitive(rw::PRIMTYPETRISTRIP, TempVertexBuffer.m_2d, TempBufferVerticesStored);

    ImmediateModeRenderStatesReStore();
}
