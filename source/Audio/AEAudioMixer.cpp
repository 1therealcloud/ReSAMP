// the audio output on openal soft in DirectSound's place (AEAudioMixer.h)
#include "AEAudioMixer.h"

#include "../GUI/console.h"

#define AL_ALEXT_PROTOTYPES
#include <AL/al.h>
#include <AL/alc.h>
#include <AL/alext.h>
#include <AL/efx-presets.h>

#include <atomic>
#include <math.h>
#include <stdio.h>
#include <string.h>

CAEAudioMixer AEAudioMixer;

// hundredths of a decibel to an amplitude, the minimum being silence as DirectSound's
static float VolumeToGain(int32 volume)
{
    if (volume <= AE_BUFFER_VOLUME_MIN)
        return 0.0f;
    if (volume >= AE_BUFFER_VOLUME_MAX)
        return 1.0f;
    return powf(10.0f, volume / 2000.0f);
}

// EAX's environments in its order, as openal soft's efx presets
static const EFXEAXREVERBPROPERTIES s_aReverbPresets[] = {
    EFX_REVERB_PRESET_GENERIC,         EFX_REVERB_PRESET_PADDEDCELL, EFX_REVERB_PRESET_ROOM,       EFX_REVERB_PRESET_BATHROOM,
    EFX_REVERB_PRESET_LIVINGROOM,      EFX_REVERB_PRESET_STONEROOM,  EFX_REVERB_PRESET_AUDITORIUM, EFX_REVERB_PRESET_CONCERTHALL,
    EFX_REVERB_PRESET_CAVE,            EFX_REVERB_PRESET_ARENA,      EFX_REVERB_PRESET_HANGAR,     EFX_REVERB_PRESET_CARPETEDHALLWAY,
    EFX_REVERB_PRESET_HALLWAY,         EFX_REVERB_PRESET_STONECORRIDOR, EFX_REVERB_PRESET_ALLEY,   EFX_REVERB_PRESET_FOREST,
    EFX_REVERB_PRESET_CITY,            EFX_REVERB_PRESET_MOUNTAINS,  EFX_REVERB_PRESET_QUARRY,     EFX_REVERB_PRESET_PLAIN,
    EFX_REVERB_PRESET_PARKINGLOT,      EFX_REVERB_PRESET_SEWERPIPE,  EFX_REVERB_PRESET_UNDERWATER, EFX_REVERB_PRESET_DRUGGED,
    EFX_REVERB_PRESET_DIZZY,           EFX_REVERB_PRESET_PSYCHOTIC,
};

CAESoundBuffer::CAESoundBuffer(uint32 numBytes, uint16 numChannels, uint32 sampleRate, bool b3D) :
    m_nRefs(1), m_nBytes(numBytes), m_nChannels(numChannels), m_nSampleRate(sampleRate), m_b3D(b3D), m_nVolume(AE_BUFFER_VOLUME_MAX), m_nSource(0), m_nBuffer(0),
    m_nCursor(0), m_bLooping(false), m_bEnded(false), m_bEQEnabled(false)
{
    m_nLoopBytes = numBytes / (numChannels * 2) * (numChannels * 2);
    m_pData = new uint8[numBytes];
    memset(m_pData, 0, numBytes);
    memset(m_EQ, 0, sizeof(m_EQ));
    memset(m_EQFilters, 0, sizeof(m_EQFilters));
}

// once the source is stopped the mixer no longer calls the callback
CAESoundBuffer::~CAESoundBuffer()
{
    if (m_nSource)
    {
        alSourceStop(m_nSource);
        alSourcei(m_nSource, AL_BUFFER, 0);
        alDeleteSources(1, &m_nSource);
    }
    if (m_nBuffer)
        alDeleteBuffers(1, &m_nBuffer);
    delete[] m_pData;
}

