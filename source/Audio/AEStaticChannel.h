// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"
#include "AEAudioChannel.h"

class CAEStaticChannel : public CAEAudioChannel
{
    bool m_bNeedData;         // 0x60
    bool m_bNeedFade;         // 0x61
    bool m_bShouldPlay;       // 0x62
    UInt32 m_dwLoopStart;     // 0x64
    UInt32 m_dwLoopEnd;       // 0x68
    UInt32 m_dwLoopSlots;     // 0x6c
    UInt32 m_dwPlayStartTime; // 0x70
    UInt32 m_dwPreLoopTime;   // 0x74
    UInt32 m_plOffset;        // 0x78
    UInt32 m_dwLoopLength;    // 0x7c
    UInt16 m_preLoopSlots;    // 0x80
    void* m_pAudioData;       // 0x84
    UInt16 m_soundID;         // 0x88
    bool m_bHardwareMixing;   // 0x8a

public:
    Int16 m_bankSlotID; // 0x8c
    CAEStaticChannel(UInt16 channelID, bool bHardwareMixing, UInt32 frequency, UInt16 bitsPerSample);
    virtual ~CAEStaticChannel();
    bool SetAudioData(void* buffer, UInt32 numBytes, UInt16 SoundID, Int16 BankSlotID, Int16 loopStartOffset, UInt16 SampleRate);
    virtual void Service();
    virtual bool IsSoundPlaying();
    virtual long int GetPlayTime();
    virtual long int GetLength();
    virtual void Play(Int16 StartOffsetMs, Int8 SoundFlags, float freqFac);
    virtual void SynchPlayback();
    virtual void Stop();
};
