// Partial: declarations are added as decompiled units need them.
#pragma once

#include "Automobile.h"

class CColModel;
class CEntity;
class CPed;
class FxSystem_c;

struct HeliSearchLight
{
    CVector vecSourcePosition;
    CVector vecTargetPosition;
    float radius;
    float brightness;
    uint32 UniqueID;
    bool ClipIfColliding;
    bool bRenderGroundLight;
    CVector vecEllipseCentre;
    CVector vecEllipseForward;
    CVector vecEllipseSide;
};

// the search lights a frame draws, and the search light's history of its target's place, sampled every
// HELI_SEARCHLIGHT_SAMPLE_TIME ms. Real names unknown: Android has the literals
#define MAX_HELI_SEARCHLIGHTS 4
#define NUM_HELI_SEARCHLIGHT_SAMPLES 6
#define HELI_SEARCHLIGHT_SAMPLE_TIME 1000
// the search light: full brightness up to HELI_SEARCHLIGHT_FULL_RANGE from the heli, fading out by
// HELI_SEARCHLIGHT_MAX_RANGE, and on from HELI_SEARCHLIGHT_ON_HOUR to HELI_SEARCHLIGHT_OFF_HOUR. Real names unknown:
// Android has the literals
#define HELI_SEARCHLIGHT_FULL_RANGE 40.0f
#define HELI_SEARCHLIGHT_MAX_RANGE 60.0f
#define HELI_SEARCHLIGHT_ON_HOUR 19
#define HELI_SEARCHLIGHT_OFF_HOUR 6
// the rotor's speed (m_aWheelAngularVelocity[1]): it spins up to HELI_ROTOR_MAX_SPEED by HELI_ROTOR_SPIN_UP a frame (an
// RC heli's by HELI_RC_ROTOR_SPIN_UP), flies from HELI_ROTOR_FLYING_SPEED, slows by HELI_ROTOR_SPIN_DOWN a time step with
// no one at the controls, and makes its "wooop" between HELI_ROTOR_WOOOP_MIN and HELI_ROTOR_WOOOP_MAX. Real names
// unknown: Android has the literals
#define HELI_ROTOR_MAX_SPEED 0.22f
#define HELI_ROTOR_SPIN_UP 0.001f
#define HELI_RC_ROTOR_SPIN_UP 0.003f
#define HELI_ROTOR_FLYING_SPEED 0.15f
#define HELI_ROTOR_SPIN_DOWN 0.00055f
#define HELI_ROTOR_WOOOP_MIN 0.0044f
#define HELI_ROTOR_WOOOP_MAX 0.154f

// 0xa18 bytes, the vehicle pool's stride: the vehicle pool's storage is sized by CHeli (Pools.h)
class CHeli : public CAutomobile
{
public:
    static HeliSearchLight HeliSearchLights[MAX_HELI_SEARCHLIGHTS];
    static uint32 NumberOfSearchLights;
    static bool bHeliControlsCheat;
    float m_fYawControl;                                   // 0x98c
    float m_fPitchControl;                                 // 0x990
    float m_fRollControl;                                  // 0x994
    float m_fThrottleControl;                              // 0x998
    float m_fEngineSpeed;                                  // 0x99c
    float m_fMainRotorAngle;                               // 0x9a0
    float m_fRearRotorAngle;                               // 0x9a4
    float m_OldSearchLightX[NUM_HELI_SEARCHLIGHT_SAMPLES]; // 0x9a8
    float m_OldSearchLightY[NUM_HELI_SEARCHLIGHT_SAMPLES]; // 0x9c0
    uint32 m_LastSearchLightSample;                        // 0x9d8
    float m_SearchLightX;                                  // 0x9dc
    float m_SearchLightY;                                  // 0x9e0
    float m_SearchLightZ;                                  // 0x9e4
    float m_LightBrightness;                               // 0x9e8
    FxSystem_c** m_GunflashFxPtrs;                         // 0x9f4
    uint8 m_FiringRateMultiplier;                          // 0x9f8
    bool m_bSearchLightOn;                                 // 0x9f9
    float m_crashAndBurnTurnSpeed;                         // 0x9fc

    CHeli(int, uint8);
    // the virtuals are in the order of _ZTV5CHeli
    virtual ~CHeli();
    virtual void ProcessControl();
    virtual void PreRender();
    virtual void Render();
    virtual void ProcessControlInputs(uint8 CtrlNum);
    virtual void BlowUpCar(CEntity* pCulprit, bool bInACutscene);
    virtual bool SetUpWheelColModel(CColModel* pColModel)
    {
        return false;
    }
    virtual bool BurstTyre(uint8 nWheelPieceType, bool bApplyForce)
    {
        return false;
    }
    virtual void Fix();
    virtual void SetupDamageAfterLoad();
    virtual void ProcessFlyingCarStuff();
    static void InitHelis();
    static void UpdateHelis();
    static void AddHeliSearchLight(const CVector& vecSource, const CVector& vecDest, const float radius, const float brightness, uint32 UniqueID, bool clipIfColliding,
                                   bool bRenderGroundLight);
    static void SearchLightCone(int32 UniqueID, CVector position, CVector targetPos, float radius, float brightness, bool clipIfColliding, bool doGroundLight,
                                CVector* pVecEllipseCentre, CVector* pVecEllipseForward, CVector* pVecEllipseSide, bool bFromScript, float topRadius, float normalX, float normalY,
                                float normalZ);
    static void Pre_SearchLightCone();
    static void Post_SearchLightCone();
    static void RenderAllHeliSearchLights();
    // libGTASA's DWARF declares this (Heli.h:122); no libGTASA unit defines it. Android's header has this body
    static uint32 GetNumberOfHeliSearchLights()
    {
        return NumberOfSearchLights;
    }
    // Android has no such function, only PC's label names it. Static: CRenderer::PreRender calls it with nothing in ecx
    static void SpecialHeliPreRender();
};