bool CAESoundBuffer::CreateSource()
{
    alGetError();
    alGenSources(1, &m_nSource);
    if (alGetError() != AL_NO_ERROR)
    {
        m_nSource = 0;
        return false;
    }
    alGenBuffers(1, &m_nBuffer);
    if (alGetError() != AL_NO_ERROR)
    {
        m_nBuffer = 0;
        return false;
    }
    alBufferCallbackSOFT(m_nBuffer, m_nChannels == 1 ? AL_FORMAT_MONO16 : AL_FORMAT_STEREO16, m_nSampleRate, Callback, this);
    alSourcei(m_nSource, AL_BUFFER, m_nBuffer);

    // the game does its own distance attenuation and doppler (the listener's settings), a position only places the sound
    alSourcei(m_nSource, AL_SOURCE_RELATIVE, AL_TRUE);
    alSource3f(m_nSource, AL_POSITION, 0.0f, 0.0f, 0.0f);
    if (m_b3D)
    {
        alSourcei(m_nSource, AL_SOURCE_SPATIALIZE_SOFT, AL_TRUE);
        SetReverbSend(true);
    }
    else
        alSourcei(m_nSource, AL_DIRECT_CHANNELS_SOFT, AL_REMIX_UNMATCHED_SOFT);
    alSourcef(m_nSource, AL_GAIN, 1.0f);
    return alGetError() == AL_NO_ERROR;
}

CAESoundBuffer* CAESoundBuffer::Create(uint32 numBytes, const tAEWaveFormat& format, bool b3D)
{
    if (!AEAudioMixer.IsInitialised() || !numBytes || format.wBitsPerSample != 16 || (format.nChannels != 1 && format.nChannels != 2))
        return NULL;

    CAESoundBuffer* pBuffer = new CAESoundBuffer(numBytes, format.nChannels, format.nSamplesPerSec, b3D);
    if (!pBuffer->CreateSource())
    {
        delete pBuffer;
        return NULL;
    }

    std::lock_guard<std::mutex> lock(AEAudioMixer.m_Mutex);
    AEAudioMixer.m_Buffers.push_back(pBuffer);
    return pBuffer;
}

long CAESoundBuffer::AddRef()
{
    std::lock_guard<std::mutex> lock(AEAudioMixer.m_Mutex);
    return ++m_nRefs;
}

long CAESoundBuffer::Release()
{
    long refs;
    {
        std::lock_guard<std::mutex> lock(AEAudioMixer.m_Mutex);
        refs = --m_nRefs;
        if (refs == 0)
        {
            std::vector<CAESoundBuffer*>& buffers = AEAudioMixer.m_Buffers;
            for (size_t i = 0; i < buffers.size(); i++)
            {
                if (buffers[i] == this)
                {
                    buffers.erase(buffers.begin() + i);
                    break;
                }
            }
        }
    }
    if (refs == 0)
        delete this;
    return refs;
}

void CAESoundBuffer::Write(uint32 offset, const void* pSrc, uint32 numBytes)
{
    std::lock_guard<std::mutex> lock(m_Lock);
    if (offset >= m_nBytes)
        return;
    if (numBytes > m_nBytes - offset)
        numBytes = m_nBytes - offset;
    memcpy(m_pData + offset, pSrc, numBytes);
}

// on a playing buffer only the looping changes, as DirectSound's. One that was read to its end but still plays it out
// starts again
void CAESoundBuffer::Play(bool bLooping)
{
    ALint state = AL_STOPPED;
    alGetSourcei(m_nSource, AL_SOURCE_STATE, &state);
    bool bStart;
    {
        std::lock_guard<std::mutex> lock(m_Lock);
        m_bLooping = bLooping;
        bStart = state != AL_PLAYING || m_bEnded;
        if (bStart)
            m_bEnded = false;
    }
    if (bStart)
        alSourcePlay(m_nSource);
}

// as DirectSound's, the play cursor stays where it was
void CAESoundBuffer::Stop()
{
    alSourceStop(m_nSource);
}

uint32 CAESoundBuffer::GetStatus()
{
    ALint state = AL_STOPPED;
    alGetSourcei(m_nSource, AL_SOURCE_STATE, &state);
    if (state != AL_PLAYING)
        return 0;
    std::lock_guard<std::mutex> lock(m_Lock);
    return AE_BUFFER_STATUS_PLAYING | (m_bLooping ? AE_BUFFER_STATUS_LOOPING : 0);
}

