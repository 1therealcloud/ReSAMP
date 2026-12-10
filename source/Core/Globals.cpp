#include "dma.h"

#include <stddef.h>

// nothing reads the perf counters, gPrintStuff, gpTraceObject, the road group flags, gbDebugStuffInRelease,
// gfTommyFatness or the two gGameCracked bytes
class CPhysical;

float gfLaRiotsLightMult = 1.0f;
bool gbBigWhiteDebugLightSwitchedOn = false;
