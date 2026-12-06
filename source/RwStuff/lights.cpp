#include "lights.h"

#include "../Core/Camera.h"
#include "../Core/Game.h"
#include "../Core/TimeCycle.h"
#include "../Core/Timer.h"
#include "../Maths/Maths.h"
#include "../Maths/Vector.h"
#include "../Renderer/Coronas.h"
#include "../Renderer/PostEffects.h"
#include "../Renderer/weather.h"
#include "../Vehicles/handlingMgr.h"

int32 NumExtraDirLightsInWorld;
rw::Light* pExtraDirectionals[6];
rw::Light* pDirect;
rw::Light* pAmbient;
rw::RGBAf AmbientLightColourForFrame;
rw::RGBAf AmbientLightColourForFrame_PedsCarsAndObjects;
rw::RGBAf DirectionalLightColourForFrame;
rw::RGBAf FullLight = {1.0f, 1.0f, 1.0f, 1.0f};

static rw::RGBAf AmbientLightColour;
static rw::RGBAf DirectionalLightColour;

void SetLightsWithTimeOfDayColour(rw::World* world)
{
    rw::Matrix Matrix;
    CVector OtherVec1, OtherVec2;

    if (pAmbient)
    {
        AmbientLightColourForFrame.red = CMaths::MultNorm(CTimeCycle::GetAmbientRed(), CCoronas::LightsMult);
        AmbientLightColourForFrame.green = CMaths::MultNorm(CTimeCycle::GetAmbientGreen(), CCoronas::LightsMult);
        AmbientLightColourForFrame.blue = CMaths::MultNorm(CTimeCycle::GetAmbientBlue(), CCoronas::LightsMult);

        AmbientLightColourForFrame_PedsCarsAndObjects.red = CMaths::MultNorm(CTimeCycle::GetAmbientRed_Obj(), CCoronas::LightsMult);
        AmbientLightColourForFrame_PedsCarsAndObjects.green = CMaths::MultNorm(CTimeCycle::GetAmbientGreen_Obj(), CCoronas::LightsMult);
        AmbientLightColourForFrame_PedsCarsAndObjects.blue = CMaths::MultNorm(CTimeCycle::GetAmbientBlue_Obj(), CCoronas::LightsMult);

        if (CWeather::LightningFlash)
        {
            AmbientLightColourForFrame.red = AmbientLightColourForFrame.green = AmbientLightColourForFrame.blue = 1.0f;
            AmbientLightColourForFrame_PedsCarsAndObjects.red = AmbientLightColourForFrame_PedsCarsAndObjects.green = AmbientLightColourForFrame_PedsCarsAndObjects.blue = 1.0f;
        }

        pAmbient->setColor(AmbientLightColourForFrame.red, AmbientLightColourForFrame.green, AmbientLightColourForFrame.blue);
    }

    if (pDirect)
    {
        DirectionalLightColourForFrame.red = CMaths::MultNorm(CTimeCycle::GetDirectionalRed(), CCoronas::LightsMult);
        DirectionalLightColourForFrame.green = CMaths::MultNorm(CTimeCycle::GetDirectionalGreen(), CCoronas::LightsMult);
        DirectionalLightColourForFrame.blue = CMaths::MultNorm(CTimeCycle::GetDirectionalBlue(), CCoronas::LightsMult);

        pDirect->setColor(DirectionalLightColourForFrame.red, DirectionalLightColourForFrame.green, DirectionalLightColourForFrame.blue);

        CVector vecToSun = CTimeCycle::m_vecDirnLightToSun;

        OtherVec1 = CVector(0.0f, 0.0f, 1.0f);
        OtherVec2 = CrossProduct(OtherVec1, vecToSun);
        OtherVec2.Normalise();
        OtherVec1 = CrossProduct(OtherVec2, vecToSun);

        Matrix.at.x = -vecToSun.x;
        Matrix.at.y = -vecToSun.y;
        Matrix.at.z = -vecToSun.z;
        Matrix.right.x = OtherVec1.x;
        Matrix.right.y = OtherVec1.y;
        Matrix.right.z = OtherVec1.z;
        Matrix.up.x = OtherVec2.x;
        Matrix.up.y = OtherVec2.y;
        Matrix.up.z = OtherVec2.z;
        pDirect->getFrame()->transform(&Matrix, rw::COMBINEREPLACE);
    }
}