int32 CAESoundBuffer::GetVolume()
{
    return m_nVolume;
}

void CAESoundBuffer::SetVolume(int32 volume)
{
    if (volume < AE_BUFFER_VOLUME_MIN)
        volume = AE_BUFFER_VOLUME_MIN;
    else if (volume > AE_BUFFER_VOLUME_MAX)
        volume = AE_BUFFER_VOLUME_MAX;
    m_nVolume = volume;
    alSourcef(m_nSource, AL_GAIN, VolumeToGain(volume));
}

// DirectSound's range, 100 Hz to 200 kHz
void CAESoundBuffer::SetFrequency(uint32 frequency)
{
    if (frequency < 100)
        frequency = 100;
    else if (frequency > 200000)
        frequency = 200000;
    alSourcef(m_nSource, AL_PITCH, (float)frequency / m_nSampleRate);
}

// the cursor is where the mixer has read to, a little ahead of what's heard, as DirectSound's play cursor
uint32 CAESoundBuffer::GetCurrentPosition()
{
    std::lock_guard<std::mutex> lock(m_Lock);
    return m_nCursor;
}

void CAESoundBuffer::SetCurrentPosition(uint32 offset)
{
    std::lock_guard<std::mutex> lock(m_Lock);
    uint32 blockAlign = m_nChannels * 2;
    m_nCursor = offset < m_nLoopBytes ? offset / blockAlign * blockAlign : 0;
    m_bEnded = false;
}

// openal's listener looks down -z with y up
void CAESoundBuffer::SetPosition(float x, float y, float z)
{
    if (m_b3D)
        alSource3f(m_nSource, AL_POSITION, x, -z, -y);
}

void CAESoundBuffer::SetReverbSend(bool bOn)
{
    if (m_b3D && AEAudioMixer.m_nReverbSlot)
        alSource3i(m_nSource, AL_AUXILIARY_SEND_FILTER, bOn ? AEAudioMixer.m_nReverbSlot : AL_EFFECTSLOT_NULL, 0, AL_FILTER_NULL);
}

void CAESoundBuffer::SetEQ(bool bEnabled, const tAEParamEq* pBands)
{
    std::lock_guard<std::mutex> lock(m_Lock);
    m_bEQEnabled = bEnabled;
    if (bEnabled)
    {
        memcpy(m_EQ, pBands, sizeof(m_EQ));
        UpdateEQ();
    }
}

// under the lock: DirectSound's ParamEq bandwidth is in semitones, rbj's peaking biquad takes a q. A change keeps the
// filters' state. It runs on the buffer's samples as the source reads them, as DirectSound ran its effects before mixing
void CAESoundBuffer::UpdateEQ()
{
    for (int i = 0; i < AE_BUFFER_MAX_EQ_BANDS; i++)
    {
        double octaves = (m_EQ[i].fBandwidth < 1.0f ? 1.0 : m_EQ[i].fBandwidth) / 12.0;
        double q = sqrt(pow(2.0, octaves)) / (pow(2.0, octaves) - 1.0);
        double centre = m_EQ[i].fCenter < 80.0f ? 80.0 : m_EQ[i].fCenter;
        double a = pow(10.0, m_EQ[i].fGain / 40.0);
        double w0 = 2.0 * M_PI * centre / m_nSampleRate;
        double alpha = sin(w0) / (2.0 * q);
        double a0 = 1.0 + alpha / a;

        tAEPeakFilter& filter = m_EQFilters[i];
        filter.b0 = (float)((1.0 + alpha * a) / a0);
        filter.b1 = (float)(-2.0 * cos(w0) / a0);
        filter.b2 = (float)((1.0 - alpha * a) / a0);
        filter.a1 = filter.b1;
        filter.a2 = (float)((1.0 - alpha / a) / a0);
    }
}

