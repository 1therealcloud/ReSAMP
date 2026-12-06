#include "platform.h"

#include <SDL3/SDL.h>
#include <iconv.h>
#include <mutex>

#include <errno.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#if defined(_WIN32)
#include <windows.h>
#endif

// time

// deviation: GetTickCount counts from boot, sdl from its start; an hour on top keeps tests like `now - last > n`
// against a zero-initialised last true from the start, as they are with the system's uptime
#define PLAT_TICK_COUNT_BASE 3600000u

uint32_t PlatGetSystemMemoryMB()
{
    return (uint32_t)SDL_GetSystemRAM();
}

uint32_t PlatGetTickCount()
{
    return (uint32_t)SDL_GetTicks() + PLAT_TICK_COUNT_BASE;
}

uint64_t PlatGetTicks()
{
    return SDL_GetTicks();
}

uint64_t PlatGetPerformanceCounter()
{
    return SDL_GetPerformanceCounter();
}

uint64_t PlatGetPerformanceFrequency()
{
    return SDL_GetPerformanceFrequency();
}

void PlatSleep(uint32_t ms)
{
    SDL_Delay(ms);
}

// text

static bool CharsetExists(const char* charset)
{
    iconv_t cd = iconv_open("UTF-8", charset);
    if (cd == (iconv_t)-1)
        return false;
    iconv_close(cd);
    return true;
}

const char* PlatGetSystemCharset()
{
    static char charset[64];

    if (charset[0])
        return charset;
#if defined(_WIN32)
    UINT codepage = GetACP();
    if (codepage == CP_UTF8)
        strcpy(charset, "UTF-8");
    else
        snprintf(charset, sizeof(charset), "CP%u", codepage);
#else
#pragma todo("non-windows system charset: the locale's legacy charset from the environment, else windows-1252")
    // LC_ALL, LC_CTYPE or LANG as language_territory.charset@modifier
    const char* locale = getenv("LC_ALL");
    if (!locale || !*locale)
        locale = getenv("LC_CTYPE");
    if (!locale || !*locale)
        locale = getenv("LANG");
    const char* dot = locale ? strchr(locale, '.') : NULL;
    if (dot)
    {
        size_t length = strcspn(dot + 1, "@");
        if (length < sizeof(charset))
        {
            memcpy(charset, dot + 1, length);
            charset[length] = '\0';
        }
        // a utf-8 locale says nothing about the servers' legacy charset
        if (SDL_strcasecmp(charset, "UTF-8") == 0 || SDL_strcasecmp(charset, "utf8") == 0)
            charset[0] = '\0';
    }
#endif
    if (!charset[0] || !CharsetExists(charset))
        strcpy(charset, "WINDOWS-1252");
    return charset;
}

const char* PlatGetServerCharset()
{
#pragma todo("server charset: a config or per-server override")
    return PlatGetSystemCharset();
}

// one iconv descriptor per direction, opened on first use
struct PlatConverter
{
    char from[64];
    char to[64];
    iconv_t cd;
};

static PlatConverter s_converters[8];
static int s_converterCount;
static std::mutex s_converterMutex;

static iconv_t GetConverter(const char* from, const char* to)
{
    for (int i = 0; i < s_converterCount; i++)
    {
        if (strcmp(s_converters[i].from, from) == 0 && strcmp(s_converters[i].to, to) == 0)
            return s_converters[i].cd;
    }
    iconv_t cd = iconv_open(to, from);
    if (s_converterCount < (int)(sizeof(s_converters) / sizeof(s_converters[0])) && strlen(from) < 64 && strlen(to) < 64)
    {
        PlatConverter& converter = s_converters[s_converterCount++];
        strcpy(converter.from, from);
        strcpy(converter.to, to);
        converter.cd = cd;
    }
    return cd;
}

// the length of the character at text, for skipping one the converter refuses
static size_t InputCharLength(bool utf8, const char* text, size_t left)
{
    size_t length = 1;
    if (utf8)
    {
        unsigned char lead = (unsigned char)text[0];
        if (lead >= 0xF0)
            length = 4;
        else if (lead >= 0xE0)
            length = 3;
        else if (lead >= 0xC0)
            length = 2;
        // a broken sequence ends at the first byte that doesn't continue it
        for (size_t i = 1; i < length; i++)
        {
            if (i >= left || ((unsigned char)text[i] & 0xC0) != 0x80)
                return i;
        }
    }
    return length < left ? length : left;
}

