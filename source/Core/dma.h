// The game's basic types.
#pragma once

typedef signed char int8;
typedef unsigned char uint8;
typedef short int16;
typedef unsigned short uint16;
typedef int int32;
typedef unsigned int uint32;
typedef __int64 int64;
typedef unsigned __int64 uint64;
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

// msvc's crt names the game and sa-mp use, on sdl elsewhere
#if !defined(_MSC_VER)
#include <SDL3/SDL_stdinc.h>
#include <stdio.h>
#include <errno.h>

#define _TRUNCATE ((size_t)-1)
#define _stricmp SDL_strcasecmp
#define _strnicmp SDL_strncasecmp
#define _strdup SDL_strdup

inline int strncpy_s(char* dst, size_t size, const char* src, size_t count)
{
    if (count != _TRUNCATE && count + 1 < size)
        size = count + 1;
    SDL_strlcpy(dst, src, size);
    return 0;
}
template <size_t N> inline int strncpy_s(char (&dst)[N], const char* src, size_t count)
{
    return strncpy_s(dst, N, src, count);
}
inline int strcpy_s(char* dst, size_t size, const char* src)
{
    SDL_strlcpy(dst, src, size);
    return 0;
}
template <size_t N> inline int strcpy_s(char (&dst)[N], const char* src)
{
    return strcpy_s(dst, N, src);
}
inline int strcat_s(char* dst, size_t size, const char* src)
{
    SDL_strlcat(dst, src, size);
    return 0;
}
template <size_t N> inline int strcat_s(char (&dst)[N], const char* src)
{
    return strcat_s(dst, N, src);
}
#define sprintf_s(dst, ...) SDL_snprintf(dst, sizeof(dst), __VA_ARGS__)
inline int fopen_s(FILE** file, const char* name, const char* mode)
{
    *file = fopen(name, mode);
    return *file ? 0 : errno;
}
#endif