// under the lock: the bytes from the cursor, fewer at a sound's end, which stops the source once it has played them.
// A sound that isn't looped leaves its cursor back at the start, as DirectSound's
int32 CAESoundBuffer::Read(void* pOut, int32 numBytes)
{
    uint8* pDst = (uint8*)pOut;
    int32 given = 0;

    while (given < numBytes && m_nLoopBytes && !m_bEnded)
    {
        if (m_nCursor >= m_nLoopBytes)
        {
            if (!m_bLooping)
            {
                m_bEnded = true;
                break;
            }
            m_nCursor = 0;
        }
        uint32 part = m_nLoopBytes - m_nCursor;
        if (part > (uint32)(numBytes - given))
            part = numBytes - given;
        memcpy(pDst + given, m_pData + m_nCursor, part);
        given += part;
        m_nCursor += part;
    }
    if (m_nCursor >= m_nLoopBytes && !m_bLooping)
    {
        m_bEnded = true;
        m_nCursor = 0;
    }

    if (m_bEQEnabled && given)
    {
        int16* pSamples = (int16*)pDst;
        uint32 numFrames = given / (m_nChannels * 2);
        for (int b = 0; b < AE_BUFFER_MAX_EQ_BANDS; b++)
        {
            tAEPeakFilter& filter = m_EQFilters[b];
            for (uint32 i = 0; i < numFrames * m_nChannels; i++)
            {
                int32 c = i % m_nChannels;
                float x = pSamples[i];
                float y = filter.b0 * x + filter.z1[c];
                filter.z1[c] = filter.b1 * x - filter.a1 * y + filter.z2[c];
                filter.z2[c] = filter.b2 * x - filter.a2 * y;
                pSamples[i] = (int16)(y < -32768.0f ? -32768.0f : y > 32767.0f ? 32767.0f : y);
            }
        }
    }
    return given;
}

// on openal's mixer thread
int32 CAESoundBuffer::Callback(void* pUser, void* pOut, int32 numBytes) noexcept
{
    CAESoundBuffer* pBuffer = (CAESoundBuffer*)pUser;
    std::lock_guard<std::mutex> lock(pBuffer->m_Lock);
    return pBuffer->Read(pOut, numBytes);
}

// on openal's event thread, which mustn't call into openal: the device is reopened on the game's
static std::atomic<bool> s_bDefaultDeviceChanged;
static const ALCenum s_aDeviceEvents[] = {ALC_EVENT_TYPE_DEFAULT_DEVICE_CHANGED_SOFT};

static void ALC_APIENTRY DeviceEventCallback(ALCenum eventType, ALCenum deviceType, ALCdevice* pDevice, ALCsizei length, const ALCchar* pMessage, void* pUser) noexcept
{
    if (eventType == ALC_EVENT_TYPE_DEFAULT_DEVICE_CHANGED_SOFT && deviceType == ALC_PLAYBACK_DEVICE_SOFT)
        s_bDefaultDeviceChanged = true;
}

static void GetDeviceText(ALCdevice* pDevice, char* pText, size_t size)
{
    ALCint frequency = 0;
    alcGetIntegerv(pDevice, ALC_FREQUENCY, 1, &frequency);
    const ALCchar* pName = alcGetString(pDevice, ALC_ALL_DEVICES_SPECIFIER);
    snprintf(pText, size, "%s, %d hz", pName ? pName : "unknown", frequency);
}

static void PrintDevice(ALCdevice* pDevice)
{
    char text[256];
    GetDeviceText(pDevice, text, sizeof(text));
    CConsole::Print("* sound: %s", text);
}

CAEAudioMixer::CAEAudioMixer() : m_pDevice(NULL), m_pContext(NULL), m_nReverbEffect(0), m_nReverbSlot(0) {}

// at exit without CAEAudioHardware::Terminate only the device is closed: the smooth fade thread, destroyed in another
// unit's order, may still hold buffers, their openal calls then do nothing
CAEAudioMixer::~CAEAudioMixer()
{
    if (m_pContext)
    {
        alcMakeContextCurrent(NULL);
        alcDestroyContext((ALCcontext*)m_pContext);
        m_pContext = NULL;
    }
    if (m_pDevice)
    {
        alcCloseDevice((ALCdevice*)m_pDevice);
        m_pDevice = NULL;
    }
}

