#pragma once

#include "../Core/_types.h"

// the menu's settings as the console's variables, kept in console.cfg. The values stay where the game reads them
class CMenuSettings
{
public:
    // console.cfg had some of them
    static bool HasLoaded();
    // cl_fps_max has a limit from console.cfg, sa-mp.cfg's isn't used then
    static bool HasFpsLimit();
    // the start's: all of them at once, after they are loaded
    static void Apply();
    // cl_language, a LANGUAGE
    static void SetLanguage(int32 language);
};
