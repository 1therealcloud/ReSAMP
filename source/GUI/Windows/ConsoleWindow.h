#pragma once

// the font height sampfuncs' sizes are for, they grow with the menu's font past it
static const float CONSOLE_BASE_FONT_SIZE = 13.0f;

// sampfuncs' console on imgui: the window of Core/Console.h's lines, commands and options. ` (or 2 + ` with the
// alternate key) opens and closes it, its place is in console.ini
class CConsoleWindow
{
public:
    // its place from console.ini, after CConsole::Init
    static void Init();
    // its place back, before CConsole::Shutdown
    static void Shutdown();
    // the fonts, once imgui is up
    static void InitFonts();

    static bool IsOpen();
    static void SetOpen(bool bOpen);
    // its key went down: whether it's the console's (` or 2 + `)
    static bool IsToggleKey(int scancode);

    // in imgui's frame, at the font size of the menu
    static void Draw(float fFontSize);
};
