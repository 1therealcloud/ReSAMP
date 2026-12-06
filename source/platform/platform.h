// the platform layer: what the game needs from the os, on top of sdl3
#pragma once

#include <stdint.h>

#include <stddef.h>

// time

// milliseconds, wrapping at 32 bits as GetTickCount does (the network code compares these by subtraction)
uint32_t PlatGetTickCount();
// milliseconds since the platform layer started, not wrapping
uint64_t PlatGetTicks();
uint64_t PlatGetPerformanceCounter();
uint64_t PlatGetPerformanceFrequency();
void PlatSleep(uint32_t ms);

// message boxes

enum ePlatMessageBox
{
    PLAT_MESSAGEBOX_ERROR,
    PLAT_MESSAGEBOX_WARNING,
    PLAT_MESSAGEBOX_INFORMATION,
};

// text is in the game's code page (see PlatGameToUtf8)
void PlatMessageBox(const char* title, const char* text, ePlatMessageBox type);

// files and paths

bool PlatPathExists(const char* path);
// one level; true if it exists afterwards
bool PlatCreateDirectory(const char* path);
// the user's documents folder, without a trailing separator; false if there is none
bool PlatGetDocumentsDirectory(char* buffer, size_t size);
bool PlatGetCurrentDirectory(char* buffer, size_t size);
// the separator the game's paths are built with
#if defined(_WIN32)
#define PLAT_PATH_SEPARATOR '\\'
#define PLAT_PATH_SEPARATOR_STRING "\\"
#else
#define PLAT_PATH_SEPARATOR '/'
#define PLAT_PATH_SEPARATOR_STRING "/"
#endif

// single instance: false if another copy of the game holds name
bool PlatAcquireSingleInstance(const char* name);

// text

// the single-byte code page the game's text input and gui edit boxes use (windows-1251)
#define PLAT_GAME_CODEPAGE 1251
// utf-8 to the game's code page; characters it can't represent are dropped. Returns the length written, out is always
// terminated when outSize > 0
size_t PlatUtf8ToGame(const char* utf8, char* out, size_t outSize);
// the game's code page to utf-8, same contract
size_t PlatGameToUtf8(const char* text, char* out, size_t outSize);
// one code point of the game's code page, or -1 if it has none
int PlatUnicodeToGameChar(uint32_t codepoint);
uint32_t PlatGameCharToUnicode(unsigned char c);

// clipboard, as utf-16 (the gui's edit boxes keep wide text). The result of PlatGetClipboardTextWide is freed with
// PlatFree, NULL if the clipboard has no text
wchar_t* PlatGetClipboardTextWide();
bool PlatSetClipboardTextWide(const wchar_t* text, size_t length);
void PlatFree(void* memory);

// keyboard and mouse state, by windows virtual-key code (what the gui and sa-mp's code test)

// GetAsyncKeyState's: 0x8000 while down, bit 0 if it went down since the last call for this key
int16_t PlatGetAsyncKeyState(int vk);
// the event loop keeps PlatGetAsyncKeyState's pressed bits
void PlatNoteKeyPressed(int vk);
// the sdl scancode of a virtual-key code, 0 if none
int PlatVirtualKeyToScancode(int vk);
// the virtual-key code of an sdl scancode, 0 if none
int PlatScancodeToVirtualKey(int scancode);
// whether the scancode is one windows flags as extended (lParam bit 24)
bool PlatIsExtendedScancode(int scancode);

// the virtual-key codes, where windows.h doesn't give them
#if !defined(_WIN32)
#include "vkcodes.h"
#endif
