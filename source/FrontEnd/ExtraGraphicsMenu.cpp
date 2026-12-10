// The EXTRA GRAPHICS SETTINGS screen
#include "ExtraGraphicsMenu.h"

#include "Menus.h"
#include "../Audio/AudioEngine.h"
#include "../Audio/PC/GameAudioEvents.h"
#include "../Core/ExtraSettings.h"

#include <string.h>

#define EG_MAX_VALUES 4

static struct
{
    const char* key;
    char text[96];
} MenuTexts[] = {
    {"EG_FEO", "Extra Graphics Settings"},
    {"EG_FHH", "Extra Graphics"},
    {"EG_FHM", "More Extra Graphics"},
    {"EG_FMOR", "More..."},
    {"EG_OFF", "OFF"},
    {"EG_ON", "ON"},
    {"EG_BST", "ON + BOOST"},
    {"EG_LOW", "LOW"},
    {"EG_HIGH", "HIGH"},
    {"EG_SSR", "SCREEN SPACE"},
    {"EG_RT", "RAY TRACED"},
    // the entries
    {"EG_FRFX", "NVIDIA Reflex"},
    {"EG_FRT", "Ray Tracing"},
    {"EG_FAO", "Ambient Occlusion"},
    {"EG_FRTL", "Ray Traced Lights"},
    {"EG_FCLD", "Volumetric Clouds"},
    {"EG_FRFL", "Reflections"},
    {"EG_FGRS", "Grass"},
    {"EG_FVOL", "Volumetric Lights"},
    {"EG_FTES", "Tessellation"},
    {"EG_FRAN", "Rain Effects"},
    // helper texts
    {"EG_HRFX", "Lowers input latency. Boost keeps the GPU's clocks up."},
    {"EG_HRT", "Ray traced shadows from the sun and the moon."},
    {"EG_HAO", "Darkens corners, gaps and what's under things.~n~Ray traced with Ray Tracing on."},
    {"EG_HNA", "Not available: needs an NVIDIA GPU and driver~n~with Vulkan Reflex."},
    {"EG_HRTL", "Street lamps, headlights and explosions light~n~what they reach. With Ray Tracing on."},
    {"EG_HCLD", "Clouds with depth and light that drift with the wind,~n~more of them the cloudier the weather."},
    {"EG_HRFL", "Cars reflect what's around them, the cleaner~n~the more. Ray traced: glass, water, wet ground."},
    {"EG_HGRS", "Grass on the ground, swaying in the wind."},
    {"EG_HVOL", "Street lamps and headlights glow in the fog~n~and the rain. With Ray Traced Lights on."},
    {"EG_HTES", "Rounder cars, wheels and people up close."},
    {"EG_HRAN", "Splashes, rings in the puddles and rain~n~glinting in the lamps and headlights."},
    {"EG_HNRT", "Not available: needs a GPU with Vulkan ray queries."},
    {"EG_HNAO", "Not available on this GPU."},
};

