// The game's basic types.
#pragma once

typedef signed char int8;
typedef unsigned char uint8;
typedef short int16;
typedef unsigned short uint16;
typedef int int32;
typedef unsigned int uint32;
typedef long long int64;
typedef unsigned long long uint64;
typedef uint16 GxtChar;

// An integer as wide as a pointer, for the game's integers that hold one (an id made from an address, a file handle):
// Android's arch64define.h's u_native and s_native, which the 64-bit port needs (#4421). The matching builds see
// macros, not typedefs: a typedef is one more symbol for cl 13 to number, and would move the count-fragile functions
// (docs/decompiling.md#count-fragile-functions). The macros give cl the types the game had, so the same bytes and names
#if defined(GTA_PORT)
#include <stdint.h>
typedef uintptr_t u_native;
typedef intptr_t s_native;
#else
#define u_native uint32
#define s_native int32
#endif

// the crt helpers, and msvc's crt names elsewhere
#include "../platform/platcrt.h"
