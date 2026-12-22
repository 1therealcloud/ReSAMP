// the platform layer's own helpers, between its files
#pragma once

#include <stdio.h>

// a path in the system's charset to utf-8 (sdl's) and back, false if it doesn't fit
bool SystemToUtf8(const char* path, char* out, int outSize);
bool Utf8ToSystem(const char* utf8, char* out, int outSize);

#if defined(PLATFORM_POSIX)
// what the crash report (posix.cpp) takes from the system, userContext is the signal handler's
const char* CrashProcessName();
// where it crashed, NULL if unknown
const void* CrashInstruction(const void* userContext);
void CrashWriteRegisters(FILE* file, const void* userContext);
void CrashWriteModules(FILE* file);
#endif
