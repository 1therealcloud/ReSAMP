// The extra settings and extrasettings.ini
#include "ExtraSettings.h"

#include "../ModLoader/ModLoaderIni.h"
#include "../Renderer/RealSkybox.h"
#include "../platform/platform.h"
#include "../win/osw.h"

#include <stdio.h>
#include <stdlib.h>

#define EXTRA_SETTINGS_FILE "extrasettings.ini"

// where each is in the file, how many values it has and its default
static const struct
{
    const char* pSection;
    const char* pKey;
    int32 numValues;
    int32 defaultValue;
} aSettingInfo[NUM_EXTRA_SETTINGS] = {
    {"graphics", "reflex", 3, 0},
    {"graphics", "raytracing", 2, 0},
    {"graphics", "ambientocclusion", 4, AO_MODE_OFF},
    {"graphics", "rtlights", 2, 0},
    {"graphics", "clouds", 4, SKY_DEFAULT},
    {"graphics", "reflections", 3, 0},
    {"graphics", "grass", 2, 0},
    {"graphics", "volumetriclights", 2, 0},
    {"graphics", "raineffects", 2, 0},
    {"graphics", "tessellation", 2, 0},
    {"graphics", "eyeadaptation", 2, 0},
};

static int32 s_aValues[NUM_EXTRA_SETTINGS];

static void GetPath(char* pPath, size_t size)
{
    snprintf(pPath, size, "%s" PLAT_PATH_SEPARATOR_STRING EXTRA_SETTINGS_FILE, InitUserDirectories());
}

void CExtraSettings::Load()
{
    char path[PLAT_MAX_PATH * 2];
    GetPath(path, sizeof(path));

    CModLoaderIni ini;
    ini.Load(path);
    for (int32 i = 0; i < NUM_EXTRA_SETTINGS; i++)
    {
        s_aValues[i] = aSettingInfo[i].defaultValue;
        const std::string* pValue = ini.Get(aSettingInfo[i].pSection, aSettingInfo[i].pKey);
        if (!pValue)
            continue;
        char* pEnd;
        long value = strtol(pValue->c_str(), &pEnd, 10);
        if (pEnd != pValue->c_str() && *pEnd == '\0' && value >= 0 && value < aSettingInfo[i].numValues)
            s_aValues[i] = (int32)value;
    }
    // the old on/off ao key, on was rtao with ray tracing, else ssao
    if (!ini.Get(aSettingInfo[EXTRA_SETTING_AO].pSection, aSettingInfo[EXTRA_SETTING_AO].pKey))
    {
        const std::string* pOld = ini.Get("graphics", "ao");
        if (pOld && *pOld == "1")
            s_aValues[EXTRA_SETTING_AO] = s_aValues[EXTRA_SETTING_RAY_TRACING] != 0 ? AO_MODE_RTAO : AO_MODE_SSAO;
    }
}

void CExtraSettings::Save()
{
    char path[PLAT_MAX_PATH * 2];
    GetPath(path, sizeof(path));

    CModLoaderIni ini;
    ini.Load(path);
    for (int32 i = 0; i < NUM_EXTRA_SETTINGS; i++)
    {
        char value[16];
        snprintf(value, sizeof(value), "%d", s_aValues[i]);
        ini.Set(aSettingInfo[i].pSection, aSettingInfo[i].pKey, value);
    }
    ini.Save(path);
}

int32 CExtraSettings::GetNumValues(int32 setting)
{
#ifdef RW_VULKAN
    // the ray traced reflections only with ray tracing
    if (setting == EXTRA_SETTING_REFLECTIONS && !rw::vk::rtSupported())
        return aSettingInfo[setting].numValues - 1;
#endif
    return aSettingInfo[setting].numValues;
}

bool CExtraSettings::IsAvailable(int32 setting)
{
    switch (setting)
    {
        case EXTRA_SETTING_REFLEX:
#ifdef RW_VULKAN
            return rw::vk::reflexSupported() != 0;
#else
            return false;
#endif
        case EXTRA_SETTING_RAY_TRACING:
        case EXTRA_SETTING_RT_LIGHTS:
        case EXTRA_SETTING_VOLUMETRIC_LIGHTS:
#ifdef RW_VULKAN
            return rw::vk::rtSupported() != 0;
#else
            return false;
#endif
        case EXTRA_SETTING_AO:
#ifdef RW_VULKAN
            return rw::vk::ssaoSupported() != 0;
#else
            return false;
#endif
        case EXTRA_SETTING_REFLECTIONS:
#ifdef RW_VULKAN
            return rw::vk::sceneCopySupported() != 0;
#else
            return false;
#endif
        case EXTRA_SETTING_TESSELLATION:
#ifdef RW_VULKAN
            return rw::vk::tessellationSupported() != 0;
#else
            return false;
#endif
        case EXTRA_SETTING_EYE_ADAPTATION:
#ifdef RW_VULKAN
            return rw::vk::eyeAdaptSupported() != 0;
#else
            return false;
#endif
        case EXTRA_SETTING_RAIN_EFFECTS:
#ifdef RW_VULKAN
            return true;
#else
            return false;
#endif
    }
    return true;
}

bool CExtraSettings::IsValueAvailable(int32 setting, int32 value)
{
    if (setting == EXTRA_SETTING_AO && value == AO_MODE_RTAO)
        return Get(EXTRA_SETTING_RAY_TRACING) != 0;
    if (setting == EXTRA_SETTING_CLOUDS)
    {
        if (value == SKY_REAL_SKYBOX)
            return IsRealSkyboxAvailable();
        if (value == SKY_VOLUMETRIC_LOW || value == SKY_VOLUMETRIC_HIGH)
        {
#ifdef RW_VULKAN
            return rw::vk::cloudsSupported() != 0;
#else
            return false;
#endif
        }
    }
    return true;
}

int32 CExtraSettings::Get(int32 setting)
{
    if (!IsAvailable(setting))
        return 0;
    // rtao without ray tracing falls back to gtao, the rest to off
    if (!IsValueAvailable(setting, s_aValues[setting]))
        return setting == EXTRA_SETTING_AO ? AO_MODE_GTAO : 0;
    // a value the device can't do is the highest one it can, the screen space reflections for the ray traced ones
    int32 numValues = GetNumValues(setting);
    return s_aValues[setting] < numValues ? s_aValues[setting] : numValues - 1;
}

void CExtraSettings::Set(int32 setting, int32 value)
{
    if (!IsAvailable(setting) || value < 0 || value >= GetNumValues(setting) || !IsValueAvailable(setting, value) ||
        value == s_aValues[setting])
        return;
    s_aValues[setting] = value;
    Save();
}

void CExtraSettings::Reset()
{
    for (int32 i = 0; i < NUM_EXTRA_SETTINGS; i++)
        s_aValues[i] = aSettingInfo[i].defaultValue;
    Save();
}
