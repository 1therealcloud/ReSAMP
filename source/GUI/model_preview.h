#pragma once

#include <windows.h>

#include <rpworld.h>
#include <rwcore.h>

class CVector;

// style 5 textdraws: the model rendered into a 256x256 camera texture
class CModelPreview
{
public:
    RwCamera* camera;
    RwFrame* frame;
    RpLight* light;
    RwTexture* texture;
    RwRaster *colorRaster, *depthRaster;
    uint32 unknown18;

    CModelPreview();

    bool Reset();
    RwTexture* RenderPed(int model, uint32 background, const CVector* rotation, float zoom);
    RwTexture* RenderVehicle(int model, uint32 background, const CVector* rotation, float zoom, int primary, int secondary);
    RwTexture* RenderObject(int model, uint32 background, const CVector* rotation, float zoom);
};

extern CModelPreview* g_modelPreview;
