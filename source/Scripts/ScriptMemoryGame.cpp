// gta_sa.exe 1.0's addresses for the scripts (ScriptMemoryGame.h)
#include "ScriptMemoryGame.h"

#include "../World/EntryExits.h"
#include "../World/Camera/Camera.h"
#include "../Peds/Input/Pad.h"
#include "../Peds/Input/ControllerConfig.h"
#include "../Core/Timer.h"
#include "../World/World.h"
#include "../FrontEnd/Frontend.h"
#include "../FrontEnd/Hud.h"
#include "../FrontEnd/HudColour.h"
#include "../FrontEnd/Radar.h"
#include "../Peds/Player.h"
#include "../World/Scene/Effects/SpecialFX.h"
#include "../Weapons/Weapon.h"
#include "Script.h"

#include <string.h>

// scripts index into these with gta's layout
static_assert(sizeof(CPad) == 0x134 && offsetof(CPad, OldState) == 0x30 && offsetof(CPad, DisablePlayerControls) == 0x10E);
static_assert(sizeof(CMouseControllerState) == 0x14 && offsetof(CMouseControllerState, m_AmountMoved) == 0x0C);
static_assert(sizeof(ControlsManager.ConfigurationForAction) == 59 * 4 * 8);
static_assert(sizeof(CCheckpoint) == 0x38 && offsetof(CCheckpoint, m_pos) == 0x10);
static_assert(sizeof(CHudColours) == HUD_COLOUR_MAX_COLOURS * 4);

#define PATCH_MAX_SIZE 5

struct tPatchBytes
{
    uint32 address;
    uint8 size;
    uint8 original[PATCH_MAX_SIZE];
    uint8 bytes[PATCH_MAX_SIZE];
};

// the bytes scripts check for before they patch. eGamePatch's order
static tPatchBytes s_Patches[NUM_GAME_PATCHES] = {
    {0x4EB9A0, 4, {0x55, 0x8B, 0xE9, 0x8B}, {0x55, 0x8B, 0xE9, 0x8B}},
    {0x4F5E50, 3, {0x33, 0xC0, 0x66}, {0x33, 0xC0, 0x66}},
    {0x53C136, 5, {0xE8, 0x65, 0x04, 0x1C, 0x00}, {0xE8, 0x65, 0x04, 0x1C, 0x00}},
    {0x5404A0, 3, {0x0F, 0xB7, 0x81}, {0x0F, 0xB7, 0x81}},
    {0x5404F0, 3, {0x0F, 0xB7, 0x81}, {0x0F, 0xB7, 0x81}},
    {0x540530, 3, {0x0F, 0xB7, 0x81}, {0x0F, 0xB7, 0x81}},
    {0x58A330, 1, {0x83}, {0x83}},
    {0x6B24C9, 1, {0x20}, {0x20}},
};

bool GamePatched(eGamePatch patch)
{
    const tPatchBytes& p = s_Patches[patch];
    return memcmp(p.bytes, p.original, p.size) != 0;
}

struct tGameVariable
{
    uint32 address;
    uint32 size;
    void* p;
    // the layout isn't gta's: only for who knows this game's (GameVariable)
    bool bOwnLayout;
};

// what this game doesn't have, as it is when nothing's going on: replays, the cinematic camera's frame, the vital
// stats' overlay and the active camera's mode's copy
static uint32 s_nNothing;
static int32 s_nNoCameraMode = -1;

#define VARIABLE(address, variable) {address, (uint32)sizeof(variable), (void*)&(variable), false}
// CCam: 0x238 bytes each from 0xB6F19C on
#define CAM_VARIABLES(i) \
    VARIABLE(0xB6F19C + (i) * 0x238 + 0x0C, TheCamera.Cams[i].Mode), VARIABLE(0xB6F19C + (i) * 0x238 + 0xAC, TheCamera.Cams[i].Alpha), \
        VARIABLE(0xB6F19C + (i) * 0x238 + 0xB4, TheCamera.Cams[i].FOV), VARIABLE(0xB6F19C + (i) * 0x238 + 0xBC, TheCamera.Cams[i].Beta)