bool CAEAudioMixer::Initialise(uint32 sampleRate)
{
    if (m_pDevice)
        return true;

    ALCdevice* pDevice = alcOpenDevice(NULL);
    if (!pDevice)
        return false;

    // no hrtf, it dulls the sound
    const ALCint attributes[] = {ALC_FREQUENCY, (ALCint)sampleRate, ALC_HRTF_SOFT, ALC_FALSE, 0};
    static_assert(sizeof(attributes) == sizeof(m_aAttributes), "attributes");
    memcpy(m_aAttributes, attributes, sizeof(attributes));
    ALCcontext* pContext = alcCreateContext(pDevice, attributes);
    if (!pContext || !alcMakeContextCurrent(pContext))
    {
        if (pContext)
            alcDestroyContext(pContext);
        alcCloseDevice(pDevice);
        return false;
    }
    m_pDevice = pDevice;
    m_pContext = pContext;

    alDistanceModel(AL_NONE);
    alDopplerFactor(0.0f);

    // silent until the game sets its reverb
    alGetError();
    alGenEffects(1, &m_nReverbEffect);
    alGenAuxiliaryEffectSlots(1, &m_nReverbSlot);
    if (alGetError() == AL_NO_ERROR)
    {
        alEffecti(m_nReverbEffect, AL_EFFECT_TYPE, AL_EFFECT_EAXREVERB);
        alAuxiliaryEffectSlotf(m_nReverbSlot, AL_EFFECTSLOT_GAIN, 1.0f);
    }
    else
    {
        if (m_nReverbSlot)
            alDeleteAuxiliaryEffectSlots(1, &m_nReverbSlot);
        if (m_nReverbEffect)
            alDeleteEffects(1, &m_nReverbEffect);
        m_nReverbSlot = m_nReverbEffect = 0;
    }

    s_bDefaultDeviceChanged = false;
    alcEventCallbackSOFT(DeviceEventCallback, NULL);
    alcEventControlSOFT(1, s_aDeviceEvents, ALC_TRUE);

    PrintDevice(pDevice);
    return true;
}

void CAEAudioMixer::Service()
{
    if (!m_pDevice || !s_bDefaultDeviceChanged.exchange(false))
        return;
    if (alcReopenDeviceSOFT((ALCdevice*)m_pDevice, NULL, (const ALCint*)m_aAttributes))
        PrintDevice((ALCdevice*)m_pDevice);
}

void CAEAudioMixer::GetDeviceInfo(char* pText, size_t size)
{
    if (m_pDevice)
        GetDeviceText((ALCdevice*)m_pDevice, pText, size);
    else
        snprintf(pText, size, "none");
}

void CAEAudioMixer::GetHrtfInfo(char* pText, size_t size)
{
    ALCint status = ALC_HRTF_DISABLED_SOFT;
    if (m_pDevice)
        alcGetIntegerv((ALCdevice*)m_pDevice, ALC_HRTF_STATUS_SOFT, 1, &status);
    const ALCchar* pName = m_pDevice ? alcGetString((ALCdevice*)m_pDevice, ALC_HRTF_SPECIFIER_SOFT) : NULL;
    switch (status)
    {
        case ALC_HRTF_ENABLED_SOFT:
        case ALC_HRTF_REQUIRED_SOFT:
        case ALC_HRTF_HEADPHONES_DETECTED_SOFT:
            snprintf(pText, size, "on%s, %s", status == ALC_HRTF_HEADPHONES_DETECTED_SOFT ? " with headphones" : "", pName ? pName : "unknown");
            break;
        case ALC_HRTF_UNSUPPORTED_FORMAT_SOFT:
            snprintf(pText, size, "off, the output isn't stereo");
            break;
        default:
            snprintf(pText, size, "off");
            break;
    }
}

// the buffers still alive (the smooth fade thread's) are freed with the device
void CAEAudioMixer::Shutdown()
{
    if (!m_pDevice)
        return;

    for (size_t i = 0; i < m_Buffers.size(); i++)
        delete m_Buffers[i];
    m_Buffers.clear();

    if (m_nReverbSlot)
    {
        alDeleteAuxiliaryEffectSlots(1, &m_nReverbSlot);
        alDeleteEffects(1, &m_nReverbEffect);
        m_nReverbSlot = m_nReverbEffect = 0;
    }

    alcEventControlSOFT(1, s_aDeviceEvents, ALC_FALSE);
    alcEventCallbackSOFT(NULL, NULL);

    alcMakeContextCurrent(NULL);
    alcDestroyContext((ALCcontext*)m_pContext);
    m_pContext = NULL;
    alcCloseDevice((ALCdevice*)m_pDevice);
    m_pDevice = NULL;
}

