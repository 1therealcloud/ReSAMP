// the c runtime's string helpers the game and sa-mp need beyond the standard, the same on every compiler
#pragma once

#include <stddef.h>
#include <stdio.h>
#include <string.h>
#include <time.h>

// ascii case, as the crt's "C" locale
inline int PlatToLower(int c)
{
    return c >= 'A' && c <= 'Z' ? c + ('a' - 'A') : c;
}
inline int PlatToUpper(int c)
{
    return c >= 'a' && c <= 'z' ? c - ('a' - 'A') : c;
}

// case-insensitive compares as _stricmp and _strnicmp: both sides lowered
inline int PlatStrNICmp(const char* a, const char* b, size_t count)
{
    for (; count > 0; count--)
    {
        int ca = PlatToLower((unsigned char)*a++);
        int cb = PlatToLower((unsigned char)*b++);
        if (ca != cb || ca == 0)
            return ca - cb;
    }
    return 0;
}
inline int PlatStrICmp(const char* a, const char* b)
{
    return PlatStrNICmp(a, b, (size_t)-1);
}

// copies at most count characters of src, cut to fit size and always terminated when size > 0 (strncpy_s with
// _TRUNCATE). Returns the length copied
inline size_t PlatStrCopyN(char* dst, size_t size, const char* src, size_t count)
{
    if (size == 0)
        return 0;
    size_t length = 0;
    while (length + 1 < size && length < count && src[length])
    {
        dst[length] = src[length];
        length++;
    }
    dst[length] = '\0';
    return length;
}
template <size_t N>
inline size_t PlatStrCopyN(char (&dst)[N], const char* src, size_t count)
{
    return PlatStrCopyN(dst, N, src, count);
}
inline size_t PlatStrCopy(char* dst, size_t size, const char* src)
{
    return PlatStrCopyN(dst, size, src, (size_t)-1);
}
template <size_t N>
inline size_t PlatStrCopy(char (&dst)[N], const char* src)
{
    return PlatStrCopyN(dst, N, src, (size_t)-1);
}

// appends src, cut to fit (strncat_s with _TRUNCATE). Returns the new length
inline size_t PlatStrCat(char* dst, size_t size, const char* src)
{
    size_t length = 0;
    while (length < size && dst[length])
        length++;
    if (length == size)
        return length;
    return length + PlatStrCopy(dst + length, size - length, src);
}
template <size_t N>
inline size_t PlatStrCat(char (&dst)[N], const char* src)
{
    return PlatStrCat(dst, N, src);
}

// in place, as _strlwr and _strupr
inline char* PlatStrLower(char* text)
{
    for (char* p = text; *p; p++)
        *p = (char)PlatToLower((unsigned char)*p);
    return text;
}
inline char* PlatStrUpper(char* text)
{
    for (char* p = text; *p; p++)
        *p = (char)PlatToUpper((unsigned char)*p);
    return text;
}

// the local time of t, false if there is none
inline bool PlatLocalTime(time_t t, struct tm* out)
{
#if defined(_MSC_VER)
    return localtime_s(out, &t) == 0;
#else
    return localtime_r(&t, out) != NULL;
#endif
}

// msvc's crt names for the code still calling them (the stricmp family everywhere, being the original's), on the
// helpers above elsewhere
#if !defined(_MSC_VER)
#include <errno.h>

#define _TRUNCATE ((size_t)-1)
#define _stricmp PlatStrICmp
#define stricmp PlatStrICmp
#define _strnicmp PlatStrNICmp
#define strnicmp PlatStrNICmp

inline int strncpy_s(char* dst, size_t size, const char* src, size_t count)
{
    PlatStrCopyN(dst, size, src, count);
    return 0;
}
template <size_t N>
inline int strncpy_s(char (&dst)[N], const char* src, size_t count)
{
    PlatStrCopyN(dst, N, src, count);
    return 0;
}
template <size_t N>
inline int strncat_s(char (&dst)[N], const char* src, size_t count)
{
    size_t length = strnlen(dst, N);
    if (length < N)
        PlatStrCopyN(dst + length, N - length, src, count);
    return 0;
}
FILE* PlatFOpen(const char* path, const char* mode);
// through the path lookup: callers pass windows paths
inline int fopen_s(FILE** file, const char* name, const char* mode)
{
    *file = PlatFOpen(name, mode);
    return *file ? 0 : errno;
}
inline int localtime_s(struct tm* out, const time_t* t)
{
    return PlatLocalTime(*t, out) ? 0 : EINVAL;
}
#endif
