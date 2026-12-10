// the platform layer: what the game needs from the os, on top of sdl3
#pragma once

#include <stdint.h>

#include <stddef.h>
#include <stdio.h>

struct SDL_Window;

// time

// milliseconds, wrapping at 32 bits as GetTickCount does (the network code compares these by subtraction)
uint32_t PlatGetTickCount();
// installed memory in mb
uint32_t PlatGetSystemMemoryMB();
// lines the mouse wheel scrolls a notch (the system setting where there is one)
uint32_t PlatGetWheelScrollLines();
// milliseconds since the platform layer started, not wrapping
uint64_t PlatGetTicks();
uint64_t PlatGetPerformanceCounter();
uint64_t PlatGetPerformanceFrequency();
void PlatSleep(uint32_t ms);
// sleeps to within the scheduler's precision of ns, spinning only the last part
void PlatSleepPrecise(uint64_t ns);

// debug output: the debugger's on windows (OutputDebugStringA), stderr elsewhere. Text in the system's charset
void PlatDebugOutput(const char* text);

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

// the game's path buffers, windows' MAX_PATH
#define PLAT_MAX_PATH 260
bool PlatPathExists(const char* path);
// one level; true if it exists afterwards
bool PlatCreateDirectory(const char* path);
// the user's documents folder, without a trailing separator; false if there is none
bool PlatGetDocumentsDirectory(char* buffer, size_t size);
bool PlatGetCurrentDirectory(char* buffer, size_t size);
bool PlatSetCurrentDirectory(const char* path);
// the separator the game's paths are built with
#if defined(_WIN32)
#define PLAT_PATH_SEPARATOR '\\'
#define PLAT_PATH_SEPARATOR_STRING "\\"
#else
#define PLAT_PATH_SEPARATOR '/'
#define PLAT_PATH_SEPARATOR_STRING "/"
#endif
// where the user's files go: the documents folder on windows (the original's "My Documents"), $XDG_DATA_HOME or
// ~/.local/share elsewhere; without a trailing separator, false if there is none
bool PlatGetUserDataDirectory(char* buffer, size_t size);

// the game names its files as windows' file system takes them: with backslashes, in any case. Off windows a game
// path's backslashes become slashes and each part that isn't there as written is looked up case-insensitively in its
// directory (the lookups are cached); a part with no match stays as written, so a file being made keeps its name. On
// windows nothing changes

// a buffer for a path PlatResolvePath makes
#define PLAT_MAX_RESOLVED_PATH 1024
// the path to open for a game path: path itself on windows, else buffer (path again if it doesn't fit)
const char* PlatResolvePath(const char* path, char* buffer, size_t size);
// fopen of a game path
FILE* PlatFOpen(const char* path, const char* mode);
// a read only stdio file over size bytes of data, which has to outlive it: fmemopen's off windows, a temporary file
// deleted on close on windows (its c library has no fmemopen). text reads as fopen's "r" does, translating crlf on
// windows. NULL on failure
FILE* PlatFMemOpen(const void* data, size_t size, bool text);

// single instance: false if another copy of the game holds name
bool PlatAcquireSingleInstance(const char* name);
// brings another copy's window to the front, found by its window class and title (nothing off windows)
void PlatActivateOtherInstance(const char* windowClass, const char* title);

// the process and the system

// main's arguments off windows, for PlatGetCommandLine
void PlatSetCommandLine(int argc, char** argv);
// the command line as one string, for the game's own split: GetCommandLineA on windows, else main's arguments with
// those holding spaces in quotes
const char* PlatGetCommandLine();
bool PlatIsDebuggerPresent();
// cpuid's twelve vendor characters (not terminated); false off x86, leaving vendor as it was
bool PlatGetCpuVendor(char* vendor);

// GetVersionEx's platform ids
#define PLAT_OS_WIN32_WINDOWS 1 // VER_PLATFORM_WIN32_WINDOWS
#define PLAT_OS_WIN32_NT 2      // VER_PLATFORM_WIN32_NT
// windows' version; off windows a windows 10 is reported
void PlatGetOsVersion(uint32_t* platformId, uint32_t* major, uint32_t* minor);

// GlobalMemoryStatus' figures in bytes
struct PlatMemoryStatus
{
    uint64_t totalPhys;
    uint64_t availPhys;
    uint64_t totalVirtual;
    uint64_t availVirtual;
};
void PlatGetMemoryStatus(PlatMemoryStatus* status);

// windows' language ids (primary | sub << 10) of the system, the user and the keyboard layout. Off windows all three are
// the locale's, in windows' numbers for the languages the game knows, else english
void PlatGetLanguageIds(uint16_t* system, uint16_t* user, uint16_t* keyboard);

