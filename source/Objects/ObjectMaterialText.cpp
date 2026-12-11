#include "ObjectMaterialText.h"

#include "../GUI/DXUT/fontrender.h"
#include "../GUI/DXUT/guibase.h"

#include <string.h>
#include <vector>

CObjectMaterialText* pObjectMaterialText;

CObjectMaterialText::CObjectMaterialText() {}

CObjectMaterialText::~CObjectMaterialText() {}

void CObjectMaterialText::GetMaterialSize(uint8 materialSize, int* width, int* height)
{
    static const int sizes[14][2] = {{32, 32},  {64, 32},   {64, 64},   {128, 32}, {128, 64},  {128, 128}, {256, 32},
                                     {256, 64}, {256, 128}, {256, 256}, {512, 64}, {512, 128}, {512, 256}, {512, 512}};
    int index = materialSize / 10 - 1;
    if (index < 0 || index > 13)
        index = 7;
    *width = sizes[index][0];
    *height = sizes[index][1];
}

rw::Texture* CObjectMaterialText::Create(const char* text, const char* fontFace, uint8 fontSize, uint8 materialSize, uint32 fontColor, uint32 backgroundColor, uint8 bold,
                                         uint8 align)
{
    int width, height;
    GetMaterialSize(materialSize, &width, &height);

    // a white coverage mask, coloured while copying into the raster
    CGuiFont font;
    if (!font.Create(fontSize, 0, bold ? 700 : 400, FONT_CHARSET_DEFAULT, FONT_QUALITY_ANTIALIASED, fontFace && *fontFace ? fontFace : "Arial"))
        return nullptr;
    std::vector<uint8> coverage((size_t)width * height, 0);
    uint32 format = DT_NOCLIP | DT_VCENTER;
    if (align == OBJECT_MATERIAL_TEXT_ALIGN_CENTER)
        format |= DT_CENTER;
    else if (align == OBJECT_MATERIAL_TEXT_ALIGN_RIGHT)
        format |= DT_RIGHT;
    // deviation: user32's DrawText took '&' as a mnemonic prefix, the text is utf-8 in place of the ansi codepage
    RECT rect = {0, 0, width, height};
    font.DrawTextToCoverage(text ? text : "", &rect, format, coverage.data(), width, height);

    rw::Texture* texture = nullptr;
    rw::Raster* raster = rw::Raster::create(width, height, 32, rw::Raster::TEXTURE | rw::Raster::C8888);
    if (raster)
    {
        uint8* pixels = raster->lock(0, rw::Raster::LOCKWRITE | rw::Raster::LOCKNOFETCH);
        if (pixels)
        {
            int stride = raster->stride;
            float fa = (fontColor >> 24) / 255.0f;
            for (int y = 0; y < height; y++)
            {
                uint32* dst = (uint32*)(pixels + GuiRasterRow(y, height) * stride);
                const uint8* src = coverage.data() + (size_t)y * width;
                for (int x = 0; x < width; x++)
                {
                    // blend the text over the background colour
                    float cov = src[x] / 255.0f * fa;
                    uint32 out = 0;
                    for (int shift = 0; shift < 32; shift += 8)
                    {
                        float f = (float)((fontColor >> shift) & 0xff), b = (float)((backgroundColor >> shift) & 0xff);
                        if (shift == 24)
                            f = 255.0f;
                        uint32 c = (uint32)(b + (f - b) * cov);
                        out |= (c > 255 ? 255 : c) << shift;
                    }
                    dst[x] = GuiRasterPixel(out);
                }
            }
            raster->unlock(0);
        }
        texture = rw::Texture::create(raster);
        if (texture)
            texture->setFilter(rw::Texture::LINEAR);
        else
            raster->destroy();
    }

    return texture;
}
