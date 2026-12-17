// the game natives that aren't script commands: quaternions, the pools' entities, the map's waypoint, line of sight
#include "../../Collision/ColPoint.h"
#include "../../Core/Pools.h"
#include "../../Core/World.h"
#include "../../Core/player.h"
#include "../../FrontEnd/Frontend.h"
#include "../../FrontEnd/Radar.h"
#include "../../Maths/Quaternion.h"
#include "../../Objects/Object.h"
#include "../../Peds/PedIntelligence.h"
#include "../../Peds/PlayerPed.h"
#include "../../Text/text.h"
#include "../../Vehicles/Vehicle.h"
#include "../CustomScript.h"
#include "../Plugins/Cleo.h"
#include "LuaNatives.h"
#include "LuaScript.h"

#include <string.h>

#include <unordered_map>

static float CheckFloat(lua_State* L, int index)
{
    return (float)luaL_checknumber(L, index);
}

static bool OptBool(lua_State* L, int index, bool bDefault)
{
    return lua_isnoneornil(L, index) ? bDefault : lua_toboolean(L, index) != 0;
}

// a missing z is 0
static CVector CheckPosition(lua_State* L, int index)
{
    return CVector(CheckFloat(L, index), CheckFloat(L, index + 1), (float)luaL_optnumber(L, index + 2, 0.0));
}

// ---- quaternions ----

// w, x, y, z of the rows right, front, up
static int convertMatrixToQuaternion(lua_State* L)
{
    float m[9];
    for (int i = 0; i < 9; i++)
        m[i] = CheckFloat(L, i + 1);
    lua_pushnumber(L, 0.5f * sqrtf(SDL_max(0.0f, 1.0f + m[0] + m[4] + m[8])));
    lua_pushnumber(L, copysignf(0.5f * sqrtf(SDL_max(0.0f, 1.0f + m[0] - m[4] - m[8])), m[7] - m[5]));
    lua_pushnumber(L, copysignf(0.5f * sqrtf(SDL_max(0.0f, 1.0f - m[0] + m[4] - m[8])), m[2] - m[6]));
    lua_pushnumber(L, copysignf(0.5f * sqrtf(SDL_max(0.0f, 1.0f - m[0] - m[4] + m[8])), m[3] - m[1]));
    return 4;
}

static int convertQuaternionToMatrix(lua_State* L)
{
    float w = CheckFloat(L, 1), x = CheckFloat(L, 2), y = CheckFloat(L, 3), z = CheckFloat(L, 4);
    float m[9] = {
        w * w + x * x - y * y - z * z, 2.0f * (x * y - w * z),        2.0f * (x * z + w * y),
        2.0f * (x * y + w * z),        w * w - x * x + y * y - z * z, 2.0f * (y * z - w * x),
        2.0f * (x * z - w * y),        2.0f * (y * z + w * x),        w * w - x * x - y * y + z * z,
    };
    for (float value : m)
        lua_pushnumber(L, value);
    return 9;
}

static CEntity* GetPed(lua_State* L)
{
    return CPools::GetPedPool().GetAt((int32)luaL_checkinteger(L, 1));
}

static CEntity* GetVehicle(lua_State* L)
{
    return CPools::GetVehiclePool().GetAt((int32)luaL_checkinteger(L, 1));
}

static CEntity* GetObject(lua_State* L)
{
    return CPools::GetObjectPool().GetAt((int32)luaL_checkinteger(L, 1));
}

// x, y, z, w; zeros for a bad handle
static int PushQuaternion(lua_State* L, CEntity* pEntity)
{
    CQuaternion quat(0.0f, 0.0f, 0.0f, 0.0f);
    if (pEntity)
    {
        rw::Matrix mat;
        pEntity->GetMatrix().UpdateRwMatrix(&mat);
        quat.Set(mat);
    }
    lua_pushnumber(L, quat.x);
    lua_pushnumber(L, quat.y);
    lua_pushnumber(L, quat.z);
    lua_pushnumber(L, quat.w);
    return 4;
}