void LightsEnable(rw::bool32 enable) {}

rw::World* LightsDestroy(rw::World* world)
{
    int16 ExtraDirNum;

    if (world)
    {
        if (pAmbient)
        {
            world->removeLight(pAmbient);
            pAmbient->destroy();
            pAmbient = NULL;
        }

        if (pDirect)
        {
            world->removeLight(pDirect);
            pDirect->getFrame()->destroy();
            pDirect->destroy();
            pDirect = NULL;
        }

        for (ExtraDirNum = 0; ExtraDirNum < 6; ExtraDirNum++)
        {
            if (pExtraDirectionals[ExtraDirNum])
            {
                world->removeLight(pExtraDirectionals[ExtraDirNum]);
                pExtraDirectionals[ExtraDirNum]->getFrame()->destroy();
                pExtraDirectionals[ExtraDirNum]->destroy();
                pExtraDirectionals[ExtraDirNum] = NULL;
            }
        }
    }

    return world;
}

void WorldReplaceNormalLightsWithScorched(rw::World* world, float Darkness)
{
    rw::RGBAf color;

    color.red = Darkness;
    color.green = Darkness;
    color.blue = Darkness;
    pAmbient->setColor(color.red, color.green, color.blue);
    pDirect->setFlags(0);
}

void WorldReplaceScorchedLightsWithNormal(rw::World* world)
{
    pAmbient->setColor(AmbientLightColourForFrame.red, AmbientLightColourForFrame.green, AmbientLightColourForFrame.blue);
    pDirect->setFlags(rw::Light::LIGHTATOMICS);
}

float LightStrengths[6];

void AddAnExtraDirectionalLight(rw::World* world, float DirX, float DirY, float DirZ, float R, float G, float B)
{
    rw::RGBAf color;
    CVector OtherVec1, OtherVec2;
    rw::Frame* pFrame;
    rw::Matrix* pMatrix;
    float OurStrength, LowestStrength;
    int32 SlotToBeAdded;
    int32 C;
    int32 NumExtraDirectionalsWeCanHave;

    OurStrength = CMaths::Max(CMaths::Max(R, G), B);

    SlotToBeAdded = -1;

    NumExtraDirectionalsWeCanHave = 4;
    if (CGame::currArea != AREA_MAIN_MAP)
        NumExtraDirectionalsWeCanHave = 6;

    if (NumExtraDirLightsInWorld < NumExtraDirectionalsWeCanHave)
    {
        SlotToBeAdded = NumExtraDirLightsInWorld;
    }
    else
    {
        LowestStrength = OurStrength;

        for (C = 0; C < NumExtraDirectionalsWeCanHave; C++)
        {
            if (LightStrengths[C] < LowestStrength)
            {
                LowestStrength = LightStrengths[C];
                SlotToBeAdded = C;
            }
        }
    }

    if (SlotToBeAdded >= 0)
    {
        color.red = R;
        color.green = G;
        color.blue = B;
        pExtraDirectionals[SlotToBeAdded]->setColor(color.red, color.green, color.blue);

        pFrame = pExtraDirectionals[SlotToBeAdded]->getFrame();
        pMatrix = (&pFrame->matrix);

        pMatrix->at.x = -DirX;
        pMatrix->at.y = -DirY;
        pMatrix->at.z = -DirZ;

        pMatrix->update();
        pFrame->updateObjects();

        pExtraDirectionals[SlotToBeAdded]->setFlags(rw::Light::LIGHTATOMICS);

        LightStrengths[SlotToBeAdded] = OurStrength;

        NumExtraDirLightsInWorld = MIN(NumExtraDirLightsInWorld + 1, NumExtraDirectionalsWeCanHave);
    }
}

void RemoveExtraDirectionalLights(rw::World* world)
{
    int32 C;

    for (C = 0; C < 6; C++)
        pExtraDirectionals[C]->setFlags(0);

    NumExtraDirLightsInWorld = 0;
}

