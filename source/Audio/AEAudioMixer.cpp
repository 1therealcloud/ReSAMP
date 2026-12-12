// the software mixer in DirectSound's place (AEAudioMixer.h)
#include "AEAudioMixer.h"

#include "../GUI/console.h"

#include <miniaudio.h>

#include <math.h>
#include <string.h>

CAEAudioMixer AEAudioMixer;

// the 3D buffers' panning: DirectSound's listener (InitialisePrimaryBuffer's) had no rolloff and no doppler, so a
// position only moved the sound between the speakers
// deviation: a balance law on the source's azimuth, the far side falling to silence at 90 degrees, in place of
// DirectSound's own 3D panning, whose curve isn't documented
static void GetPanGains(const float* pPosition, float* pLeft, float* pRight)
{
    float distance = sqrtf(pPosition[0] * pPosition[0] + pPosition[1] * pPosition[1] + pPosition[2] * pPosition[2]);
    float pan = distance > 0.0001f ? pPosition[0] / distance : 0.0f;

    if (pan > 1.0f)
        pan = 1.0f;
    else if (pan < -1.0f)
        pan = -1.0f;

    *pLeft = pan > 0.0f ? sqrtf(1.0f - pan) : 1.0f;
    *pRight = pan < 0.0f ? sqrtf(1.0f + pan) : 1.0f;
}

// hundredths of a decibel to an amplitude, the minimum being silence as DirectSound's
static float VolumeToGain(int32 volume)
{
    if (volume <= AE_BUFFER_VOLUME_MIN)
        return 0.0f;
    if (volume >= AE_BUFFER_VOLUME_MAX)
        return 1.0f;
    return powf(10.0f, volume / 2000.0f);
}

CAESoundBuffer::CAESoundBuffer(uint32 numBytes, uint16 numChannels, uint32 sampleRate, bool b3D) :
    m_nRefs(1), m_nBytes(numBytes), m_nChannels(numChannels), m_b3D(b3D), m_nStatus(0), m_nVolume(AE_BUFFER_VOLUME_MAX), m_nFrequency(sampleRate), m_nFrame(0), m_fFraction(0.0),
    m_bFirstMix(true), m_bEQEnabled(false)
{
    m_nFrames = numBytes / (numChannels * 2);
    m_pData = new uint8[numBytes];
    memset(m_pData, 0, numBytes);
    m_fPosition[0] = m_fPosition[1] = m_fPosition[2] = 0.0f;
    m_fLastGain[0] = m_fLastGain[1] = 0.0f;
    memset(m_EQ, 0, sizeof(m_EQ));
    for (int i = 0; i < AE_BUFFER_MAX_EQ_BANDS; i++)
        m_pEQFilters[i] = NULL;
    UpdateGains();
}

CAESoundBuffer::~CAESoundBuffer()
{
    for (int i = 0; i < AE_BUFFER_MAX_EQ_BANDS; i++)
    {
        if (m_pEQFilters[i])
        {
            ma_peak2_uninit((ma_peak2*)m_pEQFilters[i], NULL);
            delete (ma_peak2*)m_pEQFilters[i];
        }
    }
    delete[] m_pData;
}

CAESoundBuffer* CAESoundBuffer::Create(uint32 numBytes, const tAEWaveFormat& format, bool b3D)
{
    if (!AEAudioMixer.IsInitialised() || !numBytes || format.wBitsPerSample != 16 || (format.nChannels != 1 && format.nChannels != 2))
        return NULL;

    CAESoundBuffer* pBuffer = new CAESoundBuffer(numBytes, format.nChannels, format.nSamplesPerSec, b3D);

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
    std::lock_guard<std::mutex> lock(AEAudioMixer.m_Mutex);
    if (offset >= m_nBytes)
        return;
    if (numBytes > m_nBytes - offset)
        numBytes = m_nBytes - offset;
    memcpy(m_pData + offset, pSrc, numBytes);
}

void CAESoundBuffer::Play(bool bLooping)
{
    std::lock_guard<std::mutex> lock(AEAudioMixer.m_Mutex);
    if (!(m_nStatus & AE_BUFFER_STATUS_PLAYING))
        m_bFirstMix = true;
    m_nStatus = AE_BUFFER_STATUS_PLAYING | (bLooping ? AE_BUFFER_STATUS_LOOPING : 0);
}

