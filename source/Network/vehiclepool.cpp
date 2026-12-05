#include "vehiclepool.h"

#include "../Control/carctrl.h"
#include "../Core/Pools.h"
#include "../Core/World.h"
#include "../FrontEnd/Radar.h"
#include "../GUI/gui.h"
#include "../ModelInfo/ModelUtil.h"
#include "../ModelInfo/VehicleModelInfo.h"
#include "../Peds/PlayerPed.h"
#include "../Peds/PlayerSlots.h"
#include "../Peds/Population.h"
#include "../Renderer/CustomCarPlateMgr.h"
#include "../Renderer/HierarchyIds.h"
#include "../Vehicles/Automobile.h"
#include "../Vehicles/Bike.h"
#include "../Vehicles/Heli.h"
#include "../Vehicles/Planes.h"
#include "../Vehicles/Vehicle.h"
#include "../Vehicles/train.h"
#include "localplayer.h"
#include "nethooks.h"
#include "playerpool.h"
#include "remoteplayer.h"

#include <math.h>
#include <string.h>

#define VEHICLE_RESPAWN_DELAY 15000
#define VEHICLE_MARKER_RANGE 200.0f
#define UNOCCUPIED_SYNC_RATE 100

CNetVehiclePool::CNetVehiclePool()
{
    memset(m_Vehicles, 0, sizeof(m_Vehicles));
    memset(m_bVehicleSlotState, 0, sizeof(m_bVehicleSlotState));
    memset(m_bIsActive, 0, sizeof(m_bIsActive));
    memset(m_bIsWasted, 0, sizeof(m_bIsWasted));
    m_iLastVehicleId = -1;
    m_pLastTrain = nullptr;
}

CNetVehiclePool::~CNetVehiclePool()
{
    for (WORD i = 0; i < MAX_VEHICLES; i++)
        if (m_bVehicleSlotState[i])
            Delete(i);
}

static float DistToLocalPed(CVehicle* pVehicle)
{
    CPlayerPed* pPed = GetLocalPed();
    if (!pPed)
        return 99999.0f;
    CVector d = pVehicle->GetPosition() - pPed->GetPosition();
    return sqrtf(d.x * d.x + d.y * d.y + d.z * d.z);
}

void CNetVehiclePool::SetTires(WORD VehicleID, BYTE byteTires)
{
    NetVehicle* nv = GetNetVehicle(VehicleID);
    if (nv && nv->pVehicle)
        nv->pVehicle->ApplyTireStatus(byteTires);
}

