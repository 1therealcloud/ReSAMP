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
    uint16 nChannels;
    uint32 nSamplesPerSec;
    uint32 nAvgBytesPerSec;
    uint16 nBlockAlign;
    uint16 wBitsPerSample;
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
    uint8* m_pData;
    uint32 m_nBytes;
    uint32 m_nFrames;
    uint16 m_nChannels;
    bool m_b3D;
    uint32 m_nStatus;
    int32 m_nVolume;
    uint32 m_nFrequency;
    uint32 m_nFrame;    // the play cursor, in frames
    double m_fFraction; // the play cursor's fraction of a frame
    float m_fPosition[3];
    float m_fGain[2];     // the target gains of the left and right outputs
    float m_fLastGain[2]; // the gains the last mix ended on, ramped from to avoid clicks
    bool m_bFirstMix;
    bool m_bEQEnabled;
    tAEParamEq m_EQ[AE_BUFFER_MAX_EQ_BANDS];
    void* m_pEQFilters[AE_BUFFER_MAX_EQ_BANDS]; // ma_peak2, kept opaque to keep miniaudio.h out of the game's headers

    CAESoundBuffer(uint32 numBytes, uint16 numChannels, uint32 sampleRate, bool b3D);
    ~CAESoundBuffer();
    void UpdateGains();
    void UpdateEQ();
    void Mix(float* pOut, uint32 numFrames, uint32 outputRate);

public:
    // a silent stopped buffer, or NULL without a mixer
    static CAESoundBuffer* Create(uint32 numBytes, const tAEWaveFormat& format, bool b3D);

    long AddRef();
    long Release();

    uint32 GetSize()
    {
        return m_nBytes;
    }
    // the sample data, to fill while the buffer isn't playing
    void* GetData()
    {
        return m_pData;
    }
    // copies to the sample data under the mixer's lock, clipped to the buffer
    void Write(uint32 offset, const void* pSrc, uint32 numBytes);

    void Play(bool bLooping);
    void Stop();
    uint32 GetStatus();
    int32 GetVolume();
    void SetVolume(int32 volume);
    void SetFrequency(uint32 frequency);
    uint32 GetCurrentPosition();
    void SetCurrentPosition(uint32 offset);
    // the source's position relative to the listener, for 3D buffers: x right, y forward, z down
    void SetPosition(float x, float y, float z);
    void SetEQ(bool bEnabled, const tAEParamEq* pBands);
};

// the playback device and the buffers it mixes, then its data sources
class CAEAudioMixer
{
    friend class CAESoundBuffer;

    std::mutex m_Mutex;
    std::vector<CAESoundBuffer*> m_Buffers;
    std::vector<void*> m_Sources; // ma_data_source
    void* m_pDevice;              // ma_device
    uint32 m_nOutputRate;
    std::vector<float> m_MixBuffer;
    bool m_bMuted;

public:
    // the device's data callback, on miniaudio's thread
    static void DataCallback(void* pDevice, void* pOutput, const void* pInput, uint32 frameCount);
    CAEAudioMixer();
    ~CAEAudioMixer();
    bool Initialise(uint32 sampleRate);
    void Shutdown();
    bool IsInitialised()
    {
        return m_pDevice != NULL;
    }
    uint32 GetOutputRate()
    {
        return m_nOutputRate;
    }
    // a miniaudio data source of f32 stereo at the output rate, read on the device thread under the mixer's lock, so
    // its read must not block. Returns false without a mixer
    bool AddSource(void* pDataSource);
    // once it returns the device thread no longer reads the source
    void RemoveSource(void* pDataSource);
    // muted, everything mixes on (buffers play out, sources drain) but the output is silence
    void SetMuted(bool bMuted);
};

extern CAEAudioMixer AEAudioMixer;
