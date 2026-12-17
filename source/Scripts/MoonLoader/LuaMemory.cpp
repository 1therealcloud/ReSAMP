// the memory natives: the scripts' memory as cleo maps it (its globals, allocations, the entities' stand-in
// pointers). The game's own memory isn't there
#include "../../platform/platform.h"
#include "../ScriptMemory.h"
#include "../script.h"
#include "LuaNatives.h"
#include "LuaScript.h"
#include "MoonLoader.h"

#include <string.h>

#include <string>
#include <unordered_set>

static int32* GlobalVariable(lua_State* L)
{
    return (int32*)&CTheScripts::ScriptSpace[(luaL_checkinteger(L, 1) & 0xffff) * 4];
}

static int getGameGlobal(lua_State* L)
{
    lua_pushinteger(L, *GlobalVariable(L));
    return 1;
}

static int setGameGlobal(lua_State* L)
{
    *GlobalVariable(L) = (int32)(int64)luaL_checknumber(L, 2);
    return 0;
}

static int getGameGlobalFloat(lua_State* L)
{
    lua_pushnumber(L, *(float*)GlobalVariable(L));
    return 1;
}

static int setGameGlobalFloat(lua_State* L)
{
    *(float*)GlobalVariable(L) = (float)luaL_checknumber(L, 2);
    return 0;
}

static int getGameGlobalPtr(lua_State* L)
{
    lua_pushnumber(L, ScriptMemoryAddressOf(GlobalVariable(L)));
    return 1;
}

static uint32 StructAddress(lua_State* L)
{
    return (uint32)(int64)luaL_checknumber(L, 1) + (uint32)(int64)luaL_checknumber(L, 2);
}

// up to 4 bytes, the unprotect argument means nothing here
static int getStructElement(lua_State* L)
{
    int32 size = (int32)luaL_checkinteger(L, 3);
    lua_pushinteger(L, size > 0 ? (int32)ScriptMemoryRead(StructAddress(L), SDL_min(size, 4)) : 0);
    return 1;
}

static int setStructElement(lua_State* L)
{
    int32 size = (int32)luaL_checkinteger(L, 3);
    if (size > 0)
        ScriptMemoryWrite(StructAddress(L), size, (uint32)(int64)luaL_checknumber(L, 4));
    return 0;
}

static int getStructFloatElement(lua_State* L)
{
    uint32 value = ScriptMemoryRead(StructAddress(L), 4);
    float result;
    memcpy(&result, &value, 4);
    lua_pushnumber(L, result);
    return 1;
}

static int setStructFloatElement(lua_State* L)
{
    float value = (float)luaL_checknumber(L, 3);
    uint32 bits;
    memcpy(&bits, &value, 4);
    ScriptMemoryWrite(StructAddress(L), 4, bits);
    return 0;
}

// the game's and the system's code and modules aren't there: 0, told once
static int NotSupported(lua_State* L)
{
    static std::unordered_set<std::string> s_told;
    const char* name = lua_tostring(L, lua_upvalueindex(1));
    if (s_told.insert(name).second)
        CMoonLoader::Log(MOON_LOG_WARN, CLuaScript::FromState(L), "%s is not supported", name);
    lua_pushinteger(L, 0);
    return 1;
}

void RegisterMemoryNatives(lua_State* L)
{
    static const luaL_Reg natives[] = {
        {"getGameGlobal", getGameGlobal},
        {"setGameGlobal", setGameGlobal},
        {"getGameGlobalFloat", getGameGlobalFloat},
        {"setGameGlobalFloat", setGameGlobalFloat},
        {"getGameGlobalPtr", getGameGlobalPtr},
        {"getStructElement", getStructElement},
        {"setStructElement", setStructElement},
        {"getStructFloatElement", getStructFloatElement},
        {"setStructFloatElement", setStructFloatElement},
    };
    for (const luaL_Reg& reg : natives)
    {
        lua_pushcfunction(L, reg.func);
        lua_setglobal(L, reg.name);
    }

#pragma todo("moonloader: callFunction, callMethod, getModuleHandle, getModuleProcAddress, getD3DDevicePtr through a shim")
    static const char* const notSupported[] = {"callFunction", "callMethod", "getModuleHandle", "getModuleProcAddress", "getD3DDevicePtr"};
    for (const char* name : notSupported)
    {
        lua_pushstring(L, name);
        lua_pushcclosure(L, NotSupported, 1);
        lua_setglobal(L, name);
    }
}