bool CNetVehiclePool::Create(NEW_VEHICLE* pNew)
{
    WORD id = pNew->VehicleId;
    int iModel = pNew->iVehicleType;
    CVehicle* pVehicle = nullptr;

    // sa-mp: the tram (449) is a train too, and a failed carriage clears the cursor
    if (IsTrainPartModel(iModel))
    {
        pVehicle = CVehicle::CreateScriptTrain(iModel, pNew->vecPos, pNew->fRotation, m_pLastTrain);
        m_pLastTrain = pVehicle;
    }
    else
        pVehicle = CVehicle::CreateScriptVehicle(iModel, pNew->vecPos, pNew->fRotation);

    if (!pVehicle)
        return false;

    NetVehicle* nv = &m_Vehicles[id];
    memset(nv, 0, sizeof(NetVehicle));
    nv->pVehicle = pVehicle;
    nv->wTrailerID = 0xFFFF;
    nv->wUnoccupiedSyncer = INVALID_PLAYER_ID;
    nv->iObjectiveMarker = -1;
    nv->iMarker = -1;
    nv->iEngineState = -1;
    nv->iLightsState = -1;
    nv->bSiren = pNew->byteAddSiren != 0;

    if (pNew->aColor1 != -1 || pNew->aColor2 != -1)
    {
        if (pNew->aColor1 != -1)
            pVehicle->m_colour1 = (uint8)pNew->aColor1;
        if (pNew->aColor2 != -1)
            pVehicle->m_colour2 = (uint8)pNew->aColor2;
    }
    nv->byteColor1 = pVehicle->m_colour1;
    nv->byteColor2 = pVehicle->m_colour2;

    pVehicle->m_nHealth = pNew->fHealth;
    pVehicle->SetAreaCode(pNew->byteInterior);
    nv->iInterior = pNew->byteInterior;

    pVehicle->ApplyDamageStatus(pNew->dwPanelDamageStatus, pNew->dwDoorDamageStatus, pNew->byteLightDamageStatus, pNew->byteTireDamageStatus);
    // mods, paintjob and tuning colours ride on the create, so queued vehicles get them too
    if (pVehicle->GetVehicleType() == VEHICLE_TYPE_CAR)
    {
        for (int i = 0; i < 14; i++)
            if (pNew->byteModSlots[i] && LoadVehicleUpgrade(pNew->byteModSlots[i] + 999))
                pVehicle->AddVehicleUpgrade(pNew->byteModSlots[i] + 999);
        if (pNew->bytePaintjob)
            pVehicle->SetRemap(pNew->bytePaintjob - 1);
    }
    if (pNew->cColor1 != -1)
        pVehicle->m_colour1 = (uint8)pNew->cColor1;
    if (pNew->cColor2 != -1)
        pVehicle->m_colour2 = (uint8)pNew->cColor2;
    nv->byteColor1 = pVehicle->m_colour1;
    nv->byteColor2 = pVehicle->m_colour2;

    m_bVehicleSlotState[id] = true;
    m_bIsActive[id] = true;
    m_bIsWasted[id] = false;
    UpdateLastVehicleId();
    return true;
}

bool CNetVehiclePool::New(NEW_VEHICLE* pNewVehicle)
{
    WORD id = pNewVehicle->VehicleId;
    if (id >= MAX_VEHICLES)
        return false;

    if (m_bVehicleSlotState[id])
    {
        if (pChatWindow)
            pChatWindow->AddDebugMessage("Warning: vehicle %u was not deleted", id);
        Delete(id);
    }

    int iModel = pNewVehicle->iVehicleType;
    if (!IsValidVehicleModel(iModel))
        return false;
    // sa-mp's CVehicle ctor waits until the model is in
    if (!IsTrainPartModel(iModel))
        while (!LoadModel(iModel))
            ;
    return Create(pNewVehicle);
}

bool CNetVehiclePool::Delete(WORD VehicleID)
{
    if (VehicleID >= MAX_VEHICLES || !m_bVehicleSlotState[VehicleID])
        return false;

    NetVehicle* nv = &m_Vehicles[VehicleID];
    CVehicle* pVehicle = nv->pVehicle;

    if (nv->iMarker != -1)
        CRadar::ClearBlip(nv->iMarker);
    if (nv->iObjectiveMarker != -1)
        CRadar::ClearBlip(nv->iObjectiveMarker);

    if (pVehicle)
    {
        if (pVehicle == m_pLastTrain)
            m_pLastTrain = nullptr;
        CVehicle::DestroyScriptVehicle(pVehicle);
    }

    memset(nv, 0, sizeof(NetVehicle));
    m_bVehicleSlotState[VehicleID] = false;
    m_bIsActive[VehicleID] = false;
    m_bIsWasted[VehicleID] = false;
    UpdateLastVehicleId();
    return true;
}

void CNetVehiclePool::UpdateLastVehicleId()
{
    m_iLastVehicleId = -1;
    for (int i = MAX_VEHICLES - 1; i >= 0; i--)
    {
        if (m_bVehicleSlotState[i])
        {
            m_iLastVehicleId = i;
            break;
        }
    }
}

