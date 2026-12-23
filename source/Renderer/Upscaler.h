// amd fsr over the scene (librw's vkupscale.cpp): the world drawn smaller with its motion vectors, upscaled before the
// post effects, the hud at the display's size
#pragma once

#ifdef USE_AMD_FSR
#include "../Core/_types.h"

// the settings' upscaling is on and the device can
bool UpscalerIsOn();
// before MotionVectorsUpdate, before the scene's camera is cleared
void UpscalerUpdate();
// after the opaque scene, what's drawn after is reactive
void UpscalerSceneOpaque();
// after the motion vectors' resolve, before the post effects
void UpscalerUpscale();
// before the hud: what's drawn after is kept out of frame generation's frames
void UpscalerHudless();

// EXTRA_SETTING_FSR_VERSION's values: 0 the newest, then the dll's and the driver's
int32 UpscalerGetNumVersions();
const char* UpscalerGetVersionName(int32 value);
#endif
