// Frame.cpp's functions and globals that other units use
#pragma once

#include "../Core/_types.h"

extern "C" uint8 g_bUsingAnimViewer;
extern char version_name[64];

bool DoRWStuffStartOfFrame(int16 TopRed, int16 TopGreen, int16 TopBlue, int16 BottomRed, int16 BottomGreen, int16 BottomBlue, int16 alpha);
void DoRWStuffEndOfFrame();
// the title, drawn once and left on the window while the game loads
void LoadingScreen();
void RenderScene();
void InitialiseGame();

// the last game frame's phases, in nanoseconds
struct FrameTimings
{
    uint64 update;  // the world and the audio
    uint64 scene;   // the render lists and the 3d
    uint64 ui;      // the menu, the fade and the gui
    uint64 net;     // sa-mp's frame
    uint64 present; // the rest of the frame's end
};
const FrameTimings& GetFrameTimings();
