// sa-mp's shot hooks (patches.cpp GameInstallShotHooks, hooks.cpp shot line of sight, playerped.cpp FireWeapon)
#include "PedShots.h"
#include "../Network/nethooks.h"
#include "../Network/netgame.h"
#include "../Peds/PlayerSlots.h"
#include "../Network/localplayer.h"
#include "../Network/remoteplayer.h"
#include "../Network/playerpool.h"
#include "../Core/World.h"
#include "../Collision/ColPoint.h"
#include "../Peds/PlayerPed.h"
#include "Weapon.h"
#include "WeaponInfo.h"
#include "BulletInfo.h"

// sa-mp installs the hooks once, on the first lag compensated server, and never takes them out
static bool s_bShotHooks;
// g_netStatsShotCompMode: 0 offsets in the hit entity's space, 1 from its position, 2 no lag compensation
static int s_iShotCompMode = 2;
// g_pedFiringContext / g_pedFiringData, set for the length of a FireWeapon
static CPed *s_pFiringPed;
static const ShotData *s_pFiringData;
static bool s_bSavedCollision[MAX_PLAYERS];

// sa-mp's g_frameScaleNumerator, the sniper bullet goes its whole way in the frame it's fired
static const float SHOT_FRAME_SCALE = 50.0f;
// g_pedSpawnLift
static const float SHOT_ORIGIN_LIFT = 0.15f;

void SetShotCompMode(int iLagComp)
{
    if (iLagComp == 1 || iLagComp == 2)
    {
        s_iShotCompMode = iLagComp == 1 ? 0 : 1;
        s_bShotHooks = true;
    }
    else
        s_iShotCompMode = 2;
}

bool ShotHooksInstalled()
{
    return s_bShotHooks && pNetGame;
}

// CPlayerPool::ForceCollision / RestoreCollision: remote peds on foot can be hit by the local shot
static void ForceCollision()
{
    CPlayerPool *pPool = pNetGame->GetPlayerPool();
    for (int i = 0; i <= pPool->GetLastPlayerId() && i < MAX_PLAYERS; i++)
    {
        CRemotePlayer *pRemote = pPool->GetSlotState((WORD)i) ? pPool->GetAt((WORD)i) : nullptr;
        CPed *pPed = pRemote ? pRemote->GetPlayerPed() : nullptr;
        if (pPed && !pPed->m_nPedFlags.bInVehicle)
        {
            s_bSavedCollision[i] = pPed->GetUsesCollision();
            pPed->SetUsesCollision(true);
        }
    }
}

static void RestoreCollision()
{
    CPlayerPool *pPool = pNetGame->GetPlayerPool();
    for (int i = 0; i <= pPool->GetLastPlayerId() && i < MAX_PLAYERS; i++)
    {
        CRemotePlayer *pRemote = pPool->GetSlotState((WORD)i) ? pPool->GetAt((WORD)i) : nullptr;
        CPed *pPed = pRemote ? pRemote->GetPlayerPed() : nullptr;
        if (pPed && !pPed->m_nPedFlags.bInVehicle)
            pPed->SetUsesCollision(s_bSavedCollision[i]);
    }
}

// CPed::GetWeaponAimOffsets(0): the right hand, lifted by the weapon's fire offset
static void GetWeaponAimOffsets(CPed *pPed, CVector &vecOrigin, CVector &vecMuzzle)
{
    const CVector &vecFireOffset = CWeaponInfo::GetWeaponInfo(pPed->GetWeapon()->m_eWeaponType, WEAPONSKILL_STD)->m_vecFireOffset;
    vecMuzzle = vecFireOffset;
    pPed->GetBonePosition(vecOrigin, BONETAG_R_HAND, false);
    vecOrigin.z = vecFireOffset.z + vecOrigin.z + SHOT_ORIGIN_LIFT;
    pPed->GetTransformedBonePosition(vecMuzzle, BONETAG_R_HAND, false);
}

