// the libraries scripts load as x86 dlls, built in: package.preload's, so they come before the lib folder's
#include "LuaNatives.h"
#include "libraries/Libraries.h"

void RegisterLibraries(lua_State* L)
{
    static const luaL_Reg libraries[] = {
        {"iconv", luaopen_iconv},
    };
    lua_getglobal(L, "package");
    lua_getfield(L, -1, "preload");
    for (const luaL_Reg& lib : libraries)
    {
        lua_pushcfunction(L, lib.func);
        lua_setfield(L, -2, lib.name);
    }
    lua_pop(L, 2);
}
