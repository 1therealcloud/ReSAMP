#pragma once

// gta_sa.exe 1.0's well known addresses for the scripts: its variables lead to this game's, and the few instructions
// scripts patch are bytes that switch off what they patched out. What isn't in the tables stays unmapped (ScriptMemory.h)

#include "../Core/_types.h"

enum eGamePatch
{
    GAME_PATCH_VEHICLE_RADIO,     // CAERadioTrackManager::StartRadio(tVehicleAudioSettings*), 0x4EB9A0
    GAME_PATCH_ACCELERATION_LOOP, // CAEVehicleAudioEntity::JustFinishedAccelerationLoop, 0x4F5E50
    GAME_PATCH_SUN,               // CGame::Process' call of CCoronas::DoSunAndMoon, 0x53C136
    GAME_PATCH_CAMERA_UP,         // CPad::CycleCameraModeUpJustDown, 0x5404A0
    GAME_PATCH_CAMERA_DOWN,       // CPad::CycleCameraModeDownJustDown, 0x5404F0
    GAME_PATCH_CAMERA,            // CPad::CycleCameraModeJustDown, 0x540530
    GAME_PATCH_DRAW_RADAR,        // CHud::DrawRadar, 0x58A330
    GAME_PATCH_GEAR_CHANGE_KICK,  // CAutomobile::ProcessControl's test of bAudioChangingGear, 0x6B24C9
    NUM_GAME_PATCHES,
};

// a script changed the bytes: what's there is skipped
bool GamePatched(eGamePatch patch);

// the variable at one of gta's addresses and the bytes to its end, NULL if it isn't known. Also those whose layout has
// 64-bit pointers in it, which the scripts' memory leaves out
void* GameVariable(uint32 address, uint32* pSize);

typedef void (*GameVariableProc)(uint32 address, void* p, size_t size);
// each one the scripts' memory gets
void ForEachGameVariable(GameVariableProc proc);
