// the input natives: the keys and the wheel as the window's messages left them, and the messages' event
#include "../../Core/Camera.h"
#include "../../Core/Pad.h"
#include "../../Core/Timer.h"
#include "../../GUI/DXUT/guibase.h"
#include "../../Maths/Matrix.h"
#include "../../Renderer/Sprite.h"
#include "../../Text/charset.h"
#include "../../skeleton/skeleton.h"
#include "../../app/app.h"
#include "../../app/keyboard.h"
#include "../../platform/platform.h"
#include "../../platform/wintypes.h"
#include "LuaNatives.h"
#include "MoonLoader.h"

#include <SDL3/SDL.h>

#include <string.h>

#include <string>

#ifdef _WIN32
#include <shlobj.h>
#endif

// the game's 640x448 screen the scripts' game coordinates are in
#define GAME_SCREEN_WIDTH 640.0f
#define GAME_SCREEN_HEIGHT 448.0f

// one state for every script: down, pressed and released by virtual key. A press or release is 1 until a script
// reads it, 2 for the rest of that frame, then gone
struct SKeyState
{
    uint8 down;
    uint8 pressed;
    uint8 released;
};

static SKeyState ms_keys[256];
static int16 ms_wheelDelta;
static uint32 ms_wheelTime;
static bool ms_bWheelRead;
// consumeWindowMessage's, for the message being dispatched
static bool ms_bConsumeGame;
static bool ms_bConsumeScripts;

static void SetKey(int vk, bool bDown)
{
    SKeyState& key = ms_keys[vk & 0xff];
    if (bDown)
    {
        if (!key.down)
            key.pressed = 1;
        key.released = 0;
        key.down = 1;
    }
    else
    {
        if (key.down)
            key.released = 1;
        key.down = 0;
        key.pressed = 0;
    }
}

static void InputMessage(uint32 message, uintptr_t wparam, intptr_t lparam)
{
    switch (message)
    {
        case WM_KEYDOWN:
        case WM_SYSKEYDOWN:
        case WM_KEYUP:
        case WM_SYSKEYUP:
        {
            bool bDown = message == WM_KEYDOWN || message == WM_SYSKEYDOWN;
            int vk = (int)wparam;
            // the side's key and the generic one
            bool bExtended = (lparam & (1 << 24)) != 0;
            if (vk == VK_SHIFT)
                SetKey(((lparam >> 16) & 0xff) == 0x36 ? VK_RSHIFT : VK_LSHIFT, bDown);
            else if (vk == VK_CONTROL)
                SetKey(bExtended ? VK_RCONTROL : VK_LCONTROL, bDown);
            else if (vk == VK_MENU)
                SetKey(bExtended ? VK_RMENU : VK_LMENU, bDown);
            SetKey(vk, bDown);
            break;
        }
        case WM_LBUTTONDOWN:
        case WM_LBUTTONUP:
        case WM_LBUTTONDBLCLK:
            SetKey(VK_LBUTTON, message != WM_LBUTTONUP);
            break;
        case WM_RBUTTONDOWN:
        case WM_RBUTTONUP:
        case WM_RBUTTONDBLCLK:
            SetKey(VK_RBUTTON, message != WM_RBUTTONUP);
            break;
        case WM_MBUTTONDOWN:
        case WM_MBUTTONUP:
        case WM_MBUTTONDBLCLK:
            SetKey(VK_MBUTTON, message != WM_MBUTTONUP);
            break;
        case WM_XBUTTONDOWN:
        case WM_XBUTTONUP:
        case WM_XBUTTONDBLCLK:
            SetKey(HIWORD(wparam) == XBUTTON1 ? VK_XBUTTON1 : VK_XBUTTON2, message != WM_XBUTTONUP);
            break;
        case WM_MOUSEWHEEL:
        {
            // the turns close together add up
            uint32 time = (uint32)SDL_GetTicks();
            ms_wheelDelta = (int16)HIWORD(wparam) + (time - ms_wheelTime <= 100 ? ms_wheelDelta : 0);
            ms_wheelTime = time;
            break;
        }
    }
}