void SetAmbientAndDirectionalColours(float Mult)
{
    AmbientLightColour.red = CMaths::MultNorm(AmbientLightColourForFrame.red, Mult);
    AmbientLightColour.green = CMaths::MultNorm(AmbientLightColourForFrame.green, Mult);
    AmbientLightColour.blue = CMaths::MultNorm(AmbientLightColourForFrame.blue, Mult);
    DirectionalLightColour.red = CMaths::MultNorm(DirectionalLightColourForFrame.red, Mult);
    DirectionalLightColour.green = CMaths::MultNorm(DirectionalLightColourForFrame.green, Mult);
    DirectionalLightColour.blue = CMaths::MultNorm(DirectionalLightColourForFrame.blue, Mult);

    pAmbient->setColor(AmbientLightColour.red, AmbientLightColour.green, AmbientLightColour.blue);
    pDirect->setColor(DirectionalLightColour.red, DirectionalLightColour.green, DirectionalLightColour.blue);
}

void SetFlashyColours(float Mult)
{
    if (CTimer::GetTimeInMilliseconds() & 256)
    {
        AmbientLightColour.red = 1.0f;
        AmbientLightColour.green = 1.0f;
        AmbientLightColour.blue = 1.0f;
        DirectionalLightColour.red = DirectionalLightColourForFrame.red;
        DirectionalLightColour.green = DirectionalLightColourForFrame.green;
        DirectionalLightColour.blue = DirectionalLightColourForFrame.blue;

        pAmbient->setColor(AmbientLightColour.red, AmbientLightColour.green, AmbientLightColour.blue);
        pDirect->setColor(DirectionalLightColour.red, DirectionalLightColour.green, DirectionalLightColour.blue);
    }
    else
    {
        SetAmbientAndDirectionalColours(Mult * 0.75f);
    }
}

void SetFlashyColours_Mild(float Mult)
{
    if (CTimer::GetTimeInMilliseconds() & 256)
    {
        AmbientLightColour.red = 0.65f;
        AmbientLightColour.green = 0.65f;
        AmbientLightColour.blue = 0.65f;
        DirectionalLightColour.red = DirectionalLightColourForFrame.red;
        DirectionalLightColour.green = DirectionalLightColourForFrame.green;
        DirectionalLightColour.blue = DirectionalLightColourForFrame.blue;

        pAmbient->setColor(AmbientLightColour.red, AmbientLightColour.green, AmbientLightColour.blue);
        pDirect->setColor(DirectionalLightColour.red, DirectionalLightColour.green, DirectionalLightColour.blue);
    }
    else
    {
        SetAmbientAndDirectionalColours(Mult * 0.9f);
    }
}

void SetBrightMarkerColours(float Mult)
{
    AmbientLightColour.red = 0.6f;
    AmbientLightColour.green = 0.6f;
    AmbientLightColour.blue = 0.6f;

    DirectionalLightColour.red = 1.0f;
    DirectionalLightColour.green = 1.0f;
    DirectionalLightColour.blue = 1.0f;

    pAmbient->setColor(AmbientLightColour.red, AmbientLightColour.green, AmbientLightColour.blue);
    pDirect->setColor(DirectionalLightColour.red, DirectionalLightColour.green, DirectionalLightColour.blue);
}

void ReSetAmbientAndDirectionalColours()
{
    pAmbient->setColor(AmbientLightColourForFrame.red, AmbientLightColourForFrame.green, AmbientLightColourForFrame.blue);
    pDirect->setColor(DirectionalLightColourForFrame.red, DirectionalLightColourForFrame.green, DirectionalLightColourForFrame.blue);
}

void DeActivateDirectional()
{
    pDirect->setFlags(0);
}

void ActivateDirectional()
{
    pDirect->setFlags(rw::Light::LIGHTATOMICS);
}

uint8 IndicateR[7] = {0, 255, 0, 0, 255, 255, 0};
uint8 IndicateG[7] = {0, 0, 255, 0, 255, 0, 255};
uint8 IndicateB[7] = {0, 0, 0, 255, 0, 255, 255};

void SetAmbientColoursToIndicateRoadGroup(int32 Number)
{
    AmbientLightColour.red = IndicateR[Number % 7] / 255.0f;
    AmbientLightColour.green = IndicateG[Number % 7] / 255.0f;
    AmbientLightColour.blue = IndicateB[Number % 7] / 255.0f;

    pAmbient->setColor(AmbientLightColour.red, AmbientLightColour.green, AmbientLightColour.blue);
}

