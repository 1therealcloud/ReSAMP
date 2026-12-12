#pragma once

#include "../Core/dma.h"

class CPlaceable;
class CVector;

enum eReverbEnvironments
{
    AE_ENVIRONMENT_GENERIC,
    AE_ENVIRONMENT_PADDEDCELL,
    AE_ENVIRONMENT_ROOM,
    AE_ENVIRONMENT_BATHROOM,
    AE_ENVIRONMENT_LIVINGROOM,
    AE_ENVIRONMENT_STONEROOM,
    AE_ENVIRONMENT_AUDITORIUM,
    AE_ENVIRONMENT_CONCERTHALL,
    AE_ENVIRONMENT_CAVE,
    AE_ENVIRONMENT_ARENA,
    AE_ENVIRONMENT_HANGAR,
    AE_ENVIRONMENT_CARPETEDHALLWAY,
    AE_ENVIRONMENT_HALLWAY,
    AE_ENVIRONMENT_STONECORRIDOR,
    AE_ENVIRONMENT_ALLEY,
    AE_ENVIRONMENT_FOREST,
    AE_ENVIRONMENT_CITY,
    AE_ENVIRONMENT_MOUNTAINS,
    AE_ENVIRONMENT_QUARRY,
    AE_ENVIRONMENT_PLAIN,
    AE_ENVIRONMENT_PARKINGLOT,
    AE_ENVIRONMENT_SEWERPIPE,
    AE_ENVIRONMENT_UNDERWATER,
    AE_ENVIRONMENT_NOREVERB,
};

struct tReverbEnvironmentAndDepth
{
    int8 Environment;
    int32 Depth;
};

class CAEAudioEnvironment
{
public:
    CAEAudioEnvironment();
    ~CAEAudioEnvironment();
    static float GetDopplerRelativeFrequency(float fOldDistance, float fNewDistance, uint32 TimeOldDistanceUpdated, uint32 TimeNewDistanceUpdated, float fDopplerScale);
    static void GetPositionRelativeToCamera(CVector* pRelativePosition, CVector* pOriginalPosition);
    static void GetPositionRelativeToCamera(CVector* pRelativePosition, CPlaceable* pPlaceableObject);
    static float GetDistanceAttenuation(float fDistance);
    static float GetDirectionalMikeAttenuation(const CVector& RelativePosition);
    // the listener's reverb: its environment and its room level in decibels
    static void GetReverbEnvironmentAndDepth(int8* pEnvironment, int32* pDepth);
};
