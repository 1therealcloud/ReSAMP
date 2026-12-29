// the game's variables and functions scripts reached by address in the original
#include "../World/Camera/Camera.h"
#include "../Peds/Input/ControllerConfig.h"
#include "../FrontEnd/Radar.h"
#include "../Network/Pools/GangZonePool.h"
#include "../Network/NetGame.h"
#include "../Peds/PlayerPed.h"
#include "../Scripts/ScriptMemoryGame.h"
#include "../Vehicles/Vehicle.h"
#include "../Vehicles/HandlingMgr.h"
#include "../Weapons/Weapon.h"
#include "PluginApi.h"

#include <string.h>

static CPed* GetPed(int32 handle)
{
    return (CPed*)PluginApiGetEntity(RESAMP_ENTITY_PED, handle);
}

// the flag's bit in the first word: the compiler places it
static uint32 GetAudioChangingGearBit()
{
    CVehicle::CVehicleFlags flags;
    memset(&flags, 0, sizeof(flags));
    flags.bAudioChangingGear = 1;
    uint32 bits;
    static_assert(sizeof(flags) >= sizeof(bits));
    memcpy(&bits, &flags, sizeof(bits));
    return bits;
}

class CPluginGame final : public IGame
{
public:
    void* GetVariable(uint32_t address, uint32_t* size) override
    {
        return GameVariable(address, size);
    }

    bool GetVehicleState(int32_t vehicle, ReSAMPVehicleState* state) override
    {
        CVehicle* pVehicle = (CVehicle*)PluginApiGetEntity(RESAMP_ENTITY_VEHICLE, vehicle);
        if (!pVehicle)
            return false;
        state->handling = (void**)&pVehicle->pHandling;
        state->handlingSize = sizeof(tHandlingData);
        state->transmissionOffset = offsetof(tHandlingData, Transmission);
        state->modelFlagsOffset = offsetof(tHandlingData, mFlags);
        state->gasPedal = &pVehicle->m_fGasPedal;
        state->gear = &pVehicle->m_nCurrentGear;
        state->flags = (uint32_t*)&pVehicle->m_nVehicleFlags;
        state->audioChangingGear = GetAudioChangingGearBit();
        return true;
    }

    bool GetBonePosition(int32_t ped, uint32_t bone, float* position) override
    {
        CPed* pPed = GetPed(ped);
        if (!pPed || !pPed->m_pRwObject)
            return false;
        rw::V3d posn;
        pPed->GetBonePosition(posn, bone, true);
        position[0] = posn.x;
        position[1] = posn.y;
        position[2] = posn.z;
        return true;
    }

    void GetCameraTarget(float range, const float* muzzle, float* source, float* target) override
    {
        CVector vecSource(0.0f, 0.0f, 0.0f), vecTarget(0.0f, 0.0f, 0.0f);
        TheCamera.Find3rdPersonCamTargetVector(range, CVector(muzzle[0], muzzle[1], muzzle[2]), vecSource, vecTarget);
        memcpy(source, &vecSource, sizeof(float) * 3);
        memcpy(target, &vecTarget, sizeof(float) * 3);
    }

    uint32_t GetRadarTraceColour(uint32_t colour, bool bright, bool friendly) override
    {
        return CRadar::GetRadarTraceColour(colour, bright, friendly);
    }

    void* GetGangZonePool() override
    {
        CGangZonePool* pPool = pNetGame ? pNetGame->GetGangZonePool() : NULL;
        return pPool ? pPool->GetList() : NULL;
    }

    int32_t GetAmmoInClip(int32_t ped, int32_t slot) override
    {
        CPed* pPed = GetPed(ped);
        return pPed && slot >= 0 && slot < NUM_WEAPON_SLOTS ? pPed->m_WeaponSlots[slot].m_nAmmoInClip : -1;
    }

    bool ReloadWeapon(int32_t ped) override
    {
        CPed* pPed = GetPed(ped);
        if (!pPed)
            return false;
        pPed->GetWeapon()->m_eState = WEAPONSTATE_RELOADING;
        return true;
    }

    bool SetControllerKey(int32_t action, int32_t key, int32_t column) override
    {
        if (!IsBinding(action, column))
            return false;
        return ControlsManager.SetSetting(action, column, key);
    }

    bool DeleteControllerKey(int32_t action, int32_t key, int32_t column) override
    {
        if (!IsBinding(action, column))
            return false;
        return ControlsManager.RemoveFromOthers(action, column, key);
    }

private:
    static bool IsBinding(int32 action, int32 column)
    {
        return action >= 0 && action < NUM_OF_CONTROLLER_ACTIONS && column >= 0 && column < NUM_SETTING_COLUMNS;
    }
};

IGame* PluginApiGetGame()
{
    static CPluginGame s_game;
    return &s_game;
}
