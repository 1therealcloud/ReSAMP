// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"
#include "AEAudioChannel.h"

// a channel's play time when no track is playing. Names from Android's decompilation, not the original's (unconfirmed)
#define STREAM_STATUS_STARTING (-1)
#define STREAM_STATUS_READY (-2) // a stream is prepared (PrepareStream, SetReady)
#define STREAM_STATUS_PLAYING (-3)
#define STREAM_STATUS_STARVED (-4)
#define STREAM_STATUS_STOPPING (-5)
#define STREAM_STATUS_STOPPED (-6)
#define STREAM_STATUS_PAUSED (-7) // Pause, a zero frequency scale, a stream switch
#define STREAM_STATUS_NO_TRACK (-8)

// SetBassEQ's setting (the DWARF's, AEStreamingChannel.h:48)
enum BassEQMode
{
    BASS_EQ_NORMAL,
    BASS_EQ_BOOST,
    BASS_EQ_CUT,
};

class CAEStreamingDecoder;

class CAEStreamingChannel : public CAEAudioChannel
{
    bool m_bInitialised;    // 0x60
    bool m_bLoopTrack;      // 0x61
    bool m_bNeedSwitch;     // 0x62
    bool m_bSilenced;       // 0x63
    bool m_bNeedToFinish;   // 0x64
    bool m_bEQEnabled;      // 0x65
    UInt8 m_lastSlot;       // 0x66
    char m_lastWrittenSlot; // 0x67: PC has no numBuffered after it
    void* m_pReadBuffer;    // 0x68
    // deviation: two slots, the whole buffer, where the original's is one (0x6c, 0x60000 bytes): PrepareStream decodes
    // the whole buffer here before it's written under the mixer's lock, where the original decodes into the locked
    // DirectSound buffer
    char m_ReadBuffer[0xc0000];
    CAEStreamingDecoder* m_pCurrentStream; // 0x6006c
    CAEStreamingDecoder* m_pNextStream;    // 0x60070
    int m_trackStatus;                     // 0x60074
    long m_lStreamTime;                    // 0x60078
    long m_lPlayTime;                      // 0x6007c
    long m_lLastTimer;                     // 0x60080
    long m_lStoppingFrameCount;            // 0x60084
    uint64 m_timeLastUpdate;               // 0x60088
    // deviation: no InitialiseSilence and its looping silent DirectSound buffer (0x60090, not in Android): the mixer's
    // device plays all the time
    float m_fEQScaleFactor; // 0x60094

public:
    CAEStreamingChannel(UInt16 channelID);
    virtual ~CAEStreamingChannel();
    virtual void Service();
    virtual void Play(Int16 StartOffsetMs, Int8 SoundFlags, float freqFac);
    virtual void SetFrequencyScalingFactor(float fScalingFactor);
    virtual long GetLength();
    virtual long GetPlayTime();
    long UpdatePlayTime();
    virtual Bool8 IsSoundPlaying();
    void Stop(bool bUpdateState);
    virtual void Stop()
    {
        Stop(true);
    }
    virtual void SynchPlayback() {}
    int GetActiveTrackID();
    int GetPlayingTrackID();
    void SetBassEQ(Int8 mode, float fScalingFactor);
    // libGTASA's DWARF declares these (AEStreamingChannel.h:103, :113, :115); no libGTASA unit defines them
    void* GetActiveTrackHeader();
    bool IsSmallStream();
    unsigned int GetDataSize();
    void Pause();
    bool Initialise();
    int PrepareStream(CAEStreamingDecoder* stream, Int8 SoundFlags, bool bNeedStop);
    int SetNextStream(CAEStreamingDecoder* stream);
    void SetReady();

private:
    unsigned long FillBuffer(void* pBuf, unsigned long dwSize);
    bool InitialiseEQ();
    void RemoveEQ();
};