void SetFullAmbient()
{
    pAmbient->setColor(FullLight.red, FullLight.green, FullLight.blue);
}

void SetAmbientColours()
{
    pAmbient->setColor(AmbientLightColourForFrame.red, AmbientLightColourForFrame.green, AmbientLightColourForFrame.blue);
}

void SetAmbientColours(rw::RGBAf* pRgba)
{
    pAmbient->setColor(pRgba->red, pRgba->green, pRgba->blue);
}

void SetDirectionalColours(rw::RGBAf* pRgba)
{
    pDirect->setColor(pRgba->red, pRgba->green, pRgba->blue);
}

void SetLightColoursForPedsCarsAndObjects(float Mult)
{
    AmbientLightColour.red = CMaths::MultNorm(AmbientLightColourForFrame_PedsCarsAndObjects.red, Mult);
    AmbientLightColour.green = CMaths::MultNorm(AmbientLightColourForFrame_PedsCarsAndObjects.green, Mult);
    AmbientLightColour.blue = CMaths::MultNorm(AmbientLightColourForFrame_PedsCarsAndObjects.blue, Mult);

    DirectionalLightColour.red = CMaths::MultNorm(DirectionalLightColourForFrame.red, Mult);
    DirectionalLightColour.green = CMaths::MultNorm(DirectionalLightColourForFrame.green, Mult);
    DirectionalLightColour.blue = CMaths::MultNorm(DirectionalLightColourForFrame.blue, Mult);

    AmbientLightColour.red = CTimeCycle::m_BrightnessAddedToAmbientRed + AmbientLightColour.red;
    AmbientLightColour.green = CTimeCycle::m_BrightnessAddedToAmbientGreen + AmbientLightColour.green;
    AmbientLightColour.blue = CTimeCycle::m_BrightnessAddedToAmbientBlue + AmbientLightColour.blue;

    pAmbient->setColor(AmbientLightColour.red, AmbientLightColour.green, AmbientLightColour.blue);
    pDirect->setColor(DirectionalLightColour.red, DirectionalLightColour.green, DirectionalLightColour.blue);
}

void SetLightsForInfraredVisionHeatObjects()
{
    pAmbient->setColor(CPostEffects::m_fInfraredVisionHeatObjectCol.red, CPostEffects::m_fInfraredVisionHeatObjectCol.green, CPostEffects::m_fInfraredVisionHeatObjectCol.blue);
    pDirect->setColor(CPostEffects::m_fInfraredVisionHeatObjectCol.red, CPostEffects::m_fInfraredVisionHeatObjectCol.green, CPostEffects::m_fInfraredVisionHeatObjectCol.blue);
}

static rw::RGBAf originalAmbientColour;
static rw::RGBAf originalDirectionalColour;

void StoreAndSetLightsForInfraredVisionHeatObjects()
{
    originalAmbientColour = AmbientLightColour;
    originalDirectionalColour = DirectionalLightColour;

    SetLightsForInfraredVisionHeatObjects();
}

void RestoreLightsForInfraredVisionHeatObjects()
{
    pAmbient->setColor(originalAmbientColour.red, originalAmbientColour.green, originalAmbientColour.blue);
    pDirect->setColor(originalDirectionalColour.red, originalDirectionalColour.green, originalDirectionalColour.blue);
}

void SetLightsForInfraredVisionDefaultObjects()
{
    rw::RGBAf InfraredVisionFXColorDefault = {0.0f, 0.0f, 1.0f, 1.0f};

    pAmbient->setColor(InfraredVisionFXColorDefault.red, InfraredVisionFXColorDefault.green, InfraredVisionFXColorDefault.blue);
    pDirect->setColor(InfraredVisionFXColorDefault.red, InfraredVisionFXColorDefault.green, InfraredVisionFXColorDefault.blue);
}

void SetLightsForNightVision()
{
    rw::RGBAf NightVisionFXColor = {0.0f, 1.0f, 0.0f, 1.0f};

    pAmbient->setColor(NightVisionFXColor.red, NightVisionFXColor.green, NightVisionFXColor.blue);
    pDirect->setColor(NightVisionFXColor.red, NightVisionFXColor.green, NightVisionFXColor.blue);
}