static int PushWindowMessage(lua_State* L, void* user)
{
    const uintptr_t* message = (const uintptr_t*)user;
    lua_pushnumber(L, (lua_Number)message[0]);
    lua_pushnumber(L, (lua_Number)message[1]);
    lua_pushnumber(L, (lua_Number)(intptr_t)message[2]);
    return 3;
}

bool CMoonLoader::WindowMessage(uint32_t message, uintptr_t wparam, intptr_t lparam)
{
    // what was held when the focus went is let go, consumed or not
    if (message == WM_KILLFOCUS)
        memset(ms_keys, 0, sizeof(ms_keys));
    ms_bConsumeGame = false;
    ms_bConsumeScripts = false;
    uintptr_t args[3] = {message, wparam, (uintptr_t)lparam};
    // consuming doesn't stop it, every script sees it
    DispatchEvent("onWindowMessage", PushWindowMessage, args);
    if (!ms_bConsumeScripts)
        InputMessage(message, wparam, lparam);
    return ms_bConsumeGame;
}

void InputEndFrame()
{
    if (ms_bWheelRead)
    {
        ms_bWheelRead = false;
        ms_wheelDelta = 0;
        ms_wheelTime = (uint32)SDL_GetTicks();
    }
    for (SKeyState& key : ms_keys)
    {
        if (key.pressed == 2)
            key.pressed = 0;
        if (key.released == 2)
            key.released = 0;
    }
}

static SKeyState& CheckKey(lua_State* L)
{
    return ms_keys[luaL_checkinteger(L, 1) & 0xff];
}

// a press or release read is kept for the other scripts' this frame
static bool ReadFlag(uint8& flag)
{
    if (flag == 1)
        flag = 2;
    return flag != 0;
}

static int isKeyDown(lua_State* L)
{
    lua_pushboolean(L, CheckKey(L).down);
    return 1;
}

static int wasKeyPressed(lua_State* L)
{
    lua_pushboolean(L, ReadFlag(CheckKey(L).pressed));
    return 1;
}

static int wasKeyReleased(lua_State* L)
{
    lua_pushboolean(L, ReadFlag(CheckKey(L).released));
    return 1;
}

static int getMousewheelDelta(lua_State* L)
{
    ms_bWheelRead = true;
    int16 delta = (uint32)SDL_GetTicks() - ms_wheelTime <= 100 ? ms_wheelDelta : 0;
    lua_pushinteger(L, delta / WHEEL_DELTA);
    return 1;
}

static int consumeWindowMessage(lua_State* L)
{
    ms_bConsumeGame = lua_isnoneornil(L, 1) || lua_toboolean(L, 1);
    ms_bConsumeScripts = lua_isnoneornil(L, 2) || lua_toboolean(L, 2);
    return 0;
}

// SendInput's: the key goes through the window's events as a real one would
static int VirtualKeyToScancode(int vk)
{
    switch (vk)
    {
        case VK_LSHIFT:
        case VK_SHIFT:
            return SDL_SCANCODE_LSHIFT;
        case VK_RSHIFT:
            return SDL_SCANCODE_RSHIFT;
        case VK_LCONTROL:
        case VK_CONTROL:
            return SDL_SCANCODE_LCTRL;
        case VK_RCONTROL:
            return SDL_SCANCODE_RCTRL;
        case VK_LMENU:
        case VK_MENU:
            return SDL_SCANCODE_LALT;
        case VK_RMENU:
            return SDL_SCANCODE_RALT;
    }
    for (int scancode = 1; scancode < SDL_SCANCODE_COUNT; scancode++)
        if (ScancodeToVirtualKey(scancode) == vk)
            return scancode;
    return SDL_SCANCODE_UNKNOWN;
}

