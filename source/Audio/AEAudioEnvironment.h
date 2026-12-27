#pragma once

#include "../Core/Maths/Vector.h"
#include "../Core/_types.h"
#include "Hardware/AEAudioMixer.h"

class CPlaceable;

// where it's heard from, taken of the game for the sound thread
struct tAEListener
{
    CVector vCamera;
    CVector vMike; // a bit in front of the camera, or behind the first person's
    CVector vRight, vForward, vUp;
};

// what the mixer's reverb becomes
struct tAEReverbChange
{
    enum
    {
        NONE,
        UNDERWATER,
        SET
    } nKind = NONE;
    tAEReverb reverb;
};

class CAEAudioEnvironment
{
public:
    CAEAudioEnvironment();
    ~CAEAudioEnvironment();
    static float GetDopplerRelativeFrequency(float fOldDistance, float fNewDistance, uint32 TimeOldDistanceUpdated, uint32 TimeNewDistanceUpdated, float fDopplerScale);
    static tAEListener GetListener();
    static CVector GetPositionRelativeToListener(const tAEListener& listener, const CVector& vPosition);
    static void GetPositionRelativeToCamera(CVector* pRelativePosition, CVector* pOriginalPosition);
    static void GetPositionRelativeToCamera(CVector* pRelativePosition, CPlaceable* pPlaceableObject);
    static float GetDistanceAttenuation(float fDistance);
    // how long a sound takes to come from that far, in ms
    static int32 GetSoundDelay(float fDistance);
    // the high frequencies the air leaves of a sound from that far
    static float GetAirAbsorption(float fDistance);
    static float GetDirectionalMikeAttenuation(const CVector& RelativePosition);
    // the reverb by the listener's surroundings, eased towards what rays around the camera hit, a few cast a frame.
    // Returns true when it changed, once they've all been cast again
    static bool ProbeReverb();
    static tAEReverb ms_Reverb;
    // the reverb and the echo by the settings and the surroundings, each frame, for the sound thread to set. hrtf is set here
    static tAEReverbChange UpdateMixer();
};