// through the angles, as the original
static int SetQuaternion(lua_State* L, CEntity* pEntity)
{
    if (!pEntity)
        return 0;
    CQuaternion quat(CheckFloat(L, 2), CheckFloat(L, 3), CheckFloat(L, 4), CheckFloat(L, 5));
    float ax, ay, az;
    quat.Get(&ax, &ay, &az);
    pEntity->SetOrientation(ax, ay, az);
    pEntity->UpdateRwMatrix();
    pEntity->UpdateRwFrame();
    return 0;
}

static int getCharQuaternion(lua_State* L)
{
    return PushQuaternion(L, GetPed(L));
}

static int getVehicleQuaternion(lua_State* L)
{
    return PushQuaternion(L, GetVehicle(L));
}

static int getObjectQuaternion(lua_State* L)
{
    return PushQuaternion(L, GetObject(L));
}

static int setCharQuaternion(lua_State* L)
{
    return SetQuaternion(L, GetPed(L));
}

static int setVehicleQuaternion(lua_State* L)
{
    return SetQuaternion(L, GetVehicle(L));
}

static int setObjectQuaternion(lua_State* L)
{
    return SetQuaternion(L, GetObject(L));
}

// ---- the pools ----

// what's fading out is left out
static bool IsListed(CPed* pPed)
{
    return !pPed->m_nPedFlags.bFadeOut;
}

static bool IsListed(CVehicle* pVehicle)
{
    return !pVehicle->m_nVehicleFlags.bFadeOut;
}

static bool IsListed(CObject* pObject)
{
    return !pObject->m_nObjectFlags.bFadeOut;
}

template <typename T, typename S>
static int PushPoolHandles(lua_State* L, CPool<T, S>& pool)
{
    lua_newtable(L);
    int n = 0;
    for (int32 i = 0; i < pool.GetSize(); i++)
    {
        T* pEntity = pool.GetSlot(i);
        if (!pEntity || !IsListed(pEntity))
            continue;
        lua_pushinteger(L, pool.GetIndex(pEntity));
        lua_rawseti(L, -2, ++n);
    }
    return 1;
}

static int getAllChars(lua_State* L)
{
    return PushPoolHandles(L, CPools::GetPedPool());
}

static int getAllVehicles(lua_State* L)
{
    return PushPoolHandles(L, CPools::GetVehiclePool());
}

static int getAllObjects(lua_State* L)
{
    return PushPoolHandles(L, CPools::GetObjectPool());
}

// each script's next slot of each search
enum
{
    SEARCH_CHARS,
    SEARCH_OBJECTS,
    SEARCH_VEHICLES,
    NUM_SEARCHES
};

struct SSphereSearch
{
    int32 next[NUM_SEARCHES] = {};
};

static std::unordered_map<int32_t, SSphereSearch> ms_searches;

// from the script's last find on (the pool's start unless findNext), the next entity in the sphere the filter passes;
// none starts the next search over
template <typename T, typename S, typename F>
static int FindInSphere(lua_State* L, CPool<T, S>& pool, int search, F filter)
{
    CVector centre(CheckFloat(L, 1), CheckFloat(L, 2), CheckFloat(L, 3));
    float radius = CheckFloat(L, 4);
    CLuaScript* pScript = CLuaScript::FromState(L);
    int32& next = ms_searches[pScript ? pScript->m_id : 0].next[search];
    if (!lua_toboolean(L, 5))
        next = 0;
    for (; next < pool.GetSize(); next++)
    {
        T* pEntity = pool.GetSlot(next);
        if (!pEntity || !filter(pEntity) || (pEntity->GetPosition() - centre).Magnitude() > radius)
            continue;
        next++;
        lua_pushboolean(L, true);
        lua_pushinteger(L, pool.GetIndex(pEntity));
        return 2;
    }
    next = 0;
    lua_pushboolean(L, false);
    lua_pushinteger(L, -1);
    return 2;
}

