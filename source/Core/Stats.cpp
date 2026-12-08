// Not Android's include order (Android Stats.cpp:18-48): in that order the header constants' initialisers this file
// emits (84e620-) come out in another order (pay10: 31 bytes differ), so the original read them in this one
#include "Stats.h"

#include "../Audio/AudioEngine.h"
#include "../Audio/RadioStations.h"
#include "../Control/gamelogic.h"
#include "../FrontEnd/hud.h"
#include "../FrontEnd/menusystem.h"
#include "../Maths/Maths.h"
#include "../ModelInfo/ModelInfo.h"
#include "../ModelInfo/VehicleModelInfo.h"
#include "../Network/nethooks.h"
#include "../ModelInfo/PedModelInfo.h"
#include "../Peds/PlayerPed.h"
#include "../Renderer/font.h"
#include "../Text/text.h"
#include "../Vehicles/Automobile.h"
#include "../Vehicles/Bike.h"
#include "../Vehicles/Bmx.h"
#include "../Weapons/WeaponInfo.h"
#include "Debug.h"
#include "FileLoader.h"
#include "FileMgr.h"
#include "Game.h"
#include "Pad.h"
#include "Timer.h"
#include "World.h"
#include "localisation.h"
#include "player.h"

#include <stdio.h>
#include <string.h>

float CStats::StatTypesFloat[MAX_FLOAT_STATS];
int32 CStats::StatTypesInt[MAX_INT_STATS];
int32 CStats::FavoriteRadioStationList[14];

void CStats::Init()
{
    int32 i;

    for (i = 0; i < MAX_FLOAT_STATS; i++)
        StatTypesFloat[i] = 0.0f;

    CTimer::m_snTimeInMilliseconds = 0;

    for (i = 0; i < MAX_INT_STATS; i++)
        StatTypesInt[i] = 0;

    SetStatValue(MAX_HEALTH, 569.0f);
    SetStatValue(STAMINA, 100.0f);

    PopulateFavoriteRadioStationList();
}

float CStats::GetStatValue(uint16 index)
{
    if (index < MAX_FLOAT_STATS)
        return StatTypesFloat[index];
    return (float)StatTypesInt[index - FIRST_INT_STAT];
}

void CStats::SetStatValue(uint16 index, float NewValue)
{
    // sa-mp: SetMaxStats leaves 55a070 a bare ret
    if (NetHook_StatsLocked())
        return;
    if (index < MAX_FLOAT_STATS)
        StatTypesFloat[index] = NewValue;
    else
        StatTypesInt[index - FIRST_INT_STAT] = (int16)NewValue;
}

// Android's FindLeastFavoriteRadioStation stops at RS_MP3; PC's loop runs to 13 (RS_OFF), as FindMostFavoriteRadioStation's
// does.
bool CStats::PopulateFavoriteRadioStationList()
{
    bool bStillZero = true;
    int32* pStationListenTimes = AudioEngine.GetRadioStationListenTimes();

    for (int i = 0; i < NUM_RADIO_STATIONS; i++)
    {
        FavoriteRadioStationList[i] = pStationListenTimes[i];
        if (FavoriteRadioStationList[i] != 0)
            bStillZero = false;
    }

    return bStillZero;
}

int32* CStats::GetFullFavoriteRadioStationList()
{
    return FavoriteRadioStationList;
}

int32 CStats::FindMostFavoriteRadioStation()
{
    int32 MaxListenTime = 0;
    int32 FavouriteStation = RS_CLASSIC_HIP_HOP;

    for (int i = RS_CLASSIC_HIP_HOP; i < RS_OFF; i++)
    {
        if (FavoriteRadioStationList[i] > MaxListenTime)
        {
            MaxListenTime = FavoriteRadioStationList[i];
            FavouriteStation = i;
        }
    }

    return FavouriteStation;
}

