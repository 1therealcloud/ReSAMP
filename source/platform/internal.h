// the platform layer's own helpers, between its files
#pragma once

// a path in the system's charset to utf-8 (sdl's) and back, false if it doesn't fit
bool SystemToUtf8(const char* path, char* out, int outSize);
bool Utf8ToSystem(const char* utf8, char* out, int outSize);
