// moonloader's natives, each group registered on a script's state
#pragma once

#include <lua.hpp>

void RegisterCoreNatives(lua_State* L);
void RegisterJsonNatives(lua_State* L);
void RegisterOpcodeNatives(lua_State* L);
void RegisterInputNatives(lua_State* L);
void RegisterMemoryNatives(lua_State* L);
void RegisterGameNatives(lua_State* L);
void RegisterSampNatives(lua_State* L);
// the raknet events' hook in sampfuncs
void InitSampNatives();
void ShutdownSampNatives();
void RegisterAudioNatives(lua_State* L);
void RegisterSpriteNatives(lua_State* L);
// the built-in libraries in package.preload
void RegisterLibraries(lua_State* L);

class CLuaScript;
// a LuaScript userdata of the script on L
void PushLuaScript(lua_State* L, CLuaScript* pScript);
// the script's command thread goes with it
void ReleaseOpcodeThread(CLuaScript* pScript);
// its searches' places go
void ReleaseGameNatives(CLuaScript* pScript);
// and its chat and console commands
void ReleaseSampNatives(CLuaScript* pScript);
// and its dictionary and sprites
void ReleaseSpriteNatives(CLuaScript* pScript);
// the frame's presses and wheel the scripts read are gone
void InputEndFrame();
// lockPlayerControl holds the pad
void InputProcess();
