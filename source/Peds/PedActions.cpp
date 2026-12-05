#include "Ped.h"
#include "PlayerPed.h"
#include "PedIntelligence.h"
#include "PlayerSlots.h"
#include "../Core/Camera.h"
#include "../ModelInfo/ModelUtil.h"
#include "../Renderer/Streaming.h"
#include "../Animation/AnimBlendAssociation.h"
#include "../Animation/AnimManager.h"
#include "../Network/netanims.h"
#include "../Task/TaskAnims.h"
#include "../Task/TaskManager.h"
#include "../Task/TaskCarUtils.h"
#include "../Task/TaskCarAccessories.h"
#include "../Task/TaskCar.h"
#include "../Vehicles/Vehicle.h"
#include "../Weapons/Weapon.h"

#include <string.h>

float CPed::GetHeadingDeg()
{
    float fDeg = RADTODEG(m_fCurrentHeading);
    while (fDeg < 0.0f)
        fDeg += 360.0f;
    while (fDeg >= 360.0f)
        fDeg -= 360.0f;
    return fDeg;
}

// as COMMAND_SET_CHAR_HEADING
void CPed::SetHeadingDeg(float fDegrees)
{
    if (fDegrees < 0.0f)
        fDegrees += 360.0f;
    if (fDegrees > 360.0f)
        fDegrees -= 360.0f;
    m_fCurrentHeading = DEGTORAD(fDegrees);
    m_fDesiredHeading = DEGTORAD(fDegrees);
    if (!m_nPedFlags.bInVehicle)
    {
        SetHeading(DEGTORAD(fDegrees));
        UpdateRwMatrix();
    }
}

// as COMMAND_WARP_CHAR_FROM_CAR_TO_COORD (also fine on foot)
void CPed::TeleportTo(const CVector &vecPos)
{
    CVector vecPlace = vecPos;
    if (m_nPedFlags.bInVehicle && m_pMyVehicle)
        RemoveFromVehicle();
    Teleport(vecPlace, false);
}

// as COMMAND_SET_PLAYER_MODEL
void CPed::SetSkin(int iSkin)
{
    if (!LoadModel(iSkin) || !IsValidPedModel(iSkin))
        return;
    if (m_nModelIndex == iSkin)
        return;
    DeleteRwObject();
    m_nModelIndex = -1;
    SetModelIndex(iSkin);
    // sa-mp's CPed::SetModelIndex re-inits the speech entity so the voice follows the skin (0x4e68d0)
    m_PedSpeechAudioEntity.Initialise(this);
}

// as COMMAND_REMOVE_CHAR_FROM_CAR_MAINTAIN_POSITION
void CPed::RemoveFromVehicle()
{
    CVehicle *pVehicle = m_pMyVehicle;
    if (!pVehicle || !m_nPedFlags.bInVehicle)
        return;
    const CVector vStartPos = GetPosition();
    const int iTargetDoor = CCarEnterExit::ComputeTargetDoorToExit(*pVehicle, *this);
    CTaskSimpleCarSetPedOut task(pVehicle, iTargetDoor, false);
    task.ProcessPed(this);
    SetPosition(vStartPos);
}

// as sa-mp's CPed::ExitVehicle: COMMAND_TASK_LEAVE_CAR, but never out of the brown streak (538, 570)
void CPed::ExitVehicle()
{
    if (!m_nPedFlags.bInVehicle || !m_pMyVehicle)
        return;
    int iModel = m_pMyVehicle->GetModelIndex();
    if (iModel == 570 || iModel == 538)
        return;
    GetPedIntelligence()->AddTaskPrimary(new CTaskComplexLeaveCar(m_pMyVehicle, 0, 0, true, false), false);
}

// as sa-mp's CPed::SetArmedWeapon(weapon, 0): COMMAND_SET_CURRENT_CHAR_WEAPON on foot (the last slot holding the
// type wins), CPed::SetCurrentWeapon in a vehicle
void CPed::SetArmedWeapon(int iWeapon)
{
    if (m_nPedFlags.bInVehicle)
    {
        SetCurrentWeapon((eWeaponType)iWeapon);
        return;
    }
    for (int i = 0; i < NUM_WEAPON_SLOTS; i++)
    {
        if (m_WeaponSlots[i].m_eWeaponType != iWeapon)
            continue;
        if (IsPlayer() && GetPlayerData())
            GetPlayerData()->m_nChosenWeapon = i;
        else
            SetCurrentWeapon(i);
    }
}

