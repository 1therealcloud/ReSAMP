#include "EyeAdaptation.h"

#include "../Core/ExtraSettings.h"
#include "../Core/Timer.h"
#include "../RwStuff/setup.h"
#include <tracy/Tracy.hpp>

// the average luminance (0 to 1) left as it is. a sunny street is 0.12 to 0.3, its sky up to 0.45, so day doesn't
// pump. a tunnel is about 0.04, an interior 0.05 to 0.1, the night 0.01 to 0.03
static const float EYE_DARK_LUMINANCE = 0.08f;
static const float EYE_BRIGHT_LUMINANCE = 0.45f;
// the part of the distance past them that's made up, half so the dark stays darker than the day
static const float EYE_STRENGTH = 0.5f;
// the most it brightens (2x in the darks) and darkens, in EV
static const float EYE_MAX_BRIGHTEN = 1.0f;
static const float EYE_MAX_DARKEN = 0.5f;
// time constants in seconds, adapting to the dark is slow, to bright light quick
static const float EYE_DARK_TIME = 3.0f;
static const float EYE_BRIGHT_TIME = 0.7f;

#ifdef RW_VULKAN
// on last frame, turned on it starts from no change
static bool s_bWasOn;
#endif

void EyeAdaptationRender()
{
#ifdef RW_VULKAN
    if (CExtraSettings::Get(EXTRA_SETTING_EYE_ADAPTATION) == 0)
    {
        s_bWasOn = false;
        return;
    }
    ZoneScopedN("EyeAdaptationRender");
    rw::vk::EyeAdaptParams params;
    params.dt = CTimer::GetTimeStepInSeconds();
    params.darkLuminance = EYE_DARK_LUMINANCE;
    params.brightLuminance = EYE_BRIGHT_LUMINANCE;
    params.strength = EYE_STRENGTH * CExtraSettings::GetMultiplier(EXTRA_MULT_EYE_STRENGTH);
    params.maxBrighten = EYE_MAX_BRIGHTEN;
    params.maxDarken = EYE_MAX_DARKEN;
    float fSpeed = CExtraSettings::GetMultiplier(EXTRA_MULT_EYE_SPEED);
    params.darkTime = EYE_DARK_TIME / fSpeed;
    params.brightTime = EYE_BRIGHT_TIME / fSpeed;
    params.reset = !s_bWasOn;
    s_bWasOn = true;
    rw::vk::eyeAdapt(&params);
#endif
}
