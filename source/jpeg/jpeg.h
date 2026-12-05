#pragma once

#include "../Core/dma.h"

#include <rwcore.h>

// Names Android's, not the original's (unconfirmed): fixed buffers and the copied scanline interval in jpeg.cpp.
#define JPEG_BUFFER_SIZE 204800
#define JPEG_SCANLINE_BUFFER_SIZE 2560
#define JPEG_CAPTURE_START_X 64
#define JPEG_CAPTURE_END_X 576

// bytes per pixel of the screen grab and of gJPegScanline
#define JPEG_BYTES_PER_PIXEL 4

// libjpeg's default quality, which the original kept
#define JPEG_QUALITY 75

extern char** g_tmp_buffer;
extern unsigned int g_tmp_buffer_size;
extern unsigned int g_tmp_buffer_offset;
extern uint32* pDst;

bool CopyCameraRasterScanlineToTexture(RwRaster* pRaster, int32 scanline, uint32 start_x, uint32 end_x);
bool8 JPegDecompressToRaster(RwRaster* pRaster, const uint8* pData, int32 size);
void JPegCompressScreenToBuffer(RwCamera* pCamera, char** buffer, unsigned int* size);
bool8 JPegDecompressToVramFromBuffer(RwRaster* pRaster, char** buffer);
void JPegCompressScreenToFile(RwCamera* pCamera, const char* pFilename);