// the screen's entries: their key in aScreens, their setting, the texts of its values, the helper and the helper
// when the device can't
static const struct
{
    const char* key;
    int32 setting;
    const char* valueKeys[EG_MAX_VALUES];
    const char* helperKey;
    const char* unavailableHelperKey;
} aOptions[] = {
    {"EG_FRFX", EXTRA_SETTING_REFLEX, {"EG_OFF", "EG_ON", "EG_BST"}, "EG_HRFX", "EG_HNA"},
    {"EG_FRT", EXTRA_SETTING_RAY_TRACING, {"EG_OFF", "EG_ON"}, "EG_HRT", "EG_HNRT"},
    {"EG_FAO", EXTRA_SETTING_AO, {"EG_OFF", "EG_ON"}, "EG_HAO", "EG_HNAO"},
    {"EG_FRTL", EXTRA_SETTING_RT_LIGHTS, {"EG_OFF", "EG_ON"}, "EG_HRTL", "EG_HNRT"},
    {"EG_FCLD", EXTRA_SETTING_CLOUDS, {"EG_OFF", "EG_LOW", "EG_HIGH"}, "EG_HCLD", "EG_HNAO"},
    {"EG_FRFL", EXTRA_SETTING_REFLECTIONS, {"EG_OFF", "EG_SSR", "EG_RT"}, "EG_HRFL", "EG_HNAO"},
    {"EG_FGRS", EXTRA_SETTING_GRASS, {"EG_OFF", "EG_ON"}, "EG_HGRS", "EG_HNAO"},
    {"EG_FVOL", EXTRA_SETTING_VOLUMETRIC_LIGHTS, {"EG_OFF", "EG_ON"}, "EG_HVOL", "EG_HNRT"},
    {"EG_FTES", EXTRA_SETTING_TESSELLATION, {"EG_OFF", "EG_ON"}, "EG_HTES", "EG_HNAO"},
    {"EG_FRAN", EXTRA_SETTING_RAIN_EFFECTS, {"EG_OFF", "EG_ON"}, "EG_HRAN", "EG_HNAO"},
};

static char s_helperKey[MENU_TEXT_KEY_LENGTH];

static char* FindMenuText(const char* pKey)
{
    for (auto& menuText : MenuTexts)
    {
        if (strcmp(pKey, menuText.key) == 0)
            return menuText.text;
    }
    return NULL;
}

// the screen's entry's line of aOptions, -1 for none
static int32 FindOption(int8 screen, int32 option)
{
    const sMenuEntry& entry = aScreens[screen].m_aEntries[option];
    if (entry.m_nAction != MENUOPT_EXTRA_OPTION)
        return -1;
    for (int32 i = 0; i < (int32)(sizeof(aOptions) / sizeof(aOptions[0])); i++)
    {
        if (strncmp(entry.m_szName, aOptions[i].key, MENU_TEXT_KEY_LENGTH) == 0)
            return i;
    }
    return -1;
}

char* CExtraGraphicsMenu::GetText(const char* pKey)
{
    if (strncmp(pKey, "EG_", 3) != 0)
        return NULL;
    return FindMenuText(pKey);
}

char* CExtraGraphicsMenu::GetOptionValue(int8 screen, int32 option)
{
    int32 i = FindOption(screen, option);
    if (i < 0)
        return NULL;
    int32 value = CExtraSettings::Get(aOptions[i].setting);
    if (value < 0 || value >= EG_MAX_VALUES || !aOptions[i].valueKeys[value])
        return NULL;
    return FindMenuText(aOptions[i].valueKeys[value]);
}

bool CExtraGraphicsMenu::IsOptionLocked(int8 screen, int32 option)
{
    int32 i = FindOption(screen, option);
    return i >= 0 && !CExtraSettings::IsAvailable(aOptions[i].setting);
}

char* CExtraGraphicsMenu::GetHelperKey(int8 screen, int32 option)
{
    int32 i = FindOption(screen, option);
    if (i < 0)
        return NULL;
    strncpy(s_helperKey, CExtraSettings::IsAvailable(aOptions[i].setting) ? aOptions[i].helperKey : aOptions[i].unavailableHelperKey, sizeof(s_helperKey) - 1);
    return s_helperKey;
}

void CExtraGraphicsMenu::ProcessOption(int8 screen, int32 option, int8 LeftRight)
{
    int32 i = FindOption(screen, option);
    if (i < 0)
        return;
    int32 setting = aOptions[i].setting;
    if (!CExtraSettings::IsAvailable(setting))
    {
        AudioEngine.ReportFrontendAudioEvent(AUDIO_EVENT_FRONTEND_ERROR, 0.0f, 1.0f);
        return;
    }

    // entering it steps up, both ways round
    int32 numValues = CExtraSettings::GetNumValues(setting);
    int32 step = LeftRight ? LeftRight : 1;
    CExtraSettings::Set(setting, (CExtraSettings::Get(setting) + step + numValues) % numValues);
}