static int findAllRandomCharsInSphere(lua_State* L)
{
    bool bSkipDead = lua_toboolean(L, 6) != 0;
    CPed* pPlayer = FindPlayerPed();
    return FindInSphere(L, CPools::GetPedPool(), SEARCH_CHARS,
                        [&](CPed* pPed) { return pPed->IsPointerValid() && IsListed(pPed) && pPed != pPlayer && (!bSkipDead || pPed->IsAlive()); });
}

static int findAllRandomVehiclesInSphere(lua_State* L)
{
    bool bSkipWrecked = lua_toboolean(L, 6) != 0;
    return FindInSphere(L, CPools::GetVehiclePool(), SEARCH_VEHICLES, [&](CVehicle* pVehicle) {
        return IsListed(pVehicle) && (!bSkipWrecked || (pVehicle->GetStatus() != STATUS_WRECKED && !pVehicle->m_nVehicleFlags.bIsDrowning));
    });
}

static int findAllRandomObjectsInSphere(lua_State* L)
{
    return FindInSphere(L, CPools::GetObjectPool(), SEARCH_OBJECTS, [](CObject* pObject) { return IsListed(pObject); });
}

// the first vehicle and other ped the ped's scanners have
static int storeClosestEntities(lua_State* L)
{
    CPed* pPed = (CPed*)GetPed(L);
    int32 vehicle = -1;
    int32 ped = -1;
    if (pPed && pPed->GetPedIntelligence())
    {
        CPedIntelligence* pIntelligence = pPed->GetPedIntelligence();
        CEntity** apVehicles = pIntelligence->GetNearbyVehicles();
        for (int i = 0; i < CEntityScanner::MAX_NUM_ENTITIES; i++)
        {
            CEntity* pEntity = apVehicles[i];
            if (pEntity && pEntity->GetIsTypeVehicle() && IsListed((CVehicle*)pEntity))
            {
                vehicle = CPools::GetVehiclePool().GetIndex((CVehicle*)pEntity);
                break;
            }
        }
        CEntity** apPeds = pIntelligence->GetNearbyPeds();
        for (int i = 0; i < CEntityScanner::MAX_NUM_ENTITIES; i++)
        {
            CEntity* pEntity = apPeds[i];
            if (pEntity && pEntity != pPed && pEntity->GetIsTypePed() && IsListed((CPed*)pEntity))
            {
                ped = CPools::GetPedPool().GetIndex((CPed*)pEntity);
                break;
            }
        }
    }
    lua_pushinteger(L, vehicle);
    lua_pushinteger(L, ped);
    return 2;
}

// ---- vehicles ----

static int getCarCurrentGear(lua_State* L)
{
    CVehicle* pVehicle = (CVehicle*)GetVehicle(L);
    lua_pushinteger(L, pVehicle ? pVehicle->GetCurrentGear() : 0);
    return 1;
}

static int getCarNumberOfGears(lua_State* L)
{
    CVehicle* pVehicle = (CVehicle*)GetVehicle(L);
    lua_pushinteger(L, pVehicle ? pVehicle->pHandling->Transmission.m_nNumberOfGears : 0);
    return 1;
}

static int isCarEngineOn(lua_State* L)
{
    CVehicle* pVehicle = (CVehicle*)GetVehicle(L);
    lua_pushboolean(L, pVehicle && pVehicle->m_nVehicleFlags.bEngineOn);
    return 1;
}

static int isCarSirenOn(lua_State* L)
{
    CVehicle* pVehicle = (CVehicle*)GetVehicle(L);
    lua_pushboolean(L, pVehicle && pVehicle->m_nVehicleFlags.bSirenOrAlarm);
    return 1;
}

static int switchCarEngine(lua_State* L)
{
    if (CVehicle* pVehicle = (CVehicle*)GetVehicle(L))
        pVehicle->SetEngineOn(lua_toboolean(L, 2) != 0);
    return 0;
}

// ---- the map's waypoint and blips ----

static sRadarTrace* GetTrace(int32 blip)
{
    uint16 index = (uint16)blip;
    if (index >= NUM_RADAR_TRACES || !CRadar::ms_RadarTrace[index].nBlipDisplayFlag)
        return NULL;
    return &CRadar::ms_RadarTrace[index];
}

