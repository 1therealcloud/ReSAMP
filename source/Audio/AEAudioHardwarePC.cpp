#if defined(_WIN32)
#include <objbase.h> // CoInitialize
#endif
#include "../FrontEnd/Frontend.h"
#include "../Maths/Maths.h"
#include "../skeleton/skeleton.h"
#include "../win/osw.h"
#include "../win/win.h"
#include "AEAudioChannel.h"
#include "AEAudioEnvironment.h"
#include "AEAudioHardware.h"
#include "AEAudioMixer.h"
#include "AEAudioUtility.h"
#include "AEMP3BankLoader.h"
#include "AEStaticChannel.h"
#include "AEStreamingChannel.h"
#include "AETrackLoader.h"

#include <string.h>
// IsForeground
#include "AESmoothFadeThread.h"
#include "AEUserRadioTrackManager.h"

#include <chrono>
#include <thread>

CAEAudioHardware AEAudioHardware;
CAESmoothFadeThread AESmoothFadeThread;

CAEAudioHardware::CAEAudioHardware()
{
    for (int i = 0; i < 64; i++)
    {
        m_ClientChannelAllocationList[i] = 0;
        m_fRequestedChannelVolumeList[i] = -1000.0f;
        m_nRequestedChannelSoundFlagsList[i] = 0;
    }

    for (int i = 0; i < 300; i++)
    {
        m_VirtualChannelSettings.BankSlotIDs[i] = -1;
        m_VirtualChannelSettings.SoundIDs[i] = -1;
    }

    m_fMusicMasterScalingFactor = 1.0f;
    m_fEffectsMasterScalingFactor = 1.0f;
    m_fMusicFaderScalingFactor = 1.0f;
    m_fEffectsFaderScalingFactor = 1.0f;
    m_fStreamFaderScalingFactor = 1.0f;
    m_fNonStreamFaderScalingFactor = 1.0f;

    m_nAvailableChannels = 0;

    m_bEffectsLoadingDisabled = false;
    m_bInitialised = false;

    m_nReverbEnvironment = -1;
    m_nReverbDepth = -10000;
}

void CAEAudioHardware::Terminate()
{
    m_bInitialised = false;

    m_streamThread.Stop();
    AESmoothFadeThread.Stop();

    m_streamThread.WaitForExit();
    AESmoothFadeThread.WaitForExit();

    for (uint32 i = 0; i < 64; i++)
    {
        if (m_pPhysicalAudioChannels[i])
        {
            delete m_pPhysicalAudioChannels[i];
            m_pPhysicalAudioChannels[i] = NULL;
        }
    }

    if (m_pBankLoader)
    {
        delete m_pBankLoader;
        m_pBankLoader = NULL;
    }
    if (m_pTrackLoader)
    {
        delete m_pTrackLoader;
        m_pTrackLoader = NULL;
    }

    AEAudioMixer.Shutdown();
}

void CAEAudioHardware::Service()
{
    IsForeground();

    // the original commits the 3D listener's deferred settings here: the mixer's positions apply at once
    RescaleChannelVolumes();

    // deviation: no EAX, so no UpdateReverbEnvironment

    for (int i = 1; i < m_nNumAudioChannels; i++)
        m_pPhysicalAudioChannels[i]->SynchPlayback();

    for (int i = 1; i < m_nNumAudioChannels; i++)
        m_pPhysicalAudioChannels[i]->Service();

    m_pBankLoader->UpdateVirtualChannels(&m_VirtualChannelSettings, m_VirtualChannelSoundLengths, m_VirtualChannelLoopTimes);
    m_pBankLoader->readAudioStreams();
}

