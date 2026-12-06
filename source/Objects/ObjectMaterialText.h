#pragma once

#include "../platform/wintypes.h"


enum
{
    OBJECT_MATERIAL_TEXT_ALIGN_LEFT = 0,
    OBJECT_MATERIAL_TEXT_ALIGN_CENTER = 1,
    OBJECT_MATERIAL_TEXT_ALIGN_RIGHT = 2
};

// SetObjectMaterialText: text rasterised with freetype into an rw texture the object pool binds to the material
class CObjectMaterialText
{
public:
    CObjectMaterialText();
    ~CObjectMaterialText();

    // colors are argb; materialSize is samp's OBJECT_MATERIAL_SIZE_* (10..140)
    rw::Texture* Create(const char* text, const char* fontFace, uint8 fontSize, uint8 materialSize, uint32 fontColor, uint32 backgroundColor, uint8 bold, uint8 align);
    static void GetMaterialSize(uint8 materialSize, int* width, int* height);
};

extern CObjectMaterialText* pObjectMaterialText;
