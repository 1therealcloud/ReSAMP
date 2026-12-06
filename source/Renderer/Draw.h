#pragma once

#include "../Core/dma.h"

// The field of view the screen scales of CSprite::CalcScreenCoors and the occlusion's are for (they're scaled by
// DEFAULT_FOV / CDraw::GetFOV()). Real name unknown: Android has the literal
#define DEFAULT_FOV 70.0f // real name unknown
// CGame::Initialise's and Init_overlay's starting field of view and LOD distance, before the camera sets its own.
// Real names unknown: Android has the literals
#define INITIAL_FOV 120.0f          // real name unknown
#define INITIAL_LOD_DISTANCE 500.0f // real name unknown

// the widescreen setting's values, as the settings file keeps them: 0 and 1 are the original's off and on
enum eAspectRatioSetting
{
    ASPECT_RATIO_DEFAULT,
    ASPECT_RATIO_16_9,
    ASPECT_RATIO_16_10,
    ASPECT_RATIO_21_9,
    ASPECT_RATIO_32_9,
    ASPECT_RATIO_4_3,
    ASPECT_RATIO_5_4,
    NUM_ASPECT_RATIO_SETTINGS
};

class CDraw
{
protected:
    static float ms_fNearClipZ;
    static float ms_fFarClipZ;
    static float ms_fLODDistance;
    static float ms_fFOV;
    static float ms_fAspectRatio;
    static int32 Drawn;
    static int32 NotDrawn;

public:
    static uint8 FadeRed;
    static uint8 FadeGreen;
    static uint8 FadeBlue;
    static uint8 FadeValue;
    static void SetNearClipZ(float NearClipZ)
    {
        ms_fNearClipZ = NearClipZ;
    }
    static float GetNearClipZ()
    {
        return ms_fNearClipZ;
    }
    static void SetFarClipZ(float FarClipZ)
    {
        ms_fFarClipZ = FarClipZ;
    }
    static float GetFarClipZ()
    {
        return ms_fFarClipZ;
    }
    static void SetLODDistance(float LODDistance)
    {
        ms_fLODDistance = LODDistance;
    }
    // Android's and libGTASA's GetLODDistance declaration is left out: no file defines it and PC has no copy (a count
    // payment for LinkList.h, #3750)
    static void SetFOV(float fFOV);
    static float GetFOV()
    {
        return ms_fFOV;
    }
    static float CalculateAspectRatio();
    // the menu's widescreen setting (CMenuManager::m_PrefsUseWideScreen)
    static uint8 ValidateAspectRatioSetting(uint8 setting);
    static uint8 CycleAspectRatioSetting(uint8 setting, int8 direction);
    static const char* GetAspectRatioSettingName(uint8 setting);
    static float GetAspectRatio()
    {
        return ms_fAspectRatio;
    }
    // sa-mp swaps the aspect per remote player while aiming
    static void SetAspectRatio(float fAspect)
    {
        ms_fAspectRatio = fAspect;
    }
};