void CAEAudioHardware::PlaySound(int16 ClientHandle, uint16 Channel, uint16 SoundID, uint16 BankSlotID, int16 StartOffsetMs, int16 SoundFlags, float FrequencyFac)
{
    uint32 numBytes;
    uint16 freq, channel;
    void* buf;
    int loopStartOffset;
    long int SoundLengthMs;

    if (ClientHandle >= 0 && Channel < m_ClientChannelAllocationList[ClientHandle])
    {
        buf = m_pBankLoader->GetSoundBuffer(SoundID, BankSlotID, &numBytes, &freq);
        if (buf)
        {
            loopStartOffset = m_pBankLoader->GetLoopOffset(SoundID, BankSlotID);

            channel = ClientHandle + Channel;

            if (channel <= 64)
            {
                if (((CAEStaticChannel*)m_pPhysicalAudioChannels[channel])->SetAudioData(buf, numBytes, SoundID, BankSlotID, loopStartOffset, freq))
                {
                    if (StartOffsetMs < 0)
                        StartOffsetMs = 0;

                    SoundLengthMs = m_pPhysicalAudioChannels[channel]->GetLength();

                    if ((SoundFlags & AE_CHANNEL_START_PERCENTAGE) && StartOffsetMs > 0)
                        StartOffsetMs = (int16)CMaths::Floor(SoundLengthMs * (StartOffsetMs / 100.0f));

                    if (StartOffsetMs > SoundLengthMs)
                        StartOffsetMs = SoundLengthMs;

                    // deviation: no EAX, so no UpdateEnvironmentWithSoundType
                    m_pPhysicalAudioChannels[channel]->Play(StartOffsetMs, SoundFlags, FrequencyFac);

                    m_nRequestedChannelSoundFlagsList[ClientHandle + Channel] = SoundFlags;
                    m_pPhysicalAudioChannels[channel]->SetFlags(SoundFlags);
                }
            }
        }
    }
}

uint16 CAEAudioHardware::GetNumAvailableChannels()
{
    return m_nAvailableChannels;
}

void CAEAudioHardware::GetChannelPlayTimes(int16 ClientHandle, int16* pPlayTimes)
{
    uint32 firstChannel = ClientHandle;
    uint32 numChannels = m_ClientChannelAllocationList[ClientHandle];
    uint32 idx = 0;

    if (pPlayTimes)
    {
        for (uint32 i = firstChannel; i < firstChannel + numChannels - 1; i++)
            pPlayTimes[idx++] = (uint16)m_pPhysicalAudioChannels[i]->GetPlayTime();
    }
}

void CAEAudioHardware::SetChannelVolume(int16 ClientHandle, uint16 Channel, float fVolume, bool bInvertPhase)
{
    if (ClientHandle >= 0 && Channel < m_ClientChannelAllocationList[ClientHandle])
        m_fRequestedChannelVolumeList[ClientHandle + Channel] = fVolume;
}

void CAEAudioHardware::LoadSoundBank(uint16 BankID, int16 BankSlotID)
{
    if (!m_bEffectsLoadingDisabled)
        m_pBankLoader->LoadSoundBank(BankID, BankSlotID);
}

bool CAEAudioHardware::IsSoundBankLoaded(uint16 BankID, int16 BankSlotID)
{
    return m_pBankLoader->IsSoundBankLoaded(BankID, BankSlotID);
}

uint8 CAEAudioHardware::GetSoundBankLoadingStatus(uint16 BankID, int16 BankSlotID)
{
    return m_pBankLoader->GetSoundBankLoadingStatus(BankID, BankSlotID);
}

void CAEAudioHardware::StopSound(int16 ClientHandle, uint16 Channel)
{
    if (ClientHandle >= 0 && Channel < m_ClientChannelAllocationList[ClientHandle])
    {
        if (m_pPhysicalAudioChannels[ClientHandle + Channel])
            m_pPhysicalAudioChannels[ClientHandle + Channel]->Stop();
    }
}

void CAEAudioHardware::SetChannelPosition(int16 ClientHandle, uint16 Channel, CVector* pPosition, bool bForceFront)
{
    if (ClientHandle >= 0 && Channel < m_ClientChannelAllocationList[ClientHandle])
    {
        if (m_pPhysicalAudioChannels[ClientHandle + Channel])
            m_pPhysicalAudioChannels[ClientHandle + Channel]->SetPosition(pPosition);
    }
}

