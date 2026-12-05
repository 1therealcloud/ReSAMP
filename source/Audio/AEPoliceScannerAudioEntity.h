#pragma once

#include "../Core/dma.h"
#include "AEAudioEntity.h"
#include "AEBasicDefinitions.h"

class CAEPoliceScannerAudioEntity;
class CAESound;
class CVector;

// crime type range the scanner reports (eCrimeType went with the wanted system)
enum
{
    AE_PS_CRIME_POSSESSION_GUN = 1,
    AE_PS_MAX_CRIMES = 23,
};

typedef struct
{
    short BankID;
    short SoundID;
} tScannerSlot;

class CAEPoliceScannerAudioEntity : public CAEAudioEntity
{
    static uint32 s_NextNewScannerDialogueTime;
    static Bool8 s_bScannerDisabled;
    static Int16 s_nScannerPlaybackState;
    static CAEPoliceScannerAudioEntity* s_pPSControlling;
    static tScannerSlot s_ScannerSlotFirst[5];
    static tScannerSlot s_ScannerSlotSecond[5];
    static Int16 s_SlotState[5];
    static tScannerSlot* s_pCurrentSlots;
    static uint32 s_nPlaybackStartTime;
    static uint32 s_nAbortPlaybackTime;
    static Bool8 s_bStoppingScanner;
    static Int16 s_nSectionPlaying;
    static CAESound* s_pSound;
    static float s_fVolumeOffset;

public:
    CAEPoliceScannerAudioEntity() {}
    ~CAEPoliceScannerAudioEntity();
    static void StaticInitialise();
    static void Service();
    static void Reset();
    static void DisableScanner(Bool8 bCurtail, Bool8 bInstantCurtail);
    static void EnableScanner();
    static void StopScanner(Bool8 bInstantStop);
    void ReportCrime(int CrimeType, const CVector& vPosition, Int16 VehicleModel, Int16 VehicleColour);
    virtual void UpdateParameters(CAESound* pSound, Int16 PlayTime); // vtable 0
private:
    static void PopulateScannerDialogueLists(tScannerSlot* pScannerSlotFirst, tScannerSlot* pScannerSlotSecond);
    static Bool8 CanWePlayNewScannerDialogue();
    static void LoadSlots();
    static void FinishedPlayingScannerDialogue();
    void PlayPoliceScannerDialogue(tScannerSlot* pCrimeSlots, tScannerSlot* pLastSeenSlots);
    void PlayLoadedDialogue();
    void PrepSlots();
};
