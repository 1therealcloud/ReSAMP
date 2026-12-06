// script-style text and sprite drawing for native brains. Coordinates are the scripts' 640x448 screen
#pragma once

#include "../Renderer/color.h"

struct intro_text_line;

class CScriptDraw
{
public:
    // print_help, print_help_forever and clear_help
    // print_now and print_big
    static void PrintNow(const char* pKey, int Time, int Flag = 1);

    // the next text line's style, as set_text_scale, set_text_colour and the like set it. Reset each frame
    static intro_text_line& TextStyle();

    // draw_sprite, draw_rect: centre and size
    static void Sprite(int Slot, float CentreX, float CentreY, float Width, float Height, CRGBA Colour);
};