void CAEAudioHardware::SetChannelFrequencyScalingFactor(int16 ClientHandle, uint16 Channel, float fScalingFactor)
{
    if (ClientHandle >= 0 && Channel < m_ClientChannelAllocationList[ClientHandle])
        m_fRequestedChannelFrequencyScalingFactors[ClientHandle + Channel] = fScalingFactor;
}

void CAEAudioHardware::RescaleChannelVolumes()
{
    bool bLoudestIsSmoothDucking = false, bLoudestFrontendIsSmoothDucking = false;
    int16 SoundLengthMs;
    int Channel;
    float fLoudest = 0.0f, fLoudestFrontend = 0.0f, fTotalCompressableVolume = 0.0f;
    float fTotalUncompressableVolume = 0.0f, fCompressedHardwareScalingFactor;
    float fCompressionContribution;

    for (Channel = 0; Channel < m_nNumAudioChannels; Channel++)
    {
        if (m_pPhysicalAudioChannels[Channel] && m_pPhysicalAudioChannels[Channel]->GetPlayTime() != -1)
        {
            if (m_fRequestedChannelVolumeList[Channel] > fLoudest)
            {
                fLoudest = m_fRequestedChannelVolumeList[Channel];
                bLoudestIsSmoothDucking = (m_nRequestedChannelSoundFlagsList[Channel] & AE_CHANNEL_SMOOTH_DUCKING) != 0;
            }

            if (m_nRequestedChannelSoundFlagsList[Channel] & AE_CHANNEL_FRONT_END)
            {
                if (m_fRequestedChannelVolumeList[Channel] > fLoudestFrontend)
                {
                    fLoudestFrontend = m_fRequestedChannelVolumeList[Channel];
                    bLoudestFrontendIsSmoothDucking = (m_nRequestedChannelSoundFlagsList[Channel] & AE_CHANNEL_SMOOTH_DUCKING) != 0;
                }
            }
        }
        else
            m_fRequestedChannelVolumeList[Channel] = AE_VOLUME_SILENT;
    }

    if (fLoudest < m_fLoudestOverallSoundVolumeLastFrame)
    {
        if (m_bLoudestOverallSoundWasSmoothDucking)
        {
            if (m_fLoudestOverallSoundVolumeLastFrame - 0.5f > fLoudest)
            {
                fLoudest = m_fLoudestOverallSoundVolumeLastFrame - 0.5f;
                bLoudestIsSmoothDucking = true;
            }
        }
        else
            fLoudest = CMaths::Max(m_fLoudestOverallSoundVolumeLastFrame - 1.2f, fLoudest);
    }

    if (fLoudestFrontend < m_fLoudestFrontendSoundVolumeLastFrame)
    {
        if (m_bLoudestFrontendSoundWasSmoothDucking)
        {
            if (m_fLoudestFrontendSoundVolumeLastFrame - 0.5f > fLoudestFrontend)
            {
                fLoudestFrontend = m_fLoudestFrontendSoundVolumeLastFrame - 0.5f;
                bLoudestFrontendIsSmoothDucking = true;
            }
        }
        else
            fLoudestFrontend = MAX(m_fLoudestFrontendSoundVolumeLastFrame - 1.2f, fLoudestFrontend);
    }

    for (Channel = 0; Channel < m_nNumAudioChannels; Channel++)
    {
        if (m_nRequestedChannelSoundFlagsList[Channel] & AE_CHANNEL_UNDUCKABLE)
        {
            m_fRequestedChannelVolumeList[Channel] = MIN(m_fRequestedChannelVolumeList[Channel], 0.0f);
        }
        else
        {
            if (m_nRequestedChannelSoundFlagsList[Channel] & AE_CHANNEL_FRONT_END)
                m_fRequestedChannelVolumeList[Channel] -= fLoudestFrontend;
            else
                m_fRequestedChannelVolumeList[Channel] -= fLoudest;
        }

        m_fLinearChannelVolumeList[Channel] = CMaths::Pow(10.0f, m_fRequestedChannelVolumeList[Channel] / 20.0f);

        if (m_nRequestedChannelSoundFlagsList[Channel] & AE_CHANNEL_UNCOMPRESSABLE)
            fTotalUncompressableVolume += m_fLinearChannelVolumeList[Channel];
        else if ((m_nRequestedChannelSoundFlagsList[Channel] & AE_CHANNEL_ROLLED_OFF) && m_pPhysicalAudioChannels[Channel] && m_pPhysicalAudioChannels[Channel]->GetPlayTime() >= 0)
        {
            SoundLengthMs = (int16)(m_pPhysicalAudioChannels[Channel]->GetLength());
            fCompressionContribution = m_fLinearChannelVolumeList[Channel] * (float)(SoundLengthMs - m_pPhysicalAudioChannels[Channel]->GetPlayTime()) / (float)SoundLengthMs;
            if (fCompressionContribution < 0.0f)
                fCompressionContribution = 0.0f;
            else if (fCompressionContribution > m_fLinearChannelVolumeList[Channel])
                fCompressionContribution = m_fLinearChannelVolumeList[Channel];
            fTotalCompressableVolume += fCompressionContribution;
        }
        else
            fTotalCompressableVolume += m_fLinearChannelVolumeList[Channel];
    }

    m_fLoudestFrontendSoundVolumeLastFrame = fLoudestFrontend;
    m_fLoudestOverallSoundVolumeLastFrame = fLoudest;
    m_bLoudestFrontendSoundWasSmoothDucking = bLoudestFrontendIsSmoothDucking;
    m_bLoudestOverallSoundWasSmoothDucking = bLoudestIsSmoothDucking;

    if (fTotalCompressableVolume == 0.0f)
        fCompressedHardwareScalingFactor = 0.0f;
    else
    {
        fCompressedHardwareScalingFactor = ((6.4f - (fTotalUncompressableVolume * 0.8f)) * 16383.0f) / fTotalCompressableVolume;
    }

    if (fCompressedHardwareScalingFactor > 16383.0f)
        fCompressedHardwareScalingFactor = 16383.0f;

    for (Channel = 0; Channel < m_nNumAudioChannels; Channel++)
    {
        if (m_nRequestedChannelSoundFlagsList[Channel] & AE_CHANNEL_UNCOMPRESSABLE)
            m_fLinearChannelVolumeList[Channel] *= 16383.0f;
        else
            m_fLinearChannelVolumeList[Channel] *= fCompressedHardwareScalingFactor;

        if (m_nRequestedChannelSoundFlagsList[Channel] & AE_CHANNEL_MUSIC_MASTERED)
            m_fLinearChannelVolumeList[Channel] *= m_fMusicMasterScalingFactor * m_fMusicFaderScalingFactor;
        else
            m_fLinearChannelVolumeList[Channel] *= m_fEffectsMasterScalingFactor * m_fEffectsFaderScalingFactor;

        if (m_nRequestedChannelSoundFlagsList[Channel] & AE_CHANNEL_STREAM)
            m_fLinearChannelVolumeList[Channel] *= m_fStreamFaderScalingFactor;
        else
            m_fLinearChannelVolumeList[Channel] *= m_fNonStreamFaderScalingFactor;

        if (m_fLinearChannelVolumeList[Channel] == 0.0f)
        {
            if (m_pPhysicalAudioChannels[Channel])
                m_pPhysicalAudioChannels[Channel]->SetVolume(AE_VOLUME_SILENT);
        }
        else
        {
            if (m_pPhysicalAudioChannels[Channel])
                m_pPhysicalAudioChannels[Channel]->SetVolume(CAEAudioUtility::AudioLog10(m_fLinearChannelVolumeList[Channel] / 16383.0f) * 20.0f);
        }

        if (m_pPhysicalAudioChannels[Channel])
            m_pPhysicalAudioChannels[Channel]->SetFrequencyScalingFactor(m_fRequestedChannelFrequencyScalingFactors[Channel]);
    }
}