size_t PlatConvert(const char* fromCharset, const char* toCharset, const char* text, char* out, size_t outSize)
{
    if (outSize == 0)
        return 0;
    out[0] = '\0';
    if (!text || !*text)
        return 0;

    std::lock_guard<std::mutex> lock(s_converterMutex);
    iconv_t cd = GetConverter(fromCharset, toCharset);
    bool utf8 = SDL_strcasecmp(fromCharset, "UTF-8") == 0;
    char* input = (char*)text;
    size_t inputLeft = strlen(text);
    char* output = out;
    size_t outputLeft = outSize - 1;

    if (cd == (iconv_t)-1)
    {
        // no such charset: ascii passes, the rest is unknown
        while (inputLeft && outputLeft)
        {
            size_t length = InputCharLength(utf8, input, inputLeft);
            *output++ = (unsigned char)*input < 0x80 ? *input : '?';
            outputLeft--;
            input += length;
            inputLeft -= length;
        }
        *output = '\0';
        return (size_t)(output - out);
    }

    iconv(cd, NULL, NULL, NULL, NULL);
    while (inputLeft)
    {
        if (iconv(cd, &input, &inputLeft, &output, &outputLeft) != (size_t)-1)
            break;
        // E2BIG: out is full, iconv stopped on a whole character
        if (errno != EILSEQ && errno != EINVAL)
            break;
        // deviation: characters the other side can't represent become '?' (sa-mp passed the bytes through)
        size_t length = InputCharLength(utf8, input, inputLeft);
        input += length;
        inputLeft -= length;
        if (!outputLeft)
            break;
        *output++ = '?';
        outputLeft--;
    }
    // stateful charsets return to their initial state
    iconv(cd, NULL, NULL, &output, &outputLeft);
    *output = '\0';
    return (size_t)(output - out);
}

size_t PlatServerToUtf8(const char* text, char* out, size_t outSize)
{
    return PlatConvert(PlatGetServerCharset(), "UTF-8", text, out, outSize);
}

size_t PlatUtf8ToServer(const char* text, char* out, size_t outSize)
{
    return PlatConvert("UTF-8", PlatGetServerCharset(), text, out, outSize);
}

size_t PlatUtf8Length(const char* text)
{
    size_t length = 0;
    size_t left = text ? strlen(text) : 0;

    while (left > 0)
    {
        size_t step = InputCharLength(true, text, left);
        text += step;
        left -= step;
        length++;
    }
    return length;
}

size_t PlatUtf8Copy(char* out, size_t outSize, const char* text, size_t maxChars)
{
    size_t length = 0;
    size_t left = text ? strlen(text) : 0;

    if (outSize == 0)
        return 0;
    while (left > 0 && maxChars > 0)
    {
        size_t step = InputCharLength(true, text, left);
        if (length + step + 1 > outSize)
            break;
        memcpy(out + length, text, step);
        length += step;
        text += step;
        left -= step;
        maxChars--;
    }
    out[length] = '\0';
    return length;
}

// message boxes

void PlatMessageBox(const char* title, const char* text, ePlatMessageBox type)
{
    char utf8Title[512];
    char utf8Text[4096];
    SDL_MessageBoxFlags flags = SDL_MESSAGEBOX_INFORMATION;

    if (type == PLAT_MESSAGEBOX_ERROR)
        flags = SDL_MESSAGEBOX_ERROR;
    else if (type == PLAT_MESSAGEBOX_WARNING)
        flags = SDL_MESSAGEBOX_WARNING;
    PlatConvert(PlatGetSystemCharset(), "UTF-8", title, utf8Title, sizeof(utf8Title));
    PlatConvert(PlatGetSystemCharset(), "UTF-8", text, utf8Text, sizeof(utf8Text));
    // deviation: no MB_TOPMOST | MB_TASKMODAL, sdl's boxes are modal to the calling thread
    SDL_ShowSimpleMessageBox(flags, utf8Title, utf8Text, NULL);
}

