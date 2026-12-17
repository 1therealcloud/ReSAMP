// the built-in libraries' openers, what scripts would load as x86 dlls
#pragma once

#include <lua.hpp>

extern "C"
{
int luaopen_iconv(lua_State* L);
}
