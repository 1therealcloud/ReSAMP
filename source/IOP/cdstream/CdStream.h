// the CD image streaming layer's interface (eecdstream_osw.cpp)
#pragma once

#include "../../Core/dma.h"

struct SDL_IOStream;

#define MAX_CDIMAGES 32           // image files open at once
#define CDSTREAM_SECTOR_SIZE 2048 // the unit of a stream position and size
// a stream position holds the image in its top 8 bits and the sector in the rest
#define CDSTREAM_IMAGE_SHIFT 24
#define CDSTREAM_SECTOR_MASK 0xffffff
// CdStreamGetStatus's codes, besides 0 (idle)
#define CDSTREAM_STATUS_READING 255
#define CDSTREAM_STATUS_QUEUED 250
#define CDSTREAM_STATUS_READ_ERROR 254

extern char gCdImageNames[MAX_CDIMAGES][64];

// the first image's size
int32 GetGTA3ImgSize();
void CdStreamInit(int numChannels);
void CdStreamShutdown();
// the image's handle (a stream position's top bits), -1 if it can't be opened or no slot is left
int CdStreamOpen(const char* pFilename, bool bUseHardDrive);
// mod loader: an image that isn't a file (the mods' streamed files), the stream stays open until CdStreamRemoveImages.
// -1 if no slot is left
int CdStreamOpenStream(SDL_IOStream* pStream, const char* pName);
int CdStreamRead(int cid, void* pBuffer, unsigned int posn, unsigned int size);
int CdStreamGetStatus(int cid);
int CdStreamGetLastPosn();
int CdStreamSync(int cid);
void CdStreamRemoveImages();
