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

// an integer as wide as a pointer, for the game's integers that hold one (an id made from an address, a file handle)
#include <stdint.h>
typedef uintptr_t u_native;
typedef intptr_t s_native;

// the crt helpers, and msvc's crt names elsewhere
#include "../platform/platcrt.h"
