// The extra settings and extrasettings.ini
#include "ExtraSettings.h"

#include "../../Core/Charset.h"
#include "../../Core/Console.h"
#include "../../Core/FileMgr.h"
#include "../../Core/IniFile.h"
#include "../../Core/Log.h"
#include "../../Core/Platform/platform.h"
#include "../../Renderer/RwStuff/TexDb.h"
#include "../../Renderer/World/RealSkybox.h"

#include <math.h>
#include <stdio.h>

#define EXTRA_SETTINGS_FILE "extrasettings.ini"

// EXTRA_SETTING_CHARSET's: iconv's names but the first, and the list's
static const char* const aCharsets[] = {"system", "CP1251", "CP1252", "CP1250", "CP1253", "CP1254", "CP1255", "CP1256",
                                        "CP1257", "CP1258", "CP874",  "CP932",  "CP936",  "CP949",  "CP950",  "UTF-8"};
static const char* const aCharsetNames[] = {"System default",
                                            "Cyrillic (1251)",
                                            "Western European (1252)",
                                            "Central European (1250)",
                                            "Greek (1253)",
                                            "Turkish (1254)",
                                            "Hebrew (1255)",
                                            "Arabic (1256)",
                                            "Baltic (1257)",
                                            "Vietnamese (1258)",
                                            "Thai (874)",
                                            "Japanese (932)",
                                            "Chinese Simplified (936)",
                                            "Korean (949)",
                                            "Chinese Traditional (950)",
                                            "Unicode (UTF-8)"};
static_assert(SDL_arraysize(aCharsets) == SDL_arraysize(aCharsetNames), "charsets");

static const char* const aOffOn[] = {"off", "on"};
static const char* const aReflexModes[] = {"off", "on", "boost"};
static const char* const aAoModes[] = {"off", "ssao", "gtao", "rtao"};
static const char* const aSkyModes[] = {"default", "low", "high", "skybox"};
static const char* const aReflectionModes[] = {"off", "screen", "raytraced"};
static const char* const aSwapchainFormats[] = {"bgra8", "rgba8"};

static void OnSettingChanged(CConVarBase& variable);
static void OnMultiplierChanged(CConVarBase& variable);

// the console's variables, the file's keys are their names. eExtraSetting's order
static CConVarList s_aSettings[] = {
    {"reflex", 0, aReflexModes, "NVIDIA Reflex, lower input latency", 0, OnSettingChanged},
    {"raytracing", 0, aOffOn, "Ray traced shadows from the sun and the moon", 0, OnSettingChanged},
    {"ambientocclusion", AO_MODE_OFF, aAoModes, "Darker corners and gaps, rtao with raytracing only", 0, OnSettingChanged},
    {"rtlights", 0, aOffOn, "Ray traced lights, with raytracing", 0, OnSettingChanged},
    {"clouds", SKY_DEFAULT, aSkyModes, "The sky: the game's, volumetric clouds or RealSkybox", 0, OnSettingChanged},
    {"reflections", 0, aReflectionModes, "Reflections, of the screen or ray traced", 0, OnSettingChanged},
    {"grass", 0, aOffOn, "Grass on the ground", 0, OnSettingChanged},
    {"volumetriclights", 0, aOffOn, "Lights glow in the fog and the rain, with rtlights", 0, OnSettingChanged},
    {"raineffects", 0, aOffOn, "The rain's splashes and rings", 0, OnSettingChanged},
    {"tessellation", 0, aOffOn, "Rounder cars and people up close", 0, OnSettingChanged},
    {"texturevariation", 1, aOffOn, "Ground textures without visible repeats", 0, OnSettingChanged},
    {"vegetationwind", 1, aOffOn, "Trees and plants sway in the wind", 0, OnSettingChanged},
    {"speedblur", 1, aOffOn, "The view blurs when driving fast", 0, OnSettingChanged},
    {"nitroblur", 1, aOffOn, "The view blurs when the nitro fires", 0, OnSettingChanged},
    {"reverb", 0, aOffOn, "Rooms, tunnels and streets reverberate", 0, OnSettingChanged},
    {"echo", 0, aOffOn, "Far walls send gunshots and explosions back", 0, OnSettingChanged},
    {"occlusion", 0, aOffOn, "Sounds behind walls and under water are muffled", 0, OnSettingChanged},
    {"hrtf", 0, aOffOn, "3D sound for headphones", 0, OnSettingChanged},
    {"swapchainformat", 0, aSwapchainFormats, "The format of the images the game shows", CVAR_RESTART, OnSettingChanged},
    {"occlusionculling", 0, aOffOn, "What's hidden behind walls and hills isn't drawn", 0, OnSettingChanged},
    {"batchdraws", 1, aOffOn, "Buildings are drawn with less work for the CPU", 0, OnSettingChanged},
    {"gpuculling", 1, aOffOn, "The GPU finds what's in view, with batchdraws", 0, OnSettingChanged},
    {"charset", 0, aCharsets, "What the servers' text is in", 0, OnSettingChanged},
};
static_assert(SDL_arraysize(s_aSettings) == NUM_EXTRA_SETTINGS, "settings");