// the preset with EAX's room in place of its own, as EAXREVERB_ENVIRONMENT then EAXREVERB_ROOM set it. The effect is
// loaded into the slot again for the change to apply
void CAEAudioMixer::SetReverb(int32 environment, int32 room)
{
    if (!m_nReverbSlot || environment < 0 || environment >= (int32)(sizeof(s_aReverbPresets) / sizeof(s_aReverbPresets[0])))
        return;

    const EFXEAXREVERBPROPERTIES& preset = s_aReverbPresets[environment];
    ALuint effect = m_nReverbEffect;
    alEffectf(effect, AL_EAXREVERB_DENSITY, preset.flDensity);
    alEffectf(effect, AL_EAXREVERB_DIFFUSION, preset.flDiffusion);
    alEffectf(effect, AL_EAXREVERB_GAIN, VolumeToGain(room));
    alEffectf(effect, AL_EAXREVERB_GAINHF, preset.flGainHF);
    alEffectf(effect, AL_EAXREVERB_GAINLF, preset.flGainLF);
    alEffectf(effect, AL_EAXREVERB_DECAY_TIME, preset.flDecayTime);
    alEffectf(effect, AL_EAXREVERB_DECAY_HFRATIO, preset.flDecayHFRatio);
    alEffectf(effect, AL_EAXREVERB_DECAY_LFRATIO, preset.flDecayLFRatio);
    alEffectf(effect, AL_EAXREVERB_REFLECTIONS_GAIN, preset.flReflectionsGain);
    alEffectf(effect, AL_EAXREVERB_REFLECTIONS_DELAY, preset.flReflectionsDelay);
    alEffectfv(effect, AL_EAXREVERB_REFLECTIONS_PAN, preset.flReflectionsPan);
    alEffectf(effect, AL_EAXREVERB_LATE_REVERB_GAIN, preset.flLateReverbGain);
    alEffectf(effect, AL_EAXREVERB_LATE_REVERB_DELAY, preset.flLateReverbDelay);
    alEffectfv(effect, AL_EAXREVERB_LATE_REVERB_PAN, preset.flLateReverbPan);
    alEffectf(effect, AL_EAXREVERB_ECHO_TIME, preset.flEchoTime);
    alEffectf(effect, AL_EAXREVERB_ECHO_DEPTH, preset.flEchoDepth);
    alEffectf(effect, AL_EAXREVERB_MODULATION_TIME, preset.flModulationTime);
    alEffectf(effect, AL_EAXREVERB_MODULATION_DEPTH, preset.flModulationDepth);
    alEffectf(effect, AL_EAXREVERB_AIR_ABSORPTION_GAINHF, preset.flAirAbsorptionGainHF);
    alEffectf(effect, AL_EAXREVERB_HFREFERENCE, preset.flHFReference);
    alEffectf(effect, AL_EAXREVERB_LFREFERENCE, preset.flLFReference);
    alEffectf(effect, AL_EAXREVERB_ROOM_ROLLOFF_FACTOR, preset.flRoomRolloffFactor);
    alEffecti(effect, AL_EAXREVERB_DECAY_HFLIMIT, preset.iDecayHFLimit);
    alAuxiliaryEffectSloti(m_nReverbSlot, AL_EFFECTSLOT_EFFECT, effect);
}

// the listener's gain doesn't reach the reverb's tail, the slot is muted too
void CAEAudioMixer::SetMuted(bool bMuted)
{
    if (!m_pContext)
        return;
    alListenerf(AL_GAIN, bMuted ? 0.0f : 1.0f);
    if (m_nReverbSlot)
        alAuxiliaryEffectSlotf(m_nReverbSlot, AL_EFFECTSLOT_GAIN, bMuted ? 0.0f : 1.0f);
}
