#pragma once

// the font height sampfuncs' sizes are for, they grow with the menu's font past it
static const float CONSOLE_BASE_FONT_SIZE = 13.0f;

// sampfuncs' console on imgui: the window of Core/Console.h's lines, commands and options. toggleconsole opens and closes it, its
// place is in the con_ variables
class CConsoleWindow
{
public:
    // after CConsole::Init
    static void Init();
    // its place back, before CConsole::Shutdown
    static void Shutdown();
    // the fonts, once imgui is up
    static void InitFonts();

    static bool IsOpen();
    static void SetOpen(bool bOpen);

    // in imgui's frame, at the font size of the menu
    static void Draw(float fFontSize);
};