static const char* const EXTRA_MULT_SECTION = "tuning";

// eExtraMultiplier's order
static CConVar<float> s_aMultipliers[] = {
    {"cloudspeed", 1.0f, 0.0f, 5.0f, "How fast the clouds move", 0, OnMultiplierChanged},
    {"cloudcoverage", 1.0f, 0.0f, 2.0f, "How much of the sky the volumetric clouds cover", 0, OnMultiplierChanged},
    {"cloudshadows", 1.0f, 0.0f, 2.0f, "How dark the clouds' shadows are", 0, OnMultiplierChanged},
    {"starsspeed", 1.0f, 0.0f, 5.0f, "How fast the skybox's stars turn", 0, OnMultiplierChanged},
    {"skybrightness", 1.0f, 0.5f, 2.0f, "How bright the skybox's clouds are", 0, OnMultiplierChanged},
    {"skysunset", 1.0f, 0.0f, 2.0f, "How orange the skybox's clouds get at sunset", 0, OnMultiplierChanged},
    {"sunhalo", 1.0f, 0.0f, 2.0f, "The hazy glow around the sun", 0, OnMultiplierChanged},
    {"horizonglow", 1.0f, 0.0f, 2.0f, "The low sun's glow along the horizon", 0, OnMultiplierChanged},
    {"shadowdarkness", 1.0f, 0.0f, 2.0f, "How dark the ray traced shadows are", 0, OnMultiplierChanged},
    {"shadowsoftness", 1.0f, 0.0f, 3.0f, "How soft the ray traced shadows' edges get", 0, OnMultiplierChanged},
    {"sunshafts", 1.0f, 0.0f, 3.0f, "How bright the sunlight in the air between shadows is", 0, OnMultiplierChanged},
    {"aostrength", 1.0f, 0.0f, 1.5f, "How dark the ambient occlusion is", 0, OnMultiplierChanged},
    {"aoradius", 1.0f, 0.5f, 2.0f, "How far the ambient occlusion reaches", 0, OnMultiplierChanged},
    {"skyocclusion", 1.0f, 0.0f, 2.0f, "How dark it gets where the sky is hidden, with rtao", 0, OnMultiplierChanged},
    {"lightbrightness", 1.0f, 0.0f, 3.0f, "How brightly the ray traced lights light things", 0, OnMultiplierChanged},
    {"lightglow", 1.0f, 0.0f, 3.0f, "How much the volumetric lights glow", 0, OnMultiplierChanged},
    {"wetreflections", 1.0f, 0.0f, 2.0f, "How strongly wet ground reflects", 0, OnMultiplierChanged},
    {"glassreflections", 1.0f, 0.0f, 2.0f, "How strongly building glass reflects", 0, OnMultiplierChanged},
    {"rainripples", 1.0f, 0.0f, 2.0f, "How strong the rain's rings on puddles are", 0, OnMultiplierChanged},
    {"rainsplashes", 1.0f, 0.0f, 3.0f, "How many splashes the rain makes", 0, OnMultiplierChanged},
    {"vegetationsway", 1.0f, 0.0f, 3.0f, "How much trees and plants sway", 0, OnMultiplierChanged},
};
static_assert(SDL_arraysize(s_aMultipliers) == NUM_EXTRA_MULTIPLIERS, "multipliers");

// a few changes saved at once, the menu's
static bool s_bSaveLater;

static const char* GetSection(int32 setting)
{
    if (setting >= EXTRA_SETTING_REVERB && setting <= EXTRA_SETTING_HRTF)
        return "audio";
    return setting == EXTRA_SETTING_CHARSET ? "misc" : "graphics";
}

static void ApplyCharset()
{
    int32 value = s_aSettings[EXTRA_SETTING_CHARSET].Get();
    SetServerCharset(value ? aCharsets[value] : NULL);
}

static void OnSettingChanged(CConVarBase& variable)
{
    int32 setting = (int32)(static_cast<CConVarList*>(&variable) - s_aSettings);
    if (setting == EXTRA_SETTING_CHARSET)
        ApplyCharset();
    if (s_bSaveLater)
        return;
    // the menu doesn't offer those, the console takes any
    int32 used = CExtraSettings::Get(setting);
    if (used != s_aSettings[setting].Get())
        CLog::Print("! %s: can't be %s now, %s is used", variable.GetName(), variable.GetText().c_str(), s_aSettings[setting].GetValueName(used));
    CExtraSettings::Save();
}

static void OnMultiplierChanged(CConVarBase&)
{
    if (!s_bSaveLater)
        CExtraSettings::Save();
}

const char* CExtraSettings::GetCharsetName(int32 value)
{
    return value >= 0 && value < (int32)SDL_arraysize(aCharsetNames) ? aCharsetNames[value] : "";
}

static void GetPath(char* pPath, size_t size)
{
    snprintf(pPath, size, "%s" PATH_SEPARATOR_STRING EXTRA_SETTINGS_FILE, CFileMgr::GetUserDirectory());
}

static void LoadVariable(const CIniFile& ini, const char* pSection, CConVarBase& variable)
{
    if (const std::string* pValue = ini.Get(pSection, variable.GetName()))
        variable.LoadText(pValue->c_str());
}

