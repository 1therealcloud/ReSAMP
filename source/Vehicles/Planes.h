#pragma once

#include "Automobile.h"

class CColModel;
class CEntity;
class CPed;
class CVector;
class FxSystem_c;

// the Hydra's jet nozzles, m_fxSysNozzle's, and a plane's fire's time (ms) after it's hit
#define HARRIER_NUM_NOZZLES 4
#define PLANE_FIRE_MIN_TIME 2000
#define PLANE_FIRE_MAX_TIME 4000
class CPlane : public CAutomobile
{
public:
    static constexpr float ANDROM_COL_ANGLE_MULT = 0.00015f;
    float m_fYawControl;                // 0x988
    float m_fPitchControl;              // 0x98c
    float m_fRollControl;               // 0x990
    float m_fThrottleControl;           // 0x994
    uint32 m_nStallCounter;             // 0x998
    float m_fEngineSpeed;               // 0x99c
    float m_fPropellerAngle;            // 0x9a0
    float m_fLGearAngle;                // 0x9a4
    uint32 m_nDamageControlWaveCounter; // 0x9a8
    FxSystem_c** m_GunflashFxPtrs;      // 0x9ac
    uint8 m_FiringRateMultiplier;       // 0x9b0
    uint32 m_FireMissilePressedTime;    // 0x9b4
    CEntity* m_pLastMissileTarget;      // 0x9b8
    uint32 m_LastHSMissileLOSTime : 31; // 0x9bc
    uint32 m_bLastHSMissileLOS : 1;
    FxSystem_c* m_fxSysNozzle[HARRIER_NUM_NOZZLES]; // 0x9c0
    FxSystem_c* m_fxSysFire;                        // 0x9d0
    int32 m_fireTime;                               // 0x9d4
    bool m_fxActive;                                // 0x9d8

    static constexpr int16 HARRIER_NOZZLE_ROTATE_LIMIT = 5000;
    static constexpr int16 HARRIER_NOZZLE_SWITCH_LIMIT = 3000;
    static constexpr float PLANE_MIN_PROP_SPEED = 0.05f;
    static constexpr float PLANE_STD_PROP_SPEED = 0.18f;
    static constexpr float PLANE_MAX_PROP_SPEED = 0.34f;
    static constexpr float PLANE_ROC_PROP_SPEED = 0.01f;

    CPlane(int, uint8);
    virtual ~CPlane();
    virtual void ProcessControl();
    virtual void ProcessControlInputs(CPad* pPad);
    virtual void ProcessFlyingCarStuff();
    virtual void PreRender();
    virtual void Render();
    virtual void VehicleDamage(float fImpulse, uint16 nPieceType, CEntity* pDamageEntity, CVector* pVecDamagePos, CVector* pVecDamageNormal, eWeaponType weaponType);
    void SetGearUp();
    void SetGearDown();
    virtual bool SetUpWheelColModel(CColModel* pColModel)
    {
        return false;
    }
    virtual bool BurstTyre(uint8 nWheelPieceType, bool bApplyForce)
    {
        return false;
    }
    virtual void OpenDoor(CPed* pPed, int32 index, eDoors DoorID, float timeRatio, bool bPlaySoundSample);
    virtual void BlowUpCar(CEntity* pCulprit, bool bInACutscene);
    virtual void Fix();
    virtual void SetupDamageAfterLoad();
};
