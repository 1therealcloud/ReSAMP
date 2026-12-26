// StencilShadows.cpp's functions that other units call
#pragma once

class CVector;

bool AreStencilShadowsEnabled();
bool InitUnknownRenderingSubsystem();
bool SetStencilShadowLightDirection(const CVector& vecDirection);
void ShutdownStencilShadows();
// once a frame, before anything is drawn: copies the volumes, the next frame's processing builds them anew
void StencilShadowsBeforeRender();
bool RenderStencilShadows();
bool CStencilShadows__Process(const CVector& vecCentre);
