#include "weather.h"

#include "../Audio/AEWeatherAudioEntity.h"
#include "../Audio/PC/GameAudioEvents.h"
#include "../Collision/ColPoint.h"
#include "../Collision/Collision.h"
#include "../Core/Camera.h"
#include "../Core/Clock.h"
#include "../Core/Game.h"
#include "../Core/General.h"
#include "../Core/Pad.h"
#include "../Core/TimeCycle.h"
#include "../Core/Timer.h"
#include "../Core/World.h"
#include "../Core/player.h"
#include "../Effects/fx.h"
#include "../Effects/fxSystem.h"
#include "../Effects/fxUtils.h"
#include "../Maths/Maths.h"
#include "../Peds/PedIntelligence.h"
#include "../Peds/PlayerPed.h"
#include "../Task/Task.h"
#include "../Task/TaskTypes.h"
#include "../Vehicles/Vehicle.h"
#include "PostEffects.h"
#include "RtShadows.h"
#include "Sprite.h"
#include "pointlights.h"
#include "specialfx.h"
#include "zonecull.h"


#include <new>

#define WEATHER_LIST_LENGTH 64 // a region's weather list: one entry per game hour, so a cycle of 64 hours
#define NUM_RAIN_STREAKS 32

float Windyness[WEATHER_LAST] = {0.0f, 0.25f, 0.0f, 0.2f, 0.7f, 0.25f, 0.0f, 0.7f, 1.0f, 0.0f, 0.2f, 0.0f, 0.4f, 0.0f, 0.3f, 0.7f, 1.0f, 0.0f, 0.3f, 1.5f, 0.0f, 0.0f, 0.0f};

CAEWeatherAudioEntity CWeather::m_WeatherAudioEntity;
int16 CWeather::OldWeatherType;
int16 CWeather::NewWeatherType;
int16 CWeather::ForcedWeatherType;
short CWeather::WeatherRegion;
int32 CWeather::WeatherTypeInList;
float CWeather::InterpolationValue;
float CWeather::WetRoads;
float CWeather::CloudCoverage;
float CWeather::Foggyness;
float CWeather::Foggyness_SF;
float CWeather::ExtraSunnyness;
float CWeather::Rain = 0.0f;
static bool pPrevRain = FALSE;
float CWeather::UnderWaterness = 0.0f;
float CWeather::WaterDepth = 0.0f;
float CWeather::InTunnelness = 0.0f;
float CWeather::Sandstorm;
float CWeather::Wind;
CVector CWeather::WindDir;
float CWeather::WindClipped;
float CWeather::Wavyness;
float CWeather::Rainbow;
float CWeather::SunGlare;
float CWeather::HeatHaze;
float CWeather::HeatHazeFXControl;
float CWeather::WaterFog;
float CWeather::WaterFogFXControl = 0.0f;
float CWeather::HeadLightsSpectrum;
bool CWeather::LightningBurst;
bool CWeather::LightningFlash;
uint32 CWeather::LightningStart;
uint32 CWeather::LightningDuration;
uint32 CWeather::WhenToPlayLightningSound;
uint32 CWeather::LightningFlashLastChange;
int32 CWeather::LightningStartX;
int32 CWeather::LightningStartY;
int32 CWeather::CurrentRainParticleStrength;
// unread
CVector CWeather::TwisterPos[3];
int32 CWeather::TwisterIndex = 0;
float CWeather::Earthquake = 0.0f;
int32 CWeather::StreamAfterRainTimer = WEATHER_STREAM_AFTER_RAIN_TIME;
bool CWeather::bScriptsForceRain;
float CWeather::TrafficLightsBrightness;

// ray traced lights: lightning lights from high in the sky, off to a side each burst turns to so its shadows slant,
// over the ground round the camera, with an afterglow when it goes out. how high, how far to the side, the turn
// per burst in radians, its range, colour and how long the afterglow fades over
static const float RT_LIGHTNING_HEIGHT = 200.0f;
static const float RT_LIGHTNING_SIDE = 120.0f;
static const float RT_LIGHTNING_TURN = 2.4f;
static const float RT_LIGHTNING_RANGE = 450.0f;
static const float RT_LIGHTNING_COLOUR[3] = { 1.2f, 1.3f, 1.5f };
static const uint32 RT_LIGHTNING_AFTERGLOW_TIME = 120;
// the lightning flashed in the last update, where it was
static bool s_bRtLightningLit;
static CVector s_vecRtLightning;

// Each region's weather (WEATHER_* types) for each hour of the cycle
int8 WeatherTypesListDefault[WEATHER_LIST_LENGTH] = {
    13, 13, 13, 13, 13, 13, 13, 13, 14, 15, 9, 9,  15, 14, 13, 14, 14, 13, 13, 13, 13, 14, 14, 13, 13, 13, 13, 13, 13, 13, 13, 13,
    13, 13, 14, 14, 14, 14, 14, 14, 15, 9,  9, 15, 16, 16, 16, 16, 15, 14, 14, 14, 14, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13, 13,
};

int8 WeatherTypesListLA[WEATHER_LIST_LENGTH] = {
    2, 2, 0, 0, 0, 2, 2, 2, 3, 0, 3, 2, 0, 0, 3,  3, 3, 4, 4, 0, 0, 1, 1, 0, 2, 2, 2, 2, 2, 2, 2, 2,
    2, 2, 3, 3, 3, 3, 3, 3, 2, 2, 3, 3, 0, 0, 16, 0, 4, 1, 1, 1, 1, 0, 0, 2, 2, 2, 2, 2, 2, 2, 2, 2,
};

