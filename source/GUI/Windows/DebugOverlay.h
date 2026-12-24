#pragma once

// sampfuncs' fps counter in the corner and debug lines: frame times, memory, pools, culling. The console's fps and debug
// options show them
class CDebugOverlay
{
public:
    // its commands, after CConsole::Init
    static void Init();
    // the font, once imgui is up
    static void InitFonts();

    static bool IsVisible();
    // each frame the menu's run for the console or the overlay, before Draw: whether the overlay's to be drawn again
    static bool Update();
    // in imgui's frame, at the font size of the menu
    static void Draw(float fFontSize);
};
