// The extra settings, the imgui menu's graphics settings (GUI/GraphicsMenu.cpp): kept in extrasettings.ini in the user
// files, beside gta_sa.set, as "[section]" and "key = value" lines
#pragma once

#include "dma.h"

// the settings, CExtraSettings's indices
enum eExtraSetting
{
    EXTRA_SETTING_REFLEX,      // nvidia reflex: off, on, on with boost (rw::vk::ReflexMode)
    EXTRA_SETTING_RAY_TRACING, // ray traced shadows: off, on
    EXTRA_SETTING_AO,          // ambient occlusion: eAoMode
    EXTRA_SETTING_RT_LIGHTS,   // lights with ray traced shadows, with ray tracing: off, on
    EXTRA_SETTING_CLOUDS,      // the sky: eSkyMode
    EXTRA_SETTING_REFLECTIONS, // reflections: off (the env maps), screen space (the cars'), ray traced (the cars', the
                               // buildings' glass and the wet ground's), with ray tracing, else as screen space
    EXTRA_SETTING_GRASS,       // the grass the plant manager scatters over the ground: off, on
    EXTRA_SETTING_VOLUMETRIC_LIGHTS, // the lights' glow in the air, with ray tracing: off, on
    EXTRA_SETTING_RAIN_EFFECTS,      // the rain's splashes, ripples and lit streaks: off, on
    EXTRA_SETTING_TESSELLATION,      // the cars' and the peds' pn triangles near the camera, with tessellation: off, on
    EXTRA_SETTING_EYE_ADAPTATION,    // auto exposure: off, on
    NUM_EXTRA_SETTINGS,
};

// EXTRA_SETTING_AO's values, rtao needs ray tracing, gtao replaces it without
enum eAoMode
{
    AO_MODE_OFF,
    AO_MODE_SSAO, // screen space, rw::vk::SSAO_SIMPLE
    AO_MODE_GTAO, // screen space, rw::vk::SSAO_GTAO
    AO_MODE_RTAO, // ray traced
};

// EXTRA_SETTING_CLOUDS's values
enum eSkyMode
{
    SKY_DEFAULT,
    SKY_VOLUMETRIC_LOW, // vulkan only
    SKY_VOLUMETRIC_HIGH,
    SKY_REAL_SKYBOX, // needs the mod's files
};

class CExtraSettings
{
public:
    // the file's values, the defaults for those it hasn't or that aren't valid
    static void Load();
    // the file's other lines stay as they are
    static void Save();

    // a setting's values are 0 to this less one
    static int32 GetNumValues(int32 setting);
    // what the device can do: one that isn't available is off
    static bool IsAvailable(int32 setting);
    // whether a value can be picked now, rtao only with ray tracing on
    static bool IsValueAvailable(int32 setting, int32 value);
    // the value in use
    static int32 Get(int32 setting);
    // changes and saves it, if it's available
    static void Set(int32 setting, int32 value);
    // all of them back to their defaults, saved
    static void Reset();
};
