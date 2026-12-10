#include "EyeAdaptation.h"

#include "../Core/ExtraSettings.h"
#include "../Core/Timer.h"
#include "../RwStuff/setup.h"
#include <tracy/Tracy.hpp>

// the eye sees a range around what it's used to, past it the light glares and the dark sinks, nothing's brightened
// (pvp). the average luminance (0 to 1) followed within, a sunny street is 0.12 to 0.3, a tunnel about 0.04, the night
// 0.01 to 0.03
static const float EYE_MIN_LUMINANCE = 0.01f;
static const float EYE_MAX_LUMINANCE = 0.5f;
// in EV around the eye's level: a day's sky and sunlit walls are within, a tunnel's exit and its inside seen from the
// street aren't
static const float EYE_SHADOW_RANGE = 2.0f;
static const float EYE_HIGHLIGHT_RANGE = 1.75f;
// EV more per EV past them
static const float EYE_STRENGTH = 1.5f;
static const float EYE_MAX_BRIGHTEN = 3.0f;
static const float EYE_MAX_DARKEN = 3.0f;
// time constants in seconds, used to the dark slowly, to bright light quickly
static const float EYE_DARK_TIME = 2.5f;
static const float EYE_BRIGHT_TIME = 0.8f;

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
    params.minLuminance = EYE_MIN_LUMINANCE;
    params.maxLuminance = EYE_MAX_LUMINANCE;
    params.strength = EYE_STRENGTH * CExtraSettings::GetMultiplier(EXTRA_MULT_EYE_STRENGTH);
    params.shadowRange = EYE_SHADOW_RANGE;
    params.highlightRange = EYE_HIGHLIGHT_RANGE;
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
