// motion vectors of the scene's camera (librw's vkmotion), for a temporal upscaler: what moved itself since the last
// frame draws its own, the rest moved with the camera over the depth. off unless wanted or debugged
#pragma once

// only for the upscaler, with amd fsr
#ifdef USE_AMD_FSR

// the upscaler's, from the next frame
void MotionVectorsSetWanted(bool bWanted);
// drawn over the scene before the 2d (the console's mvdebug): red and green the motion along x and y, blue an object's own
void MotionVectorsSetDebug(bool bDebug);
bool MotionVectorsGetDebug();
// before the scene's camera is cleared
void MotionVectorsUpdate();
// after the scene, before the post effects
void MotionVectorsResolve();
// after the post effects, before the 2d
void MotionVectorsRenderDebug();
#endif
