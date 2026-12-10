// The imgui menu's graphics settings window
#include "GraphicsMenu.h"

#include "../Core/ExtraSettings.h"

#include <SDL3/SDL.h>
#include <imgui.h>

#include <stdio.h>

// the most values a setting's list has
static const int32 GRAPHICS_MENU_MAX_VALUES = 4;
// the window's width in the font's heights, and its tallest as a share of the screen: it's as tall as its rows
static const float GRAPHICS_MENU_WIDTH = 24.0f;
static const float GRAPHICS_MENU_MAX_HEIGHT = 0.9f;
// where it first is, from the screen's top left, in the font's heights
static const float GRAPHICS_MENU_OFFSET = 2.0f;
// the share of a row the value column takes
static const float GRAPHICS_MENU_VALUE_WIDTH = 0.4f;

static const char* const GRAPHICS_MENU_NO_RAY_QUERIES = "Not available: needs a GPU with Vulkan ray queries.";
static const char* const GRAPHICS_MENU_NO_DEVICE = "Not available on this GPU or renderer.";

// a setting's row: its name, what it does, why it can't be on, and its values' names and what each does. no names for
// an off and on checkbox
struct sGraphicsSetting
{
    int32 setting;
    const char* pName;
    const char* pTooltip;
    const char* pUnavailable;
    const char* apValues[GRAPHICS_MENU_MAX_VALUES];
    const char* apValueTooltips[GRAPHICS_MENU_MAX_VALUES];
};

static const sGraphicsSetting aRayTracing[] = {
    {EXTRA_SETTING_RAY_TRACING, "Ray Tracing", "Ray traced shadows from the sun and the moon.", GRAPHICS_MENU_NO_RAY_QUERIES},
    {EXTRA_SETTING_RT_LIGHTS, "Ray Traced Lights", "Street lamps, headlights and explosions light what they reach.",
     GRAPHICS_MENU_NO_RAY_QUERIES},
    {EXTRA_SETTING_VOLUMETRIC_LIGHTS, "Volumetric Lights", "Street lamps and headlights glow in the fog and the rain.",
     GRAPHICS_MENU_NO_RAY_QUERIES},
    {EXTRA_SETTING_AO,
     "Ambient Occlusion",
     "Darkens corners, gaps and what's under things.",
     GRAPHICS_MENU_NO_DEVICE,
     {"Off", "SSAO", "GTAO", "RTAO"},
     {"No ambient occlusion.", "Screen space, from what's on the screen. The lightest on the GPU.",
      "Screen space ground truth ambient occlusion: more accurate, with fewer dark halos, about as light as SSAO.",
      "Ray traced: sees what's off the screen and hidden behind things. Needs Ray Tracing on, GTAO without it."}},
};

static const sGraphicsSetting aLighting[] = {
    {EXTRA_SETTING_EYE_ADAPTATION, "Eye Adaptation",
     "The view brightens slowly in tunnels, interiors and at night, and dims quickly in bright light, as the eye gets "
     "used to them.",
     GRAPHICS_MENU_NO_DEVICE},
};

static const sGraphicsSetting aReflections[] = {
    {EXTRA_SETTING_REFLECTIONS,
     "Reflections",
     "Cars reflect what's around them, the cleaner the more.",
     GRAPHICS_MENU_NO_DEVICE,
     {"Off", "Screen Space", "Ray Traced"},
     {"The cars' environment maps.", "The cars reflect what's on the screen.",
      "The cars, glass, water and wet ground reflect the world around them. Needs Vulkan ray queries."}},
};

static const sGraphicsSetting aWeather[] = {
    {EXTRA_SETTING_CLOUDS,
     "Sky",
     "What the sky and its clouds look like.",
     GRAPHICS_MENU_NO_DEVICE,
     {"Default", "Volumetric Low", "Volumetric High", "Real Skybox"},
     {"The game's flat clouds.", "Volumetric clouds that drift with the wind, lighter on the GPU.",
      "Volumetric clouds, lit through more, with softer edges.",
      "Junior_Djjr's RealSkybox: a photo sky for each weather, with stars at night."}},
    {EXTRA_SETTING_RAIN_EFFECTS, "Rain Effects", "Splashes, rings in the puddles and rain glinting in the lamps and headlights.",
     GRAPHICS_MENU_NO_DEVICE},
};