void CPed::FireWeapon(const ShotData *pData)
{
    // remote peds fire with their synced camera, aim and skills
    CRemotePlayer *pRemote = nullptr;
    if (this != GetLocalPed())
    {
        pRemote = pNetGame->GetPlayerPool()->FindRemotePlayerFromGameSlot(FindPlayerSlot(this));
        if (pRemote && pRemote->IsControlStateApplied())
            pRemote = nullptr;
        if (pRemote)
            pRemote->ApplyControlState(false);
    }
    s_pFiringPed = this;
    s_pFiringData = pData;
    CWeapon *pWeapon = GetWeapon();
    if (pWeapon->m_eWeaponType == WEAPONTYPE_SNIPERRIFLE)
        pWeapon->FireSniper(this, nullptr, nullptr);
    else
    {
        CVector vecOrigin, vecMuzzle;
        GetWeaponAimOffsets(this, vecOrigin, vecMuzzle);
        pWeapon->FireInstantHit(this, &vecOrigin, &vecMuzzle, nullptr, nullptr, nullptr, false, true);
    }
    s_pFiringPed = nullptr;
    s_pFiringData = nullptr;
    if (pRemote)
        pRemote->RestoreControlState();
}

bool NetHook_WeaponFire(CEntity *pShooter)
{
    if (!ShotHooksInstalled())
        return false;
    // only the local player's own shots go through, remote ones come from bullet sync
    CPlayerPed *pLocal = GetLocalPed();
    if (pShooter && pShooter == (CEntity *)pLocal)
    {
        ForceCollision();
        pLocal->FireWeapon(nullptr);
        RestoreCollision();
    }
    return true;
}

void NetHook_ShotLineBegin(const CVector &vecOrigin, CVector &vecTarget)
{
    if (!ShotHooksInstalled() || s_iShotCompMode == 2 || !s_pFiringPed || s_pFiringPed == GetLocalPed())
        return;
    if (!s_pFiringData || !s_pFiringData->pEntity)
        return;
    CEntity *pEntity = s_pFiringData->pEntity;
    // the synced hit point on the entity here, the line carries on past it as far again
    CVector vecPoint = s_iShotCompMode == 0 ? pEntity->GetMatrix() * s_pFiringData->vecOffset
                                            : pEntity->GetPosition() + s_pFiringData->vecOffset;
    vecTarget = vecPoint + (vecPoint - vecOrigin);
}

// GameRecordBulletHit + CPed::SetBulletData + CLocalPlayer::SendBullet
static void RecordBulletHit(const CVector &vecOrigin, CColPoint &colPoint, CEntity *pHit)
{
    CLocalPlayer *pLocal = pNetGame->GetPlayerPool()->GetLocalPlayer();
    CPlayerPed *pPed = GetLocalPed();
    if (!pLocal || !pPed)
        return;
    CVector vecTarget = colPoint.GetPosition();
    CVector vecOffset(0.0f, 0.0f, 0.0f);
    if (pHit)
    {
        if (s_iShotCompMode == 0)
            vecOffset = Invert(pHit->GetMatrix()) * vecTarget;
        else
            vecOffset = vecTarget - pHit->GetPosition();
    }
    pLocal->SendBullet(pHit, vecOrigin, vecTarget, vecOffset);
}

bool NetHook_ShotLineEnd(const CVector &vecOrigin, CColPoint &colPoint, CEntity *&pHit)
{
    if (!ShotHooksInstalled() || !s_pFiringPed)
        return false;
    CPlayerPed *pLocal = GetLocalPed();
    if (s_pFiringPed == pLocal)
    {
        RecordBulletHit(vecOrigin, colPoint, pHit);
        return false;
    }
    // a remote shot synced as hitting nothing can't hit us here either
    if (s_iShotCompMode != 2 && s_pFiringData && !s_pFiringData->pEntity && pLocal && pHit &&
        (pHit == (CEntity *)pLocal ||
         (pLocal->m_nPedFlags.bInVehicle && pHit == (CEntity *)pLocal->m_pMyVehicle)))
    {
        pHit = nullptr;
        colPoint.SetPosition(CVector(0.0f, 0.0f, 0.0f));
        return true;
    }
    return false;
}

bool NetHook_SniperBullet(CEntity *pOwner, int iWeaponType, const CVector &vecPos, const CVector &vecVelocity)
{
    if (!ShotHooksInstalled())
        return false;
    // GameHookAdjustShotRayPoint
    CBulletInfo::AddBullet(pOwner, (eWeaponType)iWeaponType, vecPos, vecVelocity * SHOT_FRAME_SCALE);
    CBulletInfo::Update();
    return true;
}
