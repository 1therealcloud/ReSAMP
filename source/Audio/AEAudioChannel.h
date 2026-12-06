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
    UInt32 m_dwTotalBufferBytes; // 0x24
    UInt32 m_dwFlags;            // 0x28
    UInt32 m_dwBufSize;          // 0x2c
    UInt32 m_dwStopTime;         // 0x30
    float m_fVol;                // 0x34
    Bool8 m_bPaused;             // 0x38
    UInt16 m_channelID;          // 0x3a
    UInt32 m_frequency;          // 0x3c
    UInt32 m_originalFrequency;  // 0x40
    Bool8 m_bLooping;            // 0x44
    Bool8 m_bShouldStop;         // 0x45
    Bool8 m_bShouldPlay;         // 0x46
    tAEWaveFormat m_WaveFormat;  // 0x47: a packed WAVEFORMATEX in the original
    UInt32 m_dwBufferStatus;     // 0x5c

public:
    CAEAudioChannel(UInt16 channelID, UInt32 frequency, UInt16 bitsPerSample);
    virtual ~CAEAudioChannel();
    virtual void Service() = 0;
    virtual Bool8 IsSoundPlaying() = 0;
    virtual long int GetPlayTime() = 0;
    virtual long int GetLength() = 0;
    virtual void Play(Int16, Int8, float) = 0;
    virtual void SynchPlayback() = 0;
    virtual void Stop() = 0;
    Bool8 IsBufferPlaying();
    void SetVolume(float fVolume);
    float GetVolume();
    void SetPosition(CVector* pPosition);
    void SetFrequency(UInt16 frequency);
    void SetOriginalFrequency(UInt16 frequency);
    virtual void SetFrequencyScalingFactor(float fScalingFactor);
    // libGTASA's DWARF declares this (AEAudioChannel.h:58); no libGTASA unit defines it
    UInt32 GetFlags();
    // deviation: no EAX, so SetReverbAndDepth and UpdateEnvironmentWithSoundType are gone
    void SetFlags(UInt32 dwFlags)
    {
        m_dwFlags = dwFlags;
    }

protected:
    void UpdateStatus();
    Int16 ConvertFromBytesToMS(UInt32 dwBytes);
    Int32 ConvertFromMsToBytes(UInt32 dwMs);
    // deviation: the mixer's buffers are never lost, so RestoreBuffer and Lost are gone
    UInt32 GetCurrentPlaybackPosition();
    // releases the buffer, where the original releases its DirectSound buffer and 3D buffer
    void ReleaseBuffer();
};