float CAEAudioHardware::GetSoundHeadroom(uint16 SoundID, int16 BankSlotID)
{
    return m_pBankLoader->GetSoundHeadroom(SoundID, BankSlotID);
}

void CAEAudioHardware::EnableEffectsLoading()
{
    m_bEffectsLoadingDisabled = false;
}

void CAEAudioHardware::DisableEffectsLoading()
{
    m_bEffectsLoadingDisabled = true;
}

void CAEAudioHardware::RequestVirtualChannelSoundInfo(uint16 VirtualChannel, uint16 SoundID, uint16 BankSlotID)
{
    if (VirtualChannel < 300)
    {
        m_VirtualChannelSettings.BankSlotIDs[VirtualChannel] = BankSlotID;
        m_VirtualChannelSettings.SoundIDs[VirtualChannel] = SoundID;
    }
}

void CAEAudioHardware::GetVirtualChannelSoundLengths(int16* pSoundLengths)
{
    memcpy(pSoundLengths, m_VirtualChannelSoundLengths, sizeof(m_VirtualChannelSoundLengths));
}

void CAEAudioHardware::GetVirtualChannelSoundLoopStartTimes(int16* pSoundLoopStartTimes)
{
    memcpy(pSoundLoopStartTimes, m_VirtualChannelLoopTimes, sizeof(m_VirtualChannelLoopTimes));
}

