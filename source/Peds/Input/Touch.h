#pragma once

#include "../../Core/_types.h"

class CControllerState;
struct SDL_TouchFingerEvent;

// the touch screen's buttons and sticks, placed, drawn and working as the mobile game's. They press the pad's actions, so the
// game and the server see a common pad
class CTouchInterface
{
public:
    static void Initialise();            // with the hud
    static void Shutdown();
    static bool IsEnabled();            // cl_touch at the start: the radar and the chat make room for the buttons

    static void FingerEvent(const SDL_TouchFingerEvent& finger);
    static bool TakesFingers();            // false while a cursor or a menu is up, sdl's mouse of the first finger is for them

    static void Update();                                                                     // before the pads: the camera's movement goes with the mouse's
    static bool GetActions(const bool*& pActions, float& fStickX, float& fStickY);            // false if nothing is touched
    static void PadUsed();                                                                    // the buttons go away until the next touch

    static void BeforeRender();
    static void Draw();

    static int32 GetChatLeft();            // pixels the chat moves right, past the radar
};
