// StencilShadows.cpp's functions that other units call
#pragma once

class CEntity;
class CVector;

bool AreStencilShadowsEnabled();
bool InitUnknownRenderingSubsystem();
bool SetStencilShadowLightDirection(const CVector& vecDirection);
void ShutdownStencilShadows();
// one is drawn for it: not for a model without a shadow mesh or with too big a one, nor past the 64 there's room for
bool HasStencilShadow(CEntity* pEntity);
// the height its volume ends at, for one that HasStencilShadow
float GetStencilShadowBottom(CEntity* pEntity);
// the entity is out of the world, but not deleted
void RemoveStencilShadow(CEntity* pEntity);
// once a frame, before anything is drawn: copies the volumes, the next frame's processing builds them anew
void StencilShadowsBeforeRender();
bool RenderStencilShadows();
bool CStencilShadows__Process(const CVector& vecCentre);
