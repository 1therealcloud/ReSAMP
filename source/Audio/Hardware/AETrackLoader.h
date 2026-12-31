#pragma once

#include "../../Core/_types.h"

typedef struct
{
    int Time;
    int Type;
} tBeatInfoBeat;

class CAEDataStream;
class CAEStreamingDecoder;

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

class CAETrackLoader
{
    bool m_bInitialised;
    unsigned int m_numTracks;
    unsigned int m_numPacks;
    tTrackLookup* m_pTrackLookupTable;
    tStreamPackFile* m_pStreamPackTable;

    friend class CAEAudioHardware;

public:
    CAETrackLoader();
    ~CAETrackLoader();
    bool Initialise();
    CAEStreamingDecoder* CreateDecoder(unsigned int TrackID);            // NULL when the track isn't there

private:
    CAEDataStream* GetDataStream(unsigned int TrackID);
    bool LoadStreamPackTable();
    bool LoadTrackLookupTable();
};