static const tGameVariable* GetVariables(size_t* pCount)
{
    static const tGameVariable s_variables[] = {
        VARIABLE(0x8CC388, s_nNoCameraMode),
        VARIABLE(0x96A7CC, CEntryExitManager::ms_exitEnterState),
        {0xA43088, 1, &s_nNothing, false},
        VARIABLE(0xA444A3, CTheScripts::RadarZoomValue),
        VARIABLE(0xB6EC10, CCamera::m_f3rdPersonCHairMultY),
        VARIABLE(0xB6EC14, CCamera::m_f3rdPersonCHairMultX),
        VARIABLE(0xB6EC18, CCamera::m_fMouseAccelVertical),
        VARIABLE(0xB6EC1C, CCamera::m_fMouseAccelHorzntl),
        {0xB6EC40, 4, &s_nNothing, false},
        VARIABLE(0xB6F065, TheCamera.m_WideScreenOn),
        VARIABLE(0xB6F06D, TheCamera.m_bDisableFirstPersonInCar),
        VARIABLE(0xB6F081, TheCamera.ActiveCam),
        VARIABLE(0xB6F0DC, TheCamera.m_nCarZoom),
        VARIABLE(0xB6F0F0, TheCamera.m_nPedZoom),
        CAM_VARIABLES(0),
        CAM_VARIABLES(1),
        CAM_VARIABLES(2),
        VARIABLE(0xB6FC24, TheCamera.GetFloatingFade()),
        VARIABLE(0xB70D08, ControlsManager.ConfigurationForAction),
        VARIABLE(0xB73404, CPad::PCTempMouseControllerState),
        VARIABLE(0xB73418, CPad::NewMouseControllerState),
        VARIABLE(0xB7342C, CPad::OldMouseControllerState),
        {0xB73458, (uint32)sizeof(CPad) * 2, &Pads[0], false},
        VARIABLE(0xB7CB4C, CTimer::m_FrameCounter),
        VARIABLE(0xB7CB58, CTimer::ms_fTimeStepNonClipped),
        VARIABLE(0xB7CB5C, CTimer::ms_fTimeStep),
        VARIABLE(0xB7CDB4, CWorld::Players[0].PlayerPedData.m_fSprintEnergy),
        VARIABLE(0xB7CDB8, CWorld::Players[0].PlayerPedData.m_fSprintControlCounter),
        VARIABLE(0xB7CDE0, CWorld::Players[0].PlayerPedData.m_fBreath),
        VARIABLE(0xBA676C, FrontEndMenuManager.m_field24),
        VARIABLE(0xBA677B, FrontEndMenuManager.m_field33),
        VARIABLE(0xBA6794, FrontEndMenuManager.m_PrefsFrameLimiter),
        VARIABLE(0xBA67A4, FrontEndMenuManager.m_field5c),
        // CEntryExit* in each, so 0x30 bytes where gta's are 0x28
        {0xBA86F0, (uint32)sizeof(CRadar::ms_RadarTrace), &CRadar::ms_RadarTrace[0], true},
        VARIABLE(0xBAA3FB, CHud::bScriptDontDisplayRadar),
        VARIABLE(0xBAB1DC, CHud::m_ItemToFlash),
        {0xBAB1DE, 1, &s_nNothing, false},
        VARIABLE(0xBAB22C, HudColour),
        VARIABLE(0xC7F158, CCheckpoints::m_aCheckPtArray),
        VARIABLE(0xC8A7C1, CWeapon::ms_bTakePhoto),
    };
    *pCount = sizeof(s_variables) / sizeof(s_variables[0]);
    return s_variables;
}

void* GameVariable(uint32 address, uint32* pSize)
{
    size_t count;
    const tGameVariable* variables = GetVariables(&count);
    for (size_t i = 0; i < count; i++)
    {
        const tGameVariable& v = variables[i];
        if (address < v.address || address - v.address >= v.size)
            continue;
        if (pSize)
            *pSize = v.size - (address - v.address);
        return (uint8*)v.p + (address - v.address);
    }
    return NULL;
}

void ForEachGameVariable(GameVariableProc proc)
{
    size_t count;
    const tGameVariable* variables = GetVariables(&count);
    for (size_t i = 0; i < count; i++)
    {
        if (!variables[i].bOwnLayout)
            proc(variables[i].address, variables[i].p, variables[i].size);
    }
    for (tPatchBytes& patch : s_Patches)
        proc(patch.address, patch.bytes, patch.size);
}
