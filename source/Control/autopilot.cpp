#include "autopilot.h"

#include "../Core/Timer.h"
#include "../Maths/Maths.h"
#include "curves.h"
#include "pathfind.h"
// for LANE_WIDTH, in the place of Android's LANEWIDTH (below)
#include "carctrl.h"

// ModifySpeed's lane offsets use carctrl.h's LANE_WIDTH: libGTASA's columns give them a 10-character name (their `*`
// at column 35), the length of LANE_WIDTH, the same 5.4f (was Android's LANEWIDTH)
