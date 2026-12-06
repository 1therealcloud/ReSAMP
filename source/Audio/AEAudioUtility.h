// partial: declarations are added as decompiled units need them
#pragma once

#include "../Core/dma.h"
#include "AEBasicDefinitions.h"

class CVehicle;

// AEAudioUtility.cpp's timer state; LARGE_INTEGER by its tag, so the header needs no <windows.h>
extern union _LARGE_INTEGER Frequency;
extern uint64 StartTimeInMilliseconds;

class CAEAudioUtility
{
    static float m_sfLogLookup[50][2];

public:
    CAEAudioUtility();
    ~CAEAudioUtility();
    static void StaticInitialise();
    static int32 GetRandomNumberInRange(int32 Min, int32 Max);
    static float GetRandomNumberInRange(float Min, float Max);
    static bool ResolveProbability(float Probability);
    static bool GetBankAndSoundFromScriptSlotAudioEvent(tAudioEvent* pScriptSlotAudioEvent, int* pBankID, int* pSoundID, int Slot);
    static float GetPiecewiseLinear(float fRatio, int16 Nodes, float (*Graph)[2]);
    static CVehicle* FindVehicleOfPlayer();
    static float AudioLog10(float fRatio);
    static uint64 GetCurrentTimeInMilliseconds();
    static int32 ConvertFromBytesToMS(uint32 NumBytes, uint32 SamplesPerSecond, uint16 NumChannels);
    static int32 ConvertFromMSToBytes(uint32 NumMilliseconds, uint32 SamplesPerSecond, uint16 NumChannels);
};
