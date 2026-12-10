// The EXTRA GRAPHICS SETTINGS screens (SCR_EXTRA_GRAPHICS and SCR_EXTRA_GRAPHICS_MORE in aScreens), under the mod loader's "Mod Configuration" on
// the options screen. The frontend draws and runs it as its own; this has its texts and does its entries, each a
// MENUOPT_EXTRA_OPTION that steps through a CExtraSettings setting's values. Another one is a setting in
// ExtraSettings, a line of aOptions in the .cpp and an entry of the screen
#pragma once

#include "../Core/dma.h"

class CExtraGraphicsMenu
{
public:
    // the EG_ keys' texts, NULL for another key
    static char* GetText(const char* pKey);

    // what an entry shows on its right, NULL for none
    static char* GetOptionValue(int8 screen, int32 option);
    // an entry whose setting the device hasn't: drawn dim, it doesn't change
    static bool IsOptionLocked(int8 screen, int32 option);
    // the helper text's key for the entry, NULL for none
    static char* GetHelperKey(int8 screen, int32 option);
    // entering the entry (LeftRight 0) or left and right on it
    static void ProcessOption(int8 screen, int32 option, int8 LeftRight);
};