// files and paths: the game's paths are in the system's ansi code page on windows, sdl's in utf-8

#if defined(_WIN32)
static bool AnsiToUtf8(const char* ansi, char* out, int outSize)
{
    WCHAR wide[MAX_PATH * 2];
    if (!MultiByteToWideChar(CP_ACP, 0, ansi, -1, wide, MAX_PATH * 2))
        return false;
    return WideCharToMultiByte(CP_UTF8, 0, wide, -1, out, outSize, NULL, NULL) != 0;
}

static bool Utf8ToAnsi(const char* utf8, char* out, int outSize)
{
    WCHAR wide[MAX_PATH * 2];
    if (!MultiByteToWideChar(CP_UTF8, 0, utf8, -1, wide, MAX_PATH * 2))
        return false;
    BOOL lossy = FALSE;
    if (!WideCharToMultiByte(CP_ACP, 0, wide, -1, out, outSize, NULL, &lossy))
        return false;
    // a path the ansi apis can't open is no path
    return !lossy;
}
#else
static bool AnsiToUtf8(const char* ansi, char* out, int outSize)
{
    return SDL_strlcpy(out, ansi, (size_t)outSize) < (size_t)outSize;
}

static bool Utf8ToAnsi(const char* utf8, char* out, int outSize)
{
    return SDL_strlcpy(out, utf8, (size_t)outSize) < (size_t)outSize;
}
#endif

bool PlatPathExists(const char* path)
{
    char utf8[1024];
    if (!AnsiToUtf8(path, utf8, sizeof(utf8)))
        return false;
    return SDL_GetPathInfo(utf8, NULL);
}

bool PlatCreateDirectory(const char* path)
{
    char utf8[1024];
    if (!AnsiToUtf8(path, utf8, sizeof(utf8)))
        return false;
    // sdl's creates the parents as well, the game makes each level itself
    return SDL_CreateDirectory(utf8);
}

bool PlatGetDocumentsDirectory(char* buffer, size_t size)
{
    const char* folder = SDL_GetUserFolder(SDL_FOLDER_DOCUMENTS);
    if (!folder || size == 0 || !Utf8ToAnsi(folder, buffer, (int)size))
        return false;
    size_t length = strlen(buffer);
    while (length > 0 && (buffer[length - 1] == '\\' || buffer[length - 1] == '/'))
        buffer[--length] = '\0';
    return length > 0;
}

bool PlatGetCurrentDirectory(char* buffer, size_t size)
{
    char* current = SDL_GetCurrentDirectory();
    bool result = false;
    if (current)
    {
        result = Utf8ToAnsi(current, buffer, (int)size);
        SDL_free(current);
        size_t length = result ? strlen(buffer) : 0;
        // GetCurrentDirectory's has no trailing separator, sdl's has
        while (length > 3 && (buffer[length - 1] == '\\' || buffer[length - 1] == '/'))
            buffer[--length] = '\0';
    }
    return result;
}

bool PlatAcquireSingleInstance(const char* name)
{
#if defined(_WIN32)
    // a named event, as the original: it lives as long as the process
    CreateEventA(NULL, FALSE, TRUE, name);
    return GetLastError() != ERROR_ALREADY_EXISTS;
#else
#pragma todo("single instance off windows (a lock file)")
    (void)name;
    return true;
#endif
}

// clipboard

wchar_t* PlatGetClipboardTextWide()
{
    if (!SDL_HasClipboardText())
        return NULL;
    char* utf8 = SDL_GetClipboardText();
    if (!utf8)
        return NULL;
    wchar_t* wide = (wchar_t*)SDL_iconv_string("WCHAR_T", "UTF-8", utf8, strlen(utf8) + 1);
    SDL_free(utf8);
    return wide;
}

bool PlatSetClipboardTextWide(const wchar_t* text, size_t length)
{
    char* utf8 = SDL_iconv_string("UTF-8", "WCHAR_T", (const char*)text, length * sizeof(wchar_t));
    if (!utf8)
        return false;
    bool result = SDL_SetClipboardText(utf8);
    SDL_free(utf8);
    return result;
}

void PlatFree(void* memory)
{
    SDL_free(memory);
}

