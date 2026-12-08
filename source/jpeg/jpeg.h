#pragma once

#include "../Core/dma.h"

// bytes per pixel of the screen grab
#define JPEG_BYTES_PER_PIXEL 4

// libjpeg's default quality, which the original kept
#define JPEG_QUALITY 75

void JPegCompressScreenToFile(rw::Camera* pCamera, const char* pFilename);
