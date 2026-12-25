// what a frame draws, in the order App/Frame.cpp calls it
#pragma once

#include "../../Core/_types.h"

// the settings for the low level renderer
void UpdateRenderSettings();
// the world's state for the low level renderer, after it's processed
void UpdateRenderEnv();

bool DoRWStuffStartOfFrame(int16 TopRed, int16 TopGreen, int16 TopBlue, int16 BottomRed, int16 BottomGreen, int16 BottomBlue, int16 alpha);
// with the sky
bool DoRWStuffStartOfFrame_Horizon(int16 TopRed, int16 TopGreen, int16 TopBlue, int16 BottomRed, int16 BottomGreen, int16 BottomBlue, int16 alpha);
// bOnWorker: its peds and vehicles are left for a worker, which draws them from RenderWeaponPeds on
void RenderScene(bool bOnWorker = false);
void RenderWeaponPeds();
// the jobs that draw the scene's parts, and which one this thread is in, 0 also for the main one
#define NUM_SCENE_PART_JOBS 2
int32 GetScenePartJob();
// the radar where a worker has built it, false where it hasn't
bool PutRadarPart();
// before what the worker's draws read is changed, or drawn with their state
void WaitForSceneParts();
void RenderEffects();
void Render2dStuff();
void drawMenu();
void DoFade();
void Render2dStuffAfterFade();