// keyboard and mouse state

#define VKEY_LBUTTON 0x01
#define VKEY_RBUTTON 0x02
#define VKEY_MBUTTON 0x04
#define VKEY_XBUTTON1 0x05
#define VKEY_XBUTTON2 0x06
#define VKEY_SHIFT 0x10
#define VKEY_CONTROL 0x11
#define VKEY_MENU 0x12
#define VKEY_LSHIFT 0xA0
#define VKEY_RSHIFT 0xA1
#define VKEY_LCONTROL 0xA2
#define VKEY_RCONTROL 0xA3
#define VKEY_LMENU 0xA4
#define VKEY_RMENU 0xA5

struct VirtualKeyScancode
{
    uint8_t vk;
    SDL_Scancode scancode;
};

// one row per key; the first row of a virtual-key code is its scancode
static const VirtualKeyScancode s_keys[] = {
    {0x08, SDL_SCANCODE_BACKSPACE},
    {0x09, SDL_SCANCODE_TAB},
    {0x0D, SDL_SCANCODE_RETURN},
    {0x0D, SDL_SCANCODE_KP_ENTER},
    {VKEY_SHIFT, SDL_SCANCODE_LSHIFT},
    {VKEY_SHIFT, SDL_SCANCODE_RSHIFT},
    {VKEY_CONTROL, SDL_SCANCODE_LCTRL},
    {VKEY_CONTROL, SDL_SCANCODE_RCTRL},
    {VKEY_MENU, SDL_SCANCODE_LALT},
    {VKEY_MENU, SDL_SCANCODE_RALT},
    {0x13, SDL_SCANCODE_PAUSE},
    {0x14, SDL_SCANCODE_CAPSLOCK},
    {0x1B, SDL_SCANCODE_ESCAPE},
    {0x20, SDL_SCANCODE_SPACE},
    {0x21, SDL_SCANCODE_PAGEUP},
    {0x22, SDL_SCANCODE_PAGEDOWN},
    {0x23, SDL_SCANCODE_END},
    {0x24, SDL_SCANCODE_HOME},
    {0x25, SDL_SCANCODE_LEFT},
    {0x26, SDL_SCANCODE_UP},
    {0x27, SDL_SCANCODE_RIGHT},
    {0x28, SDL_SCANCODE_DOWN},
    {0x2C, SDL_SCANCODE_PRINTSCREEN},
    {0x2D, SDL_SCANCODE_INSERT},
    {0x2E, SDL_SCANCODE_DELETE},
    {0x30, SDL_SCANCODE_0},
    {0x31, SDL_SCANCODE_1},
    {0x32, SDL_SCANCODE_2},
    {0x33, SDL_SCANCODE_3},
    {0x34, SDL_SCANCODE_4},
    {0x35, SDL_SCANCODE_5},
    {0x36, SDL_SCANCODE_6},
    {0x37, SDL_SCANCODE_7},
    {0x38, SDL_SCANCODE_8},
    {0x39, SDL_SCANCODE_9},
    {0x41, SDL_SCANCODE_A},
    {0x42, SDL_SCANCODE_B},
    {0x43, SDL_SCANCODE_C},
    {0x44, SDL_SCANCODE_D},
    {0x45, SDL_SCANCODE_E},
    {0x46, SDL_SCANCODE_F},
    {0x47, SDL_SCANCODE_G},
    {0x48, SDL_SCANCODE_H},
    {0x49, SDL_SCANCODE_I},
    {0x4A, SDL_SCANCODE_J},
    {0x4B, SDL_SCANCODE_K},
    {0x4C, SDL_SCANCODE_L},
    {0x4D, SDL_SCANCODE_M},
    {0x4E, SDL_SCANCODE_N},
    {0x4F, SDL_SCANCODE_O},
    {0x50, SDL_SCANCODE_P},
    {0x51, SDL_SCANCODE_Q},
    {0x52, SDL_SCANCODE_R},
    {0x53, SDL_SCANCODE_S},
    {0x54, SDL_SCANCODE_T},
    {0x55, SDL_SCANCODE_U},
    {0x56, SDL_SCANCODE_V},
    {0x57, SDL_SCANCODE_W},
    {0x58, SDL_SCANCODE_X},
    {0x59, SDL_SCANCODE_Y},
    {0x5A, SDL_SCANCODE_Z},
    {0x5B, SDL_SCANCODE_LGUI},
    {0x5C, SDL_SCANCODE_RGUI},
    {0x5D, SDL_SCANCODE_APPLICATION},
    {0x60, SDL_SCANCODE_KP_0},
    {0x61, SDL_SCANCODE_KP_1},
    {0x62, SDL_SCANCODE_KP_2},
    {0x63, SDL_SCANCODE_KP_3},
    {0x64, SDL_SCANCODE_KP_4},
    {0x65, SDL_SCANCODE_KP_5},
    {0x66, SDL_SCANCODE_KP_6},
    {0x67, SDL_SCANCODE_KP_7},
    {0x68, SDL_SCANCODE_KP_8},
    {0x69, SDL_SCANCODE_KP_9},
    {0x6A, SDL_SCANCODE_KP_MULTIPLY},
    {0x6B, SDL_SCANCODE_KP_PLUS},
    {0x6D, SDL_SCANCODE_KP_MINUS},
    {0x6E, SDL_SCANCODE_KP_PERIOD},
    {0x6F, SDL_SCANCODE_KP_DIVIDE},
    {0x70, SDL_SCANCODE_F1},
    {0x71, SDL_SCANCODE_F2},
    {0x72, SDL_SCANCODE_F3},
    {0x73, SDL_SCANCODE_F4},
    {0x74, SDL_SCANCODE_F5},
    {0x75, SDL_SCANCODE_F6},
    {0x76, SDL_SCANCODE_F7},
    {0x77, SDL_SCANCODE_F8},
    {0x78, SDL_SCANCODE_F9},
    {0x79, SDL_SCANCODE_F10},
    {0x7A, SDL_SCANCODE_F11},
    {0x7B, SDL_SCANCODE_F12},
    {0x90, SDL_SCANCODE_NUMLOCKCLEAR},
    {0x91, SDL_SCANCODE_SCROLLLOCK},
    {VKEY_LSHIFT, SDL_SCANCODE_LSHIFT},
    {VKEY_RSHIFT, SDL_SCANCODE_RSHIFT},
    {VKEY_LCONTROL, SDL_SCANCODE_LCTRL},
    {VKEY_RCONTROL, SDL_SCANCODE_RCTRL},
    {VKEY_LMENU, SDL_SCANCODE_LALT},
    {VKEY_RMENU, SDL_SCANCODE_RALT},
    {0xBA, SDL_SCANCODE_SEMICOLON},
    {0xBB, SDL_SCANCODE_EQUALS},
    {0xBC, SDL_SCANCODE_COMMA},
    {0xBD, SDL_SCANCODE_MINUS},
    {0xBE, SDL_SCANCODE_PERIOD},
    {0xBF, SDL_SCANCODE_SLASH},
    {0xC0, SDL_SCANCODE_GRAVE},
    {0xDB, SDL_SCANCODE_LEFTBRACKET},
    {0xDC, SDL_SCANCODE_BACKSLASH},
    {0xDD, SDL_SCANCODE_RIGHTBRACKET},
    {0xDE, SDL_SCANCODE_APOSTROPHE},
    {0xE2, SDL_SCANCODE_NONUSBACKSLASH},
};