WORD CNetVehiclePool::FindIDFromGtaPtr(CEntity* pGtaVehicle)
{
    if (!pGtaVehicle)
        return 0xFFFF;
    for (int i = 0; i <= m_iLastVehicleId; i++)
        if (m_bVehicleSlotState[i] && (CEntity*)m_Vehicles[i].pVehicle == pGtaVehicle)
            return (WORD)i;
    return 0xFFFF;
}

WORD CNetVehiclePool::FindNearestToLocalPlayerPed()
{
    float fNearest = 10000.0f;
    WORD wNearest = 0xFFFF;
    for (int i = 0; i <= m_iLastVehicleId; i++)
    {
        if (!m_bVehicleSlotState[i] || !m_Vehicles[i].pVehicle || !m_bIsActive[i])
            continue;
        float d = DistToLocalPed(m_Vehicles[i].pVehicle);
        if (d < fNearest)
        {
            fNearest = d;
            wNearest = (WORD)i;
        }
    }
    return wNearest;
}

void CNetVehiclePool::SetForRespawn(WORD VehicleID)
{
    if (!GetSlotState(VehicleID))
        return;
    m_bIsWasted[VehicleID] = true;
    m_bIsActive[VehicleID] = false;
    m_Vehicles[VehicleID].dwWastedTick = GetTickCount();
}

void CNetVehiclePool::NotifyVehicleDeath(WORD VehicleID)
{
    SendDestroyNotification(VehicleID);
}

void CNetVehiclePool::SendDestroyNotification(WORD VehicleID)
{
    CLocalPlayer* pLocal = pNetGame ? pNetGame->GetPlayerPool()->GetLocalPlayer() : nullptr;
    if (!pLocal || pLocal->m_wLastVehicleID != VehicleID)
        return;
    RakNet::BitStream bs;
    bs.Write(VehicleID);
    pNetGame->GetRakClient()->RPC(&RPC_VehicleDestroyed, &bs, HIGH_PRIORITY, RELIABLE_SEQUENCED, 0, false);
    pLocal->m_wLastVehicleID = 0xFFFF;
}

void CNetVehiclePool::AssignSpecialParams(WORD VehicleID, BYTE byteObjective, BYTE byteDoorsLocked)
{
    NetVehicle* nv = GetNetVehicle(VehicleID);
    if (!nv || !nv->pVehicle)
        return;
    nv->byteObjective = byteObjective;
    nv->bLocked = byteDoorsLocked != 0;
    nv->pVehicle->SetDoorsLocked(byteDoorsLocked != 0);
}

void CNetVehiclePool::LinkToInterior(WORD VehicleID, int iInterior)
{
    NetVehicle* nv = GetNetVehicle(VehicleID);
    if (!nv || !nv->pVehicle)
        return;
    nv->iInterior = iInterior;
    nv->pVehicle->SetAreaCode((uint8)iInterior);
}

void CNetVehiclePool::SetNumberPlate(WORD VehicleID, const char* szPlate)
{
    NetVehicle* nv = GetNetVehicle(VehicleID);
    if (!nv)
        return;
    strncpy(nv->szNumberPlate, szPlate, sizeof(nv->szNumberPlate) - 1);
    nv->szNumberPlate[sizeof(nv->szNumberPlate) - 1] = 0;
    CVehicle* pVehicle = nv->pVehicle;
    if (!pVehicle)
        return;
    pVehicle->SetNumberPlateText(nv->szNumberPlate);
}

void CNetVehiclePool::SetParamsEx(WORD VehicleID, const BYTE params[16])
{
    BYTE engine = params[0], lights = params[1], alarm = params[2], doors = params[3];
    BYTE bonnet = params[4], boot = params[5], objective = params[6];
    NetVehicle* nv = GetNetVehicle(VehicleID);
    if (!nv || !nv->pVehicle)
        return;
    CVehicle* pVehicle = nv->pVehicle;
    // as sa-mp, only 0 / 1 set a param, anything else keeps the previous value
    if (engine <= 1)
        nv->iEngineState = engine;
    if (lights <= 1)
        nv->iLightsState = lights;
    pVehicle->SetAlarmParams(alarm, params[7]);
    if (doors <= 1)
        AssignSpecialParams(VehicleID, objective <= 1 ? objective : nv->byteObjective, doors);
    else if (objective <= 1)
        nv->byteObjective = objective;
    pVehicle->SetDoorParams(params);
}

