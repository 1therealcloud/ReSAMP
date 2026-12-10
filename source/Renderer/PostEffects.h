#pragma once

#include "../Core/dma.h"


class CPed;
class CRGBA;

// the heat haze's particles (hpX, hpY and hpS: a scanned rectangle each)
#define NUM_HEAT_HAZE_PARTICLES 180
// the grain texture's width and height (Initialise fills it with random bytes)
#define GRAIN_RASTER_SIZE 256
// infrared vision: a dead ped's heat goes from red to blue over this many ms
#define INFRARED_DEATH_FADE_TIME 10000.0f

class CPostEffects
{
public:
    static rw::RGBAf m_fInfraredVisionHeatObjectCol;

private:
    static float m_fWaterFXStartUnderWaterness;

public:
    static void ImmediateModeRenderStatesStore();
    static void ImmediateModeRenderStatesSet();
    static void ImmediateModeRenderStatesReStore();
    static float GetWaterFXStartUnderWaterness()
    {
        return m_fWaterFXStartUnderWaterness;
    }
    static bool m_bHeatHazeFX;
    static bool m_bNightVision;
    static bool m_bInfraredVision;
    static int m_HeatHazeFXHourOfDayStart;
    static int m_HeatHazeFXHourOfDayEnd;
    static float m_fHeatHazeFXFadeSpeed;
    static float m_fHeatHazeFXInsideBuildingFadeSpeed;
    static bool IsVisionFXActive();
    // stream.ini's pe_* settings (CStreaming::ReadIniFile)
    static float SCREEN_EXTRA_MULT_CHANGE_RATE;
    static float SCREEN_EXTRA_MULT_BASE_CAP;
    static float SCREEN_EXTRA_MULT_BASE_MULT;
    static bool m_bRadiosity;
    static bool m_waterEnable;
    struct imf
    {
        float screenZ;
        float recipCameraZ;
        rw::Raster* pRasterDrawBuffer;
        int32 sizeDrawBufferX;
        int32 sizeDrawBufferY;
        float fFrontBufferU1;
        float fFrontBufferV1;
        float fFrontBufferU2;
        float fFrontBufferV2;
        rw::RWDEVICE::Im2DVertex triangle[3];
        float vMinTri;
        float vMaxTri;
        rw::RWDEVICE::Im2DVertex quad[6];
        rw::BlendFunction blendSrc;
        rw::BlendFunction blendDst;
        rw::bool32 bFog;
        rw::CullMode cullMode;
        rw::bool32 bZTest;
        rw::bool32 bZWrite;
        uint32 shadeMode; // unused: librw has no shade mode
        rw::bool32 bVertexAlpha;
        rw::Texture::Addressing textureAddress;
        rw::Texture::FilterMode textureFilter;
    };
    static CPostEffects::imf ms_imf;
    static void FilterFX_StoreAndSetDayNightBalance();
    static void FilterFX_RestoreDayNightBalance();
    static void NightVisionSetLights();
    static void InfraredVisionSetLightsForDefaultObjects();
    static void DoScreenModeDependentInitializations();

    static void Initialise();
    static void Close();
    static void SetupBackBufferVertex();
    static void EffectsOff();
    static void Render();
    static void ColourFilter(rw::RGBA col1, rw::RGBA col2);
    static void NightVision(rw::RGBA colour);
    static void InfraredVision(rw::RGBA colour, rw::RGBA colourMain);
    static void InfraredVisionStoreAndSetLightsForHeatObjects(CPed* pPed);
    static void InfraredVisionRestoreLightsForHeatObjects();
    static void HeatHazeFXInit();
    static void HeatHazeFX(float fIntensity, bool bAlphaMaskMode);
    static void Radiosity(int32 intensityLimit, int32 filterPasses, int32 renderPasses, int32 intensity);
    static void SpeedFXUserFlag(bool);
    static void SetFilterMainColour(rw::Raster* pRaster, rw::RGBA colour);
    static void FilterFX_SetConstantParametersForTimeCycle();
    static void Grain(int32 strengthMask, bool update);
    static void UnderWaterRipple(rw::RGBA col, float xoffset, float yoffset, int32 strength, float speed, float freq);
    static void Update();
    static void ImmediateModeFilterStuffInitialize();
    static void DrawQuad(float xPos, float yPos, float xSize, float ySize, uint8 r, uint8 g, uint8 b, uint8 a, rw::Raster* pRaster);
    static void DrawQuadSetUVs(float u1, float v1, float u2, float v2, float u3, float v3, float u4, float v4);
    static void DrawQuadSetDefaultUVs();
    static rw::Raster* RasterCreatePostEffects(rw::Rect rect);