// the keypad's keys without num lock are the navigation keys, as windows sends them
static const VirtualKeyScancode s_keypadNoNumLock[] = {
    {0x2D, SDL_SCANCODE_KP_0}, {0x23, SDL_SCANCODE_KP_1}, {0x28, SDL_SCANCODE_KP_2}, {0x22, SDL_SCANCODE_KP_3}, {0x25, SDL_SCANCODE_KP_4},      {0x0C, SDL_SCANCODE_KP_5},
    {0x27, SDL_SCANCODE_KP_6}, {0x24, SDL_SCANCODE_KP_7}, {0x26, SDL_SCANCODE_KP_8}, {0x21, SDL_SCANCODE_KP_9}, {0x2E, SDL_SCANCODE_KP_PERIOD},
};

// bit 0 of PlatGetAsyncKeyState
static bool s_pressed[256];

void PlatNoteKeyPressed(int vk)
{
    if (vk > 0 && vk < 256)
        s_pressed[vk] = true;
}

int PlatVirtualKeyToScancode(int vk)
{
    for (size_t i = 0; i < SDL_arraysize(s_keys); i++)
    {
        if (s_keys[i].vk == vk)
            return s_keys[i].scancode;
    }
    return SDL_SCANCODE_UNKNOWN;
}

int PlatScancodeToVirtualKey(int scancode)
{
    if (!(SDL_GetModState() & SDL_KMOD_NUM))
    {
        for (size_t i = 0; i < SDL_arraysize(s_keypadNoNumLock); i++)
        {
            if (s_keypadNoNumLock[i].scancode == scancode)
                return s_keypadNoNumLock[i].vk;
        }
    }
    for (size_t i = 0; i < SDL_arraysize(s_keys); i++)
    {
        if (s_keys[i].scancode == scancode)
            return s_keys[i].vk;
    }
    return 0;
}

