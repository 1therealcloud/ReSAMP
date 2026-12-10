#pragma once

#include <SDL3/SDL.h>

// Dear ImGui over the game, the in-game settings menu (GraphicsMenu.cpp's window). F11 opens and closes it, Esc and its
// window's close button close it. Open, it takes the keyboard and the mouse ahead of sa-mp's gui and the game. librw
// draws it over the finished frame, after the gamma curve, so screenshots don't have it
class CImGuiMenu
{
public:
    // once the window and the device are there; the menu stays off if it can't start
    static void Init(SDL_Window* pWindow);
    // before the device goes
    static void Shutdown();

    static bool IsOpen();
    static void SetOpen(bool bOpen);

    // an event of the pump, true if the menu took it: its key, and while it's open the keyboard's, the text's and the
    // mouse's. the window's own events go to it and on to the game
    static bool ProcessEvent(const SDL_Event& event);
    // the menu's frame, built before the game's frame is shown, which draws it
    static void Frame();
};
