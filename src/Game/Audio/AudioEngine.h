// Partial: declarations are added as decompiled units need them.
#pragma once

#include "AEBasicDefinitions.h"
#include "../Core/dma.h"

struct tVehicleAudioSettings;

class CPed;

class CAudioEngine
{
public:
    Bool8 IsLoadingTuneActive();
    void ReportFrontendAudioEvent(tAudioEvent AudioEvent, float fVolumeOffsetdB, float fFrequencyScaling);
    void StartRadio(Int8 Station, Int8 BassSetting);
    void StopRadio(tVehicleAudioSettings *pSettings, Bool8 bForceStop);
    Bool8 IsRadioOn();
    Int8 GetCurrentRadioStationID();
    Bool8 IsVehicleRadioActive();
    Bool8 IsCutsceneTrackActive();
    void PreloadMissionAudio(UInt8 Slot, tAudioEvent ScriptSlotAudioEvent);
    void AttachMissionAudioToPed(UInt8 Slot, CPed *pPed);
};

extern "C" CAudioEngine AudioEngine;
