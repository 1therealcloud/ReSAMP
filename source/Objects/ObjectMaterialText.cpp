#include "ObjectMaterialText.h"

#include "../GUI/DXUT/fontrender.h"
#include "../GUI/DXUT/guibase.h"

#include <string.h>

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

    HDC dc = CreateCompatibleDC(nullptr);
    if (!dc)
        return nullptr;
    BITMAPINFO bmi;
    memset(&bmi, 0, sizeof(bmi));
    bmi.bmiHeader.biSize = sizeof(BITMAPINFOHEADER);
    bmi.bmiHeader.biWidth = width;
    bmi.bmiHeader.biHeight = -height;
    bmi.bmiHeader.biPlanes = 1;
    bmi.bmiHeader.biBitCount = 32;
    uint32* bits = nullptr;
    HBITMAP bitmap = CreateDIBSection(dc, &bmi, DIB_RGB_COLORS, (void**)&bits, nullptr, 0);
    if (!bitmap)
    {
        DeleteDC(dc);
        return nullptr;
    }
    HGDIOBJ oldBitmap = SelectObject(dc, bitmap);
    HFONT font = CreateFontA(fontSize, 0, 0, 0, bold ? FW_BOLD : FW_NORMAL, FALSE, FALSE, FALSE, DEFAULT_CHARSET, OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, ANTIALIASED_QUALITY,
                             DEFAULT_PITCH, fontFace && *fontFace ? fontFace : "Arial");
    HGDIOBJ oldFont = SelectObject(dc, font);

    // white coverage mask, coloured while copying into the raster
    memset(bits, 0, width * height * 4);
    SetTextColor(dc, RGB(255, 255, 255));
    SetBkMode(dc, TRANSPARENT);
    char plain[2048];
    strncpy_s(plain, text ? text : "", _TRUNCATE);
    ChatStripColorTags(plain);
    UINT format = DT_NOCLIP | DT_VCENTER;
    if (align == OBJECT_MATERIAL_TEXT_ALIGN_CENTER)
        format |= DT_CENTER;
    else if (align == OBJECT_MATERIAL_TEXT_ALIGN_RIGHT)
        format |= DT_RIGHT;
    // vertical centring of multiple lines needs the measured block height
    RECT measure = {0, 0, width, height};
    DrawTextA(dc, plain, -1, &measure, (format & ~DT_VCENTER) | DT_CALCRECT);
    int blockH = measure.bottom - measure.top;
    RECT rect = {0, (height - blockH) / 2, width, (height - blockH) / 2 + blockH};
    DrawTextA(dc, plain, -1, &rect, format & ~DT_VCENTER);
    GdiFlush();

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
                const uint32* src = bits + y * width;
                for (int x = 0; x < width; x++)
                {
                    // blend the text over the background colour
                    uint32 v = src[x];
                    float cov = (((v & 0xff) + ((v >> 8) & 0xff) + ((v >> 16) & 0xff)) / 3) / 255.0f * fa;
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

    SelectObject(dc, oldFont);
    SelectObject(dc, oldBitmap);
    DeleteObject(font);
    DeleteObject(bitmap);
    DeleteDC(dc);
    return texture;
}