void CAEAudioHardware::LoadSound(uint16 BankID, uint16 SoundID, int16 BankSlotID)
{
    if (!m_bEffectsLoadingDisabled)
        m_pBankLoader->LoadSound(BankID, SoundID, BankSlotID);
}

bool CAEAudioHardware::IsSoundLoaded(uint16 BankID, uint16 SoundID, int16 BankSlotID)
{
    return m_pBankLoader->IsSoundLoaded(BankID, SoundID, BankSlotID);
}

uint8 CAEAudioHardware::GetSoundLoadingStatus(uint16 BankID, uint16 SoundID, int16 BankSlotID)
{
    return m_pBankLoader->GetSoundLoadingStatus(BankID, SoundID, BankSlotID);
}

void CAEAudioHardware::PlayTrack(unsigned int TrackID, int NextTrackID, unsigned int StartOffsetMs, char TrackFlags, bool bUserTrack, bool bUserNextTrack)
{
    m_cTrackFlags = TrackFlags;

    m_streamThread.PlayTrack(TrackID, NextTrackID, StartOffsetMs, TrackFlags, bUserTrack, bUserNextTrack);
}

void CAEAudioHardware::StartTrackPlayback()
{
    m_pStreamingChannel->Play(0, m_cTrackFlags, 1.0f);
}

void CAEAudioHardware::StopTrack()
{
    m_streamThread.StopTrack();
}

long int CAEAudioHardware::GetTrackPlayTime()
{
    return m_streamThread.GetTrackPlayTime();
}

long int CAEAudioHardware::GetTrackLengthMs()
{
    return m_streamThread.GetTrackLengthMs();
}

int CAEAudioHardware::GetActiveTrackID()
{
    return m_streamThread.GetActiveTrackID();
}

int CAEAudioHardware::GetPlayingTrackID()
{
    return m_streamThread.GetPlayingTrackID();
}