void CNetVehiclePool::UpdateDamage(WORD VehicleID, DWORD dwPanels, DWORD dwDoors, BYTE byteLights, BYTE byteTires)
{
    NetVehicle* nv = GetNetVehicle(VehicleID);
    if (!nv || !nv->pVehicle)
        return;
    nv->pVehicle->ApplyDamageStatus(dwPanels, dwDoors, byteLights, byteTires);
}

void CNetVehiclePool::ProcessMarkers(WORD VehicleID)
{
    NetVehicle* nv = &m_Vehicles[VehicleID];
    CVehicle* pVehicle = nv->pVehicle;
    int iPoolIndex = CPools::GetVehiclePool().GetIndex(pVehicle);

    if (nv->byteObjective)
    {
        if (nv->iMarker != -1)
        {
            CRadar::ClearBlip(nv->iMarker);
            nv->iMarker = -1;
        }
        if (nv->iObjectiveMarker == -1)
        {
            // as ADD_BLIP_FOR_CAR_OLD (SetEntityBlip ignores the colour), then sa-mp's colour 1006 (yellow, see the
            // radar colour hook)
            nv->iObjectiveMarker = CRadar::SetEntityBlip(BLIPTYPE_CAR, iPoolIndex, 1, BLIPDISPLAY_BOTH, (Char*)"");
            CRadar::ChangeBlipColour(nv->iObjectiveMarker, 1006);
            CRadar::ChangeBlipDisplay(nv->iObjectiveMarker, BLIPDISPLAY_BOTH);
        }
        return;
    }

    if (nv->iObjectiveMarker != -1)
    {
        CRadar::ClearBlip(nv->iObjectiveMarker);
        nv->iObjectiveMarker = -1;
    }

    bool bOccupied = pVehicle->IsOccupied();
    bool bShow = !bOccupied && DistToLocalPed(pVehicle) < VEHICLE_MARKER_RANGE;
    if (bShow && nv->iMarker == -1)
    {
        // sa-mp's colour 1004: faint grey-blue, alpha 0x40
        nv->iMarker = CRadar::SetEntityBlip(BLIPTYPE_CAR, iPoolIndex, 1, BLIPDISPLAY_BLIPONLY, (Char*)"");
        CRadar::ChangeBlipColour(nv->iMarker, 1004);
    }
    else if (!bShow && nv->iMarker != -1)
    {
        CRadar::ClearBlip(nv->iMarker);
        nv->iMarker = -1;
    }
}