static void InjectVirtualKey(int vk, bool bDown)
{
    SDL_Event event;
    SDL_zero(event);
    uint8 button = 0;
    switch (vk)
    {
        case VK_LBUTTON:
            button = SDL_BUTTON_LEFT;
            break;
        case VK_RBUTTON:
            button = SDL_BUTTON_RIGHT;
            break;
        case VK_MBUTTON:
            button = SDL_BUTTON_MIDDLE;
            break;
        case VK_XBUTTON1:
            button = SDL_BUTTON_X1;
            break;
        case VK_XBUTTON2:
            button = SDL_BUTTON_X2;
            break;
    }
    if (button)
    {
        float x, y;
        SDL_GetMouseState(&x, &y);
        event.type = bDown ? SDL_EVENT_MOUSE_BUTTON_DOWN : SDL_EVENT_MOUSE_BUTTON_UP;
        event.button.windowID = SDL_GetWindowID(gWindow);
        event.button.button = button;
        event.button.down = bDown;
        event.button.clicks = 1;
        event.button.x = x;
        event.button.y = y;
        SDL_PushEvent(&event);
        return;
    }

    int scancode = VirtualKeyToScancode(vk);
    if (scancode == SDL_SCANCODE_UNKNOWN)
        return;
    event.type = bDown ? SDL_EVENT_KEY_DOWN : SDL_EVENT_KEY_UP;
    event.key.windowID = SDL_GetWindowID(gWindow);
    event.key.scancode = (SDL_Scancode)scancode;
    event.key.key = SDL_GetKeyFromScancode((SDL_Scancode)scancode, SDL_KMOD_NONE, false);
    event.key.mod = SDL_GetModState();
    event.key.down = bDown;
    SDL_PushEvent(&event);
}

static int setVirtualKeyDown(lua_State* L)
{
    InjectVirtualKey((int)(luaL_checkinteger(L, 1) & 0xff), lua_toboolean(L, 2) != 0);
    return 0;
}

// VkKeyScan's key of a character: the letters' and digits' own, the rest the layout's
static int setCharKeyDown(lua_State* L)
{
    int ch = (int)luaL_checkinteger(L, 1) & 0xff;
    int vk = 0;
    if (ch >= 'a' && ch <= 'z')
        vk = ch - 'a' + 'A';
    else if ((ch >= 'A' && ch <= 'Z') || (ch >= '0' && ch <= '9'))
        vk = ch;
    else
    {
        SDL_Scancode scancode = SDL_GetScancodeFromKey((SDL_Keycode)ch, NULL);
        vk = scancode != SDL_SCANCODE_UNKNOWN ? ScancodeToVirtualKey(scancode) : 0;
    }
    if (vk)
        InjectVirtualKey(vk, lua_toboolean(L, 2) != 0);
    return 0;
}

// the pad's state by its fields' order: 0 the left stick's x ... 23 the radio's track skip
static int setGameKeyState(lua_State* L)
{
    lua_Integer key = luaL_checkinteger(L, 1) & 0xff;
    int16 state = (int16)luaL_checkinteger(L, 2);
    if (key < (lua_Integer)(sizeof(CControllerState) / sizeof(int16)))
        ((int16*)&CPad::GetPad(0)->NewState)[key] = state;
    return 0;
}

// ---- the cursor and the controls ----

static bool ms_bControlLocked;

static void LockControl(bool bLock)
{
    ms_bControlLocked = bLock;
    if (!bLock)
        CPad::GetPad(0)->DisablePlayerControls &= ~DISABLE_CONTROLS_MOONLOADER;
}

// kept every frame, past whatever clears the pad's
void InputProcess()
{
    if (ms_bControlLocked)
        CPad::GetPad(0)->DisablePlayerControls |= DISABLE_CONTROLS_MOONLOADER;
}

static int getCursorPos(lua_State* L)
{
    POINT point;
    GuiGetCursorPos(&point);
    lua_pushinteger(L, point.x);
    lua_pushinteger(L, point.y);
    return 2;
}

// sa-mp's cursor: the camera stops, the controls too with lockControls
static int showCursor(lua_State* L)
{
    bool bShow = lua_toboolean(L, 1) != 0;
    bool bLock = lua_toboolean(L, 2) != 0;
    GuiSetCursorMode(bShow ? (bLock ? 2 : 3) : 0, true);
    if (bShow && bLock)
        LockControl(true);
    else if (!bShow)
        LockControl(false);
    return 0;
}

static int isCursorActive(lua_State* L)
{
    lua_pushboolean(L, GuiGetCursorMode() != 0);
    return 1;
}

static int lockPlayerControl(lua_State* L)
{
    LockControl(lua_toboolean(L, 1) != 0);
    return 0;
}