int8 WeatherTypesListSF[WEATHER_LIST_LENGTH] = {
    5, 5, 5, 5, 5, 7, 7, 9, 9, 7, 5, 5, 5, 5, 5, 7, 7, 7, 8, 8, 7, 7, 5, 5, 5, 5, 6, 6, 5, 7, 9, 9,
    7, 5, 5, 7, 5, 5, 6, 6, 5, 5, 5, 7, 7, 8, 8, 7, 7, 9, 9, 5, 5, 6, 6, 6, 5, 5, 6, 7, 7, 6, 6, 5,
};

int8 WeatherTypesListVegas[WEATHER_LIST_LENGTH] = {
    11, 11, 11, 11, 11, 11, 11, 11, 11, 11, 11, 11, 11, 11, 11, 11, 11, 11, 11, 10, 10, 10, 10, 10, 11, 11, 11, 11, 11, 11, 11, 11,
    11, 10, 11, 11, 11, 11, 10, 11, 11, 11, 11, 11, 11, 11, 11, 11, 11, 11, 11, 11, 11, 11, 11, 11, 10, 10, 12, 12, 10, 12, 10, 10,
};

int8 WeatherTypesListDesert[WEATHER_LIST_LENGTH] = {
    17, 17, 17, 19, 19, 17, 17, 17, 17, 17, 17, 17, 17, 17, 17, 17, 17, 17, 17, 18, 18, 18, 18, 18, 17, 17, 17, 17, 17, 17, 17, 17,
    17, 17, 17, 17, 17, 19, 19, 19, 17, 17, 17, 17, 17, 17, 17, 17, 17, 17, 18, 18, 18, 17, 17, 17, 17, 17, 17, 17, 19, 19, 19, 17,
};

void CWeather::Init()
{
    NewWeatherType = 0;
    OldWeatherType = 0;
    WeatherRegion = WEATHERREGION_DEFAULT;
    InterpolationValue = 0.0f;
    WeatherTypeInList = 0;
    ForcedWeatherType = -1; // none: the region's list decides
    WhenToPlayLightningSound = 0;

    bScriptsForceRain = false;
    Rain = 0.0f;
    Sandstorm = 0.0f;
    CurrentRainParticleStrength = 0;
    InTunnelness = 0.0f;

    LightningStartX = 0;
    LightningStartY = 0;
    StreamAfterRainTimer = 0;
}

