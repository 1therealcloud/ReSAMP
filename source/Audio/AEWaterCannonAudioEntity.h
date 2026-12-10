#pragma once

#include "../Core/dma.h"
#include "../Maths/Vector.h"
#include "AEAudioEntity.h"
#include "AEBasicDefinitions.h"

class CAESound;
class CVector;
class CWaterCannon;

typedef struct
{
    CAESound* SoundPtr;
} tWaterCannonSound;

// the water cannon sound indices
enum
{
    AE_WATER_CANNON_SQUIRT_1,
    AE_WATER_CANNON_SQUIRT_2,
    AE_WATER_CANNON_SPLASH_1,
    AE_WATER_CANNON_SPLASH_2,
    AE_WATER_CANNON_MAX,
};

class CAEWaterCannonAudioEntity : public CAEAudioEntity
{
    bool m_bInitialised;
    bool m_bCurrentlySplashing;
    CVector m_vSplashPosition;
    tWaterCannonSound m_WaterCannonSounds[AE_WATER_CANNON_MAX];

public:
    CAEWaterCannonAudioEntity()
    {
        m_bInitialised = false;
    }
    ~CAEWaterCannonAudioEntity()
    {
        Terminate();
    }
    static void StaticInitialise();
    void Initialise(CWaterCannon* pWaterCannon);
    void Terminate();
    void AddAudioEvent(tAudioEvent AudioEvent, CVector& vPosition);
    virtual void UpdateParameters(CAESound* pSound, int16 PlayTime);
    void Service();
    void SetSplashInfo(CVector vPosition, float fStrength);
    void ClearSplashInfo();

private:
    void UpdateGenericWaterCannonSound(bool bPlaying, int16 SoundType, int16 SlotID, int16 SoundID, float fFrequency, float fVolume, CVector vPosition, float fRollOff);
};