static int isPlayerControlLocked(lua_State* L)
{
    lua_pushboolean(L, ms_bControlLocked);
    return 1;
}

// ---- the screen ----

static int getScreenResolution(lua_State* L)
{
    lua_pushinteger(L, RsGlobal.screenWidth);
    lua_pushinteger(L, RsGlobal.screenHeight);
    return 2;
}

static int convert3DCoordsToScreen(lua_State* L)
{
    rw::V3d world = {(float)luaL_checknumber(L, 1), (float)luaL_checknumber(L, 2), (float)luaL_checknumber(L, 3)};
    rw::V3d screen;
    float w, h;
    CSprite::CalcScreenCoors(world, &screen, &w, &h, false, false);
    lua_pushnumber(L, screen.x);
    lua_pushnumber(L, screen.y);
    return 2;
}

static int convert3DCoordsToScreenEx(lua_State* L)
{
    rw::V3d world = {(float)luaL_checknumber(L, 1), (float)luaL_checknumber(L, 2), (float)luaL_checknumber(L, 3)};
    bool bCheckMin = lua_toboolean(L, 4) != 0;
    bool bCheckMax = lua_toboolean(L, 5) != 0;
    rw::V3d screen;
    float w, h;
    bool bResult = CSprite::CalcScreenCoors(world, &screen, &w, &h, bCheckMax, bCheckMin);
    lua_pushboolean(L, bResult);
    lua_pushnumber(L, screen.x);
    lua_pushnumber(L, screen.y);
    lua_pushnumber(L, screen.z);
    lua_pushnumber(L, w);
    lua_pushnumber(L, h);
    return 6;
}

// CalcScreenCoors' way back: the view space point at depth on the screen's spot, into the world
static int convertScreenCoordsToWorld3D(lua_State* L)
{
    float x = (float)luaL_checknumber(L, 1);
    float y = (float)luaL_checknumber(L, 2);
    float depth = (float)luaL_checknumber(L, 3);
    CVector view(x / RsGlobal.screenWidth * depth, y / RsGlobal.screenHeight * depth, depth);
    CVector world = Invert(TheCamera.GetViewMatrix()) * view;
    lua_pushnumber(L, world.x);
    lua_pushnumber(L, world.y);
    lua_pushnumber(L, world.z);
    return 3;
}

static int convertWindowScreenCoordsToGameScreenCoords(lua_State* L)
{
    lua_pushnumber(L, luaL_checknumber(L, 1) / RsGlobal.screenWidth * GAME_SCREEN_WIDTH);
    lua_pushnumber(L, luaL_checknumber(L, 2) / RsGlobal.screenHeight * GAME_SCREEN_HEIGHT);
    return 2;
}

static int convertGameScreenCoordsToWindowScreenCoords(lua_State* L)
{
    lua_pushnumber(L, luaL_checknumber(L, 1) / GAME_SCREEN_WIDTH * RsGlobal.screenWidth);
    lua_pushnumber(L, luaL_checknumber(L, 2) / GAME_SCREEN_HEIGHT * RsGlobal.screenHeight);
    return 2;
}

// ---- the window and the system ----

static int setClipboardText(lua_State* L)
{
    const char* text = luaL_checkstring(L, 1);
    std::string utf8(strlen(text) * UTF8_MAX_CHAR + 1, '\0');
    ServerToUtf8(text, &utf8[0], utf8.size());
    lua_pushboolean(L, SDL_SetClipboardText(utf8.c_str()));
    return 1;
}

static int getClipboardText(lua_State* L)
{
    char* utf8 = SDL_GetClipboardText();
    if (!utf8)
    {
        lua_pushliteral(L, "");
        return 1;
    }
    std::string text(strlen(utf8) + 1, '\0');
    Utf8ToServer(utf8, &text[0], text.size());
    SDL_free(utf8);
    lua_pushstring(L, text.c_str());
    return 1;
}

static int isGameWindowForeground(lua_State* L)
{
    lua_pushboolean(L, gWindow && (SDL_GetWindowFlags(gWindow) & SDL_WINDOW_INPUT_FOCUS) != 0);
    return 1;
}

