// the plugins' entities and world
#include "../Collision/ColPoint.h"
#include "../Core/Maths/Quaternion.h"
#include "../FrontEnd/Frontend.h"
#include "../FrontEnd/Radar.h"
#include "../ModelInfo/ModelInfo.h"
#include "../ModelInfo/VehicleModelInfo.h"
#include "../Objects/Object.h"
#include "../Peds/PedIntelligence.h"
#include "../Peds/PlayerPed.h"
#include "../Peds/player.h"
#include "../Scripts/ScriptMemory.h"
#include "../Vehicles/Vehicle.h"
#include "../World/Pools.h"
#include "../World/World.h"
#include "PluginApi.h"

static_assert(ENTITY_TYPE_NOTHING == RESAMP_ENTITY_NONE && ENTITY_TYPE_BUILDING == RESAMP_ENTITY_BUILDING && ENTITY_TYPE_VEHICLE == RESAMP_ENTITY_VEHICLE &&
              ENTITY_TYPE_PED == RESAMP_ENTITY_PED && ENTITY_TYPE_OBJECT == RESAMP_ENTITY_OBJECT && ENTITY_TYPE_DUMMY == RESAMP_ENTITY_DUMMY &&
              ENTITY_TYPE_NOTINPOOLS == RESAMP_ENTITY_OTHER);

CEntity* PluginApiGetEntity(eReSAMPEntity type, int32_t handle)
{
    switch (type)
    {
        case RESAMP_ENTITY_PED:
            return CPools::GetPedPool().GetAt(handle);
        case RESAMP_ENTITY_VEHICLE:
            return CPools::GetVehiclePool().GetAt(handle);
        case RESAMP_ENTITY_OBJECT:
            return CPools::GetObjectPool().GetAt(handle);
        default:
            return NULL;
    }
}

static CVehicle* GetVehicle(int32 handle)
{
    return CPools::GetVehiclePool().GetAt(handle);
}

template <typename T, typename S>
static int32 GetSlotHandle(CPool<T, S>& pool, int32 slot)
{
    T* pEntity = slot >= 0 && slot < pool.GetSize() ? pool.GetSlot(slot) : NULL;
    return pEntity ? pool.GetIndex(pEntity) : -1;
}

class CPluginEntities final : public IEntities
{
public:
    int32_t GetPlayerPed() override
    {
        CPed* pPed = (CPed*)FindPlayerPed();
        return pPed ? CPools::GetPedRef(pPed) : -1;
    }

    int32_t GetNumSlots(eReSAMPEntity type) override
    {
        switch (type)
        {
            case RESAMP_ENTITY_PED:
                return CPools::GetPedPool().GetSize();
            case RESAMP_ENTITY_VEHICLE:
                return CPools::GetVehiclePool().GetSize();
            case RESAMP_ENTITY_OBJECT:
                return CPools::GetObjectPool().GetSize();
            default:
                return 0;
        }
    }

    int32_t GetHandle(eReSAMPEntity type, int32_t slot) override
    {
        switch (type)
        {
            case RESAMP_ENTITY_PED:
                return GetSlotHandle(CPools::GetPedPool(), slot);
            case RESAMP_ENTITY_VEHICLE:
                return GetSlotHandle(CPools::GetVehiclePool(), slot);
            case RESAMP_ENTITY_OBJECT:
                return GetSlotHandle(CPools::GetObjectPool(), slot);
            default:
                return -1;
        }
    }

