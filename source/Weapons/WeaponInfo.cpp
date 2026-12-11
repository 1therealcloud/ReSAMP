#include "WeaponInfo.h"

#include "../Core/Camera.h"
#include "../Core/Entity.h"
#include "../Core/Stats.h"
#include "../Vehicles/handlingMgr.h"

#include <string.h>

CWeaponInfo aWeaponInfo[NUM_WEAPON_INFOS];

tAnimAimOffsets CWeaponInfo::ms_aWeaponAimOffsets[NUM_WEAPON_AIM_OFFSETS];

const char* CWeaponInfo::ms_aWeaponNames[] = {
    "UNARMED",      "BRASSKNUCKLE", "GOLFCLUB",     "NIGHTSTICK", "KNIFE",        "BASEBALLBAT",   "SHOVEL",    "POOLCUE",
    "KATANA",       "CHAINSAW",     "DILDO1",       "DILDO2",     "VIBE1",        "VIBE2",         "FLOWERS",   "CANE",
    "GRENADE",      "TEARGAS",      "MOLOTOV",      "ROCKET",     "ROCKET_HS",    "FREEFALL_BOMB", "PISTOL",    "PISTOL_SILENCED",
    "DESERT_EAGLE", "SHOTGUN",      "SAWNOFF",      "SPAS12",     "MICRO_UZI",    "MP5",           "AK47",      "M4",
    "TEC9",         "COUNTRYRIFLE", "SNIPERRIFLE",  "RLAUNCHER",  "RLAUNCHER_HS", "FTHROWER",      "MINIGUN",   "SATCHEL_CHARGE",
    "DETONATOR",    "SPRAYCAN",     "EXTINGUISHER", "CAMERA",     "NIGHTVISION",  "INFRARED",      "PARACHUTE", "",
    "ARMOUR",
};

void CWeaponInfo::Shutdown() {}

CWeaponInfo* CWeaponInfo::GetWeaponInfo(eWeaponType WeaponType, int8 nSkillLevel)
{
    // the skill levels' entries follow the standard ones: poor, pro and special for the 11 weapons from the pistol
    int16 WeaponTypeSlot = WEAPONTYPE_LAST_WEAPONTYPE;

    if (nSkillLevel == WEAPONSKILL_POOR)
        WeaponTypeSlot = WeaponType + WEAPONTYPE_LAST_WEAPONTYPE - WEAPONTYPE_PISTOL;
    else if (nSkillLevel == WEAPONSKILL_STD)
        WeaponTypeSlot = WeaponType;
    else if (nSkillLevel == WEAPONSKILL_PRO)
        WeaponTypeSlot = WeaponType + WEAPONTYPE_LAST_WEAPONTYPE - WEAPONTYPE_PISTOL + NUM_WEAPON_TYPES_WITH_SKILL;
    else if (nSkillLevel == WEAPONSKILL_SPECIAL)
        WeaponTypeSlot = WeaponType + WEAPONTYPE_LAST_WEAPONTYPE - WEAPONTYPE_PISTOL + 2 * NUM_WEAPON_TYPES_WITH_SKILL;

    return &aWeaponInfo[WeaponTypeSlot];
}

// no default: no weapon in the range reaches it. The skill stats are from the pistol's (69): the TEC9 uses the micro
// uzi's and the country rifle the sniper rifle's
int32 CWeaponInfo::GetSkillStatIndex(eWeaponType WeaponType)
{
    if (WeaponType < WEAPONTYPE_PISTOL || WeaponType > WEAPONTYPE_TEC9)
        return -1;

    int32 nWeaponIndex;

    if (WeaponType > WEAPONTYPE_M4)
    {
        switch (WeaponType)
        {
            case WEAPONTYPE_TEC9:
                nWeaponIndex = WEAPONTYPE_MICRO_UZI - WEAPONTYPE_PISTOL;
                break;
            case WEAPONTYPE_COUNTRYRIFLE:
                nWeaponIndex = WEAPONTYPE_SNIPERRIFLE - WEAPONTYPE_PISTOL;
                break;
        }
    }
    else
        nWeaponIndex = WeaponType - WEAPONTYPE_PISTOL;

    return nWeaponIndex + WEAPONTYPE_PISTOL_SKILL;
}

eWeaponType CWeaponInfo::FindWeaponType(const char* pString)
{
    for (int32 i = 0; i <= WEAPONTYPE_ARMOUR; i++)
    {
        if (!_stricmp(pString, ms_aWeaponNames[i]))
            return (eWeaponType)i;
    }

    return WEAPONTYPE_UNARMED;
}

static TweakFloat HEAD_RANGE_MULT = 0.04f;

float CWeaponInfo::GetTargetHeadRange()
{
    return m_fWeaponRange * HEAD_RANGE_MULT * (m_SkillLevel + 2);
}

int32 CWeaponInfo::GetWeaponReloadTime()
{
    if (IsWeaponFlagSet(WEAPONINFO_RELOAD))
    {
        if (IsWeaponFlagSet(WEAPONINFO_TWIN_PISTOL))
            return WEAPON_TWIN_PISTOL_RELOAD_TIME;
        else
            return WEAPON_RELOAD_TIME;
    }
    else if (IsWeaponFlagSet(WEAPONINFO_LONG_RELOAD))
        return WEAPON_RELOAD_TIME;
    else
    {
        int32 nMaxReloadSampleTime = WEAPON_MIN_RELOAD_TIME;
        if (GetReloadSampleTimeA(false) + WEAPON_RELOAD_SAMPLE_MARGIN > nMaxReloadSampleTime)
            nMaxReloadSampleTime = GetReloadSampleTimeA(false) + WEAPON_RELOAD_SAMPLE_MARGIN;
        else if (GetReloadSampleTimeA(true) + WEAPON_RELOAD_SAMPLE_MARGIN > nMaxReloadSampleTime)
            nMaxReloadSampleTime = GetReloadSampleTimeA(true) + WEAPON_RELOAD_SAMPLE_MARGIN;
        else if (GetReloadSampleTimeB(false) + WEAPON_RELOAD_SAMPLE_MARGIN > nMaxReloadSampleTime)
            nMaxReloadSampleTime = GetReloadSampleTimeB(false) + WEAPON_RELOAD_SAMPLE_MARGIN;
        else if (GetReloadSampleTimeB(true) + WEAPON_RELOAD_SAMPLE_MARGIN > nMaxReloadSampleTime)
            nMaxReloadSampleTime = GetReloadSampleTimeB(true) + WEAPON_RELOAD_SAMPLE_MARGIN;

        return nMaxReloadSampleTime;
    }
}
