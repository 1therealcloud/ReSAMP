// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"


class CPed;
class CRGBA;

// the heat haze's particles (hpX, hpY and hpS: a scanned rectangle each). Real name unknown: Android has the literal
#define NUM_HEAT_HAZE_PARTICLES 180
// the grain texture's width and height (Initialise fills it with random bytes). Real name unknown
#define GRAIN_RASTER_SIZE 256
// infrared vision: a dead ped's heat goes from red to blue over this many ms. Real name unknown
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
    static int32 m_colourLeftUOffset;
    static int32 m_colourRightUOffset;
    static int32 m_colourTopVOffset;
    static int32 m_colourBottomVOffset;
    static bool m_bRadiosity;
    static bool m_waterEnable;
    struct imf
    {
        float screenZ;                      // 0x0
        float recipCameraZ;                 // 0x4
        rw::Raster* pRasterDrawBuffer;         // 0x8
        int32 sizeDrawBufferX;               // 0xc
        int32 sizeDrawBufferY;               // 0x10
        float fFrontBufferU1;               // 0x14
        float fFrontBufferV1;               // 0x18
        float fFrontBufferU2;               // 0x1c
        float fFrontBufferV2;               // 0x20
        rw::RWDEVICE::Im2DVertex triangle[3];            // 0x24
        float uMinTri;                      // 0x78
        float uMaxTri;                      // 0x7c
        float vMinTri;                      // 0x80
        float vMaxTri;                      // 0x84
        rw::RWDEVICE::Im2DVertex quad[6];                // 0x88
        rw::BlendFunction blendSrc;            // 0x130
        rw::BlendFunction blendDst;            // 0x134
        rw::bool32 bFog;                         // 0x138
        rw::CullMode cullMode;                 // 0x13c
        rw::bool32 bZTest;                       // 0x140
        rw::bool32 bZWrite;                      // 0x144
        uint32 shadeMode;                    // 0x148, unused: librw has no shade mode
        rw::bool32 bVertexAlpha;                 // 0x14c
        rw::Texture::Addressing textureAddress; // 0x150
        rw::Texture::FilterMode textureFilter;   // 0x154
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
    static void EffectsOff()
    {
        ScriptResetForEffects();
    }
    static void ScriptResetForEffects();
    // not declared: libGTASA's ShouldSeamRemoverBeUsed, SeamRemoverBegin, SeamRemoverEnd and ResetRwRenderState
    // (its PostEffects.h:385-389), which PC has no code of; it has the seam remover's six statics, unread (#2746, mvt)
    static void Render();
    static void ColourFilter(rw::RGBA col1, rw::RGBA col2);
    static void NightVision(rw::RGBA colour);
    static void InfraredVision(rw::RGBA colour, rw::RGBA colourMain);
    static void InfraredVisionStoreAndSetLightsForHeatObjects(CPed* pPed);
    static void InfraredVisionRestoreLightsForHeatObjects();
    static void HeatHazeFXInit();
    static void HeatHazeFX(float fIntensity, bool bAlphaMaskMode);
    static void Radiosity(int32 intensityLimit, int32 filterPasses, int32 renderPasses, int32 intensity);
    static void DarknessFilter(int32 alpha);
    static void CCTV();
    static void Fog();
    // libGTASA's DWARF declares this (PostEffects.h:425); no libGTASA unit defines it: a payment (#3499)
    static void SpeedFXUserFlag(bool);
    static void SetFilterMainColour(rw::Raster* pRaster, rw::RGBA colour);
    // libGTASA's DWARF declares this (PostEffects.h:438); no libGTASA unit defines it: a payment (#3499)
    static void FilterFX_SetConstantParametersForTimeCycle();
    static void Grain(int32 strengthMask, bool update);
    static void UnderWaterRipple(rw::RGBA col, float xoffset, float yoffset, int32 strength, float speed, float freq);
    static void Update();
    static void ImmediateModeFilterStuffInitialize();
    static void DrawQuad(float xPos, float yPos, float xSize, float ySize, uint8 r, uint8 g, uint8 b, uint8 a, rw::Raster* pRaster);
    static void DrawQuadSetUVs(float u1, float v1, float u2, float v2, float u3, float v3, float u4, float v4);
    static void DrawQuadSetDefaultUVs();
    static rw::Raster* RasterCreatePostEffects(rw::Rect rect);

    static bool m_bInCutscene;
    static bool m_bDarknessFilter;
    static int32 m_DarknessFilterAlpha;
    static int32 m_DarknessFilterAlphaDefault;
    static bool m_bCCTV;
    static float m_fNightVisionSwitchOnFXTime;
    static float m_fNightVisionSwitchOnFXCount;
    static float m_VisionFXDayNightBalance;

private:
    static rw::Raster* pRasterFrontBuffer;

public:
    // PC only: the grain texture Initialise makes and Close destroys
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
    static rw::RGBA m_CCTVcol;
    static float m_fInfraredVisionFilterRadius;
    static int32 m_SpeedFXAlpha;
    static bool m_bHeatHazeMaskModeTest;
    static bool m_bRadiosityLinearFilter;
    static bool m_bRadiosityStripCopyMode;
    static int32 m_RadiosityPixelsX;
    static int32 m_RadiosityPixelsY;
    static int32 m_RadiosityFilterUCorrection;
    static int32 m_RadiosityFilterVCorrection;
    static bool m_bRadiosityDebug;
    static bool m_bSavePhotoFromScript;
    static bool m_bDisableAllPostEffect;
    static bool m_bFog;
    static float m_colour1Multiplier;
    static float m_colour2Multiplier;

private:
    static bool m_bColorEnable;

public:
    static int32 m_DarknessFilterRadiosityIntensityLimit;
    static bool m_bSpeedFX;
    static bool m_bSpeedFXUserFlag;
    static bool m_bSpeedFXUserFlagCurrentFrame;
    static bool m_bSpeedFXTestMode;
    static float m_fSpeedFXManualSpeedCurrentFrame;
    static void SpeedFXDisableForThisFrame()
    {
        m_bSpeedFXUserFlagCurrentFrame = false;
    }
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
    // Android's, which PC's code doesn't read: the original has their values in PostEffects.cpp's .data
    static bool m_bSeamRemover;
    static int32 m_SeamRemoverMode;
    static int32 m_SeamRemoverShiftBottomRight;

private:
    static int32 m_hilightStrength;
    static int32 m_hilightScale;
    static int32 m_hilightOffset;

public:
    static int32 m_smokeyStrength;
    static int32 m_smokeyDistance;
    // Android's too, unused on PC, declared for the count-fragile functions of Camera.cpp and Init_overlay.cpp, which
    // read this header: with the eight above alone 51b850 and 5bd830 differ, and with these all five match (the
    // number of declarations here swept with try-func.py, docs/journal/2026-11-19-2219-dat4-*)
    static void HighlightGlow(int32, int32, int32, int32, bool);
    static void MotionBlur(int32, float, rw::Texture*, float);
    static void OutofFocus(int32, rw::Texture*, float, int32);
    static void SetGrayScaleCLUTRaster256(rw::Texture*, int32, bool);
    // libGTASA's DWARF declares this (PostEffects.h:452); no libGTASA unit defines it: a payment (#2103)
    static void RainDropFilter();
    static uint32 GetRasterInfo(rw::Raster*, int32&, int32&);
    // libGTASA's DWARF declares this (PostEffects.h:457, returning uint32 as Android's :77 does); no libGTASA unit
    // defines it: a payment (#2103)
    static uint32 GetZBufferRasterInfo(int32&);
    // libGTASA's DWARF declares this (PostEffects.h:459); no libGTASA unit defines it: a payment (#2103)
    static void InitDMAPkt();
    // libGTASA's DWARF declares this (PostEffects.h:460); no libGTASA unit defines it: a payment (#2103)
    static void SetUpVideoModeForEngine();
    static void DepthOfFieldWithZFog(rw::RGBA);
    static void HeatHaze(bool);
    static void FlashBang(int32);
    static void SmokeyFilter(int32);
    static bool m_bSeamRemoverSeamSearchMode;
    static bool m_bSeamRemoverDebugMode;
    static int32 m_SeamRemoverShiftTopLeft;

private:
    static bool m_bHilightEnable;
    static bool m_hilightMblur;

public:
    static bool m_smokeyEnable;

private:
    static int32 m_defScreenXPosn;
    // Android's, unread on PC: PostEffects.cpp defines them for the original's .bss. When they came in (#3593) they
    // took the place of four payments (#3499): RainDropFilter, GetZBufferRasterInfo, InitDMAPkt and
    // SetUpVideoModeForEngine, as two static data members cost Camera.cpp's 51a740 four. #3685 declared those four
    // again above, as #2103's payment
    static int32 m_defScreenYPosn;

public:
    // libGTASA's DWARF declares this (PostEffects.h:689); no libGTASA unit defines it: a payment (#2103)
    static void SetDMAPkt(void*);

private:
    static void* m_pDmaPkt;
};