    uint32_t GetFlags(eReSAMPEntity type, int32_t handle) override
    {
        CEntity* pEntity = PluginApiGetEntity(type, handle);
        if (!pEntity)
            return 0;
        uint32 flags = RESAMP_ENTITY_IN_WORLD;
        if (type == RESAMP_ENTITY_PED)
        {
            CPed* pPed = (CPed*)pEntity;
            if (!pPed->IsPointerValid())
                flags &= ~RESAMP_ENTITY_IN_WORLD;
            if (pPed->m_nPedFlags.bFadeOut)
                flags |= RESAMP_ENTITY_FADING_OUT;
            if (!pPed->IsAlive())
                flags |= RESAMP_ENTITY_DEAD;
            if (pPed->IsPlayer())
                flags |= RESAMP_ENTITY_PLAYER;
            if (pPed->GetCharCreatedBy() != RANDOM_CHAR)
                flags |= RESAMP_ENTITY_MISSION;
        }
        else if (type == RESAMP_ENTITY_VEHICLE)
        {
            CVehicle* pVehicle = (CVehicle*)pEntity;
            if (pVehicle->m_nVehicleFlags.bFadeOut)
                flags |= RESAMP_ENTITY_FADING_OUT;
            if (pVehicle->GetStatus() == STATUS_WRECKED || pVehicle->m_nVehicleFlags.bIsDrowning)
                flags |= RESAMP_ENTITY_DEAD;
            if (pVehicle->GetStatus() == STATUS_WRECKED)
                flags |= RESAMP_ENTITY_WRECKED;
            if (pVehicle->GetVehicleCreatedBy() == MISSION_VEHICLE)
                flags |= RESAMP_ENTITY_MISSION;
            if (pVehicle->m_nVehicleFlags.bEngineOn)
                flags |= RESAMP_ENTITY_ENGINE_ON;
            if (pVehicle->m_nVehicleFlags.bSirenOrAlarm)
                flags |= RESAMP_ENTITY_SIREN_ON;
        }
        else if (((CObject*)pEntity)->m_nObjectFlags.bFadeOut)
            flags |= RESAMP_ENTITY_FADING_OUT;
        return flags;
    }

    bool GetPosition(eReSAMPEntity type, int32_t handle, float* position) override
    {
        CEntity* pEntity = PluginApiGetEntity(type, handle);
        if (!pEntity)
            return false;
        const CVector& pos = pEntity->GetPosition();
        position[0] = pos.x;
        position[1] = pos.y;
        position[2] = pos.z;
        return true;
    }

    bool GetQuaternion(eReSAMPEntity type, int32_t handle, float* quaternion) override
    {
        CEntity* pEntity = PluginApiGetEntity(type, handle);
        if (!pEntity)
            return false;
        rw::Matrix mat;
        pEntity->GetMatrix().UpdateRwMatrix(&mat);
        CQuaternion quat(0.0f, 0.0f, 0.0f, 0.0f);
        quat.Set(mat);
        quaternion[0] = quat.x;
        quaternion[1] = quat.y;
        quaternion[2] = quat.z;
        quaternion[3] = quat.w;
        return true;
    }

    // through the angles, as moonloader's
    bool SetQuaternion(eReSAMPEntity type, int32_t handle, const float* quaternion) override
    {
        CEntity* pEntity = PluginApiGetEntity(type, handle);
        if (!pEntity)
            return false;
        CQuaternion quat(quaternion[0], quaternion[1], quaternion[2], quaternion[3]);
        float x, y, z;
        quat.Get(&x, &y, &z);
        pEntity->SetOrientation(x, y, z);
        pEntity->UpdateRwMatrix();
        pEntity->UpdateRwFrame();
        return true;
    }

    int32_t GetClosest(int32_t ped, eReSAMPEntity type) override
    {
        CPed* pPed = CPools::GetPedPool().GetAt(ped);
        CPedIntelligence* pIntelligence = pPed ? pPed->GetPedIntelligence() : NULL;
        if (!pIntelligence || (type != RESAMP_ENTITY_PED && type != RESAMP_ENTITY_VEHICLE))
            return -1;
        CEntity** apEntities = type == RESAMP_ENTITY_PED ? pIntelligence->GetNearbyPeds() : pIntelligence->GetNearbyVehicles();
        for (int32 i = 0; i < CEntityScanner::MAX_NUM_ENTITIES; i++)
        {
            CEntity* pEntity = apEntities[i];
            if (!pEntity || pEntity == pPed || pEntity->GetType() != (int32)type)
                continue;
            if (type == RESAMP_ENTITY_PED && !((CPed*)pEntity)->m_nPedFlags.bFadeOut)
                return CPools::GetPedPool().GetIndex((CPed*)pEntity);
            if (type == RESAMP_ENTITY_VEHICLE && !((CVehicle*)pEntity)->m_nVehicleFlags.bFadeOut)
                return CPools::GetVehiclePool().GetIndex((CVehicle*)pEntity);
        }
        return -1;
    }

