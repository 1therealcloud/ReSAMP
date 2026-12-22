// the keyboard's and the mouse buttons' state by windows virtual-key code, kept from sdl's events
#include "keyboard.h"

#include <SDL3/SDL.h>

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

// bit 0 of AsyncKeyState
static bool s_pressed[256];
// EmulateVirtualKey's
static bool s_emulated[256];
// SetInputBlocked's
static bool s_keysBlocked;
static bool s_mouseButtonsBlocked;

void NoteKeyPressed(int vk)
{
    if (vk > 0 && vk < 256)
        s_pressed[vk] = true;
}

int ScancodeToVirtualKey(int scancode)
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

bool IsExtendedScancode(int scancode)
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

    if (vk > 0 && vk < 256 && s_emulated[vk])
        return true;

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
#if defined(PLATFORM_MACOS)
            // cmd+c and cmd+v
            if (keys[SDL_SCANCODE_LGUI] || keys[SDL_SCANCODE_RGUI])
                return true;
#endif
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

static bool IsMouseButton(int vk)
{
    return vk == VKEY_LBUTTON || vk == VKEY_RBUTTON || vk == VKEY_MBUTTON || vk == VKEY_XBUTTON1 || vk == VKEY_XBUTTON2;
}

bool IsKeyDown(int vk)
{
    if (IsMouseButton(vk) ? s_mouseButtonsBlocked : s_keysBlocked)
        return false;
    return IsVirtualKeyDown(vk);
}

void GetKeysDown(bool down[256])
{
    // optimisation: one pass over the table, not one per code
    const bool* keys = SDL_GetKeyboardState(NULL);
    SDL_memset(down, 0, 256 * sizeof(bool));
    for (size_t i = 0; i < SDL_arraysize(s_keys); i++)
    {
        if (keys[s_keys[i].scancode])
            down[s_keys[i].vk] = true;
    }
    SDL_MouseButtonFlags buttons = SDL_GetMouseState(NULL, NULL);
    down[VKEY_LBUTTON] = (buttons & SDL_BUTTON_LMASK) != 0;
    down[VKEY_RBUTTON] = (buttons & SDL_BUTTON_RMASK) != 0;
    down[VKEY_MBUTTON] = (buttons & SDL_BUTTON_MMASK) != 0;
    down[VKEY_XBUTTON1] = (buttons & SDL_BUTTON_X1MASK) != 0;
    down[VKEY_XBUTTON2] = (buttons & SDL_BUTTON_X2MASK) != 0;
    for (int vk = 1; vk < 256; vk++)
    {
        if (IsMouseButton(vk) ? s_mouseButtonsBlocked : s_keysBlocked)
            down[vk] = false;
        else if (s_emulated[vk])
            down[vk] = true;
    }
    down[0] = false;
}

void EmulateVirtualKey(int vk, bool down)
{
    if (vk <= 0 || vk >= 256)
        return;
    if (down && !s_emulated[vk])
        s_pressed[vk] = true;
    s_emulated[vk] = down;

    // the generic modifiers as their left keys
    int key = vk == VKEY_SHIFT ? VKEY_LSHIFT : vk == VKEY_CONTROL ? VKEY_LCONTROL : vk == VKEY_MENU ? VKEY_LMENU : vk;
    SDL_Scancode scancode = SDL_SCANCODE_UNKNOWN;
    for (size_t i = 0; i < SDL_arraysize(s_keys); i++)
    {
        if (s_keys[i].vk == key)
        {
            scancode = s_keys[i].scancode;
            break;
        }
    }
    if (scancode == SDL_SCANCODE_UNKNOWN)
        return;
    SDL_Window* window = SDL_GetKeyboardFocus();
    SDL_Event event;
    SDL_zero(event);
    event.type = down ? SDL_EVENT_KEY_DOWN : SDL_EVENT_KEY_UP;
    event.key.timestamp = SDL_GetTicksNS();
    event.key.windowID = window ? SDL_GetWindowID(window) : 0;
    event.key.scancode = scancode;
    event.key.mod = SDL_GetModState();
    event.key.key = SDL_GetKeyFromScancode(scancode, event.key.mod, false);
    event.key.down = down;
    SDL_PushEvent(&event);
}

void SetInputBlocked(bool keys, bool mouseButtons)
{
    // nothing pressed before a change carries over
    if (keys != s_keysBlocked || mouseButtons != s_mouseButtonsBlocked)
    {
        for (int vk = 0; vk < (int)SDL_arraysize(s_pressed); vk++)
        {
            if (IsMouseButton(vk) ? mouseButtons != s_mouseButtonsBlocked : keys != s_keysBlocked)
                s_pressed[vk] = false;
        }
    }
    s_keysBlocked = keys;
    s_mouseButtonsBlocked = mouseButtons;
}

int16_t AsyncKeyState(int vk)
{
    int16_t state = 0;

    if (IsMouseButton(vk) ? s_mouseButtonsBlocked : s_keysBlocked)
        return 0;

    // sdl's state is the window's, GetAsyncKeyState's was the whole system's
    if (IsVirtualKeyDown(vk))
        state |= (int16_t)0x8000;
    if (vk > 0 && vk < 256 && s_pressed[vk])
    {
        state |= 1;
        s_pressed[vk] = false;
    }
    return state;
}
