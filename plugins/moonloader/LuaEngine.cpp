// the resamp table: what scripts called in gta_sa.exe and samp.dll by address. A script tells this game by it
#include "LuaNatives.h"

static void PushPointer(lua_State* L, const void* p)
{
    lua_pushnumber(L, (lua_Number)(uintptr_t)p);
}

static void SetPointer(lua_State* L, const char* name, const void* p)
{
    PushPointer(L, p);
    lua_setfield(L, -2, name);
}

static void SetNumber(lua_State* L, const char* name, uint32 value)
{
    lua_pushnumber(L, value);
    lua_setfield(L, -2, name);
}

// getBonePosition(ped, bone) -> x, y, z or nil
static int getBonePosition(lua_State* L)
{
    float position[3];
    if (!g_resamp->GetGame()->GetBonePosition((int32)luaL_checkinteger(L, 1), (uint32)luaL_checkinteger(L, 2), position))
    {
        lua_pushnil(L);
        return 1;
    }
    for (float value : position)
        lua_pushnumber(L, value);
    return 3;
}

// getCameraTarget(range, x, y, z) -> the camera's point, the one range ahead of it
static int getCameraTarget(lua_State* L)
{
    float muzzle[3], source[3], target[3];
    for (int i = 0; i < 3; i++)
        muzzle[i] = (float)luaL_optnumber(L, 2 + i, 0.0);
    g_resamp->GetGame()->GetCameraTarget((float)luaL_checknumber(L, 1), muzzle, source, target);
    for (float value : source)
        lua_pushnumber(L, value);
    for (float value : target)
        lua_pushnumber(L, value);
    return 6;
}

// getRadarTraceColour(colour, bright, friendly) -> 0xRRGGBBAA
static int getRadarTraceColour(lua_State* L)
{
    uint32 colour = (uint32)(int64)luaL_checknumber(L, 1);
    lua_pushnumber(L, g_resamp->GetGame()->GetRadarTraceColour(colour, lua_toboolean(L, 2) != 0, lua_toboolean(L, 3) != 0));
    return 1;
}

// getGangZonePool() -> a pointer to struct { zone* zones[1024]; uint8_t used[1024]; }, or nil
static int getGangZonePool(lua_State* L)
{
    void* p = g_resamp->GetGame()->GetGangZonePool();
    if (p)
        PushPointer(L, p);
    else
        lua_pushnil(L);
    return 1;
}

// getAmmoInClip(ped, slot), nil for a bad one
static int getAmmoInClip(lua_State* L)
{
    int32 ammo = g_resamp->GetGame()->GetAmmoInClip((int32)luaL_checkinteger(L, 1), (int32)luaL_checkinteger(L, 2));
    if (ammo < 0)
        lua_pushnil(L);
    else
        lua_pushinteger(L, ammo);
    return 1;
}

static int reloadWeapon(lua_State* L)
{
    lua_pushboolean(L, g_resamp->GetGame()->ReloadWeapon((int32)luaL_checkinteger(L, 1)));
    return 1;
}

// setControllerKey(action, key, column), deleteControllerKey(action, key, column): RsKeyCodes, false for a bad one
static int setControllerKey(lua_State* L)
{
    lua_pushboolean(L, g_resamp->GetGame()->SetControllerKey((int32)luaL_checkinteger(L, 1), (int32)luaL_checkinteger(L, 2), (int32)luaL_checkinteger(L, 3)));
    return 1;
}

static int deleteControllerKey(lua_State* L)
{
    lua_pushboolean(L, g_resamp->GetGame()->DeleteControllerKey((int32)luaL_checkinteger(L, 1), (int32)luaL_checkinteger(L, 2), (int32)luaL_checkinteger(L, 3)));
    return 1;
}

// getVehicleState(car) -> ReSAMPVehicleState as a table, its pointers as numbers, or nil
static int getVehicleState(lua_State* L)
{
    ReSAMPVehicleState state;
    if (!g_resamp->GetGame()->GetVehicleState((int32)luaL_checkinteger(L, 1), &state))
    {
        lua_pushnil(L);
        return 1;
    }
    lua_createtable(L, 0, 8);
    SetPointer(L, "handling", state.handling);
    SetNumber(L, "handlingSize", state.handlingSize);
    SetNumber(L, "transmissionOffset", state.transmissionOffset);
    SetNumber(L, "modelFlagsOffset", state.modelFlagsOffset);
    SetPointer(L, "gasPedal", state.gasPedal);
    SetPointer(L, "gear", state.gear);
    SetPointer(L, "flags", state.flags);
    SetNumber(L, "audioChangingGear", state.audioChangingGear);
    return 1;
}

void RegisterEngineNatives(lua_State* L)
{
    static const luaL_Reg functions[] = {
        {"getBonePosition", getBonePosition}, {"getCameraTarget", getCameraTarget}, {"getRadarTraceColour", getRadarTraceColour},
        {"getGangZonePool", getGangZonePool}, {"getAmmoInClip", getAmmoInClip},     {"reloadWeapon", reloadWeapon},
        {"getVehicleState", getVehicleState}, {"setControllerKey", setControllerKey},     {"deleteControllerKey", deleteControllerKey},
    };
    lua_createtable(L, 0, sizeof(functions) / sizeof(functions[0]));
    for (const luaL_Reg& reg : functions)
    {
        lua_pushcfunction(L, reg.func);
        lua_setfield(L, -2, reg.name);
    }
    lua_setglobal(L, "resamp");
}