void CAEAudioHardware::GetBeatInfo(tBeatInfo* pComplexBeatInfo)
{
    if (GetActiveTrackID() == -1)
    {
        gBeatInfo.bBeatInfoPresent = false;
        memset(gBeatInfo.BeatWindow, 0, sizeof(gBeatInfo.BeatWindow));
        return;
    }

    tTrackHeader* header = m_pTrackLoader->ReadTrackHeader(GetActiveTrackID());

    tBeatInfoBeat* pTrackBeatInfo = header->BeatInfoList;

    int PlayTimeMs = GetTrackPlayTime();

    int BeatIndex = 0, BeatIndex2;
    int LastBeatIndex;

    if (PlayTimeMs < 0 || pTrackBeatInfo[0].Time < 0)
    {
        // a paused track keeps the last frame's beat window
        if (PlayTimeMs != STREAM_STATUS_PAUSED)
        {
            gBeatInfo.bBeatInfoPresent = false;
            memset(gBeatInfo.BeatWindow, 0, sizeof(gBeatInfo.BeatWindow));
        }
    }
    else
    {
        LastBeatIndex = gBeatInfo.BeatNumber;
        if (LastBeatIndex >= 0)
            PlayTimeMs = MAX(0, PlayTimeMs - 50);

        gBeatInfo.bBeatInfoPresent = true;
        gBeatInfo.BeatTypeThisFrame = 0;
        gBeatInfo.BeatNumber = -1;

        memset(gBeatInfo.BeatWindow, 0, sizeof(gBeatInfo.BeatWindow));

        while (pTrackBeatInfo[BeatIndex].Time < PlayTimeMs && pTrackBeatInfo[BeatIndex].Type > 0)
            BeatIndex++;

        if (pTrackBeatInfo[BeatIndex].Type > 0)
        {
            if (BeatIndex != LastBeatIndex && BeatIndex > 0)
                gBeatInfo.BeatTypeThisFrame = pTrackBeatInfo[BeatIndex - 1].Type;

            for (BeatIndex2 = 1; BeatIndex2 <= 10; BeatIndex2++)
            {
                if ((BeatIndex - BeatIndex2) >= 0)
                {
                    gBeatInfo.BeatWindow[10 - BeatIndex2].Time = pTrackBeatInfo[BeatIndex - BeatIndex2].Time - PlayTimeMs;
                    gBeatInfo.BeatWindow[10 - BeatIndex2].Type = pTrackBeatInfo[BeatIndex - BeatIndex2].Type;
                }
            }

            for (BeatIndex2 = 0; BeatIndex2 < 10; BeatIndex2++)
            {
                if (BeatIndex + BeatIndex2 < 1000 && pTrackBeatInfo[BeatIndex + BeatIndex2].Type > 0)
                {
                    gBeatInfo.BeatWindow[10 + BeatIndex2].Time = pTrackBeatInfo[BeatIndex + BeatIndex2].Time - PlayTimeMs;
                    gBeatInfo.BeatWindow[10 + BeatIndex2].Type = pTrackBeatInfo[BeatIndex + BeatIndex2].Type;
                }
            }

            gBeatInfo.BeatNumber = BeatIndex;
        }
        else
        {
            if (BeatIndex > 0)
            {
                for (BeatIndex2 = 1; BeatIndex2 <= 10; BeatIndex2++)
                {
                    if ((BeatIndex - BeatIndex2) >= 0)
                    {
                        gBeatInfo.BeatWindow[10 - BeatIndex2].Time = pTrackBeatInfo[BeatIndex - BeatIndex2].Time - PlayTimeMs;
                        gBeatInfo.BeatWindow[10 - BeatIndex2].Type = pTrackBeatInfo[BeatIndex - BeatIndex2].Type;
                    }
                }
            }
        }
    }

    *pComplexBeatInfo = gBeatInfo;
    delete header;
}

void CAEAudioHardware::SetBassSetting(int8 bassSetting, float fScalingFactor)
{
    m_nBassSetting = bassSetting;
    m_fBassFactor = fScalingFactor;

    m_pStreamingChannel->SetBassEQ(bassSetting, fScalingFactor);
}

void CAEAudioHardware::DisableBassEq()
{
    m_pStreamingChannel->SetBassEQ(BASS_EQ_NORMAL, 0.0f);
}

void CAEAudioHardware::SetChannelFlags(int16 ClientHandle, uint16 Channel, int16 flags)
{
    if (ClientHandle >= 0 && Channel < m_ClientChannelAllocationList[ClientHandle])
        m_nRequestedChannelSoundFlagsList[ClientHandle + Channel] = flags;
}

void CAEAudioHardware::SetMusicMasterScalingFactor(float fScalingFactor)
{
    m_fMusicMasterScalingFactor = fScalingFactor;
}

void CAEAudioHardware::SetEffectsMasterScalingFactor(float fScalingFactor)
{
    m_fEffectsMasterScalingFactor = fScalingFactor;
}

void CAEAudioHardware::SetMusicFaderScalingFactor(float fScalingFactor)
{
    m_fMusicFaderScalingFactor = fScalingFactor;
}

void CAEAudioHardware::SetEffectsFaderScalingFactor(float fScalingFactor)
{
    m_fEffectsFaderScalingFactor = fScalingFactor;
}