void CWeather::Update()
{
    float NewInterpolationValue;
    float DesiredRain, DesiredSandstorm, NewWindyness, OldWindyness;

    if (!(CTimer::m_FrameCounter & WEATHER_REGION_FRAME_MASK))
        UpdateWeatherRegion(NULL);

    NewInterpolationValue = (CClock::GetGameClockMinutes() + CClock::GetGameClockSeconds() / 60.0f) / 60.0f;

    if (NewInterpolationValue < InterpolationValue)
    {
        UpdateWeatherRegion(NULL);

        OldWeatherType = NewWeatherType;

        if (ForcedWeatherType < 0)
        {
            if (TheCamera.GetPosition().z < WORLD_INTERIOR_MIN_Z)
            {
                WeatherTypeInList = (WeatherTypeInList + 1) % WEATHER_LIST_LENGTH;

                int8* pWeatherList = FindWeatherTypesList();
                NewWeatherType = pWeatherList[WeatherTypeInList];
            }
        }
        else
        {
            NewWeatherType = ForcedWeatherType;
        }
    }

    InterpolationValue = NewInterpolationValue;

    if (IsRainy(NewWeatherType) && IsRainy(OldWeatherType) && !CCullZones::CamNoRain() && !(CCullZones::PlayerNoRain()) && UnderWaterness <= 0.0f &&
        CGame::currArea == AREA_MAIN_MAP)
    {
        // deviation: the rolls are made only on 30 Hz ticks and the burst counts them, so storms flash at any frame
        // rate as at 30 fps
        if (CTimer::GetTicks30())
        {
            if (LightningBurst)
            {
                if ((CGeneral::GetRandomNumber() & 255) < 24)
                {
                    LightningBurst = false;
                    LightningDuration = MIN(20u, CTimer::m_FrameCounter30 - LightningStart);
                    WhenToPlayLightningSound = CTimer::GetTimeInMilliseconds() + (20 - LightningDuration) * LIGHTNING_SOUND_DELAY_PER_FRAME;
                    LightningFlash = false;
                }
                else
                {
                    if (CTimer::GetTimeInMilliseconds() - LightningFlashLastChange > LIGHTNING_FLASH_CHANGE_TIME)
                    {
                        bool OldLightingFlash = LightningFlash;
                        LightningFlash = CGeneral::GetRandomNumber() & 1;
                        if (OldLightingFlash != LightningFlash)
                            LightningFlashLastChange = CTimer::GetTimeInMilliseconds();
                    }
                }
            }
            else
            {
                if ((CGeneral::GetRandomNumber() & 0xffff) < 200)
                {
                    LightningBurst = true;
                    LightningStart = CTimer::m_FrameCounter30;
                    LightningFlash = true;
                    LightningFlashLastChange = CTimer::GetTimeInMilliseconds();
                }
                else
                {
                    LightningFlash = false;
                }
            }
        }
    }
    else
    {
        LightningBurst = LightningFlash = false;
    }

    // ray traced lights: the lightning's light from the sky while it flashes, the timecycle whitens the sky, the fog
    // and the peds' and vehicles' ambient then
    if (AreRtLightsEnabled() && LightningFlash)
    {
        float fAngle = LightningStart * RT_LIGHTNING_TURN;
        s_vecRtLightning = TheCamera.GetPosition() + CVector(CMaths::Cos(fAngle) * RT_LIGHTNING_SIDE, CMaths::Sin(fAngle) * RT_LIGHTNING_SIDE, RT_LIGHTNING_HEIGHT);
        CPointLights::AddLight(CPointLights::PLTYPE_POINTLIGHT, s_vecRtLightning, CVector(0.0f, 0.0f, 0.0f), RT_LIGHTNING_RANGE, RT_LIGHTNING_COLOUR[0],
                               RT_LIGHTNING_COLOUR[1], RT_LIGHTNING_COLOUR[2], CPointLights::FOGEFF_OFF, true, NULL);
    }
    else if (s_bRtLightningLit)
        RtShadowsAddFlash(s_vecRtLightning, RT_LIGHTNING_RANGE, RT_LIGHTNING_COLOUR[0], RT_LIGHTNING_COLOUR[1], RT_LIGHTNING_COLOUR[2], RT_LIGHTNING_AFTERGLOW_TIME);
    s_bRtLightningLit = AreRtLightsEnabled() && LightningFlash;

    if (WhenToPlayLightningSound != 0 && CTimer::GetTimeInMilliseconds() > WhenToPlayLightningSound)
    {
        m_WeatherAudioEntity.AddAudioEvent(AUDIO_EVENT_THUNDER);

        CPad::GetPad(0)->StartShake(40 * LightningDuration + 100, 2 * LightningDuration + 80, 0);

        WhenToPlayLightningSound = 0;
    }

    if (IsRainy(OldWeatherType))
    {
        if (IsRainy(NewWeatherType))
            WetRoads = 1.0f;
        else
            WetRoads = 1.0f - InterpolationValue;
    }
    else
    {
        if (IsRainy(NewWeatherType))
            WetRoads = InterpolationValue;
        else
            WetRoads = 0.0f;
    }

    DesiredRain = 0.0f;
    if (IsRainy(NewWeatherType))
        DesiredRain = InterpolationValue;
    if (IsRainy(OldWeatherType))
        DesiredRain += 1.0f - InterpolationValue;

    DesiredRain *= 0.7f + 0.1f * ((CTimer::GetTimeInMilliseconds() >> 13) & 3);

    float MaxRainChange = CTimer::GetTimeStep() * WEATHER_RAIN_CHANGE_RATE;
    float Diff = DesiredRain - Rain;
    if (CMaths::Abs(Diff) < MaxRainChange)
        Rain = DesiredRain;
    else if (Diff > 0.0f)
        Rain += MaxRainChange;
    else
        Rain -= MaxRainChange;

    DesiredSandstorm = 0.0f;
    if (NewWeatherType == WEATHER_SANDSTORM_DESERT)
        DesiredSandstorm = InterpolationValue;
    if (OldWeatherType == WEATHER_SANDSTORM_DESERT)
        DesiredSandstorm += 1.0f - InterpolationValue;

    DesiredSandstorm *= 0.7f + 0.1f * ((CTimer::GetTimeInMilliseconds() >> 13) & 3);

    float MaxSandstormChange = CTimer::GetTimeStep() * WEATHER_RAIN_CHANGE_RATE;
    Diff = DesiredSandstorm - Sandstorm;
    if (CMaths::Abs(Diff) < MaxSandstormChange)
        Sandstorm = DesiredSandstorm;
    else if (Diff > 0.0f)
        Sandstorm += MaxSandstormChange;
    else
        Sandstorm -= MaxSandstormChange;

    if (IsSunny(OldWeatherType) || IsExtraSunny(OldWeatherType))
        CloudCoverage = 0.0f;
    else
        CloudCoverage = 1.0f - InterpolationValue;
    if (!IsSunny(NewWeatherType) && !IsExtraSunny(NewWeatherType))
        CloudCoverage += InterpolationValue;

    if (OldWeatherType == WEATHER_FOGGY_SF || OldWeatherType == WEATHER_SANDSTORM_DESERT)
        Foggyness = 1.0f - InterpolationValue;
    else
        Foggyness = 0.0f;
    if (NewWeatherType == WEATHER_FOGGY_SF || NewWeatherType == WEATHER_SANDSTORM_DESERT)
        Foggyness += InterpolationValue;

    if (!IsFoggy(OldWeatherType))
        Foggyness_SF = 0.0f;
    else
        Foggyness_SF = 1.0f - InterpolationValue;
    if (IsFoggy(NewWeatherType))
        Foggyness_SF += InterpolationValue;

    // the 0.0f arm first again, as Foggyness_SF's
    if (!IsExtraSunny(OldWeatherType))
        ExtraSunnyness = 0.0f;
    else
        ExtraSunnyness = 1.0f - InterpolationValue;
    if (IsExtraSunny(NewWeatherType))
        ExtraSunnyness += InterpolationValue;

    if (IsCloudy(OldWeatherType) && IsSunny(NewWeatherType) && InterpolationValue < 0.5f && CClock::GetGameClockHours() > 6 && CClock::GetGameClockHours() < 21)
        Rainbow = 1.0f - ABS(InterpolationValue - 0.25f) * 4.0f;
    else
        Rainbow = 0.0f;

    if (IsExtraSunny(OldWeatherType) || IsSunny(OldWeatherType))
        SunGlare = 1.0f - InterpolationValue;
    else
        SunGlare = 0.0f;
    if (IsExtraSunny(NewWeatherType) || IsSunny(NewWeatherType))
        SunGlare += InterpolationValue;

    if (SunGlare > 0.0f)
    {
        float SunHeight = CTimeCycle::m_VectorToSun[CTimeCycle::m_CurrentStoredValue].z;
        SunGlare *= MIN(1.0f, SunHeight * 7.0f);
        SunGlare = MIN(1.0f, MAX(0.0f, SunGlare));

        SunGlare *= 1.0f - (CGeneral::GetRandomNumber() & 31) * 0.007f;
    }

    int32 hhw01 = WEATHER_SUNNY_DESERT;
    int32 hhw02 = WEATHER_EXTRASUNNY_DESERT;
    int32 hhw03 = WEATHER_EXTRASUNNY_VEGAS;
    int32 hhw04 = WEATHER_EXTRASUNNY_LA;

    if (OldWeatherType == hhw01 || OldWeatherType == hhw02 || OldWeatherType == hhw03 || OldWeatherType == hhw04)
        HeatHaze = 1.0f - InterpolationValue;
    else
        HeatHaze = 0.0f;
    if (NewWeatherType == hhw01 || NewWeatherType == hhw02 || NewWeatherType == hhw03 || NewWeatherType == hhw04)
        HeatHaze += InterpolationValue;

    if (HeatHaze > 0.0f)
    {
        int32 hStart = CPostEffects::m_HeatHazeFXHourOfDayStart;
        int32 hEnd = CPostEffects::m_HeatHazeFXHourOfDayEnd;

        int32 hCurrent = CClock::ms_nGameClockHours;
        int32 mCurrent = CClock::ms_nGameClockMinutes;
        static int32 mLast = -1;

        static float fHeatHaze;

        bool bMinuteUpdate = false;
        if (mCurrent != mLast)
            bMinuteUpdate = true;

        HeatHazeFXControl = 0.0f;

        bool bFadeIn = false;
        bool bFadeOut = false;
        float fFadeSpeed = CPostEffects::m_fHeatHazeFXFadeSpeed;

        if (hCurrent >= hStart && hCurrent < hEnd)
            bFadeIn = true;
        if (hCurrent >= hEnd)
            bFadeOut = true;

        if (CGame::currArea != AREA_MAIN_MAP || FindPlayerPed()->GetAreaCode() != AREA_MAIN_MAP || CCullZones::CamNoRain() || CCullZones::PlayerNoRain())
        {
            bFadeIn = false;
            bFadeOut = true;
            fFadeSpeed = CPostEffects::m_fHeatHazeFXInsideBuildingFadeSpeed;
        }

        if (bFadeIn)
        {
            if (bMinuteUpdate)
                fHeatHaze += fFadeSpeed;
            if (fHeatHaze > 1.0f)
                fHeatHaze = 1.0f;

            HeatHazeFXControl = fHeatHaze;
        }

        if (bFadeOut)
        {
            if (bMinuteUpdate)
                fHeatHaze -= fFadeSpeed;
            if (fHeatHaze < 0.0f)
                fHeatHaze = 0.0f;

            HeatHazeFXControl = fHeatHaze;
        }

        HeatHazeFXControl *= HeatHaze;

        mLast = mCurrent;
    }

    static bool bMaximumWaterFogIntensityReached;
    static float fWaterFogProcessed;
    float fWaterFogCurrent = CTimeCycle::GetWaterFogIntensityPercent() / 100.0f;

    if (CTimeCycle::GetWaterFogIntensityPercent() == 0)
        fWaterFogProcessed = 0.0f;
    if (CTimeCycle::GetWaterFogIntensityPercent() >= 95)
        bMaximumWaterFogIntensityReached = true;

    if (!bMaximumWaterFogIntensityReached)
    {
        if (fWaterFogCurrent > fWaterFogProcessed)
            fWaterFogProcessed = fWaterFogCurrent;
    }
    else
    {
        if (fWaterFogCurrent < fWaterFogProcessed)
            fWaterFogProcessed = fWaterFogCurrent;
        if (fWaterFogProcessed <= 0.0f)
            bMaximumWaterFogIntensityReached = false;
    }

    WaterFogFXControl = fWaterFogProcessed * 1.4f;

    if (WaterFogFXControl < 0.0f)
        WaterFogFXControl = 0.0f;
    if (WaterFogFXControl > 1.0f)
        WaterFogFXControl = 1.0f;

    // deviation: servers set weather ids past WEATHER_LAST, the original read past the table
    OldWindyness = (OldWeatherType >= 0 && OldWeatherType < WEATHER_LAST) ? Windyness[OldWeatherType] : 0.0f;
    NewWindyness = (NewWeatherType >= 0 && NewWeatherType < WEATHER_LAST) ? Windyness[NewWeatherType] : 0.0f;
    Wind = (1.0f - InterpolationValue) * OldWindyness + InterpolationValue * NewWindyness;

    WindClipped = MIN(1.0f, Wind);

    static float WindVariation[NUM_WIND_VARIATIONS] = {0.5f, -0.3f, 0.8f, 0.0f, -0.4f, -0.8f, 0.3f, -0.1f, -0.9f, -0.5f, 0.7f, 0.7f, 0.3f, 0.7f, 0.0f, -0.5f};
    static float DyingDown[NUM_WIND_VARIATIONS] = {1.0f, 0.5f, 1.0f, 0.2f, 0.4f, 1.0f, 1.0f, 1.0f, 1.0f, 0.8f, 0.0f, 1.0f, 1.0f, 0.7f, 1.0f, 1.0f};

    WindDir.x = WindClipped * 0.7f;
    WindDir.y = WindClipped * 0.7f;
    WindDir.z = 0.0f;

    // the remainder is unsigned (VarIndex is unsigned)
    uint32 VarIndex;
    float VarInterp, Erratic;

    VarIndex = (CTimer::GetTimeInMilliseconds() >> 10) % NUM_WIND_VARIATIONS;
    VarInterp = (CTimer::GetTimeInMilliseconds() & 1023) / 1024.0f;
    VarInterp = 0.5f - 0.5f * CMaths::Cos(VarInterp * PI);
    WindDir.x += WindClipped * 0.4f * (WindVariation[VarIndex] * (1.0f - VarInterp) + WindVariation[(VarIndex + 1) % NUM_WIND_VARIATIONS] * VarInterp);
    WindDir.y += WindClipped * 0.4f * (WindVariation[(VarIndex + 3) % NUM_WIND_VARIATIONS] * (1.0f - VarInterp) + WindVariation[(VarIndex + 4) % NUM_WIND_VARIATIONS] * VarInterp);
    WindDir.z += WindClipped * 0.2f * (WindVariation[(VarIndex + 6) % NUM_WIND_VARIATIONS] * (1.0f - VarInterp) + WindVariation[(VarIndex + 7) % NUM_WIND_VARIATIONS] * VarInterp);

    Erratic = (WindClipped - 0.5f) * 0.4f;
    if (Erratic > 0.0f)
    {
        VarIndex = (CTimer::GetTimeInMilliseconds() >> 8) % NUM_WIND_VARIATIONS;
        VarInterp = (CTimer::GetTimeInMilliseconds() & 255) / 256.0f;
        WindDir.x += Erratic * (WindVariation[VarIndex] * (1.0f - VarInterp) + WindVariation[(VarIndex + 1) % NUM_WIND_VARIATIONS] * VarInterp);
        WindDir.y += Erratic * (WindVariation[(VarIndex + 3) % NUM_WIND_VARIATIONS] * (1.0f - VarInterp) + WindVariation[(VarIndex + 4) % NUM_WIND_VARIATIONS] * VarInterp);
        WindDir.z += Erratic * (WindVariation[(VarIndex + 6) % NUM_WIND_VARIATIONS] * (1.0f - VarInterp) + WindVariation[(VarIndex + 7) % NUM_WIND_VARIATIONS] * VarInterp);
    }

    VarIndex = (CTimer::GetTimeInMilliseconds() >> 11) % NUM_WIND_VARIATIONS;
    VarInterp = (CTimer::GetTimeInMilliseconds() & 2047) / 2048.0f;
    VarInterp = 0.5f - 0.5f * CMaths::Cos(VarInterp * PI);
    WindDir *= DyingDown[VarIndex] * (1.0f - VarInterp) + DyingDown[(VarIndex + 1) % NUM_WIND_VARIATIONS] * VarInterp;

    Wavyness = MIN(1.0f, WindClipped + 0.3f);

    Rain = MIN(Rain, 1.0f - UnderWaterness);

    if (CClock::GetGameClockHours() > 20)
        TrafficLightsBrightness = 1.0f;
    else if (CClock::GetGameClockHours() > 19)
        TrafficLightsBrightness = CClock::GetGameClockMinutes() / 60.0f;
    else if (CClock::GetGameClockHours() > 6)
        TrafficLightsBrightness = 0.0f;
    else if (CClock::GetGameClockHours() > 5)
        TrafficLightsBrightness = 1.0f - CClock::GetGameClockMinutes() / 60.0f;
    else
        TrafficLightsBrightness = 1.0f;

    HeadLightsSpectrum = MIN(1.0f, MAX(Foggyness, Rain));

    TrafficLightsBrightness = MAX(TrafficLightsBrightness, WetRoads);
    TrafficLightsBrightness = MAX(TrafficLightsBrightness, Foggyness);
    TrafficLightsBrightness = MAX(TrafficLightsBrightness, Rain);

    AddRain();

    // bPlayerInAir is set when the player is climbing
    bool bPlayerInAir = false;
    if (FindPlayerPed()->GetPedIntelligence()->GetTaskActiveSimplest() &&
        FindPlayerPed()->GetPedIntelligence()->GetTaskActiveSimplest()->GetTaskType() == CTaskTypes::TASK_SIMPLE_CLIMB)
        bPlayerInAir = true;

    if ((IsSunny(NewWeatherType) || IsExtraSunny(NewWeatherType)) && CGame::currArea == AREA_MAIN_MAP)
    {
        if (!(CTimer::m_FrameCounter & 7) && bPlayerInAir)
            FindPlayerPed();
    }

    AddHeatHaze();

    UpdateInTunnelness();

    m_WeatherAudioEntity.Service();
}