void CNetVehiclePool::Process()
{
    CPlayerPed* pLocalPed = GetLocalPed();
    CLocalPlayer* pLocal = pNetGame ? pNetGame->GetPlayerPool()->GetLocalPlayer() : nullptr;
    bool bManual = pNetGame && pNetGame->GetSettings()->bManualVehicleEngineAndLight;
    DWORD dwNow = GetTickCount();
    int iUnoccupiedSent = 0;

    for (int i = 0; i <= m_iLastVehicleId; i++)
    {
        if (!m_bVehicleSlotState[i])
            continue;
        NetVehicle* nv = &m_Vehicles[i];
        CVehicle* pVehicle = nv->pVehicle;

        if (m_bIsWasted[i])
        {
            if (dwNow - nv->dwWastedTick > VEHICLE_RESPAWN_DELAY)
                Delete((WORD)i);
            continue;
        }
        if (!m_bIsActive[i] || !pVehicle)
            continue;

        // remote driven vehicles only take damage from their driver's sync
        bool bInvulnerable = pVehicle->pDriver != (CPed*)pLocalPed;
        pVehicle->m_nPhysicalFlags.bNotDamagedByBullets = bInvulnerable;
        pVehicle->m_nPhysicalFlags.bNotDamagedByFlames = bInvulnerable;
        pVehicle->m_nPhysicalFlags.bIgnoresExplosions = bInvulnerable;
        pVehicle->m_nPhysicalFlags.bNotDamagedByCollisions = bInvulnerable;
        pVehicle->m_nPhysicalFlags.bNotDamagedByMelee = bInvulnerable;
        // 053f SET_CAN_BURST_CAR_TYRES
        pVehicle->m_nVehicleFlags.bTyresDontBurst = bInvulnerable;

        if (pVehicle->m_nHealth <= 0.0f)
        {
            SendDestroyNotification((WORD)i);
            m_bIsWasted[i] = true;
            nv->dwWastedTick = dwNow;
            continue;
        }

        if (pVehicle->GetVehicleType() != VEHICLE_TYPE_BOAT && pVehicle->m_nPhysicalFlags.bIsInWater && DistToLocalPed(pVehicle) < VEHICLE_MARKER_RANGE)
        {
            SendDestroyNotification((WORD)i);
        }

        if (pVehicle->pDriver)
        {
            nv->bHasBeenDriven = true;
            nv->dwLastDrivenTime = dwNow;
        }

        // unoccupied sync, at most 3 vehicles a frame, each every 100ms
        bool bTowedTrailer = IsTrailerVehicleModel(pVehicle->GetModelIndex()) && pVehicle->m_pTowingVehicle;
        if (pLocal && !pVehicle->pDriver && !bTowedTrailer && iUnoccupiedSent < 3 && dwNow - nv->dwLastUnoccupiedSync > UNOCCUPIED_SYNC_RATE &&
            pLocal->ProcessUnoccupiedSync((WORD)i, pVehicle))
        {
            nv->dwLastUnoccupiedSync = GetTickCount();
            iUnoccupiedSent++;
        }

        // engine and lights
        bool bEngine, bLights;
        if (bManual)
        {
            bEngine = nv->iEngineState > 0;
            bLights = nv->iLightsState > 0;
        }
        else
        {
            bEngine = nv->iEngineState == -1 ? pVehicle->pDriver != nullptr : nv->iEngineState == 1;
            bLights = nv->iLightsState != 0;
        }
        pVehicle->m_nVehicleFlags.bEngineOn = bEngine;
        nv->bEngineOn = bEngine;
        if (!bLights)
        {
            pVehicle->OverrideLights = FORCE_CAR_LIGHTS_OFF;
            pVehicle->m_nVehicleFlags.bLightsOn = false;
        }
        else
        {
            pVehicle->OverrideLights = nv->iLightsState == 1 ? FORCE_CAR_LIGHTS_ON : NO_CAR_LIGHT_OVERRIDE;
        }
        nv->bLightsOn = bLights;

        // colours
        if (nv->bColorChanged && !nv->bInModShop && (pVehicle->m_colour1 != nv->byteColor1 || pVehicle->m_colour2 != nv->byteColor2))
        {
            pVehicle->m_colour1 = nv->byteColor1;
            pVehicle->m_colour2 = nv->byteColor2;
            nv->bColorChanged = false;
        }

        ProcessMarkers((WORD)i);
    }
}

// as sa-mp's siren override: a vehicle added with a siren gets one whatever its model
bool NetHook_VehicleHasSiren(const CVehicle* pVehicle)
{
    if (!pNetGame || !pNetGame->GetVehiclePool())
        return false;
    WORD wID = pNetGame->GetVehiclePool()->FindIDFromGtaPtr((CEntity*)pVehicle);
    if (wID == INVALID_VEHICLE_ID)
        return false;
    NetVehicle* pNet = pNetGame->GetVehiclePool()->GetNetVehicle(wID);
    return pNet && pNet->bSiren;
}

