#include "jpeg.h"

#include "../Core/FileMgr.h"
#include "../FrontEnd/Frontend.h"
#include "../skeleton/skeleton.h"

#include <stdio.h>
#include <string.h>
// the original's file works out Camera.h and handlingMgr.h's constants at startup (850560-850600, #383)
#include "../Core/Camera.h"
#include "../Vehicles/handlingMgr.h"

// stb replaces libjpeg, png and bmp are the sa-mp gui's files
#define STB_IMAGE_IMPLEMENTATION
#define STBI_ONLY_JPEG
#define STBI_ONLY_PNG
#define STBI_ONLY_BMP
#define STBI_NO_STDIO
#include <stb/stb_image.h>
#define STB_IMAGE_WRITE_IMPLEMENTATION
#define STBI_WRITE_NO_STDIO
#include <stb/stb_image_write.h>

unsigned int g_tmp_buffer_offset;
unsigned int g_tmp_buffer_size;
char** g_tmp_buffer;
static s_native gFileId;
static __declspec(align(16)) uint8 gJPegScanline[JPEG_SCANLINE_BUFFER_SIZE];

uint32* pDst;

// appends to *g_tmp_buffer, dropping what would overflow it (the jpeg comes out truncated)
static void BufferWrite(void* context, void* data, int size)
{
    if (g_tmp_buffer_offset + size < g_tmp_buffer_size)
    {
        memcpy(*g_tmp_buffer + g_tmp_buffer_offset, data, size);
        g_tmp_buffer_offset += size;
    }
}

static void HDWrite(void* context, void* data, int size)
{
    if (size > 0)
        CFileMgr::Write(gFileId, (char*)data, size);
}

static void JPegCompressScreen(rw::Camera* pCamera, stbi_write_func* func)
{
    rw::Image* pImage = RsGrabScreen(pCamera);
    if (!pImage)
        return;

    stbi_write_jpg_to_func(func, NULL, pImage->width, pImage->height, JPEG_BYTES_PER_PIXEL, pImage->pixels, JPEG_QUALITY);

    pImage->destroy();
}

bool CopyCameraRasterScanlineToTexture(rw::Raster* pRaster, int32 scanline, uint32 start_x, uint32 end_x)
{
    for (uint32 i = start_x; i < end_x; i++)
    {
        rw::RGBA rgb = {gJPegScanline[i * JPEG_BYTES_PER_PIXEL], gJPegScanline[i * JPEG_BYTES_PER_PIXEL + 1], gJPegScanline[i * JPEG_BYTES_PER_PIXEL + 2], 255};
        // gl3's 32 bit rasters are rgba in memory
        *pDst = rgb.red | (rgb.green << 8) | (rgb.blue << 16) | ((uint32)rgb.alpha << 24);
        pDst++;
    }

    return true;
}

bool JPegDecompressToRaster(rw::Raster* pRaster, const uint8* pData, int32 size)
{
    int width, height, comp;
    uint8* pPixels = stbi_load_from_memory(pData, size, &width, &height, &comp, JPEG_BYTES_PER_PIXEL);
    if (!pPixels)
        return false;

    uint8* pLocked = pRaster->lock(0, rw::Raster::LOCKWRITE);

    int32 rowSize = width * JPEG_BYTES_PER_PIXEL;
    if (rowSize > JPEG_SCANLINE_BUFFER_SIZE)
        rowSize = JPEG_SCANLINE_BUFFER_SIZE;

    for (int32 scanline = 0; scanline < height && scanline < pRaster->height; scanline++)
    {
        // deviation: gl3's locked rows run bottom up, so each scanline starts at its RasterLockedRow
        pDst = (uint32*)RasterLockedRow(pRaster, pLocked, scanline);
        memset(gJPegScanline, 0, sizeof(gJPegScanline));
        memcpy(gJPegScanline, pPixels + scanline * width * JPEG_BYTES_PER_PIXEL, rowSize);
        // only columns 64-576 of each scanline go into the raster (pDst advances 512 pixels a line)
        CopyCameraRasterScanlineToTexture(pRaster, scanline, JPEG_CAPTURE_START_X, JPEG_CAPTURE_END_X);
    }

    pRaster->unlock(0);
    pDst = NULL;

    stbi_image_free(pPixels);

    return height > 0;
}

void JPegCompressScreenToBuffer(rw::Camera* pCamera, char** buffer, unsigned int* size)
{
    g_tmp_buffer = buffer;
    g_tmp_buffer_size = *size;
    g_tmp_buffer_offset = 0;

    JPegCompressScreen(pCamera, BufferWrite);

    *size = g_tmp_buffer_offset;
}

// decodes the menu's gallery image: buffer is only checked for NULL, the data comes from
// FrontEndMenuManager.gallery_image_buffer
bool JPegDecompressToVramFromBuffer(rw::Raster* pRaster, char** buffer)
{
    if (buffer == NULL)
        return false;

    JPegDecompressToRaster(pRaster, (const uint8*)FrontEndMenuManager.gallery_image_buffer, JPEG_BUFFER_SIZE);

    return true;
}

void JPegCompressScreenToFile(rw::Camera* pCamera, const char* pFilename)
{
    gFileId = CFileMgr::OpenFile(pFilename, "wb");
    if (gFileId <= 0)
        return;

    JPegCompressScreen(pCamera, HDWrite);

    CFileMgr::CloseFile(gFileId);
}