void CWeather::UpdateWeatherRegion(CVector* pCoors)
{
    CVector Coors = TheCamera.GetPosition();
    if (pCoors)
        Coors = *pCoors;

    if (Coors.x > 1000.0f && Coors.y > 910.0f)
        WeatherRegion = WEATHERREGION_VEGAS;
    else if (Coors.x > -850.0f && Coors.x < 1000.0f && Coors.y > 1280.0f)
        WeatherRegion = WEATHERREGION_DESERT;
    else if (Coors.x < -1430.0f && Coors.y > -580.0f && Coors.y < 1430.0f)
        WeatherRegion = WEATHERREGION_SF;
    else if (Coors.x > 250.0f && Coors.x < 3000.0f && Coors.y > -3000.0f && Coors.y < -850.0f)
        WeatherRegion = WEATHERREGION_LA;
    else
        WeatherRegion = WEATHERREGION_DEFAULT;
}

void CWeather::ForceWeather(int16 Type)
{
    ForcedWeatherType = Type;
}

void CWeather::ForceWeatherNow(int16 Type)
{
    ForcedWeatherType = Type;
    NewWeatherType = OldWeatherType = Type;
}

int8* CWeather::FindWeatherTypesList()
{
    switch (WeatherRegion)
    {
        case WEATHERREGION_LA:
            return WeatherTypesListLA;
        case WEATHERREGION_SF:
            return WeatherTypesListSF;
        case WEATHERREGION_VEGAS:
            return WeatherTypesListVegas;
        case WEATHERREGION_DESERT:
            return WeatherTypesListDesert;
        // the jump table has an entry for the default region as well as the default label
        case WEATHERREGION_DEFAULT:
            return WeatherTypesListDefault;
        default:
            return WeatherTypesListDefault;
    }
}

