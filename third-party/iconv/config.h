/* hand-made config.h for gnu libiconv 1.18 built with msvc as a static library (third-party/iconv.vcxproj),
   in place of the one configure generates from lib/config.h.in and libcharset/config.h.in. Shared by
   lib/iconv.c and libcharset/lib/localcharset.c. iconv.h and localcharset.h next to it are
   include/iconv.h.build.in and libcharset/include/localcharset.h.build.in with the @...@ substitutions
   configure makes for a static msvc build (HAVE_VISIBILITY 0, DLL_VARIABLE, EILSEQ and ICONV_CONST
   empty, USE_MBSTATE_T 1, BROKEN_WCHAR_H 0) */

#ifndef ICONV_MSVC_CONFIG_H
#define ICONV_MSVC_CONFIG_H

/* the rarely used encodings stay out */
#undef ENABLE_EXTRA
#undef ENABLE_RELOCATABLE

#define ICONV_CONST

#define HAVE_MBRTOWC 1
#define HAVE_WCRTOMB 1
#define HAVE_SETLOCALE 1
#define HAVE_STDDEF_H 1
#define HAVE_STDLIB_H 1
#define HAVE_STRING_H 1
#define HAVE_STDIO_H 1
#define HAVE_WCHAR_H 1
#define HAVE_SYS_TYPES_H 1
#define HAVE_SYS_STAT_H 1
#define HAVE_VISIBILITY 0

/* x86 and x64 */
#define WORDS_LITTLEENDIAN 1

#ifdef _MSC_VER
#ifndef __cplusplus
#define inline __inline
#endif

#define mode_t int
#ifdef _WIN64
#define ssize_t __int64
#else
#define ssize_t int
#endif
#else
/* android, whose own iconv only knows unicode */
#define HAVE_LANGINFO_CODESET 1
#define HAVE_UNISTD_H 1
#endif

#endif
