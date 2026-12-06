#include "../Core/Timer.h"
#include "AESmoothFadeThread.h"
#include "AEStaticChannel.h"

#include <string.h>

// from this binary, where Android's is written for OpenAL: the original fills a DirectSound buffer through Lock and
// Unlock, this one the mixer's buffer (AEAudioMixer.h)

CAEStaticChannel::CAEStaticChannel(UInt16 channelID, Bool8 bHardwareMixing, UInt32 frequency, UInt16 bitsPerSample) : CAEAudioChannel(channelID, frequency, bitsPerSample)
{
    m_bHardwareMixing = bHardwareMixing;
    m_bNeedData = false;
    m_bShouldPlay = false;
}

CAEStaticChannel::~CAEStaticChannel()
{
    ReleaseBuffer();
}

// Android's statement order, with the bool written as an if/else
void CAEStaticChannel::Play(Int16 StartOffsetMs, Int8 SoundFlags, float freqFac)
{
    if ((!m_bLooping || !m_dwLoopStart) && StartOffsetMs)
    {
        m_pSoundBuffer->SetCurrentPosition(ConvertFromMsToBytes(StartOffsetMs));
        m_bNeedFade = true;
    }
    else
        m_bNeedFade = false;

    if (freqFac == 0.0f)
        m_bPaused = true;
    else
        m_bPaused = false;
    m_bShouldPlay = true;
}

// the buffer is new and stopped, so it's filled without the mixer's lock
Bool8 CAEStaticChannel::SetAudioData(void* buffer, UInt32 numBytes, UInt16 SoundID, Int16 BankSlotID, Int16 loopStartOffset, UInt16 SampleRate)
{
    UInt32 bufferBytes;
    void* pAudioPtr;
    UInt32 offset = 0, minSize;

    if (!numBytes || !SampleRate)
        return false;

    ReleaseBuffer();

    m_dwLoopStart = 0;
    m_dwLoopEnd = 0;
    m_bLooping = false;
    m_bNeedData = false;
    m_bPaused = false;
    m_dwLoopSlots = 0;

    m_pAudioData = buffer;
    m_dwBufSize = numBytes;

    m_soundID = SoundID;
    m_bankSlotID = BankSlotID;

    if (loopStartOffset != -1)
    {
        m_bLooping = true;
        m_dwLoopStart = (loopStartOffset * 16) >> 3;
        m_dwLoopEnd = numBytes;
    }

    if (m_bLooping && m_dwLoopStart)
    {
        m_dwLoopLength = m_dwLoopEnd - m_dwLoopStart;
        minSize = m_dwLoopEnd < 24000 ? 24000 : m_dwLoopEnd;
        m_dwLoopSlots = minSize / m_dwLoopLength + 1;
        m_dwTotalBufferBytes = bufferBytes = m_dwLoopSlots * m_dwLoopLength;
    }
    else
        m_dwTotalBufferBytes = bufferBytes = numBytes;

    m_WaveFormat.nAvgBytesPerSec = SampleRate * 2;
    m_WaveFormat.nSamplesPerSec = SampleRate;
    m_originalFrequency = SampleRate;
    m_frequency = SampleRate;
    m_WaveFormat.nChannels = 1;
    m_WaveFormat.wBitsPerSample = 16;
    m_WaveFormat.nBlockAlign = 2;
    m_pSoundBuffer = CAESoundBuffer::Create(bufferBytes, m_WaveFormat, true);
    if (!m_pSoundBuffer)
        return false;

    g_numSoundChannelsUsed++;

    pAudioPtr = m_pSoundBuffer->GetData();

    if (!m_dwLoopStart)
    {
        memcpy(pAudioPtr, m_pAudioData, numBytes);
        m_bNeedData = false;
    }
    else
    {
        offset = m_dwTotalBufferBytes - m_dwLoopStart;

        memcpy((void*)((u_native)pAudioPtr + offset), m_pAudioData, m_dwLoopStart);

        m_preLoopSlots = m_dwLoopStart / m_dwLoopLength + 1;
        m_plOffset = m_dwTotalBufferBytes - m_preLoopSlots * m_dwLoopLength;

        for (UInt16 c = 0; c < m_dwLoopSlots - m_preLoopSlots; c++)
            memcpy((void*)((u_native)pAudioPtr + c * m_dwLoopLength), (void*)((u_native)m_pAudioData + m_dwLoopStart), m_dwLoopLength);

        m_dwPreLoopTime = ConvertFromBytesToMS(m_dwLoopStart);
        m_bNeedData = true;
    }

    m_pSoundBuffer->SetCurrentPosition(offset);

    m_fVol = -100.0f;
    m_pSoundBuffer->SetVolume(AE_BUFFER_VOLUME_MIN);

    return true;
}

Bool8 CAEStaticChannel::IsSoundPlaying()
{
    if (!m_pSoundBuffer)
        return false;

    if (m_bPaused || m_bShouldPlay)
        return true;

    return m_dwBufferStatus & AE_BUFFER_STATUS_PLAYING;
}

long int CAEStaticChannel::GetPlayTime()
{
    if (!IsSoundPlaying())
        return -1;

    return ConvertFromBytesToMS(GetCurrentPlaybackPosition());
}

long int CAEStaticChannel::GetLength()
{
    return ConvertFromBytesToMS(m_dwBufSize);
}

void CAEStaticChannel::Stop()
{
    if (m_pSoundBuffer && (m_dwBufferStatus & AE_BUFFER_STATUS_PLAYING))
    {
        if (!AESmoothFadeThread.RequestFade(m_pSoundBuffer, -100.0f, -1, true))
            m_pSoundBuffer->Stop();
    }

    ReleaseBuffer();

    m_bPaused = false;
}

void CAEStaticChannel::SynchPlayback()
{
    if (m_pSoundBuffer && m_bShouldPlay && !m_bPaused)
    {
        if (m_bNeedFade)
        {
            m_pSoundBuffer->SetVolume(AE_BUFFER_VOLUME_MIN);
            if (!AESmoothFadeThread.RequestFade(m_pSoundBuffer, m_fVol, -2, false))
                m_pSoundBuffer->SetVolume((Int32)(m_fVol * 100.0f));
        }

        m_pSoundBuffer->Play(m_bLooping != 0);
        m_dwPlayStartTime = CTimer::GetTimeInMilliseconds();
        m_bShouldPlay = false;
    }
}

void CAEStaticChannel::Service()
{
    if (m_pSoundBuffer)
    {
        if (m_bNeedData)
        {
            if (CTimer::GetTimeInMilliseconds() - m_dwPlayStartTime > m_dwPreLoopTime)
            {
                // the buffer's playing, so its pre-loop part is written under the mixer's lock
                for (int c = 0; c < m_preLoopSlots; c++)
                    m_pSoundBuffer->Write(m_plOffset + c * m_dwLoopLength, (void*)((u_native)m_pAudioData + m_dwLoopStart), m_dwLoopLength);

                m_bNeedData = false;
            }
        }

        UpdateStatus();

        if (!m_bPaused && !(m_dwBufferStatus & AE_BUFFER_STATUS_PLAYING))
            ReleaseBuffer();
    }
    else
        m_dwBufferStatus = 0;
}
