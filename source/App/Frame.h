// Frame.cpp's functions and globals that other units use
#pragma once

#include "../Core/_types.h"

// ends the drawing and presents it
void DoRWStuffEndOfFrame();
void InitialiseGame();

// the last game frame's phases, in nanoseconds
struct FrameTimings
{
    uint64 update;  // the world and the audio, without net
    uint64 build;   // all that the frame draws put in its list
    uint64 draw;    // the list drawn
    uint64 net;     // sa-mp's frame
    uint64 present; // the frame's end
};
const FrameTimings& GetFrameTimings();
