// the c runtime's string helpers the game and sa-mp need beyond the standard, the same on every compiler
#pragma once

#include <stdarg.h>
#include <stddef.h>
#include <stdio.h>
#include <string.h>
#include <time.h>

// ascii case, as the crt's "C" locale
inline int AsciiToLower(int c)
{
    return c >= 'A' && c <= 'Z' ? c + ('a' - 'A') : c;
}
inline int AsciiToUpper(int c)
{
    return c >= 'a' && c <= 'z' ? c - ('a' - 'A') : c;
}

// case-insensitive compares as _stricmp and _strnicmp: both sides lowered
inline int StrNICmp(const char* a, const char* b, size_t count)
{
    for (; count > 0; count--)
    {
        int ca = AsciiToLower((unsigned char)*a++);
        int cb = AsciiToLower((unsigned char)*b++);
        if (ca != cb || ca == 0)
            return ca - cb;
    }
    return 0;
}
inline int StrICmp(const char* a, const char* b)
{
    return StrNICmp(a, b, (size_t)-1);
}

// copies at most count characters of src, cut to fit size and always terminated when size > 0 (strncpy_s with
// _TRUNCATE). Returns the length copied
inline size_t StrCopyN(char* dst, size_t size, const char* src, size_t count)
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
inline size_t StrCopyN(char (&dst)[N], const char* src, size_t count)
{
    return StrCopyN(dst, N, src, count);
}
inline size_t StrCopy(char* dst, size_t size, const char* src)
{
    return StrCopyN(dst, size, src, (size_t)-1);
}
template <size_t N>
inline size_t StrCopy(char (&dst)[N], const char* src)
{
    return StrCopyN(dst, N, src, (size_t)-1);
}

// appends src, cut to fit (strncat_s with _TRUNCATE). Returns the new length
inline size_t StrCat(char* dst, size_t size, const char* src)
{
    size_t length = 0;
    while (length < size && dst[length])
        length++;
    if (length == size)
        return length;
    return length + StrCopy(dst + length, size - length, src);
}
template <size_t N>
inline size_t StrCat(char (&dst)[N], const char* src)
{
    return StrCat(dst, N, src);
}

// sprintf into an array, cut to fit
template <size_t N>
inline int StrPrintf(char (&dst)[N], const char* format, ...)
{
    va_list args;
    va_start(args, format);
    int length = vsnprintf(dst, N, format, args);
    va_end(args);
    return length;
}

// in place, as _strlwr and _strupr
inline char* StrLower(char* text)
{
    for (char* p = text; *p; p++)
        *p = (char)AsciiToLower((unsigned char)*p);
    return text;
}
inline char* StrUpper(char* text)
{
    for (char* p = text; *p; p++)
        *p = (char)AsciiToUpper((unsigned char)*p);
    return text;
}

// the local time of t, false if there is none
inline bool LocalTime(time_t t, struct tm* out)
{
#if defined(COMPILER_MSVC) || defined(COMPILER_CLANG_CL)
    return localtime_s(out, &t) == 0;
#else
    return localtime_r(&t, out) != NULL;
#endif
}

// msvc's crt names for the code still calling them (the stricmp family everywhere, being the original's), on the
// helpers above elsewhere
#if !defined(COMPILER_MSVC) && !defined(COMPILER_CLANG_CL)
#include <errno.h>

#define _TRUNCATE ((size_t)-1)
#define _stricmp StrICmp
#define stricmp StrICmp
#define _strnicmp StrNICmp
#define strnicmp StrNICmp

inline int strncpy_s(char* dst, size_t size, const char* src, size_t count)
{
    StrCopyN(dst, size, src, count);
    return 0;
}
template <size_t N>
inline int strncpy_s(char (&dst)[N], const char* src, size_t count)
{
    StrCopyN(dst, N, src, count);
    return 0;
}
template <size_t N>
inline int strncat_s(char (&dst)[N], const char* src, size_t count)
{
    size_t length = strnlen(dst, N);
    if (length < N)
        StrCopyN(dst + length, N - length, src, count);
    return 0;
}
FILE* GameFOpen(const char* path, const char* mode);
// through the path lookup: callers pass windows paths
inline int fopen_s(FILE** file, const char* name, const char* mode)
{
    *file = GameFOpen(name, mode);
    return *file ? 0 : errno;
}
inline int localtime_s(struct tm* out, const time_t* t)
{
    return LocalTime(*t, out) ? 0 : EINVAL;
}
#endif
