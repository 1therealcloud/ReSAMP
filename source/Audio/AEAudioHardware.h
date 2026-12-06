// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"
#include "AEStreamThread.h"
#include "IOPAudioRPC.h"

// windows.h defines this as a macro, which would rename PlaySound below
#ifdef PlaySound
#undef PlaySound
#endif

class CAEAudioChannel;
class CAEMP3BankLoader;
class CAEStreamingChannel;
class CAETrackLoader;
class CVector;

// real name unknown: named from its use in CAEAudioHardware::PlaySound and RescaleChannelVolumes, the bits of
// m_nRequestedChannelSoundFlagsList: CAESoundManager::Service ORs them from the CAESound getters of the same names
// (Android has the numbers; was 0x1, 0x2, 0x4, 0x8, 0x10, 0x40, 0x80 and 0x200; 0x100, GetForcedFront's, is never
// tested). AE_CHANNEL_STREAM, which picks the stream fader, is set only by the track managers' SetChannelFlags and
// Initialise's streaming channel (was 0x20)
#define AE_CHANNEL_FRONT_END 0x1
#define AE_CHANNEL_UNCOMPRESSABLE 0x2
#define AE_CHANNEL_UNDUCKABLE 0x4
#define AE_CHANNEL_START_PERCENTAGE 0x8
#define AE_CHANNEL_MUSIC_MASTERED 0x10
#define AE_CHANNEL_STREAM 0x20
#define AE_CHANNEL_ROLLED_OFF 0x40
#define AE_CHANNEL_SMOOTH_DUCKING 0x80
#define AE_CHANNEL_FRONT_END_UNPAUSABLE 0x200 // both CAESound's front end and unpausable

