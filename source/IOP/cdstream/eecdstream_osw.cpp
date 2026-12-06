// the CD image streaming layer: a reader thread fed through semaphores
// deviation: on sdl, reads are always the thread's synchronous ones; the original opened the images overlapped and
// unbuffered and fell back to this when a test read failed
#include "../../Core/dma.h"
#include "CdStream.h"
#include "../../platform/platform.h"
#include "../../Archive/ArchiveFiles.h"

#include <SDL3/SDL.h>

#include <stdio.h>
#include <string.h>

typedef struct
{
    unsigned int posn;
    unsigned int size;
    void* pBuffer;
    char dmaToEE;
    SDL_AtomicInt sync; // deviation: a char in the original, see CdStreamSync
    char loading;
    int error;
    SDL_Semaphore* semaphore;
    SDL_IOStream* hImgFile;
} CdStreamReadInfo;

// A ring buffer of channel ids waiting for the stream thread; one slot more than the channels, so first == last
// always means empty
typedef struct
{
    int* pMem;
    int first;
    int last;
    int size;
} Queue;

char gCdImageNames[MAX_CDIMAGES][64];
int openStreamCount;
static int gNumChannels;
static SDL_IOStream* gImgHandleArray[MAX_CDIMAGES];
static SDL_Thread* cdThread;
static SDL_Semaphore* cdSemaphore;
static CdStreamReadInfo* gpReadInfo;
static Queue gChannelRequestQ;
static bool streamingInitialized; // the reader thread runs the reads
static int lastPosnRead = 0;

int32 GetGTA3ImgSize()
{
    return (int32)SDL_GetIOSize(gImgHandleArray[0]);
}

void CdStreamShutdown()
{
    if (streamingInitialized)
    {
        // deviation: the original left the thread blocked on its semaphore, this tells it to stop and waits for it
        streamingInitialized = false;
        SDL_SignalSemaphore(cdSemaphore);
        SDL_WaitThread(cdThread, NULL);
        cdThread = NULL;

        SDL_free(gChannelRequestQ.pMem);
        SDL_DestroySemaphore(cdSemaphore);

        for (int32 i = 0; i < gNumChannels; i++)
            SDL_DestroySemaphore(gpReadInfo[i].semaphore);
    }

    SDL_free(gpReadInfo);
    gpReadInfo = NULL;
}

int CdStreamGetStatus(int cid)
{
    volatile CdStreamReadInfo* pReadInfo = &gpReadInfo[cid];
    int error;

    if (streamingInitialized)
    {
        if (pReadInfo->loading)
            return CDSTREAM_STATUS_READING;

        if (pReadInfo->size)
            return CDSTREAM_STATUS_QUEUED;

        if (pReadInfo->error)
        {
            error = pReadInfo->error;
            pReadInfo->error = 0;
            return error;
        }
    }

    return 0;
}

int CdStreamGetLastPosn()
{
    return lastPosnRead;
}

int CdStreamSync(int cid)
{
    volatile CdStreamReadInfo* pReadInfo = &gpReadInfo[cid];

    if (streamingInitialized)
    {
        if (pReadInfo->size)
        {
            // original bug: it tested size and then set sync, so a read ending between the two never signalled and
            // this waited for good. here the flag is set first and whichever side takes it back answers for the signal
            SDL_AtomicInt* pSync = (SDL_AtomicInt*)&pReadInfo->sync;
            SDL_SetAtomicInt(pSync, 1);
            if (pReadInfo->size || !SDL_CompareAndSwapAtomicInt(pSync, 1, 0))
                SDL_WaitSemaphore(pReadInfo->semaphore);
        }

        pReadInfo->loading = false;
        return pReadInfo->error;
    }

    return 0;
}

void AddToQueue(Queue* pQ, int value)
{
    pQ->pMem[pQ->last] = value;
    pQ->last = (pQ->last + 1) % pQ->size;
}

int GetFirstInQueue(Queue* pQ)
{
    int value;

    if (pQ->first == pQ->last)
        return -1;

    value = pQ->pMem[pQ->first];
    return value;
}

void RemoveFirstInQueue(Queue* pQ)
{
    if (pQ->first == pQ->last)
        return;

    pQ->first = (pQ->first + 1) % pQ->size;
}

static bool ReadSectors(SDL_IOStream* hFile, void* pBuffer, unsigned int posn, unsigned int size)
{
    size_t bytes = (size_t)size * CDSTREAM_SECTOR_SIZE;
    if (!hFile || SDL_SeekIO(hFile, (Sint64)posn * CDSTREAM_SECTOR_SIZE, SDL_IO_SEEK_SET) < 0)
        return false;
    return SDL_ReadIO(hFile, pBuffer, bytes) == bytes;
}

