#pragma once

#include <windows.h>
#include <rwcore.h>
#include <rpworld.h>

class CVector;

// style 5 textdraws: the model rendered into a 256x256 camera texture
class CModelPreview
{
public:
    RwCamera *camera;
    RwFrame *frame;
    RpLight *light;
    RwTexture *texture;
    RwRaster *colorRaster, *depthRaster;
    DWORD unknown18;

    CModelPreview();

    bool Reset();
    RwTexture *RenderPed(int model, DWORD background, const CVector *rotation, float zoom);
    RwTexture *RenderVehicle(int model, DWORD background, const CVector *rotation, float zoom, int primary,
                             int secondary);
    RwTexture *RenderObject(int model, DWORD background, const CVector *rotation, float zoom);
};

extern CModelPreview *g_modelPreview;
