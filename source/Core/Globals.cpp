#include "dma.h"

#include <stddef.h>

// Android's file, which PC has too: its .bss (b72940-b72960) and .data (8cd060-8cd068) sit between Game.cpp's and
// the next unit's, with Android's globals in Android's order. Under the precompiled header plain globals come out in
// reverse, and globals with an initialiser after them in the order they're defined (docs/symptoms/2026-11-20-1342-*), so
// the original's forward order is the `= 0`s'. Android has none on them; they stand for what the PC binary shows and
// neither binary can spell out. Nothing on PC reads the perf counters, gPrintStuff, gpTraceObject, the road group
// flags, gbDebugStuffInRelease, gfTommyFatness or the two gGameCracked bytes.
class CPhysical;

float gfLaRiotsLightMult = 1.0f;
bool gbBigWhiteDebugLightSwitchedOn = false;
