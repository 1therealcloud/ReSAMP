#pragma once

#include "../Core/_types.h"

class CVector2D;

// the mobile game's pause menu for a touch screen: a wheel of pictures over the map, and the settings' lists. It has what
// sa-mp needs, no saves, stats or briefs. The pc's stays for the rest, and for a game without the mobile's pictures
class CMobileMenu
{
public:
    static bool Open();            // instead of the pc menu's textures, false if it's the pc's turn
    static void Close();
    static bool IsOpen();

    static void FingerEvent(uint64 id, int32 type, const CVector2D& pos);            // an SDL_EVENT_FINGER_*, in pixels
    static void Process();
    static void Draw();
};