bool PlatIsExtendedScancode(int scancode)
{
    switch (scancode)
    {
        case SDL_SCANCODE_RCTRL:
        case SDL_SCANCODE_RALT:
        case SDL_SCANCODE_INSERT:
        case SDL_SCANCODE_DELETE:
        case SDL_SCANCODE_HOME:
        case SDL_SCANCODE_END:
        case SDL_SCANCODE_PAGEUP:
        case SDL_SCANCODE_PAGEDOWN:
        case SDL_SCANCODE_LEFT:
        case SDL_SCANCODE_RIGHT:
        case SDL_SCANCODE_UP:
        case SDL_SCANCODE_DOWN:
        case SDL_SCANCODE_KP_DIVIDE:
        case SDL_SCANCODE_KP_ENTER:
        case SDL_SCANCODE_NUMLOCKCLEAR:
        case SDL_SCANCODE_LGUI:
        case SDL_SCANCODE_RGUI:
        case SDL_SCANCODE_APPLICATION:
        case SDL_SCANCODE_PRINTSCREEN:
            return true;
    }
    return false;
}

static bool IsVirtualKeyDown(int vk)
{
    const bool* keys = SDL_GetKeyboardState(NULL);
    SDL_MouseButtonFlags buttons;

    switch (vk)
    {
        case VKEY_LBUTTON:
            buttons = SDL_GetMouseState(NULL, NULL);
            return (buttons & SDL_BUTTON_LMASK) != 0;
        case VKEY_RBUTTON:
            buttons = SDL_GetMouseState(NULL, NULL);
            return (buttons & SDL_BUTTON_RMASK) != 0;
        case VKEY_MBUTTON:
            buttons = SDL_GetMouseState(NULL, NULL);
            return (buttons & SDL_BUTTON_MMASK) != 0;
        case VKEY_XBUTTON1:
            buttons = SDL_GetMouseState(NULL, NULL);
            return (buttons & SDL_BUTTON_X1MASK) != 0;
        case VKEY_XBUTTON2:
            buttons = SDL_GetMouseState(NULL, NULL);
            return (buttons & SDL_BUTTON_X2MASK) != 0;
        case VKEY_SHIFT:
            return keys[SDL_SCANCODE_LSHIFT] || keys[SDL_SCANCODE_RSHIFT];
        case VKEY_CONTROL:
            return keys[SDL_SCANCODE_LCTRL] || keys[SDL_SCANCODE_RCTRL];
        case VKEY_MENU:
            return keys[SDL_SCANCODE_LALT] || keys[SDL_SCANCODE_RALT];
    }

    for (size_t i = 0; i < SDL_arraysize(s_keys); i++)
    {
        if (s_keys[i].vk == vk && keys[s_keys[i].scancode])
            return true;
    }
    return false;
}

int16_t PlatGetAsyncKeyState(int vk)
{
    int16_t state = 0;

    // deviation: sdl's state is the window's, GetAsyncKeyState's was the whole system's
    if (IsVirtualKeyDown(vk))
        state |= (int16_t)0x8000;
    if (vk > 0 && vk < 256 && s_pressed[vk])
    {
        state |= 1;
        s_pressed[vk] = false;
    }
    return state;
}
