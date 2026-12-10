#pragma once

#include "../Core/dma.h"
#include "AEAudioChannel.h"

class CAEStaticChannel : public CAEAudioChannel
{
    bool m_bNeedData;
    bool m_bNeedFade;
    bool m_bShouldPlay;
    uint32 m_dwLoopStart;
    uint32 m_dwLoopEnd;
    uint32 m_dwLoopSlots;
    uint32 m_dwPlayStartTime;
    uint32 m_dwPreLoopTime;
    uint32 m_plOffset;
    uint32 m_dwLoopLength;
    uint16 m_preLoopSlots;
    void* m_pAudioData;
    bool m_bHardwareMixing;

public:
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
