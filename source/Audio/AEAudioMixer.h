// the portable audio output in DirectSound's place: a software mixer on a miniaudio playback device. The channels keep
// DirectSound's model: each owns a CAESoundBuffer of 16-bit pcm, with a play cursor, volume in hundredths of a decibel,
// a frequency, a 3D position for panning, looping, play and stop, and the engine refills it as before.
//
// threading: miniaudio's device thread mixes every playing buffer in its callback, under the mixer's mutex. Every
// CAESoundBuffer method takes the same mutex, so the game, stream and smooth fade threads can call them as they called
// DirectSound's. The sample data may be written without the mutex only while the buffer isn't playing (SetAudioData's
// fill); a playing buffer's data goes through Write
#pragma once

#include "../Core/dma.h"

#include <mutex>

#include <vector>

// GetStatus' bits, as DirectSound's DSBSTATUS_PLAYING and DSBSTATUS_LOOPING
#define AE_BUFFER_STATUS_PLAYING 0x1
#define AE_BUFFER_STATUS_LOOPING 0x4

// the volumes' range in hundredths of a decibel, as DirectSound's DSBVOLUME_MIN and DSBVOLUME_MAX
#define AE_BUFFER_VOLUME_MIN (-10000)
#define AE_BUFFER_VOLUME_MAX 0

// the parametric eq bands a buffer can have, as the streaming channel's two DirectSound ParamEq effects
#define AE_BUFFER_MAX_EQ_BANDS 2

// a buffer's sample format: 16-bit pcm, mono or stereo (WAVEFORMATEX's fields the channels use)
struct tAEWaveFormat
{
    UInt16 nChannels;
    UInt32 nSamplesPerSec;
    UInt32 nAvgBytesPerSec;
    UInt16 nBlockAlign;
    UInt16 wBitsPerSample;
};

// a peaking eq band, as DirectSound's DSFXParamEq: centre in Hz, bandwidth in semitones, gain in dB
struct tAEParamEq
{
    float fCenter;
    float fBandwidth;
    float fGain;
};

class CAEAudioMixer;

// one playback voice, in IDirectSoundBuffer's place. Reference counted as DirectSound's were: the smooth fade thread
// keeps a buffer alive while it fades it out
class CAESoundBuffer
{
    friend class CAEAudioMixer;

    long m_nRefs;
    UInt8* m_pData;
    UInt32 m_nBytes;
    UInt32 m_nFrames;
    UInt16 m_nChannels;
    bool m_b3D;
    UInt32 m_nStatus;
    Int32 m_nVolume;
    UInt32 m_nFrequency;
    UInt32 m_nFrame;    // the play cursor, in frames
    double m_fFraction; // the play cursor's fraction of a frame
    float m_fPosition[3];
    float m_fGain[2];     // the target gains of the left and right outputs
    float m_fLastGain[2]; // the gains the last mix ended on, ramped from to avoid clicks
    bool m_bFirstMix;
    bool m_bEQEnabled;
    tAEParamEq m_EQ[AE_BUFFER_MAX_EQ_BANDS];
    void* m_pEQFilters[AE_BUFFER_MAX_EQ_BANDS]; // ma_peak2, kept opaque to keep miniaudio.h out of the game's headers

    CAESoundBuffer(UInt32 numBytes, UInt16 numChannels, UInt32 sampleRate, bool b3D);
    ~CAESoundBuffer();
    void UpdateGains();
    void UpdateEQ();
    void Mix(float* pOut, UInt32 numFrames, UInt32 outputRate);

public:
    // a silent stopped buffer, or NULL without a mixer
    static CAESoundBuffer* Create(UInt32 numBytes, const tAEWaveFormat& format, bool b3D);

    long AddRef();
    long Release();

    UInt32 GetSize()
    {
        return m_nBytes;
    }
    // the sample data, to fill while the buffer isn't playing
    void* GetData()
    {
        return m_pData;
    }
    // copies to the sample data under the mixer's lock, clipped to the buffer
    void Write(UInt32 offset, const void* pSrc, UInt32 numBytes);

    void Play(bool bLooping);
    void Stop();
    UInt32 GetStatus();
    Int32 GetVolume();
    void SetVolume(Int32 volume);
    UInt32 GetFrequency();
    void SetFrequency(UInt32 frequency);
    UInt32 GetCurrentPosition();
    void SetCurrentPosition(UInt32 offset);
    // the source's position relative to the listener, for 3D buffers: x right, y forward, z down
    void SetPosition(float x, float y, float z);
    void SetEQ(bool bEnabled, const tAEParamEq* pBands);
};

// the playback device and the buffers it mixes
class CAEAudioMixer
{
    friend class CAESoundBuffer;

    std::mutex m_Mutex;
    std::vector<CAESoundBuffer*> m_Buffers;
    void* m_pDevice; // ma_device
    UInt32 m_nOutputRate;
    std::vector<float> m_MixBuffer;

public:
    // the device's data callback, on miniaudio's thread
    static void DataCallback(void* pDevice, void* pOutput, const void* pInput, UInt32 frameCount);
    CAEAudioMixer();
    ~CAEAudioMixer();
    bool Initialise(UInt32 sampleRate);
    void Shutdown();
    bool IsInitialised()
    {
        return m_pDevice != NULL;
    }
    UInt32 GetOutputRate()
    {
        return m_nOutputRate;
    }
};

extern CAEAudioMixer AEAudioMixer;