// as sa-mp's CPed::GiveWeapon: unknown weapons refused, the model loaded first, then armed
bool CPed::GiveAndArmWeapon(int iWeapon, int iAmmo)
{
    int iModel = GetWeaponModel(iWeapon);
    if (iModel == -1 || !LoadModel(iModel))
        return false;
    GiveWeapon((eWeaponType)iWeapon, (UInt32)iAmmo, true);
    SetArmedWeapon(iWeapon);
    return true;
}

// as sa-mp's CPed::ApplyAnimation: name checks, the SEX library refused, the block loaded synchronously, then
// COMMAND_TASK_PLAY_ANIM_NON_INTERRUPTABLE (opcode 0x812)
bool CPed::ApplyScriptAnimation(const char *szLib, const char *szName, float fDelta, bool bLoop, bool bLockX,
                                bool bLockY, bool bFreeze, int iTime)
{
    if (!szLib || !szName)
        return false;
    // only anims in sa-mp's table, never the SEX library
    if (NetFindAnimation(szLib, szName) == 0xffff || !_stricmp(szLib, "SEX"))
        return false;

    int iBlock = CAnimManager::GetAnimationBlockIndex(szLib);
    if (iBlock < 0)
        return false;
    if (!CAnimManager::GetAnimationBlock(iBlock)->m_loaded)
    {
        CStreaming::RequestAnimations(iBlock, STRFLAG_MISSION_REQUIRED);
        CStreaming::LoadAllRequestedModels(false);
        if (!CAnimManager::GetAnimationBlock(iBlock)->m_loaded)
            return false;
    }
    // an unknown name would leave the task without an animation
    if (!CAnimManager::GetAnimation(szName, CAnimManager::GetAnimationBlock(iBlock)))
        return false;

    Int32 flags = ABA_FLAG_ISPARTIAL;
    if (bLoop || (iTime > 0 && !bFreeze))
        flags |= ABA_FLAG_ISLOOPED;
    if (bLockX)
        flags |= ABA_FLAG_CANEXTRACTVELOCITY;
    if (bLockY)
        flags |= ABA_FLAG_CANEXTRACTXVELOCITY;
    if (!bFreeze)
        flags |= ABA_FLAG_ISFINISHAUTOREMOVE;
    CTask *pTask = new CTaskSimpleRunNamedAnim(szName, szLib, flags, fDelta, iTime > 0 ? iTime : -1, true, false,
                                               false, false);
    GetPedIntelligence()->GetTaskManager().SetTask(pTask, TASK_PRIORITY_PRIMARY, false);
    return true;
}

// sa-mp's CPed::PutIntoVehicle: the warp script commands, which flush the ped's tasks first
void CPed::PutIntoVehicle(CVehicle *pVehicle, int iSeat)
{
    if (!pVehicle)
        return;
    if (GetWeapon()->m_eWeaponType == WEAPONTYPE_PARACHUTE)
        SetCurrentWeapon(WEAPONTYPE_UNARMED);
    if (iSeat == 0)
    {
        if (pVehicle->pDriver && pVehicle->pDriver->m_nPedFlags.bIsInTheAir)
            return;
        // COMMAND_WARP_CHAR_INTO_CAR
        GetPedIntelligence()->FlushImmediately(false);
        CTaskSimpleCarSetPedInAsDriver task(pVehicle, NULL);
        task.SetIsWarpingPedIntoCar();
        task.ProcessPed(this);
    }
    else
    {
        // COMMAND_WARP_CHAR_INTO_CAR_AS_PASSENGER
        GetPedIntelligence()->FlushImmediately(false);
        int iDoor = CCarEnterExit::ComputeTargetDoorToEnterAsPassenger(*pVehicle, iSeat - 1);
        CTaskSimpleCarSetPedInAsPassenger task(pVehicle, iDoor, NULL);
        task.SetIsWarpingPedIntoCar();
        task.ProcessPed(this);
    }
    if (this == GetLocalPed() && m_nPedFlags.bIsInTheAir)
        TheCamera.Restore();
}
