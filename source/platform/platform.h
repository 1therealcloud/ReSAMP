// the platform layer: what the game needs from the os, on top of sdl3
#pragma once

#include <stdint.h>

#include <stddef.h>

// time

// milliseconds, wrapping at 32 bits as GetTickCount does (the network code compares these by subtraction)
uint32_t PlatGetTickCount();
// installed memory in mb
uint32_t PlatGetSystemMemoryMB();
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

// text is in the system's charset (see PlatGetSystemCharset)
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

// the client's ui keeps its text in utf-8; servers send and expect bytes in their own charset, converted where the
// strings cross the network. Charsets are iconv names

// the charset of the servers' strings: the system's ansi code page for now
const char* PlatGetServerCharset();
// the system's ansi charset, what the game's own texts (message boxes, the window title) are in
const char* PlatGetSystemCharset();
// converts a terminated string between charsets; what the target can't represent and invalid input become '?'.
// Returns the length written, out is always terminated when outSize > 0 and never ends in a cut character
size_t PlatConvert(const char* fromCharset, const char* toCharset, const char* text, char* out, size_t outSize);
// the server's charset to utf-8 and back, same contract
size_t PlatServerToUtf8(const char* text, char* out, size_t outSize);
size_t PlatUtf8ToServer(const char* text, char* out, size_t outSize);
// the most bytes one character takes in utf-8; a buffer for n characters of server text takes n * this + 1
#define PLAT_UTF8_MAX_CHAR 4
// the length of utf-8 text in characters
size_t PlatUtf8Length(const char* text);
// copies at most maxChars characters, never cutting one; out is always terminated when outSize > 0. Returns the
// length written in bytes
size_t PlatUtf8Copy(char* out, size_t outSize, const char* text, size_t maxChars);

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
