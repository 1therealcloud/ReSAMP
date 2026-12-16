// moonloader's natives, each group registered on a script's state
#pragma once

#include <lua.hpp>

void RegisterCoreNatives(lua_State* L);
void RegisterJsonNatives(lua_State* L);
void RegisterOpcodeNatives(lua_State* L);

class CLuaScript;
// a LuaScript userdata of the script on L
void PushLuaScript(lua_State* L, CLuaScript* pScript);
// the script's command thread goes with it
void ReleaseOpcodeThread(CLuaScript* pScript);
