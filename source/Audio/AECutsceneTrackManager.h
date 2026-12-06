// Partial: from the DWARF; declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"

enum eSimpleCutsceneTrackStatus
{
    CUTSCENE_TRACK_STOPPED,
    CUTSCENE_TRACK_LOADING,
    CUTSCENE_TRACK_LOADED,
    CUTSCENE_TRACK_PLAYING,
    CUTSCENE_TRACK_STOPPING,
};

enum eCutsceneStatus
{
    CUTSCENE_STARTING,
    CUTSCENE_WAITING_TO_PLAY,
    CUTSCENE_READY_TO_PLAY,
    CUTSCENE_PLAYING,
    CUTSCENE_STOPPING,
    CUTSCENE_STOPPING_SILENCED,
    CUTSCENE_STOPPING_CHANNELS_STOPPED,
    CUTSCENE_WAITING_TO_STOP,
    CUTSCENE_STOPPED,
};

typedef struct
{
    int32 TrackID;
    int32 PlayingTrackID;
    int PlayTime;
    int32 TrackLengthMs;
    char TrackFlags;
} tCutsceneSettings;

class CAECutsceneTrackManager
{
    bool m_bStartCutscenePlayback;
    bool m_bManuallyPauseTrack;
    int m_nHardwareClientHandle;
    int m_nCutsceneStatus;
    tCutsceneSettings m_RequestedSettings;
    tCutsceneSettings m_ActiveSettings;

public:
    CAECutsceneTrackManager()
    {
        m_nHardwareClientHandle = -1;
    }
    ~CAECutsceneTrackManager() {}
    bool Initialise(int HardwareClientHandle);
    void Service(int TrackPlayTime);
    void PreloadCutsceneTrack(int16 TrackID, bool bWaitForPreload);
    void PlayPreloadedCutsceneTrack();
    void StopCutsceneTrack();
    bool IsCutsceneTrackActive();
    int8 GetCutsceneTrackStatus();
    void PreloadBeatTrack(int16 TrackID, bool bWaitForPreload);
    void PauseTrack(bool On);

private:
    void StartTrackPlayback();
    void CheckForPause();
};

// defined in AECutsceneTrackManager.cpp
extern int16 gBeatTrackLookup[14];
extern CAECutsceneTrackManager AECutsceneTrackManager;