// as DirectSound's, the play cursor stays where it was
void CAESoundBuffer::Stop()
{
    std::lock_guard<std::mutex> lock(AEAudioMixer.m_Mutex);
    m_nStatus = 0;
}

uint32 CAESoundBuffer::GetStatus()
{
    std::lock_guard<std::mutex> lock(AEAudioMixer.m_Mutex);
    return m_nStatus;
}

int32 CAESoundBuffer::GetVolume()
{
    std::lock_guard<std::mutex> lock(AEAudioMixer.m_Mutex);
    return m_nVolume;
}

void CAESoundBuffer::SetVolume(int32 volume)
{
    std::lock_guard<std::mutex> lock(AEAudioMixer.m_Mutex);
    if (volume < AE_BUFFER_VOLUME_MIN)
        volume = AE_BUFFER_VOLUME_MIN;
    else if (volume > AE_BUFFER_VOLUME_MAX)
        volume = AE_BUFFER_VOLUME_MAX;
    m_nVolume = volume;
    UpdateGains();
}

// DirectSound's range, 100 Hz to 200 kHz
void CAESoundBuffer::SetFrequency(uint32 frequency)
{
    std::lock_guard<std::mutex> lock(AEAudioMixer.m_Mutex);
    if (frequency < 100)
        frequency = 100;
    else if (frequency > 200000)
        frequency = 200000;
    m_nFrequency = frequency;
}

uint32 CAESoundBuffer::GetCurrentPosition()
{
    std::lock_guard<std::mutex> lock(AEAudioMixer.m_Mutex);
    return m_nFrame * m_nChannels * 2;
}

void CAESoundBuffer::SetCurrentPosition(uint32 offset)
{
    std::lock_guard<std::mutex> lock(AEAudioMixer.m_Mutex);
    m_nFrame = offset / (m_nChannels * 2);
    if (m_nFrame >= m_nFrames)
        m_nFrame = 0;
    m_fFraction = 0.0;
}

void CAESoundBuffer::SetPosition(float x, float y, float z)
{
    std::lock_guard<std::mutex> lock(AEAudioMixer.m_Mutex);
    m_fPosition[0] = x;
    m_fPosition[1] = y;
    m_fPosition[2] = z;
    UpdateGains();
}

void CAESoundBuffer::SetEQ(bool bEnabled, const tAEParamEq* pBands)
{
    std::lock_guard<std::mutex> lock(AEAudioMixer.m_Mutex);
    m_bEQEnabled = bEnabled;
    if (bEnabled)
    {
        memcpy(m_EQ, pBands, sizeof(m_EQ));
        UpdateEQ();
    }
}

// under the lock
void CAESoundBuffer::UpdateGains()
{
    float gain = VolumeToGain(m_nVolume);

    if (m_b3D)
    {
        float left, right;
        GetPanGains(m_fPosition, &left, &right);
        m_fGain[0] = gain * left;
        m_fGain[1] = gain * right;
    }
    else
        m_fGain[0] = m_fGain[1] = gain;
}

// under the lock: DirectSound's ParamEq bandwidth is in semitones, miniaudio's peaking filter takes a q
void CAESoundBuffer::UpdateEQ()
{
    uint32 rate = AEAudioMixer.m_nOutputRate;

    for (int i = 0; i < AE_BUFFER_MAX_EQ_BANDS; i++)
    {
        double octaves = (m_EQ[i].fBandwidth < 1.0f ? 1.0 : m_EQ[i].fBandwidth) / 12.0;
        double q = sqrt(pow(2.0, octaves)) / (pow(2.0, octaves) - 1.0);
        double centre = m_EQ[i].fCenter < 80.0f ? 80.0 : m_EQ[i].fCenter;
        ma_peak2_config config = ma_peak2_config_init(ma_format_f32, 2, rate, m_EQ[i].fGain, q, centre);

        if (m_pEQFilters[i])
            ma_peak2_reinit(&config, (ma_peak2*)m_pEQFilters[i]);
        else
        {
            ma_peak2* pFilter = new ma_peak2;
            if (ma_peak2_init(&config, NULL, pFilter) != MA_SUCCESS)
            {
                delete pFilter;
                continue;
            }
            m_pEQFilters[i] = pFilter;
        }
    }
}