static int SDLCALL CdStreamThread(void* data)
{
    volatile CdStreamReadInfo* pReadInfo;
    int32 i;

    // deviation: the original's thread had its creator's priority. the game runs on one core (osw's affinity) and
    // spins on the reads (CAudioEngine::InitialisePostLoading, the bank loader), so a read at the same priority waits
    // for the spinning thread's quantum; above it, the read runs as soon as it is queued
    SDL_SetCurrentThreadPriority(SDL_THREAD_PRIORITY_HIGH);

    while (true)
    {
        SDL_WaitSemaphore(cdSemaphore);
        if (!streamingInitialized)
            return 0;

        i = GetFirstInQueue(&gChannelRequestQ);
        pReadInfo = &gpReadInfo[i];
        gpReadInfo[i].loading = true;

        if (pReadInfo->error == 0)
            pReadInfo->error = ReadSectors(pReadInfo->hImgFile, pReadInfo->pBuffer, pReadInfo->posn, pReadInfo->size) ? 0 : CDSTREAM_STATUS_READ_ERROR;

        RemoveFirstInQueue(&gChannelRequestQ);

        pReadInfo->size = 0;
        if (SDL_CompareAndSwapAtomicInt((SDL_AtomicInt*)&pReadInfo->sync, 1, 0))
            SDL_SignalSemaphore(pReadInfo->semaphore);
        pReadInfo->loading = false;
    }
}

void CdStreamRemoveImages()
{
    for (int i = 0; i < gNumChannels; i++)
        CdStreamSync(i);

    for (int i = 0; i < openStreamCount; i++)
    {
        if (gImgHandleArray[i])
            SDL_CloseIO(gImgHandleArray[i]);
        gImgHandleArray[i] = NULL;
        gCdImageNames[i][0] = '\0';
    }

    openStreamCount = 0;
}

int CdStreamOpen(const char* pFilename, bool bUseHardDrive)
{
    int i;

    for (i = 0; i < MAX_CDIMAGES; i++)
    {
        if (gImgHandleArray[i] == NULL)
            break;
    }

    // original bug: with all MAX_CDIMAGES slots in use, i is 32 and this writes past the end of gImgHandleArray
    // sa-mp: samp.saa's file first (script.img), as its hooked CreateFileA served the image opens
    gImgHandleArray[i] = ArchiveIOFromFile(pFilename, "rb");

    if (gImgHandleArray[i] == NULL)
        return 0;

    strcpy(gCdImageNames[i], pFilename);

    // the handle is the image's index in the top 8 bits of a stream position
    return i << CDSTREAM_IMAGE_SHIFT;
}

void CdStreamInitThread()
{
    for (int i = 0; i < gNumChannels; i++)
    {
        gpReadInfo[i].semaphore = SDL_CreateSemaphore(0);
        if (gpReadInfo[i].semaphore == NULL)
        {
            printf("%s: failed to create sync semaphore\n", "cdvd_stream");
            return;
        }
    }

    gChannelRequestQ.pMem = (int*)SDL_calloc(gNumChannels + 1, sizeof(int));
    gChannelRequestQ.first = 0;
    gChannelRequestQ.last = 0;
    gChannelRequestQ.size = gNumChannels + 1;

    cdSemaphore = SDL_CreateSemaphore(0);
    if (cdSemaphore == NULL)
    {
        printf("%s: failed to create stream semaphore\n", "cdvd_stream");
        return;
    }

    // deviation: the original's thread took the creating thread's priority
    SDL_PropertiesID props = SDL_CreateProperties();
    SDL_SetPointerProperty(props, SDL_PROP_THREAD_CREATE_ENTRY_FUNCTION_POINTER, (void*)CdStreamThread);
    SDL_SetStringProperty(props, SDL_PROP_THREAD_CREATE_NAME_STRING, "CdStream");
    SDL_SetNumberProperty(props, SDL_PROP_THREAD_CREATE_STACKSIZE_NUMBER, 0x10000);
    cdThread = SDL_CreateThreadWithProperties(props);
    SDL_DestroyProperties(props);
    if (cdThread == NULL)
    {
        printf("%s: failed to create streaming thread\n", "cdvd_stream");
        return;
    }
}

int CdStreamRead(int cid, void* pBuffer, unsigned int posn, unsigned int size)
{
    volatile CdStreamReadInfo* pReadInfo = &gpReadInfo[cid];

    lastPosnRead = posn + size;

    SDL_IOStream* hFile = gImgHandleArray[posn >> CDSTREAM_IMAGE_SHIFT];
    posn &= CDSTREAM_SECTOR_MASK;

    pReadInfo->hImgFile = hFile;

    if (streamingInitialized)
    {
        if (pReadInfo->size || pReadInfo->loading)
            return 0;

        pReadInfo->error = 0;
        pReadInfo->posn = posn;
        pReadInfo->size = size;
        pReadInfo->pBuffer = pBuffer;
        SDL_SetAtomicInt((SDL_AtomicInt*)&pReadInfo->sync, 0);

        AddToQueue(&gChannelRequestQ, cid);
        SDL_SignalSemaphore(cdSemaphore);

        return 1;
    }

    return ReadSectors(hFile, pBuffer, posn, size);
}

void CdStreamInit(int numChannels)
{
    for (int i = 0; i < MAX_CDIMAGES; i++)
    {
        gImgHandleArray[i] = NULL;
        gCdImageNames[i][0] = '\0';
    }

    openStreamCount = 0;
    gNumChannels = numChannels;
    gpReadInfo = (CdStreamReadInfo*)SDL_calloc(numChannels, sizeof(CdStreamReadInfo));

    // deviation: the original's test read of models\gta3.img, which picked overlapped or plain reads, is gone
    CdStreamInitThread();
    streamingInitialized = true;
}