void CWeather::AddSandStormParticles()
{
    FxPrtMult_c fxMults(0.67f, 0.65f, 0.55f, 0.25f, 1.0f, 0.0f, 0.2f);
    CVector RoughPos, Pos;

    RoughPos = TheCamera.GetPosition();
    RoughPos.x += TheCamera.GetMatrix().GetForward().x * 10.0f;
    RoughPos.y += TheCamera.GetMatrix().GetForward().y * 10.0f;

    {
        Pos = RoughPos;
        Pos.x += CGeneral::GetRandomNumberInRange(-20.0f, 20.0f);
        Pos.y += CGeneral::GetRandomNumberInRange(-20.0f, 20.0f);
        Pos.z += CGeneral::GetRandomNumberInRange(-2.0f, 5.0f);

        CVector vel;
        vel = WindDir * 25.0f;

        g_fx.m_fxSysSand2->AddParticle(&Pos, &vel, 0.0f, &fxMults, FX_NO_ZROT, FX_LIGHT_MULT_FULL, FX_LIGHT_MULT_LIMIT, 0);
    }
}

void CWeather::AddRain()
{
    if (CCullZones::CamNoRain() || CCullZones::PlayerNoRain() || UnderWaterness > 0.0f || CGame::currArea != AREA_MAIN_MAP ||
        (FindPlayerPed() && FindPlayerPed()->GetAreaCode() != AREA_MAIN_MAP))
        return;

    if (TheCamera.GetPosition().z > WEATHER_NO_RAIN_HEIGHT)
        return;

    if (TheCamera.GetLookingLRBFirstPerson())
    {
        CVehicle* vehicle = FindPlayerVehicle();
        if (vehicle && vehicle->CarHasRoof())
            return;
    }

    if (Rain > 0.0f)
    {
        StreamAfterRainTimer = WEATHER_STREAM_AFTER_RAIN_TIME;
        pPrevRain = true;
    }
    else if (pPrevRain)
    {
        if (StreamAfterRainTimer > 0)
        {
            StreamAfterRainTimer -= CTimer::GetTicks30(); // deviation: 30 Hz ticks, at any frame rate as at 30 fps
        }
        else
        {
            StreamAfterRainTimer = WEATHER_STREAM_AFTER_RAIN_TIME;
            pPrevRain = false;
        }
    }

    // deviation: the particles are added and the haze fades once per 30 Hz tick, at any frame rate as at 30 fps
    for (uint32 tick = 0; tick < CTimer::GetTicks30(); tick++)
    {
        if (Wind > WEATHER_SANDSTORM_MIN_WIND && !CCullZones::CamNoRain() && !CCullZones::PlayerNoRain() && UnderWaterness <= 0.0f)
            AddSandStormParticles();

        static float rainAlpha;

        if (Rain > 0.1f || rainAlpha != 0.0f)
        {
            const int32 NumOfRainDrop = Rain * 5.0f;
            const float range = MAX(40.0f, Rain * 10.0f);
            const int32 Splash_Num = 15 + (int32)(CWeather::Rain * 2.0f);
            int32 i, j;
            int16 Random;
            float Distance, Angle;
            CVector Pos, Speed, SplashPos;
            CColPoint TestColPoint;
            CEntity* TestEntity;

            for (i = 0; i < NumOfRainDrop; i++)
            {
                FxPrtMult_c fxMults(1.0f, 1.0f, 1.0f, 0.25f, 0.02f, 0.0f, 0.03f);
                rw::V3d zeroVec = {0.0f, 0.0f, 0.0f};

                Distance = CGeneral::GetRandomNumberInRange(0.0f, range * 0.5f);

                Random = CGeneral::GetRandomNumber();
                if (Random & 1)
                    Angle = (CGeneral::GetRandomNumber() & 255) * (6.28f / 256.0f);
                else
                    Angle = ((Random & 255) - 128) * 0.00625f + TheCamera.Orientation;

                Pos.x = TheCamera.GetPosition().x + Distance * CMaths::Sin(Angle);
                Pos.y = TheCamera.GetPosition().y + Distance * CMaths::Cos(Angle);
                Pos.z = 0.0f;

                if (CWorld::ProcessVerticalLine(Pos + CVector(0.0f, 0.0f, 40.0f), -40.0f, TestColPoint, TestEntity, true, false, false, false, true, false, NULL))
                {
                    Pos.z = TestColPoint.GetPosition().z + 0.1f;

                    for (j = 0; j < Splash_Num; j++)
                    {
                        SplashPos = Pos;
                        SplashPos.x += CGeneral::GetRandomNumberInRange(-15.0f, 15.0f);
                        SplashPos.y += CGeneral::GetRandomNumberInRange(-15.0f, 15.0f);
                        // two arms that compile the same
                        if (CGeneral::GetRandomNumber() & 1)
                            g_fx.m_fxSysSplash->AddParticle(&SplashPos, &zeroVec, 0.0f, &fxMults, FX_NO_ZROT, FX_LIGHT_MULT_FULL, FX_LIGHT_MULT_LIMIT, 0);
                        else
                            g_fx.m_fxSysSplash->AddParticle(&SplashPos, &zeroVec, 0.0f, &fxMults, FX_NO_ZROT, FX_LIGHT_MULT_FULL, FX_LIGHT_MULT_LIMIT, 0);
                    }
                }
            }

            {
                if (rainAlpha < Rain * 0.2f)
                    rainAlpha += 0.0025f;
                if (rainAlpha > Rain * 0.2f)
                    rainAlpha -= 0.0025f;
                rainAlpha = MAX(0.0f, rainAlpha);

                static float rainAlphaMult = 1.0f;
                rainAlpha = MIN(1.0f, rainAlpha * rainAlphaMult);

                FxPrtMult_c fxMults(0.9f, 0.9f, 1.0f, rainAlpha, 1.0f, 0.0f, 0.2f);

                CVector vel;
                CVector RoughPos;
                RoughPos = TheCamera.GetPosition();
                RoughPos.x += TheCamera.GetMatrix().GetForward().x * 10.0f;
                RoughPos.y += TheCamera.GetMatrix().GetForward().y * 10.0f;

                Pos = RoughPos;
                Pos.x += CGeneral::GetRandomNumberInRange(-20.0f, 20.0f);
                Pos.y += CGeneral::GetRandomNumberInRange(-20.0f, 20.0f);
                Pos.z += CGeneral::GetRandomNumberInRange(-2.0f, 5.0f);

                vel = WindDir * 15.0f;

                g_fx.m_fxSysSand2->AddParticle(&Pos, &vel, 0.0f, &fxMults, FX_NO_ZROT, FX_LIGHT_MULT_FULL, FX_LIGHT_MULT_LIMIT, 0);
            }
        }
    }
}