void CExtraSettings::Load()
{
    char path[GAME_MAX_PATH * 2];
    GetPath(path, sizeof(path));

    CIniFile ini;
    ini.Load(path);
    for (int32 i = 0; i < NUM_EXTRA_SETTINGS; i++)
        LoadVariable(ini, GetSection(i), s_aSettings[i]);
    for (CConVar<float>& multiplier : s_aMultipliers)
        LoadVariable(ini, EXTRA_MULT_SECTION, multiplier);
    // the old on/off ao key, on was rtao with ray tracing, else ssao
    if (!ini.Get("graphics", s_aSettings[EXTRA_SETTING_AO].GetName()))
    {
        const std::string* pOld = ini.Get("graphics", "ao");
        if (pOld && *pOld == "1")
            s_aSettings[EXTRA_SETTING_AO].LoadText(s_aSettings[EXTRA_SETTING_RAY_TRACING].Get() != 0 ? "rtao" : "ssao");
    }
    // the old swapchain format key
    if (!ini.Get("graphics", s_aSettings[EXTRA_SETTING_SWAPCHAIN_FORMAT].GetName()))
        if (const std::string* pOld = ini.Get("vulkan", "swapchain-format"))
            s_aSettings[EXTRA_SETTING_SWAPCHAIN_FORMAT].LoadText(pOld->c_str());
#ifdef RW_VULKAN
    // only at startup, the pipelines are made for it
    rw::vk::preferRgba8Swapchain(s_aSettings[EXTRA_SETTING_SWAPCHAIN_FORMAT].Get() == 1);
#endif
    ApplyCharset();
}

void CExtraSettings::Save()
{
    char path[GAME_MAX_PATH * 2];
    GetPath(path, sizeof(path));

    CIniFile ini;
    ini.Load(path);
    for (int32 i = 0; i < NUM_EXTRA_SETTINGS; i++)
        ini.Set(GetSection(i), s_aSettings[i].GetName(), s_aSettings[i].GetText().c_str());
    for (const CConVar<float>& multiplier : s_aMultipliers)
        ini.Set(EXTRA_MULT_SECTION, multiplier.GetName(), multiplier.GetText().c_str());
    ini.Save(path);
}

int32 CExtraSettings::GetNumValues(int32 setting)
{
#ifdef RW_VULKAN
    // the ray traced reflections only with ray tracing
    if (setting == EXTRA_SETTING_REFLECTIONS && !rw::vk::rtSupported())
        return s_aSettings[setting].GetNumNames() - 1;
#endif
    return s_aSettings[setting].GetNumNames();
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
        case EXTRA_SETTING_OCCLUSION_CULLING:
#ifdef RW_VULKAN
            return rw::vk::occlusionSupported() != 0;
#else
            return false;
#endif
        case EXTRA_SETTING_BATCH_DRAWS:
#ifdef RW_VULKAN
            return rw::vk::batchSupported() != 0;
#else
            return false;
#endif
        case EXTRA_SETTING_GPU_CULLING:
#ifdef RW_VULKAN
            return rw::vk::sceneSupported() != 0;
#else
            return false;
#endif
        case EXTRA_SETTING_RAIN_EFFECTS:
        case EXTRA_SETTING_SWAPCHAIN_FORMAT:
#ifdef RW_VULKAN
            return true;
#else
            return false;
#endif
        case EXTRA_SETTING_TEXTURE_VARIATION:
            return IsTexDbLoaded();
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
    int32 value = s_aSettings[setting].Get();
    // rtao without ray tracing falls back to gtao, the rest to off
    if (!IsValueAvailable(setting, value))
        return setting == EXTRA_SETTING_AO ? AO_MODE_GTAO : 0;
    // a value the device can't do is the highest one it can, the screen space reflections for the ray traced ones
    int32 numValues = GetNumValues(setting);
    return value < numValues ? value : numValues - 1;
}

void CExtraSettings::Set(int32 setting, int32 value)
{
    if (IsAvailable(setting) && value >= 0 && value < GetNumValues(setting) && IsValueAvailable(setting, value))
        s_aSettings[setting].Set(value);
}

void CExtraSettings::Reset()
{
    s_bSaveLater = true;
    for (CConVarList& setting : s_aSettings)
        setting.Reset();
    for (CConVar<float>& multiplier : s_aMultipliers)
        multiplier.Reset();
    s_bSaveLater = false;
    Save();
}

float CExtraSettings::GetMultiplier(int32 multiplier)
{
    return s_aMultipliers[multiplier].Get();
}

void CExtraSettings::GetMultiplierRange(int32 multiplier, float* pMin, float* pMax)
{
    *pMin = s_aMultipliers[multiplier].GetMin();
    *pMax = s_aMultipliers[multiplier].GetMax();
}

void CExtraSettings::SetMultiplier(int32 multiplier, float value, bool bSave)
{
    if (!isfinite(value))
        return;
    s_bSaveLater = !bSave;
    s_aMultipliers[multiplier].Set(roundf(value * 100.0f) / 100.0f);
    s_bSaveLater = false;
}
