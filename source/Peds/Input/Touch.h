#pragma once

#include "../../Core/Maths/Vector2D.h"
#include "../../Core/_types.h"

class CControllerState;
struct SDL_TouchFingerEvent;
class CRGBA;

enum eTouchLayoutScreen
{
    TOUCH_LAYOUT_ON_FOOT = 1 << 0,
    TOUCH_LAYOUT_DRIVING = 1 << 1,
};

#define TOUCH_LAYOUT_MAX_BUTTONS 32

// a button the layout's editor moves
struct TouchLayoutButton
{
    int32 entry;
    int32 screens;               // eTouchLayoutScreen
    CVector2D centre;            // on a 640 x 448 screen
    float fSize;
};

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
    static bool IsUsed();                                                                     // not a pad or a keyboard
    static bool CameraFollows();                                                              // the camera turns behind the player when no finger turns it
    static bool IsLooking();                                                                  // a finger does
    static bool IsJetpackHovering();                                                          // by both pedals or a still finger
    static bool GetCameraZoom(int32& zoom);                                                   // two fingers on the screen change it, 1 to 3
    static void PadUsed();                                                                    // the buttons go away until the next touch

    static void BeforeRender();
    static void Draw();

    // the mobile game's places of them, in the screen's pixels
    static void GetRadarPlace(CVector2D& centre, float& fRadius);
    static void GetPlayerInfoPlace(CVector2D& centre, CVector2D& halfSize);            // the health, the money and the weapon

    static int32 GetLayout(TouchLayoutButton* aButtons, bool bDefault);            // the buttons the controls have now, returns their number
    static void SetLayout(const TouchLayoutButton* aButtons, int32 count);
    static void GetLayoutPlace(const TouchLayoutButton& button, CVector2D& centre, float& fRadius);
    static void DrawLayoutButton(const TouchLayoutButton& button, const CRGBA& colour);

    static int32 GetChatLeft();               // pixels the chat moves right, past the radar
    static int32 GetButtonsLeft();            // the left edge of the buttons on the right
};