    static float m_fNightVisionSwitchOnFXTime;
    static float m_fNightVisionSwitchOnFXCount;
    static float m_VisionFXDayNightBalance;

private:
    static rw::Raster* pRasterFrontBuffer;

public:
    // the grain texture Initialise makes and Close destroys
    static rw::Raster* m_pGrainRaster;

private:
    static bool m_bRainEnable;

public:
    static int32 m_HeatHazeFXType;
    static int32 m_HeatHazeFXTypeLast;
    static int32 m_HeatHazeFXIntensity;
    static int32 m_HeatHazeFXRandomShift;
    static int32 m_HeatHazeFXSpeedMin;
    static int32 m_HeatHazeFXSpeedMax;
    static int32 m_HeatHazeFXScanSizeX;
    static int32 m_HeatHazeFXScanSizeY;
    static int32 m_HeatHazeFXRenderSizeX;
    static int32 m_HeatHazeFXRenderSizeY;
    static float m_fInfraredVisionFilterRadius;
    static bool m_bHeatHazeMaskModeTest;
    static bool m_bRadiosityLinearFilter;
    static bool m_bRadiosityStripCopyMode;
    static int32 m_RadiosityPixelsX;
    static int32 m_RadiosityPixelsY;
    static int32 m_RadiosityFilterUCorrection;
    static int32 m_RadiosityFilterVCorrection;
    static bool m_bRadiosityDebug;
    static bool m_bDisableAllPostEffect;
    static float m_colour1Multiplier;
    static float m_colour2Multiplier;

private:
    static bool m_bColorEnable;

public:
    static int32 m_SpeedFXAlpha;
    static bool m_bSpeedFXUserFlagCurrentFrame;
    static float m_fSpeedFXManualSpeedCurrentFrame;
    static void SpeedFXDisableForThisFrame()
    {
        m_bSpeedFXUserFlagCurrentFrame = false;
    }
    static void SpeedFXManualSpeedForThisFrame(float fSpeed)
    {
        if (fSpeed < 0.0f)
            m_fSpeedFXManualSpeedCurrentFrame = 0.0f;
        else if (fSpeed > 1.0f)
            m_fSpeedFXManualSpeedCurrentFrame = 1.0f;
        else
            m_fSpeedFXManualSpeedCurrentFrame = fSpeed;
    }
    static void SpeedFX(float speed);
    static rw::RGBA m_NightVisionMainCol;
    static int32 m_NightVisionGrainStrength;
    static rw::RGBA m_InfraredVisionCol;
    static rw::RGBA m_InfraredVisionMainCol;
    static int32 m_InfraredVisionGrainStrength;
    static bool m_bRadiosityBypassTimeCycleIntensityLimit;
    static int32 m_RadiosityIntensityLimit;
    static int32 m_RadiosityFilterPasses;
    static int32 m_RadiosityRenderPasses;
    static int32 m_RadiosityIntensity;

private:
    static bool m_bGrainEnable;
    static int32 m_grainStrength;
    static bool m_bWaterDepthDarkness;
    static float m_fWaterFullDarknessDepth;
    static rw::RGBA m_waterCol;
    static int32 m_waterStrength;
    static float m_waterSpeed;
    static float m_waterFreq;
    static float m_xoffset;
    static float m_yoffset;

public:
    // unused
    static void HighlightGlow(int32, int32, int32, int32, bool);
    static void MotionBlur(int32, float, rw::Texture*, float);
    static void OutofFocus(int32, rw::Texture*, float, int32);
    static void SetGrayScaleCLUTRaster256(rw::Texture*, int32, bool);
    static void RainDropFilter();
    static uint32 GetRasterInfo(rw::Raster*, int32&, int32&);
    static uint32 GetZBufferRasterInfo(int32&);
    static void InitDMAPkt();
    static void SetUpVideoModeForEngine();
    static void DepthOfFieldWithZFog(rw::RGBA);
    static void HeatHaze(bool);
    static void FlashBang(int32);
    static void SmokeyFilter(int32);

private:
    static int32 m_defScreenXPosn;
    // unread
    static int32 m_defScreenYPosn;

public:
    static void SetDMAPkt(void*);

};