// the ground under it, and whether it's anywhere
static int getTargetBlipCoordinates(lua_State* L)
{
    CVector pos(0.0f, 0.0f, 0.0f);
    if (sRadarTrace* pTrace = FrontEndMenuManager.m_field2c ? GetTrace(FrontEndMenuManager.m_field2c) : NULL)
    {
        pos = pTrace->position;
        pos.z = CWorld::FindGroundZForCoord(pos.x, pos.y);
    }
    lua_pushboolean(L, pos.x != 0.0f || pos.y != 0.0f || pos.z != 0.0f);
    lua_pushnumber(L, pos.x);
    lua_pushnumber(L, pos.y);
    lua_pushnumber(L, pos.z);
    return 4;
}

static int setTargetBlipCoordinates(lua_State* L)
{
    sRadarTrace* pTrace = FrontEndMenuManager.m_field2c ? GetTrace(FrontEndMenuManager.m_field2c) : NULL;
    if (pTrace)
        pTrace->position = CheckPosition(L, 1);
    lua_pushboolean(L, pTrace != NULL);
    return 1;
}

static int setBlipCoordinates(lua_State* L)
{
    sRadarTrace* pTrace = GetTrace((int32)luaL_checkinteger(L, 1));
    if (pTrace)
        pTrace->position = CheckPosition(L, 2);
    lua_pushboolean(L, pTrace != NULL);
    return 1;
}

static int removeWaypoint(lua_State* L)
{
    bool bHad = FrontEndMenuManager.m_field2c != 0;
    if (bHad)
        CRadar::ClearBlip(FrontEndMenuManager.m_field2c);
    FrontEndMenuManager.m_field2c = 0;
    lua_pushboolean(L, bHad);
    return 1;
}

static int placeWaypoint(lua_State* L)
{
    CVector pos = CheckPosition(L, 1);
    if (FrontEndMenuManager.m_field2c)
        CRadar::ClearBlip(FrontEndMenuManager.m_field2c);
    FrontEndMenuManager.m_field2c = CRadar::SetCoordBlip(BLIPTYPE_COORDS, pos, 0, BLIPDISPLAY_BLIPONLY, NULL);
    if (FrontEndMenuManager.m_field2c)
        CRadar::SetBlipSprite(FrontEndMenuManager.m_field2c, RADAR_SPRITE_WAYPOINT);
    lua_pushboolean(L, FrontEndMenuManager.m_field2c != 0);
    return 1;
}

// ---- line of sight ----

static void PushVector(lua_State* L, const CVector& vec)
{
    lua_createtable(L, 3, 0);
    lua_pushnumber(L, vec.x);
    lua_rawseti(L, -2, 1);
    lua_pushnumber(L, vec.y);
    lua_rawseti(L, -2, 2);
    lua_pushnumber(L, vec.z);
    lua_rawseti(L, -2, 3);
}

static int processLineOfSight(lua_State* L)
{
    CVector start(CheckFloat(L, 1), CheckFloat(L, 2), CheckFloat(L, 3));
    CVector end(CheckFloat(L, 4), CheckFloat(L, 5), CheckFloat(L, 6));
    CColPoint colPoint;
    CEntity* pEntity = NULL;
    if (!CWorld::ProcessLineOfSight(start, end, colPoint, pEntity, OptBool(L, 7, true), OptBool(L, 8, false), OptBool(L, 9, false), OptBool(L, 10, false), OptBool(L, 11, false),
                                    OptBool(L, 12, false), OptBool(L, 13, false), OptBool(L, 14, false)))
    {
        lua_pushboolean(L, false);
        lua_pushnil(L);
        return 2;
    }
    lua_pushboolean(L, true);
    lua_createtable(L, 0, 7);
    PushVector(L, colPoint.GetPosition());
    lua_setfield(L, -2, "pos");
    PushVector(L, colPoint.GetNormal());
    lua_setfield(L, -2, "normal");
    lua_pushinteger(L, colPoint.GetSurfaceTypeB());
    lua_setfield(L, -2, "surfaceType");
    lua_pushinteger(L, colPoint.GetPieceTypeB());
    lua_setfield(L, -2, "pieceType");
    lua_pushnumber(L, colPoint.GetDepth());
    lua_setfield(L, -2, "depth");
    // cleo's stand-in pointer, 0 for a building
    lua_pushnumber(L, CleoEntityStructAddress(pEntity));
    lua_setfield(L, -2, "entity");
    lua_pushinteger(L, pEntity ? pEntity->GetType() : ENTITY_TYPE_NOTHING);
    lua_setfield(L, -2, "entityType");
    return 2;
}