// Android's members, with this build's 64 channels where Android has 30. The original's DirectSound members are gone:
// the channels play through the mixer (AEAudioMixer.h)
class CAEAudioHardware
{
public:
    Bool8 m_bInitialised; // 0x000
private:
    Bool8 m_bEffectsLoadingDisabled;                      // 0x001
    Bool8 m_bLoudestFrontendSoundWasSmoothDucking;        // 0x002
    Bool8 m_bLoudestOverallSoundWasSmoothDucking;         // 0x003
    Bool8 m_bHardwareMixing;                              // 0x004
    Int8 m_nReverbEnvironment;                            // 0x005
    Int16 m_nRequestedChannelSoundFlagsList[64];          // 0x006
    Int32 m_nReverbDepth;                                 // 0x088
    UInt16 m_nAvailableChannels;                          // 0x08c
    UInt16 m_nNumAudioChannels;                           // 0x08e
    UInt16 m_ClientChannelAllocationList[64];             // 0x090
    float m_fRequestedChannelVolumeList[64];              // 0x110
    float m_fLinearChannelVolumeList[64];                 // 0x210
    float m_fRequestedChannelFrequencyScalingFactors[64]; // 0x310
    float m_fMusicMasterScalingFactor;                    // 0x410
    float m_fEffectsMasterScalingFactor;                  // 0x414
    float m_fMusicFaderScalingFactor;                     // 0x418
    float m_fEffectsFaderScalingFactor;                   // 0x41c
    float m_fStreamFaderScalingFactor;                    // 0x420
    float m_fNonStreamFaderScalingFactor;                 // 0x424
    float m_fLoudestFrontendSoundVolumeLastFrame;         // 0x428
    float m_fLoudestOverallSoundVolumeLastFrame;          // 0x42c
    tVirtualChannelSettings m_VirtualChannelSettings;     // 0x430
    Int16 m_VirtualChannelLoopTimes[300];                 // 0x8e0
    Int16 m_VirtualChannelSoundLengths[300];              // 0xb38
    int m_nBassSetting;                                   // 0xd90
    float m_fBassFactor;                                  // 0xd94
    CAEMP3BankLoader* m_pBankLoader;                      // 0xd98
    CAETrackLoader* m_pTrackLoader;                       // 0xd9c
    // deviation: no DirectSound device (0xda0), speaker config (0xda4), EAX state (0xda8), caps (0xdac) or 3D
    // listener (0xe0c): the mixer's device is AEAudioMixer, and EAX's reverb is dropped
    CAEStreamingChannel* m_pStreamingChannel;      // 0xe10
    CAEStreamThread m_streamThread;                // 0xe14
    CAEAudioChannel* m_pPhysicalAudioChannels[64]; // 0xe64
    tBeatInfo gBeatInfo;                           // 0xf64
    Int8 m_cTrackFlags;                            // 0x1010

public:
    CAEAudioHardware();
    // libGTASA's DWARF declares it right after the constructor (AEAudioHardware.h:251-252), and Android's has this
    // body. AEAudioHardwarePC.obj's copy at 4d83a0 comes where this header is parsed, after AETrackLoader.h's copies
    ~CAEAudioHardware() {}
    Bool8 Initialise();
    void Service();
    void Terminate();
    UInt16 GetNumAvailableChannels();
    Int16 AllocateChannels(UInt16 NumChannels);
    void SetMusicMasterScalingFactor(float fScalingFactor);
    void SetEffectsMasterScalingFactor(float fScalingFactor);
    void SetMusicFaderScalingFactor(float fScalingFactor);
    void SetEffectsFaderScalingFactor(float fScalingFactor);
    void SetStreamFaderScalingFactor(float fScalingFactor);
    void SetNonStreamFaderScalingFactor(float fScalingFactor);
    float GetEffectsFaderScalingFactor();
    void DisableEffectsLoading();
    void EnableEffectsLoading();
    void GetChannelPlayTimes(Int16 ClientHandle, Int16* pPlayTimes);
    void GetBeatInfo(tBeatInfo* pComplexBeatInfo);
    void PauseAllSounds();
    void ResumeAllSounds();

private:
    void InitialiseReverb();

public:
    float GetEffectsMasterScalingFactor();
    float GetMusicMasterScalingFactor();
    float GetSoundHeadroom(UInt16 SoundID, Int16 BankSlotID);
    void GetVirtualChannelSoundLengths(Int16* pSoundLengths);
    void GetVirtualChannelSoundLoopStartTimes(Int16* pSoundLoopStartTimes);
    long int GetTrackPlayTime();
    long int GetTrackLengthMs();
    int GetActiveTrackID();
    int GetPlayingTrackID();
    void LoadSoundBank(UInt16 BankID, Int16 BankSlotID);
    Bool8 IsSoundBankLoaded(UInt16 BankID, Int16 BankSlotID);
    UInt8 GetSoundBankLoadingStatus(UInt16 BankID, Int16 BankSlotID);
    void LoadSound(UInt16 BankID, UInt16 SoundID, Int16 BankSlotID);
    Bool8 IsSoundLoaded(UInt16 BankID, UInt16 SoundID, Int16 BankSlotID);
    UInt8 GetSoundLoadingStatus(UInt16 BankID, UInt16 SoundID, Int16 BankSlotID);
    void PlaySound(Int16 ClientHandle, UInt16 Channel, UInt16 SoundID, UInt16 BankSlotID, Int16 StartOffsetMs, Int16 SoundFlags, float FrequencyFac);
    void StopSound(Int16 ClientHandle, UInt16 Channel);
    void SetChannelVolume(Int16 ClientHandle, UInt16 Channel, float fVolume, Bool8 bInvertPhase);
    void SetChannelPosition(Int16 ClientHandle, UInt16 Channel, CVector* pPosition, Bool8 bForceFront);
    void SetChannelFrequencyScalingFactor(Int16 ClientHandle, UInt16 Channel, float fScalingFactor);
    void RequestVirtualChannelSoundInfo(UInt16 VirtualChannel, UInt16 SoundID, UInt16 BankSlotID);
    void PlayTrack(unsigned int TrackID, int NextTrackID, unsigned int StartOffsetMs, char TrackFlags, bool bUserTrack, bool bUserNextTrack);
    void StopTrack();
    void StartTrackPlayback();
    void SetBassSetting(Int8 bassSetting, float fScalingFactor);
    void SetChannelFlags(Int16 ClientHandle, UInt16 Channel, Int16 flags);
    void DisableBassEq();
    Bool8 IsInitialised();
    Bool8 IsStreamingFromDVD();
    char GetDVDDriveLetter();
    Bool8 CheckDVD();
    // deviation: no GetEAXState, InitialisePrimaryBuffer, InitialiseEAX or UpdateReverbEnvironment (sub_4D7880,
    // sub_4d9640, sub_4d8490): the mixer's device is opened in Initialise, and EAX's reverb is dropped

private:
    void RescaleChannelVolumes();
    void ApplyChannelPositions();
};

extern CAEAudioHardware AEAudioHardware;
