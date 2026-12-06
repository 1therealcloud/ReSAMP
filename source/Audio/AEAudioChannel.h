// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"
#include "AEAudioMixer.h"

class CVector;

// defined in AEAudioChannel.cpp
extern int g_numSoundChannelsUsed;

class CAEAudioChannel
{
protected:
    // deviation: the mixer's buffer (AEAudioMixer.h) in place of the original's IDirectSound, IDirectSoundBuffer and
    // IDirectSound3DBuffer (0x04-0x0f); a 3D buffer pans by SetPosition
    CAESoundBuffer* m_pSoundBuffer;
    uint8 _pad10[0x14];          // 0x10: not worked out yet
    uint32 m_dwTotalBufferBytes; // 0x24
    uint32 m_dwFlags;            // 0x28
    uint32 m_dwBufSize;          // 0x2c
    uint32 m_dwStopTime;         // 0x30
    float m_fVol;                // 0x34
    bool m_bPaused;              // 0x38
    uint16 m_channelID;          // 0x3a
    uint32 m_frequency;          // 0x3c
    uint32 m_originalFrequency;  // 0x40
    bool m_bLooping;             // 0x44
    bool m_bShouldStop;          // 0x45
    bool m_bShouldPlay;          // 0x46
    tAEWaveFormat m_WaveFormat;  // 0x47: a packed WAVEFORMATEX in the original
    uint32 m_dwBufferStatus;     // 0x5c

public:
    CAEAudioChannel(uint16 channelID, uint32 frequency, uint16 bitsPerSample);
    virtual ~CAEAudioChannel();
    virtual void Service() = 0;
    virtual bool IsSoundPlaying() = 0;
    virtual long int GetPlayTime() = 0;
    virtual long int GetLength() = 0;
    virtual void Play(int16, int8, float) = 0;
    virtual void SynchPlayback() = 0;
    virtual void Stop() = 0;
    bool IsBufferPlaying();
    void SetVolume(float fVolume);
    float GetVolume();
    void SetPosition(CVector* pPosition);
    void SetFrequency(uint16 frequency);
    void SetOriginalFrequency(uint16 frequency);
    virtual void SetFrequencyScalingFactor(float fScalingFactor);
    // libGTASA's DWARF declares this (AEAudioChannel.h:58); no libGTASA unit defines it
    uint32 GetFlags();
    // deviation: no EAX, so SetReverbAndDepth and UpdateEnvironmentWithSoundType are gone
    void SetFlags(uint32 dwFlags)
    {
        m_dwFlags = dwFlags;
    }

protected:
    void UpdateStatus();
    int16 ConvertFromBytesToMS(uint32 dwBytes);
    int32 ConvertFromMsToBytes(uint32 dwMs);
    // deviation: the mixer's buffers are never lost, so RestoreBuffer and Lost are gone
    uint32 GetCurrentPlaybackPosition();
    // releases the buffer, where the original releases its DirectSound buffer and 3D buffer
    void ReleaseBuffer();
};
