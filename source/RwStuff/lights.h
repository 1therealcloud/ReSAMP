// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"


extern rw::Light* pAmbient;
extern rw::Light* pDirect;
extern rw::Light* pExtraDirectionals[6];
extern rw::RGBAf AmbientLightColourForFrame;
extern rw::RGBAf AmbientLightColourForFrame_PedsCarsAndObjects;
extern rw::RGBAf DirectionalLightColourForFrame;

void SetLightsWithTimeOfDayColour(rw::World* world);
void LightsEnable(rw::bool32 enable);
rw::World* LightsDestroy(rw::World* world);
void WorldReplaceNormalLightsWithScorched(rw::World* world, float Darkness);
void WorldReplaceScorchedLightsWithNormal(rw::World* world);
void AddAnExtraDirectionalLight(rw::World* world, float DirX, float DirY, float DirZ, float R, float G, float B);
void RemoveExtraDirectionalLights(rw::World* world);
void SetAmbientAndDirectionalColours(float Mult);
void SetFlashyColours(float Mult);
void SetFlashyColours_Mild(float Mult);
void SetBrightMarkerColours(float Mult);
void ReSetAmbientAndDirectionalColours();
void DeActivateDirectional();
void ActivateDirectional();
void SetAmbientColoursToIndicateRoadGroup(int32 Number);
void SetFullAmbient();
void SetAmbientColours();
void SetAmbientColours(rw::RGBAf* pRgba);
void SetDirectionalColours(rw::RGBAf* pRgba);
void SetLightColoursForPedsCarsAndObjects(float Mult);
void SetLightsForInfraredVisionHeatObjects();
void StoreAndSetLightsForInfraredVisionHeatObjects();
void RestoreLightsForInfraredVisionHeatObjects();
void SetLightsForInfraredVisionDefaultObjects();
void SetLightsForNightVision();