    int32_t GetGear(int32_t vehicle) override
    {
        CVehicle* pVehicle = GetVehicle(vehicle);
        return pVehicle ? pVehicle->GetCurrentGear() : 0;
    }

    int32_t GetNumGears(int32_t vehicle) override
    {
        CVehicle* pVehicle = GetVehicle(vehicle);
        return pVehicle ? pVehicle->pHandling->Transmission.m_nNumberOfGears : 0;
    }

    void SetEngineOn(int32_t vehicle, bool on) override
    {
        if (CVehicle* pVehicle = GetVehicle(vehicle))
            pVehicle->SetEngineOn(on);
    }

    int32_t GetNearby(int32_t ped, eReSAMPEntity type, int32_t slot) override
    {
        CPed* pPed = CPools::GetPedPool().GetAt(ped);
        CPedIntelligence* pIntelligence = pPed ? pPed->GetPedIntelligence() : NULL;
        if (!pIntelligence || slot < 0 || slot >= CEntityScanner::MAX_NUM_ENTITIES)
            return -1;
        if (type == RESAMP_ENTITY_PED)
        {
            CPed* pNearby = (CPed*)pIntelligence->GetNearbyPeds()[slot];
            return pNearby ? CPools::GetPedPool().GetIndex(pNearby) : -1;
        }
        if (type == RESAMP_ENTITY_VEHICLE)
        {
            CVehicle* pNearby = (CVehicle*)pIntelligence->GetNearbyVehicles()[slot];
            return pNearby ? CPools::GetVehiclePool().GetIndex(pNearby) : -1;
        }
        return -1;
    }

    int32_t GetTargetedPed(int32_t player) override
    {
        CPed* pPed = (uint32)player < WORLD_MAX_PLAYERS ? CWorld::Players[player].pPed : NULL;
        CEntity* pTarget = pPed ? pPed->GetWeaponLockOnTarget() : NULL;
        return pTarget && pTarget->GetIsTypePed() ? CPools::GetPedPool().GetIndex((CPed*)pTarget) : -1;
    }

    const char* GetVehicleName(int32_t model) override
    {
        CBaseModelInfo* pModelInfo = (uint32)model < NUM_MODEL_INFOS ? CModelInfo::GetModelInfo(model) : NULL;
        return pModelInfo && pModelInfo->GetModelType() == MI_TYPE_VEHICLE ? ((CVehicleModelInfo*)pModelInfo)->GetGameName() : NULL;
    }

    uint32_t GetAddress(eReSAMPEntity type, int32_t handle) override
    {
        return ScriptMemoryEntityAddress(PluginApiGetEntity(type, handle));
    }

    int32_t GetHandleAt(eReSAMPEntity type, uint32_t address) override
    {
        return ScriptMemoryEntityHandle(type, address);
    }
};

static sRadarTrace* GetTrace(int32 blip)
{
    uint16 index = (uint16)blip;
    if (index >= NUM_RADAR_TRACES || !CRadar::ms_RadarTrace[index].nBlipDisplayFlag)
        return NULL;
    return &CRadar::ms_RadarTrace[index];
}

// the menu's map keeps its blip
static sRadarTrace* GetWaypointTrace()
{
    return FrontEndMenuManager.m_field2c ? GetTrace(FrontEndMenuManager.m_field2c) : NULL;
}