bool NetHook_VehicleCollisionsDisabled()
{
    return pNetGame && pNetGame->m_bDisableVehicleCollisions;
}

static bool s_bDetachingTowed;

void CNetVehiclePool::DetachTowed(CVehicle* pTowed)
{
    s_bDetachingTowed = true;
    pTowed->BreakTowLink();
    s_bDetachingTowed = false;
}

// sa-mp: a towed car keeps its link while the tow truck is a server vehicle with a remote driver
bool NetHook_BlockBreakTowLink(CVehicle* pTowed)
{
    if (!pNetGame || !pNetGame->GetVehiclePool() || s_bDetachingTowed || !(pTowed->m_nHealth > 0.0f))
        return false;
    CNetVehiclePool* pPool = pNetGame->GetVehiclePool();
    WORD wID = pPool->FindIDFromGtaPtr((CEntity*)pTowed->m_pTowingVehicle);
    if (wID == INVALID_VEHICLE_ID)
        return false;
    CVehicle* pTractor = pPool->GetAt(wID);
    return pTractor && pTractor->pDriver != (CPed*)GetLocalPed();
}

bool NetHook_ManualVehicleControl()
{
    return pNetGame && pNetGame->GetSettings()->bManualVehicleEngineAndLight;
}

#pragma todo(                                                                                                                                                                      \
    "sa-mp hooks not ported: cheat processing off (0x438576), sniper camera shake off (0x73ace2), horn status forcing (0x501b1d), tow link blocked while a remote vehicle owns the trailer (0x6a49d0), passenger camera position (0x586c0a), font scale 40/50 around 0x717d30 (0x718599), train speed sign kept on derail (0x6f8cf8), collision shape test off in net mode (0x41af80)")

// as sa-mp's collision filters: with /DisableVehicleCollisions two vehicles that both have a driver pass through each other
bool NetHook_BlockVehicleCollision(CEntity* pThis, CEntity* pOther)
{
    if (!pNetGame || !pNetGame->m_bDisableVehicleCollisions || !pThis || !pOther)
        return false;
    if (!pThis->GetIsTypeVehicle() || !pOther->GetIsTypeVehicle())
        return false;
    if (pOther->m_nModelIndex < 400 || pOther->m_nModelIndex > 611)
        return false;
    return ((CVehicle*)pThis)->pDriver && ((CVehicle*)pOther)->pDriver;
}

// as sa-mp's vehicle damage filter: only the vehicle the local player drives, only from a teammate
bool NetHook_BlockVehicleDamage(CVehicle* pVehicle, CEntity* pInflictor)
{
    if (!pNetGame || !pInflictor || !pNetGame->GetSettings()->bVehicleFriendlyFire)
        return false;
    CPlayerPed* pLocalPed = GetLocalPed();
    if (!pLocalPed || pVehicle->pDriver != (CPed*)pLocalPed)
        return false;
    CPlayerPool* pPlayerPool = pNetGame->GetPlayerPool();
    if (!pPlayerPool)
        return false;
    CPed* pAttacker = nullptr;
    if (pInflictor->GetIsTypePed())
        pAttacker = (CPed*)pInflictor;
    else if (pInflictor->GetIsTypeVehicle())
        pAttacker = ((CVehicle*)pInflictor)->pDriver;
    if (!pAttacker)
        return false;
    WORD wAttacker = pPlayerPool->FindRemotePlayerIDFromPed(pAttacker);
    CRemotePlayer* pRemote = wAttacker != INVALID_PLAYER_ID ? pPlayerPool->GetAt(wAttacker) : nullptr;
    BYTE byteTeam = pPlayerPool->GetLocalPlayer()->GetTeam();
    return pRemote && byteTeam != 0xFF && pRemote->GetTeam() == byteTeam;
}