// ---- gxt ----

static uint32 ms_nextGxtKey;

// 7 base 32 digits, a counter's
static void MakeFreeGxtKey(char* key)
{
    memset(key, '0', 7);
    key[7] = '\0';
    uint32 n = ms_nextGxtKey++;
    for (int i = 6; i >= 0; i--)
    {
        uint32 digit = n & 31;
        key[i] = (char)(digit < 10 ? '0' + digit : 'A' + digit - 10);
        if (n < 32)
            break;
        n >>= 5;
    }
}

static int getFreeGxtKey(lua_State* L)
{
    char key[8];
    MakeFreeGxtKey(key);
    lua_pushstring(L, key);
    return 1;
}

static int setFreeGxtEntry(lua_State* L)
{
    char key[8];
    MakeFreeGxtKey(key);
    CCustomScripts::AddText(key, luaL_checkstring(L, 1));
    lua_pushstring(L, key);
    return 1;
}

static int getGxtText(lua_State* L)
{
    lua_pushstring(L, TheText.Get(luaL_checkstring(L, 1)));
    return 1;
}

void ReleaseGameNatives(CLuaScript* pScript)
{
    ms_searches.erase(pScript->m_id);
}

void RegisterGameNatives(lua_State* L)
{
    static const luaL_Reg natives[] = {
        {"convertMatrixToQuaternion", convertMatrixToQuaternion},
        {"convertQuaternionToMatrix", convertQuaternionToMatrix},
        {"getCharQuaternion", getCharQuaternion},
        {"getVehicleQuaternion", getVehicleQuaternion},
        {"getObjectQuaternion", getObjectQuaternion},
        {"setCharQuaternion", setCharQuaternion},
        {"setVehicleQuaternion", setVehicleQuaternion},
        {"setObjectQuaternion", setObjectQuaternion},
        {"getAllChars", getAllChars},
        {"getAllVehicles", getAllVehicles},
        {"getAllObjects", getAllObjects},
        {"findAllRandomCharsInSphere", findAllRandomCharsInSphere},
        {"findAllRandomVehiclesInSphere", findAllRandomVehiclesInSphere},
        {"findAllRandomObjectsInSphere", findAllRandomObjectsInSphere},
        {"storeClosestEntities", storeClosestEntities},
        {"getCarCurrentGear", getCarCurrentGear},
        {"getCarNumberOfGears", getCarNumberOfGears},
        {"isCarEngineOn", isCarEngineOn},
        {"isCarSirenOn", isCarSirenOn},
        {"switchCarEngine", switchCarEngine},
        {"getTargetBlipCoordinates", getTargetBlipCoordinates},
        {"setTargetBlipCoordinates", setTargetBlipCoordinates},
        {"setBlipCoordinates", setBlipCoordinates},
        {"placeWaypoint", placeWaypoint},
        {"removeWaypoint", removeWaypoint},
        {"processLineOfSight", processLineOfSight},
        {"getFreeGxtKey", getFreeGxtKey},
        {"setFreeGxtEntry", setFreeGxtEntry},
        {"getGxtText", getGxtText},
    };
    for (const luaL_Reg& reg : natives)
    {
        lua_pushcfunction(L, reg.func);
        lua_setglobal(L, reg.name);
    }
}