static bool MoveTrace(sRadarTrace* pTrace, const float* position)
{
    if (pTrace)
        pTrace->position = CVector(position[0], position[1], position[2]);
    return pTrace != NULL;
}

class CPluginWorld final : public IWorld
{
public:
    bool FindHit(const float* start, const float* end, uint32_t flags, ReSAMPHit* hit) override
    {
        CColPoint colPoint;
        CEntity* pEntity = NULL;
        if (!CWorld::ProcessLineOfSight(CVector(start[0], start[1], start[2]), CVector(end[0], end[1], end[2]), colPoint, pEntity, (flags & RESAMP_SIGHT_BUILDINGS) != 0,
                                        (flags & RESAMP_SIGHT_VEHICLES) != 0, (flags & RESAMP_SIGHT_PEDS) != 0, (flags & RESAMP_SIGHT_OBJECTS) != 0,
                                        (flags & RESAMP_SIGHT_DUMMIES) != 0, (flags & RESAMP_SIGHT_SEE_THROUGH) != 0, (flags & RESAMP_SIGHT_IGNORE_SOME_OBJECTS) != 0,
                                        (flags & RESAMP_SIGHT_SHOOT_THROUGH) != 0))
            return false;
        CVector pos = colPoint.GetPosition();
        CVector normal = colPoint.GetNormal();
        hit->position[0] = pos.x;
        hit->position[1] = pos.y;
        hit->position[2] = pos.z;
        hit->normal[0] = normal.x;
        hit->normal[1] = normal.y;
        hit->normal[2] = normal.z;
        hit->depth = colPoint.GetDepth();
        hit->surface = colPoint.GetSurfaceTypeB();
        hit->piece = colPoint.GetPieceTypeB();
        hit->light = colPoint.GetLightingB();
        hit->lineSurface = colPoint.GetSurfaceTypeA();
        hit->linePiece = colPoint.GetPieceTypeA();
        hit->lineLight = colPoint.GetDataA().m_lighting;
        hit->entityType = pEntity ? (eReSAMPEntity)pEntity->GetType() : RESAMP_ENTITY_NONE;
        hit->entityAddress = ScriptMemoryEntityAddress(pEntity);
        return true;
    }

    float GetGroundZ(float x, float y) override
    {
        return CWorld::FindGroundZForCoord(x, y);
    }

    bool GetWaypoint(float* position) override
    {
        sRadarTrace* pTrace = GetWaypointTrace();
        if (!pTrace)
            return false;
        position[0] = pTrace->position.x;
        position[1] = pTrace->position.y;
        position[2] = pTrace->position.z;
        return true;
    }

    bool MoveWaypoint(const float* position) override
    {
        return MoveTrace(GetWaypointTrace(), position);
    }

    bool SetWaypoint(const float* position) override
    {
        RemoveWaypoint();
        FrontEndMenuManager.m_field2c = CRadar::SetCoordBlip(BLIPTYPE_COORDS, CVector(position[0], position[1], position[2]), 0, BLIPDISPLAY_BLIPONLY, NULL);
        if (FrontEndMenuManager.m_field2c)
            CRadar::SetBlipSprite(FrontEndMenuManager.m_field2c, RADAR_SPRITE_WAYPOINT);
        return FrontEndMenuManager.m_field2c != 0;
    }

    bool RemoveWaypoint() override
    {
        bool bHad = FrontEndMenuManager.m_field2c != 0;
        if (bHad)
            CRadar::ClearBlip(FrontEndMenuManager.m_field2c);
        FrontEndMenuManager.m_field2c = 0;
        return bHad;
    }

    bool MoveBlip(int32_t blip, const float* position) override
    {
        return MoveTrace(GetTrace(blip), position);
    }
};

IEntities* PluginApiGetEntities()
{
    static CPluginEntities s_entities;
    return &s_entities;
}

IWorld* PluginApiGetWorld()
{
    static CPluginWorld s_world;
    return &s_world;
}