// the cd drive's root ("D:\") whose volume has label; false if there's none (always off windows)
bool PlatFindCdromVolume(const char* label, char* root, size_t size);
// windows' "insert a disk" boxes off (SetErrorMode's SEM_FAILCRITICALERRORS) or on again; nothing elsewhere
void PlatSuppressCriticalErrorBoxes(bool suppress);

// windows' settings the game turns off while it runs: the foreground lock timeout (at its start, never restored); the
// screen saver, the monitor's power saving and the sticky keys hotkey (restored by PlatRestoreSystemSettings).
// Nothing elsewhere
void PlatClearForegroundLockTimeout();
void PlatDisableSystemSettings();
void PlatRestoreSystemSettings();

// windows

// the window's native handle (an HWND on windows), the sdl window itself elsewhere
void* PlatGetNativeWindow(SDL_Window* window);
// takes the window out of the topmost band d3d9's exclusive mode left it in (nothing off windows)
void PlatClearWindowTopmost(SDL_Window* window);
// windows runs a drag of a window's frame in a modal loop of its own: callback is called as one starts
// (WM_ENTERSIZEMOVE). Never called elsewhere
void PlatSetSizeMoveCallback(void (*callback)());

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
// every key and mouse button reads as up to PlatGetAsyncKeyState while another ui (the imgui menu) has the input
void PlatSetKeysBlocked(bool blocked);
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

// folders

// a folder's entries as FindFirstFileA gives them, names in the system's charset
struct PlatDirectory;
struct PlatDirectoryEntry
{
    char name[PLAT_MAX_PATH];
    bool isDirectory;
    uint64_t size;      // bytes, 0 for a folder
    uint64_t writeTime; // last write, in the system's units (only to compare)
};
// NULL if the folder can't be read
PlatDirectory* PlatOpenDirectory(const char* path);
// false when there are no more entries
bool PlatReadDirectory(PlatDirectory* directory, PlatDirectoryEntry* entry);
void PlatCloseDirectory(PlatDirectory* directory);

enum ePlatPathType
{
    PLAT_PATH_NONE,
    PLAT_PATH_FILE,
    PLAT_PATH_DIRECTORY,
};
// what a path names, links followed (GetFileAttributesA's directory bit)
ePlatPathType PlatGetPathType(const char* path);
// a file's size and last write as PlatReadDirectory gives them, false if it isn't there
bool PlatGetFileInfo(const char* path, uint64_t* size, uint64_t* writeTime);

// a folder's changes, its subfolders' included: ReadDirectoryChangesW on windows, inotify on linux (nothing
// elsewhere). Files and folders coming, going, renamed or written are reported; a folder's own times aren't
struct PlatDirectoryWatcher;
enum ePlatWatchResult
{
    PLAT_WATCH_TIMEOUT, // nothing came in time (or the wait was interrupted)
    PLAT_WATCH_CHANGES, // the callback had them
    PLAT_WATCH_STOPPED, // PlatStopDirectoryWatcher was called
    PLAT_WATCH_FAILED,  // the folder can't be watched any more (it went)
};
// relPath is in the system's charset with '/' separators; NULL when there were too many changes to tell (anything
// may have changed)
typedef void (*PlatDirectoryChangeCallback)(void* userdata, const char* relPath);
// NULL if the folder can't be watched
PlatDirectoryWatcher* PlatOpenDirectoryWatcher(const char* path);
// waits up to timeoutMs (-1 without a limit) for changes, passing each to callback; one thread waits
ePlatWatchResult PlatWaitDirectoryWatcher(PlatDirectoryWatcher* watcher, int32_t timeoutMs, PlatDirectoryChangeCallback callback, void* userdata);
// from any thread: the wait returns PLAT_WATCH_STOPPED, now and from then on
void PlatStopDirectoryWatcher(PlatDirectoryWatcher* watcher);
// once nothing waits any more
void PlatCloseDirectoryWatcher(PlatDirectoryWatcher* watcher);

// wide text: utf-16 on windows, utf-32 elsewhere (the compiler's wchar_t)

// terminated strings, sizes in units of the output; invalid input becomes U+FFFD. Returns the length written, out is
// always terminated when outSize > 0
size_t PlatUtf8ToWide(const char* text, wchar_t* out, size_t outSize);
size_t PlatWideToUtf8(const wchar_t* text, char* out, size_t outSize);

// the process

// the command line's arguments in utf-8, argv[0] included, in one block freed with PlatFree; NULL if there is none
char** PlatGetCommandLineUtf8(int* argc);
// the process's memory in bytes: its committed private memory and its resident set; false if unknown
bool PlatGetProcessMemory(uint64_t* committed, uint64_t* resident);
// asks the event loop to quit, as closing the window does
void PlatRequestQuit();
// whether size bytes at memory can be read without a fault
bool PlatIsReadable(const void* memory, size_t size);
