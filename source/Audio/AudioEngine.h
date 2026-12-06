// Partial: from the DWARF; declarations are added as decompiled units need them.
#pragma once

#include "AEBasicDefinitions.h"
#include "AEDoorAudioEntity.h"
#include "AEFrontendAudioEntity.h"
#include "AEPedSpeechAudioEntity.h"
#include "AEScriptAudioEntity.h"
// after AEScriptAudioEntity.h: the original's AudioEngine.obj has ~CAECollisionAudioEntity (506c30) after
// ~CAEFrontendAudioEntity, ~CAEExplosionAudioEntity, ~CAEScriptAudioEntity and tMissionSlotSettings (506b20-506c20)
#include "../Core/dma.h"
#include "../Weapons/WeaponInfo.h"
#include "AECollisionAudioEntity.h"
#include "AEVehicleAudioEntity.h"
#include "IOPAudioRPC.h"

class CAEGlobalWeaponAudioEntity;
class CEntity;
class CObject;
class CPed;
class CPhysical;
class CVector;
class CVehicle;

class CAudioEngine
{
    bool m_bPlayingMissionCompleteTrack;
    bool m_bStoppingMissionCompleteTrack;
    int8 m_nActiveRadioStationBeforeCutscene;
    int32 m_nAudioStreamClientHandle;
    tBeatInfo m_BeatInfo;
    CAEFrontendAudioEntity m_FrontendAudioEntity;
    CAEScriptAudioEntity m_ScriptAudioEntity;
    CAECollisionAudioEntity m_CollisionAudioEntity;
    CAEGlobalWeaponAudioEntity* m_pGlobalWeaponAudioEntity;
    CAEPedlessSpeechAudioEntity m_PedlessSpeechAudioEntity;
    CAEDoorAudioEntity m_GlobalDoorAudioEntity;

public:
    CAudioEngine() {}
    ~CAudioEngine() {}
    bool Initialise();
    void Service();
    bool IsLoadingTuneActive();
    void InitialisePostLoading();
    void Reset();
    void Restart();
    void Shutdown();
    void SetMusicMasterVolume(int8 Volume);
    void SetEffectsMasterVolume(int8 Volume);
    void SetMusicFaderScalingFactor(float fScalingFactor);
    void SetEffectsFaderScalingFactor(float fScalingFactor);
    void SetStreamFaderScalingFactor(float fScalingFactor);
    void SetNonStreamFaderScalingFactor(float fScalingFactor);
    void DisableEffectsLoading();
    void EnableEffectsLoading();
    void ReportFrontendAudioEvent(tAudioEvent AudioEvent, float fVolumeOffsetdB, float fFrequencyScaling);
    void ReportCollision(CEntity* pEntityA, CEntity* pEntityB, uint8 SurfaceA, uint8 SurfaceB, CVector& vPosition, CVector* pvNormal, float fImpulseMagnitude, float fRelVelSqr,
                         bool bForceOneShot, bool bForceLooping);
    void ReportBulletHit(CEntity* pHitEntity, uint8 HitSurface, CVector& vPosition, float fAngleOfIncidence);
    void ReportObjectDestruction(CEntity* pEntity);
    void ReportGlassCollisionEvent(tAudioEvent AudioEvent, CVector& vPosition);
    void ReportWaterSplash(CPhysical* pPhysical, float fForcedVolumeOffsetdB, bool bForceSplash);
    void ReportWaterSplash(CVector vPosition, float fForcedVolumeOffsetdB);
    void ReportWeaponEvent(tAudioEvent AudioEvent, eWeaponType WeaponType, CPhysical* pParentPhysical);
    void ReportDoorMovement(CPhysical* pDoor);
    void StartRadio(int8 Station, int8 BassSetting);
    void StartRadio(tVehicleAudioSettings* pSettings);
    void StopRadio(tVehicleAudioSettings* pSettings, bool bForceStop);
    void RetuneRadio(int8 Station);
    void SetRadioAutoRetuneOnOff(bool On);
    void SetBassEnhanceOnOff(bool On);
    void SetRadioBassSetting(int8 Setting);
    void InitialiseRadioStationID(int8 Station);
    bool IsRadioOn();
    bool HasRadioRetuneJustStarted();
    bool IsRadioRetuneInProgress();
    GxtChar* GetRadioStationName(int8 Station);
    void GetRadioStationNameKey(int8 Station, char* KeyName);
    int32* GetRadioStationListenTimes();
    void DisplayRadioStationName();
    int8 GetCurrentRadioStationID();
    bool IsVehicleRadioActive();
    void PlayRadioAnnouncement(uint32 AnnouncementID);
    void PlayPreloadedCutsceneTrack();
    void StopCutsceneTrack(bool bWaitForFinish);
    bool IsCutsceneTrackActive();
    int8 GetCutsceneTrackStatus();
    void PreloadBeatTrack(int16 BeatTrack);
    int8 GetBeatTrackStatus();
    tBeatInfo* GetBeatInfo();
    bool IsAmbienceTrackActive();
    void StopAmbienceTrack(bool bWaitForFinish);
    bool DoesAmbienceTrackOverrideRadio();
    bool IsAmbienceRadioActive();
    void PreloadMissionAudio(uint8 Slot, tAudioEvent ScriptSlotAudioEvent);
    uint8 GetMissionAudioLoadingStatus(uint8 Slot);
    void PlayLoadedMissionAudio(uint8 Slot);
    bool IsMissionAudioSampleFinished(uint8 Slot);
    tAudioEvent GetMissionAudioEvent(uint8 Slot);
    CVector* GetMissionAudioPosition(uint8 Slot);
    void ClearMissionAudio(uint8 Slot);
    void SetMissionAudioPosition(uint8 Slot, CVector& vPosition);
    void AttachMissionAudioToPhysical(uint8 Slot, CPhysical* pPhysical);
    void ReportMissionAudioEvent(uint16 Event, CVector& vPosition);
    void ReportMissionAudioEvent(uint16 Event, CObject* pObject);
    void ReportMissionAudioEvent(uint16 Event, CPed* pPed);
    void ReportMissionAudioEvent(uint16 Event, CVehicle* pVehicle);
    void ReportMissionAudioEvent(uint16 Event, CPhysical* pPhysical, float fVolumeOffsetdB, float fFrequencyScaling);
    void SayPedless(tAudioEvent AudioEvent, int16 GlobalSpeechContext, CEntity* pEntityAttachedTo, uint32 StartTimeDelay, float Probability, bool OverideSilence,
                    bool bForceAudible, bool bFrontEnd);
    void PauseAllSounds();
    void ResumeAllSounds();
    void Save();
    void Load();
};

// defined in AudioEngine.cpp
extern "C" CAudioEngine AudioEngine;
