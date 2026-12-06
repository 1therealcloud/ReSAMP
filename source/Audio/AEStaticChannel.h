// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"
#include "AEAudioChannel.h"

class CAEStaticChannel : public CAEAudioChannel
{
    bool m_bNeedData;         // 0x60
    bool m_bNeedFade;         // 0x61
    bool m_bShouldPlay;       // 0x62
    uint32 m_dwLoopStart;     // 0x64
    uint32 m_dwLoopEnd;       // 0x68
    uint32 m_dwLoopSlots;     // 0x6c
    uint32 m_dwPlayStartTime; // 0x70
    uint32 m_dwPreLoopTime;   // 0x74
    uint32 m_plOffset;        // 0x78
    uint32 m_dwLoopLength;    // 0x7c
    uint16 m_preLoopSlots;    // 0x80
    void* m_pAudioData;       // 0x84
    uint16 m_soundID;         // 0x88
    bool m_bHardwareMixing;   // 0x8a

public:
    int16 m_bankSlotID; // 0x8c
    CAEStaticChannel(uint16 channelID, bool bHardwareMixing, uint32 frequency, uint16 bitsPerSample);
    virtual ~CAEStaticChannel();
    bool SetAudioData(void* buffer, uint32 numBytes, uint16 SoundID, int16 BankSlotID, int16 loopStartOffset, uint16 SampleRate);
    virtual void Service();
    virtual bool IsSoundPlaying();
    virtual long int GetPlayTime();
    virtual long int GetLength();
    virtual void Play(int16 StartOffsetMs, int8 SoundFlags, float freqFac);
    virtual void SynchPlayback();
    virtual void Stop();
};
