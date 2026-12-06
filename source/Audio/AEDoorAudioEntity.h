// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"
#include "AEAudioEntity.h"
#include "AEBasicDefinitions.h"

class CAESound;
class CPhysical;
class CVector;

class CAEDoorAudioEntity : public CAEAudioEntity
{
    uint32 m_nLastGarageDoorEventTimeMs;
    uint32 m_nLastEntryExitDoorEventTimeMs;
    float m_fDoorTurnSpeedLastFrame;

public:
    CAEDoorAudioEntity()
    {
        m_nLastGarageDoorEventTimeMs = 0;
        m_nLastEntryExitDoorEventTimeMs = 0;
        m_fDoorTurnSpeedLastFrame = 0.0f;
    }
    ~CAEDoorAudioEntity() {}
    static void StaticInitialise();
    void Reset();
    void AddAudioEvent(tAudioEvent AudioEvent, CVector& vPosition, float fVolumeOffsetdB, float fFrequencyScaling);
    void AddAudioEvent(tAudioEvent AudioEvent, CPhysical* pPhysical);
    virtual void UpdateParameters(CAESound* pSound, int16 PlayTime);

private:
    void PlayDoorSound(short SoundID, tAudioEvent AudioEvent, CVector& vPosition, float fVolumeOffsetdB, float fFrequencyScaling);
};