static const sGraphicsSetting aDetail[] = {
    {EXTRA_SETTING_GRASS, "Grass", "Grass on the ground, swaying in the wind.", GRAPHICS_MENU_NO_DEVICE},
    {EXTRA_SETTING_TESSELLATION, "Tessellation", "Rounder cars, wheels and people up close.", GRAPHICS_MENU_NO_DEVICE},
};

static const sGraphicsSetting aPerformance[] = {
    {EXTRA_SETTING_REFLEX,
     "NVIDIA Reflex",
     "Lowers input latency.",
     "Not available: needs an NVIDIA GPU and driver with Vulkan Reflex.",
     {"Off", "On", "On + Boost"},
     {"No Reflex.", "Lower latency.", "Lower latency, the GPU's clocks kept up."}},
};

static const struct
{
    const char* pName;
    const sGraphicsSetting* pSettings;
    int32 numSettings;
} aGroups[] = {
    {"Ray Tracing", aRayTracing, (int32)IM_ARRAYSIZE(aRayTracing)},
    {"Lighting", aLighting, (int32)IM_ARRAYSIZE(aLighting)},
    {"Reflections", aReflections, (int32)IM_ARRAYSIZE(aReflections)},
    {"Weather", aWeather, (int32)IM_ARRAYSIZE(aWeather)},
    {"Detail", aDetail, (int32)IM_ARRAYSIZE(aDetail)},
    {"Performance", aPerformance, (int32)IM_ARRAYSIZE(aPerformance)},
};

// the setting another has no effect without, -1 for none
static int32 GetRequirement(int32 setting)
{
    switch (setting)
    {
        case EXTRA_SETTING_RT_LIGHTS:
            return EXTRA_SETTING_RAY_TRACING;
        case EXTRA_SETTING_VOLUMETRIC_LIGHTS:
            return EXTRA_SETTING_RT_LIGHTS;
    }
    return -1;
}

static const char* GetName(int32 setting)
{
    for (const auto& group : aGroups)
    {
        for (int32 i = 0; i < group.numSettings; i++)
        {
            if (group.pSettings[i].setting == setting)
                return group.pSettings[i].pName;
        }
    }
    return "";
}

// what it needs is on, all the way up; the setting that's off otherwise, -1 if none
static int32 GetMissingRequirement(int32 setting)
{
    for (int32 required = GetRequirement(setting); required >= 0; required = GetRequirement(required))
    {
        if (CExtraSettings::Get(required) == 0)
            return required;
    }
    return -1;
}

// NULL if it can be picked
static const char* GetValueUnavailable(int32 setting, int32 value)
{
    if (CExtraSettings::IsValueAvailable(setting, value))
        return NULL;
    if (setting == EXTRA_SETTING_CLOUDS)
    {
        if (value == SKY_REAL_SKYBOX)
            return "Not available: needs RealSkybox's realskybox/skybox.dff, skyboxes.txd and skyboxes.dat in the game's folder or a mod.";
        return GRAPHICS_MENU_NO_DEVICE;
    }
    if (!CExtraSettings::IsAvailable(EXTRA_SETTING_RAY_TRACING))
        return GRAPHICS_MENU_NO_RAY_QUERIES;
    return "Not available: needs Ray Tracing on.";
}

// the row's tooltip, over its name and its value
static void RowTooltip(const sGraphicsSetting& setting, bool bAvailable, int32 missing)
{
    if (!ImGui::IsItemHovered(ImGuiHoveredFlags_AllowWhenDisabled))
        return;
    if (!bAvailable)
        ImGui::SetTooltip("%s", setting.pUnavailable);
    else if (missing >= 0)
        ImGui::SetTooltip("%s\nNo effect with %s off.", setting.pTooltip, GetName(missing));
    else
        ImGui::SetTooltip("%s", setting.pTooltip);
}