// under the lock: resamples the buffer from its frequency to the output's, linearly, into pOut (stereo, not added to)
void CAESoundBuffer::Mix(float* pOut, uint32 numFrames, uint32 outputRate)
{
    const int16* pSamples = (const int16*)m_pData;
    double step = (double)m_nFrequency / outputRate;
    bool bLooping = (m_nStatus & AE_BUFFER_STATUS_LOOPING) != 0;
    float startGain[2], gainStep[2];
    uint32 i;

    if (m_bFirstMix)
    {
        m_fLastGain[0] = m_fGain[0];
        m_fLastGain[1] = m_fGain[1];
        m_bFirstMix = false;
    }
    for (int c = 0; c < 2; c++)
    {
        startGain[c] = m_fLastGain[c];
        gainStep[c] = (m_fGain[c] - m_fLastGain[c]) / numFrames;
    }

    for (i = 0; i < numFrames && m_nFrames; i++)
    {
        uint32 next = m_nFrame + 1;
        float left, right;

        if (next >= m_nFrames)
            next = bLooping ? 0 : m_nFrame;

        if (m_nChannels == 1)
        {
            float s0 = pSamples[m_nFrame], s1 = pSamples[next];
            left = right = (s0 + (s1 - s0) * (float)m_fFraction) / 32768.0f;
        }
        else
        {
            float l0 = pSamples[m_nFrame * 2], l1 = pSamples[next * 2];
            float r0 = pSamples[m_nFrame * 2 + 1], r1 = pSamples[next * 2 + 1];
            left = (l0 + (l1 - l0) * (float)m_fFraction) / 32768.0f;
            right = (r0 + (r1 - r0) * (float)m_fFraction) / 32768.0f;
        }

        pOut[i * 2] = left * (startGain[0] + gainStep[0] * (i + 1));
        pOut[i * 2 + 1] = right * (startGain[1] + gainStep[1] * (i + 1));

        m_fFraction += step;
        if (m_fFraction >= 1.0)
        {
            uint32 advance = (uint32)m_fFraction;
            m_fFraction -= advance;
            m_nFrame += advance;
            if (m_nFrame >= m_nFrames)
            {
                if (bLooping)
                    m_nFrame %= m_nFrames;
                else
                {
                    // a one-shot buffer stops at its end, its cursor back at the start
                    m_nFrame = 0;
                    m_fFraction = 0.0;
                    m_nStatus = 0;
                    i++;
                    break;
                }
            }
        }
    }

    for (; i < numFrames; i++)
        pOut[i * 2] = pOut[i * 2 + 1] = 0.0f;

    m_fLastGain[0] = m_fGain[0];
    m_fLastGain[1] = m_fGain[1];

    if (m_bEQEnabled)
    {
        for (int b = 0; b < AE_BUFFER_MAX_EQ_BANDS; b++)
        {
            if (m_pEQFilters[b])
                ma_peak2_process_pcm_frames((ma_peak2*)m_pEQFilters[b], pOut, pOut, numFrames);
        }
    }
}

CAEAudioMixer::CAEAudioMixer() : m_pDevice(NULL), m_nOutputRate(0), m_bMuted(false) {}

// at exit without CAEAudioHardware::Terminate only the device is closed: the smooth fade thread, destroyed in another
// unit's order, may still hold buffers
CAEAudioMixer::~CAEAudioMixer()
{
    if (m_pDevice)
    {
        ma_device_uninit((ma_device*)m_pDevice);
        delete (ma_device*)m_pDevice;
        m_pDevice = NULL;
    }
}