void CWeather::RenderRainStreaks()
{
    int32 RainStrength = Rain * 110.0f;

    if (CTimer::m_CodePause)
        return;

    RainStrength = (64.0f - CTimeCycle::m_FogReduction) / 64.0f * RainStrength;

    // deviation: a step per 30 Hz tick, at any frame rate as at 30 fps
    for (uint32 tick = 0; tick < CTimer::GetTicks30(); tick++)
    {
        if (CurrentRainParticleStrength < RainStrength)
            CurrentRainParticleStrength++;
        if (CurrentRainParticleStrength > RainStrength)
            CurrentRainParticleStrength--;
    }
    CurrentRainParticleStrength = MAX(0, CurrentRainParticleStrength);
    if (CurrentRainParticleStrength == 0)
        return;

    if (CCullZones::CamNoRain() || CCullZones::PlayerNoRain() || UnderWaterness > 0.0f || CGame::currArea != AREA_MAIN_MAP || TheCamera.GetPosition().z > WEATHER_NO_RAIN_HEIGHT)
        return;

    TempBufferIndicesStored = 0;
    TempBufferVerticesStored = 0;

    static int32* yCoor = NULL;
    static int32* xCoor = NULL;
    static int32* zCoor = NULL;
    static uint8* rainAlpha = NULL;
    int32 i;

    if (xCoor == NULL)
    {
        yCoor = new int32[NUM_RAIN_STREAKS];
        xCoor = new int32[NUM_RAIN_STREAKS];
        zCoor = new int32[NUM_RAIN_STREAKS];
        rainAlpha = new uint8[NUM_RAIN_STREAKS];

        for (i = 0; i < NUM_RAIN_STREAKS; i++)
        {
            yCoor[i] = 0;
            xCoor[i] = 0;
            zCoor[i] = 0;
            rainAlpha[i] = CurrentRainParticleStrength * 0.6f;
        }
    }

    float x, z, y;
    float ySize;

    CVector vec;

    for (i = 0; i < NUM_RAIN_STREAKS; i++)
    {
        vec.x = xCoor[i] - TheCamera.GetPosition().x;
        vec.y = yCoor[i] - TheCamera.GetPosition().y;
        vec.z = zCoor[i] - TheCamera.GetPosition().z;
        if (rainAlpha[i] <= 0 || zCoor[i] <= 0.0f || vec.Magnitude() > RAIN_STREAK_MAX_DIST)
        {
            xCoor[i] = TheCamera.GetPosition().x + TheCamera.GetMatrix().GetForward().x * RAIN_STREAK_AHEAD_DIST +
                       CGeneral::GetRandomNumberInRange(-RAIN_STREAK_SCATTER, RAIN_STREAK_SCATTER);
            yCoor[i] = TheCamera.GetPosition().y + TheCamera.GetMatrix().GetForward().y * RAIN_STREAK_AHEAD_DIST +
                       CGeneral::GetRandomNumberInRange(-RAIN_STREAK_SCATTER, RAIN_STREAK_SCATTER);
            zCoor[i] = TheCamera.GetPosition().z + TheCamera.GetMatrix().GetForward().z * RAIN_STREAK_AHEAD_DIST +
                       CGeneral::GetRandomNumberInRange(-RAIN_STREAK_SCATTER, RAIN_STREAK_SCATTER);
            rainAlpha[i] = CurrentRainParticleStrength * 0.6f;
        }

        if (i & 1)
        {
            x = xCoor[i] - Wind * WindDir.x * 0.1f;
            y = yCoor[i] - Wind * WindDir.y * 0.1f;
            z = zCoor[i] - Wind * WindDir.z * 0.1f;
        }
        else
        {
            x = xCoor[i] - Wind * WindDir.x * Rain * 0.1f;
            y = yCoor[i] - Wind * WindDir.y * Rain * 0.1f;
            z = zCoor[i] - Wind * WindDir.z * Rain * 0.1f;
        }

        ySize = CGeneral::GetRandomNumberInRange(0.1f, 0.5f);

        TempBufferRenderIndexList[TempBufferIndicesStored] = TempBufferVerticesStored;
        TempBufferRenderIndexList[TempBufferIndicesStored + 1] = TempBufferVerticesStored + 1;

        CVector ShiftRandom;
        ShiftRandom.x = CGeneral::GetRandomNumberInRange(-0.2f, 0.2f);
        ShiftRandom.y = CGeneral::GetRandomNumberInRange(-0.2f, 0.2f);
        ShiftRandom.z = CGeneral::GetRandomNumberInRange(-0.1f, 0.1f);

        TempVertexBuffer.m_3d[TempBufferVerticesStored].setColor(210, 210, 230, rainAlpha[i]);
        TempVertexBuffer.m_3d[TempBufferVerticesStored].setX(ShiftRandom.x + xCoor[i]);
        TempVertexBuffer.m_3d[TempBufferVerticesStored].setY(ShiftRandom.y + yCoor[i]);
        TempVertexBuffer.m_3d[TempBufferVerticesStored].setZ(ShiftRandom.z + zCoor[i]);
        TempVertexBuffer.m_3d[TempBufferVerticesStored + 1].setColor(210, 210, 230, rainAlpha[i] / 2);
        TempVertexBuffer.m_3d[TempBufferVerticesStored + 1].setX(x + ShiftRandom.x);
        TempVertexBuffer.m_3d[TempBufferVerticesStored + 1].setY(y + ShiftRandom.y);
        TempVertexBuffer.m_3d[TempBufferVerticesStored + 1].setZ(z + ySize + ShiftRandom.z);

        TempBufferVerticesStored += 2;
        TempBufferIndicesStored += 2;

        // deviation: the streaks fall and fade per 30 Hz tick, at any frame rate as at 30 fps
        for (uint32 tick = 0; tick < CTimer::GetTicks30(); tick++)
        {
            zCoor[i] -= CGeneral::GetRandomNumberInRange(0.01f, 0.1f);

            int32 alphaSub = CGeneral::GetRandomNumberInRange(2, 5);
            if (rainAlpha[i] <= alphaSub)
                rainAlpha[i] = 0;
            else
                rainAlpha[i] -= alphaSub;
        }
    }

    if (TempBufferIndicesStored)
    {
        rw::SetRenderState(rw::ZWRITEENABLE, FALSE);
        rw::SetRenderState(rw::ZTESTENABLE, TRUE);
        rw::SetRenderState(rw::FOGENABLE, FALSE);
        rw::SetRenderState(rw::SRCBLEND, rw::BLENDSRCALPHA);
        rw::SetRenderState(rw::DESTBLEND, rw::BLENDINVSRCALPHA);
        rw::SetRenderState(rw::VERTEXALPHA, TRUE);
        rw::SetRenderStatePtr(rw::TEXTURERASTER, nullptr);

        rw::im3d::Transform(TempVertexBuffer.m_3d, TempBufferVerticesStored, NULL, rw::im3d::VERTEXXYZ);
        {
            rw::im3d::RenderIndexedPrimitive(rw::PRIMTYPELINELIST, TempBufferRenderIndexList, TempBufferIndicesStored);
            rw::im3d::End();
        }

        rw::SetRenderState(rw::ZWRITEENABLE, TRUE);
        rw::SetRenderState(rw::ZTESTENABLE, TRUE);
        rw::SetRenderState(rw::SRCBLEND, rw::BLENDSRCALPHA);
        rw::SetRenderState(rw::DESTBLEND, rw::BLENDINVSRCALPHA);
        rw::SetRenderState(rw::FOGENABLE, FALSE);
        rw::SetRenderState(rw::VERTEXALPHA, FALSE);
    }

    TempBufferIndicesStored = 0;
    TempBufferVerticesStored = 0;
}

