// the area 51 searchlights INITIL2 puts up, out of CScriptState. sa-mp: they only stand and light their spot, none
// of the script's moving, following, blips or "is in the light" checks
#pragma once

#include "../Maths/Vector.h"

class CObject;

#define NUM_SEARCHLIGHTS 8

struct CSearchLight
{
    bool bUsed;
    CVector vecSource; // the world position, or the offset on the bulb once there's one
    CVector vecPointAt;
    float fRadius;
    float fSourceRadius;
    CObject* pHousing;
    CObject* pBulb;
    CVector vecEllipseCentre;
    CVector vecEllipseForward;
    CVector vecEllipseSide;
};

class CSearchLights
{
public:
    static void Init();
    // returns the light's index, or -1 when they're all used
    static int32 Add(const CVector& vecSource, const CVector& vecPointAt, float fRadius, float fSourceRadius);
    // the light comes from vecOffset on the bulb, which turns with its housing to look at the light's spot
    static void AttachToObjects(int32 nIndex, CObject* pHousing, CObject* pBulb, const CVector& vecOffset);
    static void Process();
    static void Render();
    static int32 GetNumber()
    {
        return ms_nNumber;
    }

private:
    static CSearchLight ms_aLights[NUM_SEARCHLIGHTS];
    static int32 ms_nNumber;
};