void CAEAudioMixer::DataCallback(void* pDevice, void* pOutput, const void* pInput, uint32 frameCount)
{
    CAEAudioMixer* pMixer = (CAEAudioMixer*)((ma_device*)pDevice)->pUserData;
    float* pOut = (float*)pOutput;
    uint32 numSamples = frameCount * 2;

    memset(pOut, 0, numSamples * sizeof(float));

    std::lock_guard<std::mutex> lock(pMixer->m_Mutex);

    if (pMixer->m_MixBuffer.size() < numSamples)
        pMixer->m_MixBuffer.resize(numSamples);
    float* pVoice = pMixer->m_MixBuffer.data();

    for (size_t b = 0; b < pMixer->m_Buffers.size(); b++)
    {
        CAESoundBuffer* pBuffer = pMixer->m_Buffers[b];

        if (!(pBuffer->m_nStatus & AE_BUFFER_STATUS_PLAYING))
            continue;

        pBuffer->Mix(pVoice, frameCount, pMixer->m_nOutputRate);
        for (uint32 i = 0; i < numSamples; i++)
            pOut[i] += pVoice[i];
    }

    for (size_t s = 0; s < pMixer->m_Sources.size(); s++)
    {
        ma_uint64 framesRead = 0;

        ma_data_source_read_pcm_frames((ma_data_source*)pMixer->m_Sources[s], pVoice, frameCount, &framesRead);
        for (uint32 i = 0; i < (uint32)framesRead * 2; i++)
            pOut[i] += pVoice[i];
    }

    if (pMixer->m_bMuted)
    {
        memset(pOut, 0, numSamples * sizeof(float));
        return;
    }

    for (uint32 i = 0; i < numSamples; i++)
    {
        if (pOut[i] > 1.0f)
            pOut[i] = 1.0f;
        else if (pOut[i] < -1.0f)
            pOut[i] = -1.0f;
    }
}

static void MixerDataCallback(ma_device* pDevice, void* pOutput, const void* pInput, ma_uint32 frameCount)
{
    CAEAudioMixer::DataCallback(pDevice, pOutput, pInput, frameCount);
}

bool CAEAudioMixer::Initialise(uint32 sampleRate)
{
    if (m_pDevice)
        return true;

    ma_device_config config = ma_device_config_init(ma_device_type_playback);
    config.playback.format = ma_format_f32;
    config.playback.channels = 2;
    config.sampleRate = sampleRate;
    // deviation: directsound mixed in audiodg, this mixes in the game's busy process, so its thread joins mmcss'
    // games task and keeps 3 periods of 20 ms (miniaudio's 10 ms underruns there)
    config.periodSizeInMilliseconds = 20;
    config.periods = 3;
    config.wasapi.usage = ma_wasapi_usage_games;
    config.dataCallback = MixerDataCallback;
    config.pUserData = this;

    ma_device* pDevice = new ma_device;
    if (ma_device_init(NULL, &config, pDevice) != MA_SUCCESS)
    {
        delete pDevice;
        return false;
    }

    m_nOutputRate = pDevice->sampleRate;
    m_pDevice = pDevice;

    if (ma_device_start(pDevice) != MA_SUCCESS)
    {
        Shutdown();
        return false;
    }
    char name[MA_MAX_DEVICE_NAME_LENGTH + 1];
    if (ma_device_get_name(pDevice, ma_device_type_playback, name, sizeof(name), NULL) != MA_SUCCESS)
        snprintf(name, sizeof(name), "unknown");
    CConsole::Print("* sound: %s (%s), %u hz", name, ma_get_backend_name(pDevice->pContext->backend), pDevice->sampleRate);
    return true;
}

// the buffers still alive (the smooth fade thread's) are freed with the device
void CAEAudioMixer::Shutdown()
{
    if (!m_pDevice)
        return;

    ma_device_uninit((ma_device*)m_pDevice);
    delete (ma_device*)m_pDevice;
    m_pDevice = NULL;

    for (size_t i = 0; i < m_Buffers.size(); i++)
        delete m_Buffers[i];
    m_Buffers.clear();
    // the sources belong to their owners, which remove them themselves
    m_Sources.clear();
}

bool CAEAudioMixer::AddSource(void* pDataSource)
{
    std::lock_guard<std::mutex> lock(m_Mutex);
    if (!m_pDevice)
        return false;
    m_Sources.push_back(pDataSource);
    return true;
}

void CAEAudioMixer::RemoveSource(void* pDataSource)
{
    std::lock_guard<std::mutex> lock(m_Mutex);
    for (size_t i = 0; i < m_Sources.size(); i++)
    {
        if (m_Sources[i] == pDataSource)
        {
            m_Sources.erase(m_Sources.begin() + i);
            break;
        }
    }
}

void CAEAudioMixer::SetMuted(bool bMuted)
{
    std::lock_guard<std::mutex> lock(m_Mutex);
    m_bMuted = bMuted;
}