void CWeather::AddHeatHaze() {}

bool CWeather::ForecastWeather(int32 WeatherType, int32 HoursAhead)
{
    for (int32 C = 0; C <= HoursAhead; C++)
    {
        int32 Index = (WeatherTypeInList + C) % WEATHER_LIST_LENGTH;
        int8* pWeatherList = FindWeatherTypesList();
        int32 PredictedWeatherType = pWeatherList[Index];
        if (PredictedWeatherType == WeatherType)
            return true;
    }

    return false;
}

void CWeather::UpdateInTunnelness()
{
    float RequestedInTunnelness = 0.0f;

    if (CCullZones::CurrentFlags_Camera & ATTRZONE_INTUNNELNESS)
    {
        RequestedInTunnelness = 1.0f;
        float DistFromTheLight = TUNNEL_LIGHT_DIST;
        CVector LineStart = TheCamera.GetPosition();
        LineStart.z = 0.0f;
        CVector LineEnd = TheCamera.GetForward();
        LineEnd.z = 0.0f;
        LineEnd.Normalise();
        LineEnd *= TUNNEL_LIGHT_DIST;
        LineEnd += LineStart;

        static CVector TunnelEnd1(85.0f, -1020.0f, 0.0f);
        static CVector TunnelEnd2(1683.0f, -1956.0f, 0.0f);

        DistFromTheLight = CMaths::Min(DistFromTheLight, CCollision::DistToLine(&LineStart, &LineEnd, &TunnelEnd1));
        DistFromTheLight = CMaths::Min(DistFromTheLight, CCollision::DistToLine(&LineStart, &LineEnd, &TunnelEnd2));

        RequestedInTunnelness = CMaths::Min(RequestedInTunnelness, DistFromTheLight / TUNNEL_LIGHT_DIST);
    }

    float Diff = RequestedInTunnelness - InTunnelness;
    float MaxChange = CTimer::GetTimeStep() * TUNNEL_CHANGE_RATE;

    if (CMaths::Abs(Diff) < MaxChange)
        InTunnelness = RequestedInTunnelness;
    else if (Diff < 0.0f)
        InTunnelness -= MaxChange;
    else
        InTunnelness += MaxChange;
}