float CAEAudioHardware::GetEffectsMasterScalingFactor()
{
    return m_fEffectsMasterScalingFactor;
}

float CAEAudioHardware::GetMusicMasterScalingFactor()
{
    return m_fMusicMasterScalingFactor;
}

float CAEAudioHardware::GetEffectsFaderScalingFactor()
{
    return m_fEffectsFaderScalingFactor;
}

void CAEAudioHardware::SetStreamFaderScalingFactor(float fScalingFactor)
{
    m_fStreamFaderScalingFactor = fScalingFactor;
}

void CAEAudioHardware::SetNonStreamFaderScalingFactor(float fScalingFactor)
{
    m_fNonStreamFaderScalingFactor = fScalingFactor;
}

bool CAEAudioHardware::IsStreamingFromDVD()
{
    return m_pTrackLoader->IsStreamingFromDVD();
}

char CAEAudioHardware::GetDVDDriveLetter()
{
    return m_pTrackLoader->GetDVDDriveLetter();
}

bool CAEAudioHardware::CheckDVD()
{
    return m_pTrackLoader->isCurrentAudioStreamAvailable();
}

void CAEAudioHardware::PauseAllSounds()
{
    if (m_bInitialised)
    {
        for (int i = 0; i < m_nNumAudioChannels; i++)
            m_pPhysicalAudioChannels[i]->SetFrequencyScalingFactor(0.0f);
    }
}

void CAEAudioHardware::ResumeAllSounds()
{
    if (m_bInitialised)
        RescaleChannelVolumes();
}

// the original has as many channels as the card has free 3D buffers, if it has 24, up to 64, with 7 kept for smooth
// fades, or else 48 in software: the mixer's are software ones. The user tracks are scanned first if the menu asks for it
bool CAEAudioHardware::Initialise()
{
    int ScanResult;

    m_pBankLoader = new CAEMP3BankLoader;
    m_pTrackLoader = new CAETrackLoader;

    if (!m_pBankLoader->Initialise())
        return false;

    if (!m_pTrackLoader->Initialise())
        return false;

#if defined(_WIN32)
    // the original's, for DirectSound: kept so the game's thread is a single-threaded apartment before miniaudio's
    // context asks for a multithreaded one, which then leaves it as it is
    CoInitialize(NULL);
#endif

    // the original's primary buffer is 48 kHz stereo 16-bit, with the 3D listener at the origin facing +y with -z up,
    // and EAX's reverb set up on it
    if (!AEAudioMixer.Initialise(48000))
        return false;

    m_pStreamingChannel = new CAEStreamingChannel(0);
    m_pStreamingChannel->Initialise();

    m_nNumAudioChannels = 48;
    m_bHardwareMixing = false;
    AESmoothFadeThread.SetSmoothFadeLimit(48);

    for (int i = 1; i < m_nNumAudioChannels; i++)
        m_pPhysicalAudioChannels[i] = new CAEStaticChannel(i, m_bHardwareMixing, 44100, 16);

    m_pPhysicalAudioChannels[0] = m_pStreamingChannel;
    m_pPhysicalAudioChannels[0]->SetVolume(AE_VOLUME_SILENT);

    m_nRequestedChannelSoundFlagsList[0] = AE_CHANNEL_FRONT_END | AE_CHANNEL_UNCOMPRESSABLE | AE_CHANNEL_UNDUCKABLE | AE_CHANNEL_MUSIC_MASTERED | AE_CHANNEL_STREAM;

    if (FrontEndMenuManager.m_PrefsAutoMediaScan)
    {
        userTracksStuff.startUtraxThread();

        for (;;)
        {
            ScanResult = userTracksStuff.GetScanResult();
            if (ScanResult != 1)
                break;
            std::this_thread::sleep_for(std::chrono::milliseconds(100));
        }
    }

    userTracksStuff.InitializeUtrax();

    AESmoothFadeThread.Initialise();
    AESmoothFadeThread.Start();

    m_streamThread.Initialise(m_pStreamingChannel);
    m_streamThread.Start();

    m_nAvailableChannels = m_nNumAudioChannels;

    m_bInitialised = true;

    return true;
}