// 1.0 us
static int getGameVersion(lua_State* L)
{
    lua_pushinteger(L, 1);
    lua_pushinteger(L, 0);
    lua_pushinteger(L, 0);
    lua_pushinteger(L, 0);
    lua_pushinteger(L, 1);
    lua_pushinteger(L, 0);
    lua_pushboolean(L, false);
    lua_pushboolean(L, false);
    return 8;
}

static int isGameVersionOriginal(lua_State* L)
{
    lua_pushboolean(L, true);
    return 1;
}

static int getTimeStepValue(lua_State* L)
{
    lua_pushnumber(L, CTimer::ms_fTimeStep);
    return 1;
}

// SHGetFolderPath's, the system's charset
static int getFolderPath(lua_State* L)
{
    int csidl = (int)luaL_checkinteger(L, 1);
#ifdef _WIN32
    char path[MAX_PATH];
    if (FAILED(SHGetFolderPathA(NULL, csidl, NULL, SHGFP_TYPE_CURRENT, path)))
        return 0;
    lua_pushstring(L, path);
    return 1;
#else
    SDL_Folder folder;
    switch (csidl)
    {
        case 0x05: // CSIDL_PERSONAL
            folder = SDL_FOLDER_DOCUMENTS;
            break;
        case 0x10: // CSIDL_DESKTOPDIRECTORY
        case 0x00: // CSIDL_DESKTOP
            folder = SDL_FOLDER_DESKTOP;
            break;
        case 0x0d: // CSIDL_MYMUSIC
            folder = SDL_FOLDER_MUSIC;
            break;
        case 0x27: // CSIDL_MYPICTURES
            folder = SDL_FOLDER_PICTURES;
            break;
        case 0x0e: // CSIDL_MYVIDEO
            folder = SDL_FOLDER_VIDEOS;
            break;
        case 0x28: // CSIDL_PROFILE
            folder = SDL_FOLDER_HOME;
            break;
        default:
            return 0;
    }
    const char* path = SDL_GetUserFolder(folder);
    if (!path)
        return 0;
    std::string result = path;
    while (result.size() > 1 && result.back() == '/')
        result.pop_back();
    lua_pushstring(L, result.c_str());
    return 1;
#endif
}

void RegisterInputNatives(lua_State* L)
{
    static const luaL_Reg natives[] = {
        {"isKeyDown", isKeyDown},
        {"isKeyJustPressed", wasKeyPressed},
        {"wasKeyPressed", wasKeyPressed},
        {"wasKeyReleased", wasKeyReleased},
        {"getMousewheelDelta", getMousewheelDelta},
        {"consumeWindowMessage", consumeWindowMessage},
        {"setVirtualKeyDown", setVirtualKeyDown},
        {"setCharKeyDown", setCharKeyDown},
        {"setGameKeyState", setGameKeyState},
        {"getCursorPos", getCursorPos},
        {"showCursor", showCursor},
        {"isCursorActive", isCursorActive},
        {"lockPlayerControl", lockPlayerControl},
        {"isPlayerControlLocked", isPlayerControlLocked},
        {"getScreenResolution", getScreenResolution},
        {"convert3DCoordsToScreen", convert3DCoordsToScreen},
        {"convert3DCoordsToScreenEx", convert3DCoordsToScreenEx},
        {"convertScreenCoordsToWorld3D", convertScreenCoordsToWorld3D},
        {"convertWindowScreenCoordsToGameScreenCoords", convertWindowScreenCoordsToGameScreenCoords},
        {"convertGameScreenCoordsToWindowScreenCoords", convertGameScreenCoordsToWindowScreenCoords},
        {"setClipboardText", setClipboardText},
        {"getClipboardText", getClipboardText},
        {"isGameWindowForeground", isGameWindowForeground},
        {"getGameVersion", getGameVersion},
        {"isGameVersionOriginal", isGameVersionOriginal},
        {"getTimeStepValue", getTimeStepValue},
        {"getFolderPath", getFolderPath},
    };
    for (const luaL_Reg& reg : natives)
    {
        lua_pushcfunction(L, reg.func);
        lua_setglobal(L, reg.name);
    }
}