// PC's tuning values differ from Android's (MAX_HEALTH_MULT is 176 here, and the fat multipliers are negative and added),
// and it divides by 1000 less the base level where Android has the difference worked out (800 and 950). FIGHT_SPEED
// returns where the others break, which leaves JUMP_SPEED the shared tail as in the original, and each `stat / 1000.0f`
// is bracketed so cl multiplies by the 0.001 before the tuning value. Each case's tuning statics sit inside that case, in
// braces, where libGTASA's DWARF declares them (decl_lines 2885-3030; only the base levels and MAX_HEALTH_MULT up here).
// The braces are in libGTASA's columns: a tab-indented r15c splice of braced cases (`{` one tab past the case label) into
// Android's file puts every row on libGTASA's line and depth column, with the static-holding cases' statements one tab
// deeper than CLIMB_HEIGHT's, which holds none and has no braces; Android's unbraced form is one column short on each of
// those rows. cl 13 needs the braces too (C2360 without them). The rows can't tell whether `break` sits inside the braces
// or after them, nor whether MAX_HEALTH's case is braced as well (spare lines 2978 and 2981)
float CStats::GetFatAndMuscleModifier(eStatModAbilities nAbility)
{
    static float BASE_FAT_LEVEL = 200.0f;
    static float BASE_MUSCLE_LEVEL = 50.0f;
    static float MAX_HEALTH_MULT = 176.0f;

    float fModifier = 1.0f;

    switch (nAbility)
    {
        case STAT_MODIFIER_CLIMB_HEIGHT:
            if (GetStatValue(FAT) > 800.0f)
                fModifier = 2.0f;
            else if (GetStatValue(FAT) > 400.0f)
                fModifier = 1.0f;
            else
                fModifier = 0.0f;
            break;
        case STAT_MODIFIER_CLIMB_SPEED:
        {
            static float CLIMB_FAT_MULT = -0.4f;
            static float CLIMB_MUSCLE_MULT = 0.2f;
            fModifier = 1.0f + CLIMB_FAT_MULT * CMaths::Max(0.0f, (GetStatValue(FAT) - BASE_FAT_LEVEL) / (1000.0f - BASE_FAT_LEVEL));
            fModifier += (GetStatValue(BODY_MUSCLE) - BASE_MUSCLE_LEVEL) * CLIMB_MUSCLE_MULT / (1000.0f - BASE_MUSCLE_LEVEL);
            if (fModifier < 0.7f)
                fModifier = 0.7f;
            break;
        }
        case STAT_MODIFIER_JUMP_SPEED:
        {
            static float JUMP_FAT_MULT = -0.2f;
            static float JUMP_MUSCLE_MULT = -0.1f;
            fModifier = 1.0f + JUMP_FAT_MULT * CMaths::Max(0.0f, (GetStatValue(FAT) - BASE_FAT_LEVEL) / (1000.0f - BASE_FAT_LEVEL));
            fModifier += JUMP_MUSCLE_MULT * (GetStatValue(BODY_MUSCLE) - BASE_MUSCLE_LEVEL) / (1000.0f - BASE_MUSCLE_LEVEL);
            if (fModifier < 0.8f)
                fModifier = 0.8f;
            break;
        }
        case STAT_MODIFIER_FIGHT_SPEED:
        {
            static float FIGHT_FAT_MULT = -0.2f;
            static float FIGHT_MUSCLE_MULT = -0.1f;
            fModifier = 1.0f + (GetStatValue(FAT) - BASE_FAT_LEVEL) * FIGHT_FAT_MULT / (1000.0f - BASE_FAT_LEVEL);
            fModifier += (GetStatValue(BODY_MUSCLE) - BASE_MUSCLE_LEVEL) * FIGHT_MUSCLE_MULT / (1000.0f - BASE_MUSCLE_LEVEL);
            if (fModifier < 0.8f)
                fModifier = 0.8f;
            // Accepted as readable (maintainer, 2026-11-24; was FAKEMATCH #3818).
            // libGTASA puts every epilogue on 3042:2, a one-tab `return fModifier;`, so the original
            // returns once; `break;` here is 46 bytes off from +10b (this case's tail lands after the next case's code)
            return fModifier;
        }
        case STAT_MODIFIER_FIGHT_DAMAGE:
        {
            static float FIGHTDAM_FAT_MULT = 0.5f;
            static float FIGHTDAM_MUSCLE_MULT = 1.0f;
            fModifier = 1.0f + (GetStatValue(FAT) - BASE_FAT_LEVEL) * FIGHTDAM_FAT_MULT / (1000.0f - BASE_FAT_LEVEL);
            fModifier += (GetStatValue(BODY_MUSCLE) - BASE_MUSCLE_LEVEL) * FIGHTDAM_MUSCLE_MULT / (1000.0f - BASE_MUSCLE_LEVEL);
            if (fModifier > 2.0f)
                fModifier = 2.0f;
            break;
        }
        case STAT_MODIFIER_BMX_SPRINT_SPEED:
        {
            static float BMXSPRINT_FAT_MULT = -1.0f;
            static float BMXSPRINT_MUSCLE_MULT = 0.5f;
            static float BMXSPRINT_STAMINA_MULT = 0.5f;
            static float BMXSPRINT_SKILL_MULT = 1.0f;
            fModifier = 1.0f + (GetStatValue(FAT) - BASE_FAT_LEVEL) * BMXSPRINT_FAT_MULT / (1000.0f - BASE_FAT_LEVEL);
            fModifier += (GetStatValue(BODY_MUSCLE) - BASE_MUSCLE_LEVEL) * BMXSPRINT_MUSCLE_MULT / (1000.0f - BASE_MUSCLE_LEVEL);
            fModifier += (GetStatValue(STAMINA) / 1000.0f) * BMXSPRINT_STAMINA_MULT;
            fModifier += (GetStatValue(CYCLE_SKILL) / 1000.0f) * BMXSPRINT_SKILL_MULT;
            if (fModifier > 2.0f)
                fModifier = 2.0f;
            else if (fModifier < 0.25f)
                fModifier = 0.25f;
            break;
        }
        case STAT_MODIFIER_BMX_BUNNYHOP:
        {
            static float BMXHOP_FAT_MULT = -0.5f;
            static float BMXHOP_SKILL_MULT = 1.0f;
            fModifier = 1.0f + (GetStatValue(FAT) - BASE_FAT_LEVEL) * BMXHOP_FAT_MULT / (1000.0f - BASE_FAT_LEVEL);
            fModifier += (GetStatValue(CYCLE_SKILL) / 1000.0f) * BMXHOP_SKILL_MULT;
            if (fModifier > 2.0f)
                fModifier = 2.0f;
            else if (fModifier < 0.5f)
                fModifier = 0.5f;
            break;
        }
        case STAT_MODIFIER_SPRINT_ENERGY:
        {
            static float SPRINT_MAX_TIME = 3000.0f;
            fModifier = (GetStatValue(STAMINA) / 1000.0f) * SPRINT_MAX_TIME + 150.0f;
            break;
        }
        case STAT_MODIFIER_BREATH_UNDERWATER:
        {
            static float BREATH_MAX_TIME = 3000.0f;
            fModifier = ((GetStatValue(UNDERWATER_BREATH_STAMINA) + GetStatValue(STAMINA)) / 2000.0f) * BREATH_MAX_TIME + 1000.0f;
            break;
        }
        case STAT_MODIFIER_MAX_HEALTH:
            fModifier = (GetStatValue(MAX_HEALTH) / 1000.0f) * MAX_HEALTH_MULT;
            break;
        case STAT_MODIFIER_MAX_HEALTH_LIMIT:
            fModifier = MAX_HEALTH_MULT;
            break;
        case STAT_MODIFIER_BIKE_WHEELIE_MULT:
        {
            static float BIKE_WHEELIE_FORCE_MULT = 0.5f;
            fModifier = 1.0f + CMaths::Min(1.0f, GetStatValue(BIKE_SKILL) / 1000.0f) * BIKE_WHEELIE_FORCE_MULT;
            break;
        }
        case STAT_MODIFIER_BIKE_BALANCE_FORCE:
        {
            static float BIKE_BALANCE_FORCE_MULT = 0.3f;
            fModifier = 1.0f + CMaths::Min(1.0f, GetStatValue(BIKE_SKILL) / 1000.0f) * BIKE_BALANCE_FORCE_MULT;
            break;
        }
        case STAT_MODIFIER_BIKE_BALANCE_DAMPING:
        {
            static float BIKE_BALANCE_DAMP_MULT = 0.25f;
            fModifier = 1.0f + CMaths::Min(1.0f, GetStatValue(BIKE_SKILL) / 1000.0f) * BIKE_BALANCE_DAMP_MULT;
            break;
        }
        case STAT_MODIFIER_CAR_INAIR_BALANCE:
        {
            static float INAIR_DRIVING_SKILL_MULT = 0.5f;
            static float INAIR_FAT_MULT = 0.5f;
            fModifier = 1.0f + (GetStatValue(DRIVING_SKILL) / 1000.0f) * INAIR_DRIVING_SKILL_MULT;
            fModifier += (GetStatValue(FAT) - BASE_FAT_LEVEL) * INAIR_FAT_MULT / (1000.0f - BASE_FAT_LEVEL);
            if (fModifier > 1.0f)
                fModifier = 1.0f;
            break;
        }
        case STAT_MODIFIER_TAKE_DAMAGE_MULT:
        {
            static float TAKE_DAMAGE_FAT_MULT = -0.5f;
            static float TAKE_DAMAGE_MUSCLE_MULT = -0.25f;
            fModifier += TAKE_DAMAGE_FAT_MULT * (GetStatValue(FAT) - BASE_FAT_LEVEL) / (1000.0f - BASE_FAT_LEVEL);
            fModifier += TAKE_DAMAGE_MUSCLE_MULT * (GetStatValue(BODY_MUSCLE) - BASE_MUSCLE_LEVEL) / (1000.0f - BASE_MUSCLE_LEVEL);
            static float TAKE_DAMAGE_MIN_MOD = 0.5f;
            if (fModifier < TAKE_DAMAGE_MIN_MOD)
                fModifier = TAKE_DAMAGE_MIN_MOD;
            break;
        }
    }

    return fModifier;
}
