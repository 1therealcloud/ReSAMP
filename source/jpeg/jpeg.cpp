#include "jpeg.h"

#include "../Core/FileMgr.h"
#include "../skeleton/skeleton.h"

#include <stdio.h>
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

static s_native gFileId;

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

void JPegCompressScreenToFile(rw::Camera* pCamera, const char* pFilename)
{
    gFileId = CFileMgr::OpenFile(pFilename, "wb");
    if (gFileId <= 0)
        return;

    JPegCompressScreen(pCamera, HDWrite);

    CFileMgr::CloseFile(gFileId);
}
