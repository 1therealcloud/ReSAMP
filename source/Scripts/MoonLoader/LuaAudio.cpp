// moonloader's audio streams on cleo's (ScriptAudioStream.h): a userdata per stream, released when it's collected
#include "../../Audio/ScriptAudioStream.h"
#include "../../Core/Pools.h"
#include "../../Objects/Object.h"
#include "../../Peds/PlayerPed.h"
#include "../../Vehicles/Vehicle.h"
#include "../ScriptMemory.h"
#include "LuaNatives.h"

#define AUDIOSTREAM_METATABLE "moonloader.AudioStream"

struct SLuaAudioStream
{
    int32 handle;
};

static int PushStream(lua_State* L, int32 handle)
{
    if (!handle)
    {
        lua_pushnil(L);
        return 1;
    }
    SLuaAudioStream* pStream = (SLuaAudioStream*)lua_newuserdata(L, sizeof(SLuaAudioStream));
    pStream->handle = handle;
    luaL_getmetatable(L, AUDIOSTREAM_METATABLE);
    lua_setmetatable(L, -2);
    return 1;
}

// 0 once released
static int32 CheckStream(lua_State* L, int index)
{
    return ((SLuaAudioStream*)luaL_checkudata(L, index, AUDIOSTREAM_METATABLE))->handle;
}

static int StreamGc(lua_State* L)
{
    SLuaAudioStream* pStream = (SLuaAudioStream*)luaL_checkudata(L, 1, AUDIOSTREAM_METATABLE);
    ScriptAudioStreamRelease(pStream->handle);
    pStream->handle = 0;
    return 0;
}

static int loadAudioStream(lua_State* L)
{
    return PushStream(L, ScriptAudioStreamLoad(luaL_checkstring(L, 1), false));
}

static int load3dAudioStream(lua_State* L)
{
    return PushStream(L, ScriptAudioStreamLoad(luaL_checkstring(L, 1), true));
}

static int LoadFromMemory(lua_State* L, bool b3D)
{
    uint32 address = (uint32)luaL_checknumber(L, 1);
    size_t size = (size_t)luaL_checknumber(L, 2);
    const uint8* pData = size ? ScriptMemoryGet(address, size) : nullptr;
    return PushStream(L, pData ? ScriptAudioStreamLoadMemory(pData, size, b3D) : 0);
}

static int loadAudioStreamFromMemory(lua_State* L)
{
    return LoadFromMemory(L, false);
}

static int load3dAudioStreamFromMemory(lua_State* L)
{
    return LoadFromMemory(L, true);
}

static int releaseAudioStream(lua_State* L)
{
    return StreamGc(L);
}

static int setAudioStreamState(lua_State* L)
{
    int32 handle = CheckStream(L, 1);
    int32 action = (int32)luaL_checkinteger(L, 2);
    bool bExists = ScriptAudioStreamExists(handle);
    if (bExists)
        ScriptAudioStreamAction(handle, action);
    lua_pushboolean(L, bExists);
    return 1;
}

static int getAudioStreamState(lua_State* L)
{
    lua_pushinteger(L, ScriptAudioStreamGetState(CheckStream(L, 1)));
    return 1;
}

static int getAudioStreamLength(lua_State* L)
{
    lua_pushnumber(L, ScriptAudioStreamGetLength(CheckStream(L, 1)));
    return 1;
}

static int getAudioStreamVolume(lua_State* L)
{
    lua_pushnumber(L, ScriptAudioStreamGetVolume(CheckStream(L, 1)));
    return 1;
}

static int setAudioStreamVolume(lua_State* L)
{
    ScriptAudioStreamSetVolume(CheckStream(L, 1), (float)luaL_checknumber(L, 2));
    return 0;
}

static int setAudioStreamLooped(lua_State* L)
{
    ScriptAudioStreamSetLooped(CheckStream(L, 1), lua_toboolean(L, 2) != 0);
    return 0;
}

static int setPlay3dAudioStreamAtCoordinates(lua_State* L)
{
    int32 handle = CheckStream(L, 1);
    ScriptAudioStreamLink(handle, nullptr);
    ScriptAudioStreamSetPosition(handle, CVector((float)luaL_checknumber(L, 2), (float)luaL_checknumber(L, 3), (float)luaL_checknumber(L, 4)));
    return 0;
}

static int setPlay3dAudioStreamAtChar(lua_State* L)
{
    ScriptAudioStreamLink(CheckStream(L, 1), CPools::GetPedPool().GetAt((int32)luaL_checkinteger(L, 2)));
    return 0;
}

static int setPlay3dAudioStreamAtCar(lua_State* L)
{
    ScriptAudioStreamLink(CheckStream(L, 1), CPools::GetVehiclePool().GetAt((int32)luaL_checkinteger(L, 2)));
    return 0;
}

static int setPlay3dAudioStreamAtObject(lua_State* L)
{
    ScriptAudioStreamLink(CheckStream(L, 1), CPools::GetObjectPool().GetAt((int32)luaL_checkinteger(L, 2)));
    return 0;
}

void RegisterAudioNatives(lua_State* L)
{
    luaL_newmetatable(L, AUDIOSTREAM_METATABLE);
    lua_pushcfunction(L, StreamGc);
    lua_setfield(L, -2, "__gc");
    lua_pop(L, 1);

    static const luaL_Reg natives[] = {
        {"loadAudioStream", loadAudioStream},
        {"load3dAudioStream", load3dAudioStream},
        {"loadAudioStreamFromMemory", loadAudioStreamFromMemory},
        {"load3dAudioStreamFromMemory", load3dAudioStreamFromMemory},
        {"releaseAudioStream", releaseAudioStream},
        {"setAudioStreamState", setAudioStreamState},
        {"getAudioStreamState", getAudioStreamState},
        {"getAudioStreamLength", getAudioStreamLength},
        {"getAudioStreamVolume", getAudioStreamVolume},
        {"setAudioStreamVolume", setAudioStreamVolume},
        {"setAudioStreamLooped", setAudioStreamLooped},
        {"setPlay3dAudioStreamAtCoordinates", setPlay3dAudioStreamAtCoordinates},
        {"setPlay3dAudioStreamAtChar", setPlay3dAudioStreamAtChar},
        {"setPlay3dAudioStreamAtCar", setPlay3dAudioStreamAtCar},
        {"setPlay3dAudioStreamAtObject", setPlay3dAudioStreamAtObject},
    };
    for (const luaL_Reg& reg : natives)
        lua_register(L, reg.name, reg.func);
}
