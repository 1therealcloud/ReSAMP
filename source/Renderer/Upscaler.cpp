// AMD FSR over the scene
#include "Upscaler.h"

#ifdef USE_AMD_FSR
#include "MotionVectors.h"
#include "RenderZone.h"
#include "../Core/ExtraSettings.h"
#include "../Core/Timer.h"

static bool s_bScene;
static bool s_bWasOn;

static rw::vk::UpscaleVersion s_aVersions[rw::vk::UPSCALE_MAX_VERSIONS];

static int32 GetVersions()
{
    return rw::vk::upscaleGetVersions(s_aVersions, rw::vk::UPSCALE_MAX_VERSIONS);
}

int32 UpscalerGetNumVersions()
{
    return 1 + GetVersions();
}

const char* UpscalerGetVersionName(int32 value)
{
    if (value <= 0 || value > GetVersions())
        return "Newest";
    return s_aVersions[value - 1].name;
}

static rw::uint64 GetVersionId(int32 value)
{
    if (value <= 0 || value > GetVersions())
        return 0;
    return s_aVersions[value - 1].id;
}

bool UpscalerIsOn()
{
    return CExtraSettings::Get(EXTRA_SETTING_UPSCALING) != 0;
}

void UpscalerUpdate()
{
    bool bOn = UpscalerIsOn();
    rw::vk::setFrameGen(bOn && CExtraSettings::Get(EXTRA_SETTING_FRAME_GENERATION) != 0);
    // fsr is the anti-aliasing, it takes single sampled frames
    rw::vk::blockMultisampling(bOn);
    MotionVectorsSetWanted(bOn);
    s_bScene = false;
    if (!bOn)
    {
        if (s_bWasOn)
            rw::vk::upscaleDestroy();
        s_bWasOn = false;
        return;
    }
    s_bWasOn = true;
    s_bScene = rw::vk::upscaleBeginScene(CExtraSettings::Get(EXTRA_SETTING_UPSCALE_QUALITY),
                                         GetVersionId(CExtraSettings::Get(EXTRA_SETTING_FSR_VERSION))) != 0;
}

void UpscalerSceneOpaque()
{
    if (s_bScene)
        rw::vk::upscaleSceneOpaque();
}

void UpscalerUpscale()
{
    if (!s_bScene)
        return;
    s_bScene = false;
    CRenderZone zone("UpscalerUpscale");
    // the slider's 1 is fsr's half
    float fSharpness = CExtraSettings::GetMultiplier(EXTRA_MULT_FSR_SHARPNESS) * 0.5f;
    rw::vk::upscaleEndScene(fSharpness, CTimer::GetTimeStepInSecondsNonClipped() * 1000.0f);
}

void UpscalerHudless()
{
    rw::vk::frameGenHudless();
}
#endif
