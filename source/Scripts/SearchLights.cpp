#include "SearchLights.h"

#include "../Core/Entity.h"
#include "../Maths/Maths.h"
#include "../Objects/Object.h"
#include "../Renderer/RtShadows.h"
#include "../Vehicles/Heli.h"
#include <tracy/Tracy.hpp>

// the cones' ids for CHeli::SearchLightCone, after the helis' ones
#define SEARCHLIGHT_FIRST_CONE_ID 534

CSearchLight CSearchLights::ms_aLights[NUM_SEARCHLIGHTS];
int32 CSearchLights::ms_nNumber;

void CSearchLights::Init()
{
    for (int32 i = 0; i < NUM_SEARCHLIGHTS; i++)
    {
        CSearchLight& light = ms_aLights[i];
        light.bUsed = false;
        light.vecSource.Set(0.0f, 0.0f, 0.0f);
        light.vecPointAt.Set(0.0f, 0.0f, 0.0f);
        light.fRadius = 0.0f;
        light.fSourceRadius = 0.0f;
        light.pHousing = NULL;
        light.pBulb = NULL;
    }
    ms_nNumber = 0;
}

int32 CSearchLights::Add(const CVector& vecSource, const CVector& vecPointAt, float fRadius, float fSourceRadius)
{
    for (int32 i = 0; i < NUM_SEARCHLIGHTS; i++)
    {
        CSearchLight& light = ms_aLights[i];
        if (light.bUsed)
            continue;

        light.bUsed = true;
        light.vecSource = vecSource;
        light.vecPointAt = vecPointAt;
        light.fRadius = fRadius;
        light.fSourceRadius = fSourceRadius;
        CLEAR_REFERENCE(light.pHousing);
        CLEAR_REFERENCE(light.pBulb);
        ms_nNumber++;
        return i;
    }
    return -1;
}

void CSearchLights::AttachToObjects(int32 nIndex, CObject* pHousing, CObject* pBulb, const CVector& vecOffset)
{
    if (nIndex < 0)
        return;

    CSearchLight& light = ms_aLights[nIndex];
    light.vecSource = vecOffset;

    CLEAR_REFERENCE(light.pHousing);
    light.pHousing = pHousing;
    REGISTER_REFERENCE(pHousing, (CEntity**)&light.pHousing);

    CLEAR_REFERENCE(light.pBulb);
    light.pBulb = pBulb;
    REGISTER_REFERENCE(pBulb, (CEntity**)&light.pBulb);
}

static void AimAt(CObject* pObj, float fRotX, float fRotZ, const CVector& vecTranslation)
{
    pObj->GetMatrix().SetRotateX(fRotX);
    pObj->GetMatrix().RotateZ(fRotZ);
    pObj->GetMatrix().Translate(vecTranslation);
    pObj->UpdateRwMatrix();
    pObj->UpdateRwFrame();
}

void CSearchLights::Process()
{
    ZoneScopedN("CSearchLights::Process");
    for (int32 i = 0; i < NUM_SEARCHLIGHTS; i++)
    {
        CSearchLight& light = ms_aLights[i];
        if (!light.bUsed || !light.pBulb)
            continue;

        CVector vecDiff = light.vecPointAt - light.pBulb->GetPosition();
        vecDiff.Normalise();
        float fRotZ = CMaths::ATan2(-vecDiff.x, vecDiff.y);
        float fRotX = CMaths::ATan2(vecDiff.z, vecDiff.Magnitude2D());

        CVector vecTranslation = light.pBulb->GetMatrix().GetTranslate();
        AimAt(light.pBulb, fRotX, fRotZ, vecTranslation);
        if (light.pHousing)
            AimAt(light.pHousing, fRotX, fRotZ, vecTranslation);
    }

    // ray traced lights: they light what they reach instead of their pools on the ground, before the frame's build
    if (!AreRtLightsEnabled())
        return;
    for (int32 i = 0; i < NUM_SEARCHLIGHTS; i++)
    {
        CSearchLight& light = ms_aLights[i];
        if (!light.bUsed)
            continue;
        CVector vecSource = light.vecSource;
        if (light.pBulb)
            vecSource = Multiply3x3(light.pBulb->GetMatrix(), vecSource) + light.pBulb->GetPosition();
        RtShadowsAddSearchLight(vecSource, light.vecPointAt, light.fRadius / 100.0f, 1.0f);
    }
}

void CSearchLights::Render()
{
    for (int32 i = 0; i < NUM_SEARCHLIGHTS; i++)
    {
        CSearchLight& light = ms_aLights[i];
        if (!light.bUsed)
            continue;

        CVector vecSource = light.vecSource;
        if (light.pBulb)
            vecSource = Multiply3x3(light.pBulb->GetMatrix(), vecSource) + light.pBulb->GetPosition();

        CHeli::SearchLightCone(SEARCHLIGHT_FIRST_CONE_ID + i, vecSource, light.vecPointAt, light.fRadius, 1.0f, false, true, &light.vecEllipseCentre, &light.vecEllipseForward,
                               &light.vecEllipseSide, true, light.fSourceRadius, 0.0f, 0.0f, 1.0f);
    }
}