static void DrawSetting(const sGraphicsSetting& setting)
{
    bool bAvailable = CExtraSettings::IsAvailable(setting.setting);
    int32 missing = GetMissingRequirement(setting.setting);
    int32 value = CExtraSettings::Get(setting.setting);

    ImGui::TableNextRow();
    ImGui::PushID(setting.setting);
    ImGui::BeginDisabled(!bAvailable);

    ImGui::TableNextColumn();
    ImGui::AlignTextToFramePadding();
    if (missing >= 0)
        ImGui::TextDisabled("%s", setting.pName);
    else
        ImGui::TextUnformatted(setting.pName);
    RowTooltip(setting, bAvailable, missing);

    ImGui::TableNextColumn();
    if (!setting.apValues[0])
    {
        bool bOn = value != 0;
        if (ImGui::Checkbox("##value", &bOn))
            CExtraSettings::Set(setting.setting, bOn ? 1 : 0);
        RowTooltip(setting, bAvailable, missing);
    }
    else
    {
        ImGui::SetNextItemWidth(-FLT_MIN);
        bool bListOpen = ImGui::BeginCombo("##value", setting.apValues[value]);
        RowTooltip(setting, bAvailable, missing);
        if (bListOpen)
        {
            int32 numValues = SDL_min(CExtraSettings::GetNumValues(setting.setting), GRAPHICS_MENU_MAX_VALUES);
            for (int32 i = 0; i < numValues; i++)
            {
                const char* pValueUnavailable = GetValueUnavailable(setting.setting, i);
                ImGui::BeginDisabled(pValueUnavailable != NULL);
                if (ImGui::Selectable(setting.apValues[i], i == value))
                    CExtraSettings::Set(setting.setting, i);
                ImGui::EndDisabled();
                if (ImGui::IsItemHovered(ImGuiHoveredFlags_AllowWhenDisabled) && setting.apValueTooltips[i])
                {
                    if (pValueUnavailable)
                        ImGui::SetTooltip("%s\n%s", setting.apValueTooltips[i], pValueUnavailable);
                    else
                        ImGui::SetTooltip("%s", setting.apValueTooltips[i]);
                }
                if (i == value)
                    ImGui::SetItemDefaultFocus();
            }
            ImGui::EndCombo();
        }
    }

    ImGui::EndDisabled();
    ImGui::PopID();
}

void CGraphicsMenu::Draw(bool* pbOpen)
{
    const ImGuiIO& io = ImGui::GetIO();
    float fFontSize = ImGui::GetFontSize();

    ImGui::SetNextWindowPos(ImVec2(fFontSize * GRAPHICS_MENU_OFFSET, fFontSize * GRAPHICS_MENU_OFFSET), ImGuiCond_FirstUseEver);
    ImGui::SetNextWindowSizeConstraints(ImVec2(fFontSize * GRAPHICS_MENU_WIDTH, 0.0f),
                                        ImVec2(fFontSize * GRAPHICS_MENU_WIDTH, io.DisplaySize.y * GRAPHICS_MENU_MAX_HEIGHT));

    // the id after ### stays the same as the frame rate changes
    char title[64];
    snprintf(title, sizeof(title), "Graphics - %.0f fps###graphics", io.Framerate);
    if (ImGui::Begin(title, pbOpen, ImGuiWindowFlags_AlwaysAutoResize))
    {
        ImGui::TextDisabled("Changes apply at once and are saved.");

        for (const auto& group : aGroups)
        {
            if (!ImGui::CollapsingHeader(group.pName, ImGuiTreeNodeFlags_DefaultOpen))
                continue;
            if (!ImGui::BeginTable(group.pName, 2, ImGuiTableFlags_RowBg))
                continue;
            ImGui::TableSetupColumn("name", ImGuiTableColumnFlags_WidthStretch, 1.0f - GRAPHICS_MENU_VALUE_WIDTH);
            ImGui::TableSetupColumn("value", ImGuiTableColumnFlags_WidthStretch, GRAPHICS_MENU_VALUE_WIDTH);
            for (int32 i = 0; i < group.numSettings; i++)
                DrawSetting(group.pSettings[i]);
            ImGui::EndTable();
        }

        ImGui::Separator();
        if (ImGui::Button("Reset to Defaults", ImVec2(-FLT_MIN, 0.0f)))
            CExtraSettings::Reset();
        if (ImGui::IsItemHovered())
            ImGui::SetTooltip("Every setting back to its default, saved.");
        if (ImGui::Button("Close", ImVec2(-FLT_MIN, 0.0f)))
            *pbOpen = false;
        if (ImGui::IsItemHovered())
            ImGui::SetTooltip("F11 or Esc close it too.");
    }
    ImGui::End();
}
