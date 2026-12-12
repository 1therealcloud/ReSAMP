// the portable audio output in DirectSound's place, on openal soft. The channels keep DirectSound's model: each owns a
// CAESoundBuffer of 16-bit pcm, with a play cursor, volume in hundredths of a decibel, a frequency, a 3D position,
// looping, play and stop, and the engine refills it as before.
//
// a buffer is an openal source playing a callback buffer that reads the buffer's memory at its cursor, so the cursor
// and Write keep DirectSound's meaning: a ring the streaming channel refills behind the cursor, a static sound's loop.
//
// threading: openal's mixer thread calls a buffer's callback under the buffer's own lock, the game, stream and smooth
// fade threads call its methods as they called DirectSound's. No openal call is made under that lock: stopping a source
// waits for the mixer. The sample data may be written without the lock only while the buffer isn't playing
// (SetAudioData's fill); a playing buffer's data goes through Write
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
    uint32 m_nLoopBytes; // the whole frames' bytes
    uint16 m_nChannels;
    uint32 m_nSampleRate;
    bool m_b3D;
    int32 m_nVolume;
    uint32 m_nSource; // ALuint
    uint32 m_nBuffer; // ALuint

    // the callback's state
    std::mutex m_Lock;
    uint32 m_nCursor;
    bool m_bLooping;
    bool m_bEnded; // a sound that isn't looped has been read to its end, the source plays out what it was given
    bool m_bEQEnabled;
    tAEParamEq m_EQ[AE_BUFFER_MAX_EQ_BANDS];
    void* m_pEQFilters[AE_BUFFER_MAX_EQ_BANDS]; // ma_peak2, kept opaque to keep miniaudio.h out of the game's headers

    CAESoundBuffer(uint32 numBytes, uint16 numChannels, uint32 sampleRate, bool b3D);
    ~CAESoundBuffer();
    bool CreateSource();
    void UpdateEQ();
    int32 Read(void* pOut, int32 numBytes);
    static int32 Callback(void* pUser, void* pOut, int32 numBytes) noexcept;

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
    // copies to the sample data under the lock, clipped to the buffer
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
    // a 3D buffer's send to the reverb, on from the start as EAX's default source room
    void SetReverbSend(bool bOn);
};

// the playback device and the buffers it plays, then its data sources
class CAEAudioMixer
{
    friend class CAESoundBuffer;

    struct tSource
    {
        void* pDataSource; // ma_data_source
        uint32 nSource;    // ALuint
        uint32 nBuffer;    // ALuint
    };

    std::mutex m_Mutex;
    std::vector<CAESoundBuffer*> m_Buffers;
    std::vector<tSource> m_Sources;
    void* m_pDevice;  // ALCdevice
    void* m_pContext; // ALCcontext
    uint32 m_nOutputRate;
    uint32 m_nReverbEffect; // ALuint
    uint32 m_nReverbSlot;   // ALuint

public:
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
    // a miniaudio data source of f32 stereo at the output rate, read on openal's mixer thread, so its read must not
    // block. Returns false without a mixer
    bool AddSource(void* pDataSource);
    // once it returns the mixer thread no longer reads the source
    void RemoveSource(void* pDataSource);
    // muted, everything plays on (buffers play out, sources drain) but the output is silence
    void SetMuted(bool bMuted);
    // EAX's reverb: one of its environments (eReverbEnvironments' order) at a room level in hundredths of a decibel
    void SetReverb(int32 environment, int32 room);
};

extern CAEAudioMixer AEAudioMixer;
