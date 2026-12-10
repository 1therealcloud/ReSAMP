// the stream track loader (AEPCTrackLoader.cpp)
#pragma once

#include "../Core/dma.h"
#include "IOPAudioRPC.h"

class CAEDataStream;

typedef struct
{
    char BaseFilename[9];
    unsigned int FileLSN;
} tStreamPackFile;

typedef struct
{
    unsigned char PackFile;
    unsigned int FileOffset;
    unsigned int NumBytes;
} tTrackLookup;

typedef struct
{
    unsigned int NumBytes;
    unsigned short Frequency;
    short Headroom;
} tStream;

struct tTrackHeader
{
    tBeatInfoBeat BeatInfoList[1000];
    tStream Streams[8];
    short NumStreams;
};

// can also play the game's streams from the disc
class CAETrackLoader
{
    bool m_bInitialised;
    unsigned int m_numTracks;
    unsigned int m_numPacks;
    tTrackLookup* m_pTrackLookupTable;
    tStreamPackFile* m_pStreamPackTable;
    bool m_bStreamsOnDvd;
    char* m_pDvdGamePath;

    friend class CAEAudioHardware;

public:
    CAETrackLoader();
    ~CAETrackLoader();
    bool Initialise();
    CAEDataStream* GetDataStream(unsigned int TrackID);
    bool IsStreamingFromDVD()
    {
        return m_bStreamsOnDvd;
    }
    char GetDVDDriveLetter()
    {
        return m_pDvdGamePath[0];
    }

private:
    bool LoadStreamPackTable();
    bool LoadTrackLookupTable();
};
