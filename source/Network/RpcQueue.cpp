#include "RpcQueue.h"

#include "../Animation/AnimManager.h"
#include "../Core/Timer.h"
#include "../ModelInfo/ModelInfo.h"
#include "../ModelInfo/ModelUtil.h"
#include "../ModelInfo/VehicleModelInfo.h"
#include "../Renderer/RwStuff/TxdStore.h"
#include "../World/Streaming/Streaming.h"
#include "NetGame.h"
#include "Pools/PlayerPool.h"
#include "Pools/TextDrawPool.h"
#include "Pools/VehiclePool.h"
#include "RPCIDs.h"
#include "RakHook.h"

#include <SDL3/SDL_timer.h>
#include <StringCompressor.h>
#include <deque>
#include <initializer_list>
#include <tracy/Tracy.hpp>

#include <algorithm>
#include <stddef.h>
#include <string.h>
#include <vector>

// the calls for the world and their models share the streaming's time of a frame. a server that sends more than that takes
// would leave them ever further behind: past this wait they get more, up to MOST_MORE_NS
static const uint32 LATE_MS = 2000;
static const uint64 MORE_NS_PER_MS = 5000;
static const uint64 MOST_MORE_NS = 10000000;
// nothing has come for that long, or the first one's still hasn't: it loads its models itself then, as sa-mp does
static const uint32 MOST_IDLE_MS = 1000;
static const uint32 MOST_WAIT_MS = 5000;
// no more of a frame counts as waiting: nothing comes in the menu or while the game stands still
static const uint32 MOST_FRAME_MS = 100;

static const uint16 NO_ID = 0xFFFF;

struct SSync
{
    uint8 nPacket;
    uint16 nPlayer;
    uint16 nVehicle;
    std::vector<uint8> aData;
};

struct SCall
{
    int nId;
    std::vector<uint8> aData;
    RPCParameters params;
    std::vector<int32> aModels;
    uint32 nCame;
    // what came for its player or vehicle since, the newest of each kind
    std::vector<SSync> aSyncs;
};
static std::deque<SCall> s_aCalls;
// since something was last read or run, and since the first one is the first
static uint32 s_nIdleMs, s_nWaitedMs;
static uint32 s_nReads;

static bool IsOneOf(int nId, std::initializer_list<const char*> aIds)
{
    for (const char* pId : aIds)
        if ((uint8)*pId == nId)
            return true;
    return false;
}

// the player's, vehicle's or object's id most calls begin with
static uint16 GetFirstId(const uint8* pData, size_t nBytes)
{
    uint16 nId = NO_ID;
    if (nBytes >= sizeof(nId))
        memcpy(&nId, pData, sizeof(nId));
    return nId;
}

// a call that waits and makes this player or vehicle
static bool Makes(const SCall& call, uint16 nPlayer, uint16 nVehicle)
{
    const uint16 nId = GetFirstId(call.aData.data(), call.aData.size() - 1);
    if (nId == NO_ID)
        return false;
    return (nId == nPlayer && IsOneOf(call.nId, {&RPC_ScrServerJoin, &RPC_ScrWorldPlayerAdd})) || (nId == nVehicle && IsOneOf(call.nId, {&RPC_ScrWorldVehicleAdd}));
}

static void AddModel(std::vector<int32>& aModels, int32 nModel)
{
    if (nModel >= 0 && nModel < NUM_MODEL_INFOS && CModelInfo::GetModelInfo(nModel))
        aModels.push_back(nModel);
}

static void AddPedModel(std::vector<int32>& aModels, int32 nModel)
{
    if (IsValidPedModel(nModel))
        aModels.push_back(nModel);
}

// the txd of a material in ScrCreateObject and ScrSetObjectMaterial, read as they do (ScriptRPC.cpp)
static void AddMaterialTxd(std::vector<int32>& aModels, RakNet::BitStream& bs)
{
    uint8 nType = 0, nIndex, nLength = 0;
    char aText[2049] = {0};
    if (!bs.Read(nType) || !bs.Read(nIndex))
        return;
    if (nType == 2)
    {
        // a text needs none, the next material is after it
        bs.IgnoreBits(8);
        bs.Read(nLength);
        bs.IgnoreBits(nLength * 8 + 8 + 8 + 32 + 32 + 8);
        StringCompressor::Instance()->DecodeString(aText, 2048, &bs);
        return;
    }
    uint16 nModel = 0;
    bs.Read(nModel);
    bs.Read(nLength);
    if (nType != 1 || !bs.Read(aText, nLength))
        return;
    aText[nLength] = 0;
    bs.Read(nLength);
    bs.IgnoreBits(nLength * 8 + 32);
    if (nModel == 0 || nModel >= NUM_MODEL_INFOS || !CModelInfo::GetModelInfo(nModel))
        return;
    const int32 nSlot = CTxdStore::FindTxdSlot(aText);
    if (nSlot >= 0 && !CTxdStore::GetTxd(nSlot) && CStreaming::IsObjectInCdImage(nSlot + RESOURCE_ID_TXD))
        aModels.push_back(nSlot + RESOURCE_ID_TXD);
}

static void AddMaterialTxds(std::vector<int32>& aModels, int nId, const RPCParameters* pParams)
{
    RakNet::BitStream bs(pParams->input, (unsigned int)BITS_TO_BYTES(pParams->numberOfBitsOfData), false);
    uint8 nMaterials = 1;
    // the object's id
    bs.IgnoreBits(16);
    if (nId == (uint8)RPC_ScrCreateObject)
    {
        uint16 nVehicle = NO_ID, nObject = NO_ID;
        // the model, the place, the turn, the draw distance and the camera's collision
        bs.IgnoreBits(32 + 6 * 32 + 32 + 8);
        bs.Read(nVehicle);
        bs.Read(nObject);
        if (nVehicle != NO_ID || nObject != NO_ID)
            bs.IgnoreBits(6 * 32 + 8);
        nMaterials = 0;
        bs.Read(nMaterials);
    }
    for (uint8 i = 0; i < nMaterials && bs.GetNumberOfUnreadBits() > 0; i++)
        AddMaterialTxd(aModels, bs);
}

static void AddAnimations(std::vector<int32>& aModels, const RPCParameters* pParams)
{
    RakNet::BitStream bs(pParams->input, (unsigned int)BITS_TO_BYTES(pParams->numberOfBitsOfData), false);
    uint8 nLength = 0;
    char aLibrary[256] = {0};
    bs.IgnoreBits(16);
    if (!bs.Read(nLength) || !bs.Read(aLibrary, nLength) || !StrICmp(aLibrary, "SEX"))
        return;
    const int32 nBlock = CAnimManager::GetAnimationBlockIndex(aLibrary);
    if (nBlock >= 0 && !CAnimManager::GetAnimationBlock(nBlock)->m_loaded && CStreaming::IsObjectInCdImage(nBlock + RESOURCE_ID_IFP))
        aModels.push_back(nBlock + RESOURCE_ID_IFP);
}

// a call for a player with no ped does nothing
static bool HasPed(uint16 nPlayer)
{
    CPlayerPool* pPool = pNetGame ? pNetGame->GetPlayerPool() : nullptr;
    if (pPool && (nPlayer == pPool->GetLocalPlayerID() || pPool->GetRemotePlayerPed(nPlayer)))
        return true;
    for (const SCall& call : s_aCalls)
        if (Makes(call, nPlayer, NO_ID))
            return true;
    return false;
}

// the models, txds and animations its handler would load
static std::vector<int32> GetModels(int nId, const RPCParameters* pParams)
{
    // where in a call its model's number is, in bits
    static const struct
    {
        const char* pId;
        int32 nModelBit;
    } s_aModelCalls[] = {
        {&RPC_ScrWorldVehicleAdd, 16}, {&RPC_ScrWorldPlayerAdd, 24},          {&RPC_ScrCreateObject, 16}, {&RPC_ScrCreateActor, 16}, {&RPC_ScrCreatePickup, 32},
        {&RPC_ScrSetPlayerSkin, 32},   {&RPC_ScrSetPlayerAttachedObject, 49},
    };
    std::vector<int32> aModels;
    for (const auto& call : s_aModelCalls)
    {
        if ((uint8)*call.pId != nId)
            continue;
        const size_t nBytes = BITS_TO_BYTES(pParams->numberOfBitsOfData);
        RakNet::BitStream bs(pParams->input, (unsigned int)nBytes, false);
        bs.SetWriteOffset(pParams->numberOfBitsOfData);
        bs.IgnoreBits(call.nModelBit);
        int32 nModel = -1;
        if (!bs.Read(nModel))
            break;
        if (call.pId == &RPC_ScrWorldVehicleAdd)
        {
            if (!IsValidVehicleModel(nModel))
                break;
            aModels.push_back(nModel);
            // the freight's and the streak's carriages
            if (nModel == 537 || nModel == 538)
                AddModel(aModels, nModel == 537 ? 569 : 570);
            if (nBytes < sizeof(NEW_VEHICLE))
                break;
            NEW_VEHICLE vehicle;
            memcpy((void*)&vehicle, pParams->input, sizeof(vehicle));
            for (uint8 nMod : vehicle.byteModSlots)
            {
                if (!nMod)
                    continue;
                AddModel(aModels, nMod + 999);
                AddModel(aModels, CVehicleModelInfo::GetLinkedUpgradeList().FindOtherUpgrade(nMod + 999));
            }
        }
        else if (call.pId == &RPC_ScrWorldPlayerAdd || call.pId == &RPC_ScrCreateActor)
            AddPedModel(aModels, nModel);
        else if (call.pId == &RPC_ScrSetPlayerSkin)
        {
            if (HasPed(GetFirstId(pParams->input, nBytes)))
                AddPedModel(aModels, nModel);
        }
        else if (call.pId != &RPC_ScrSetPlayerAttachedObject || HasPed(GetFirstId(pParams->input, nBytes)))
            AddModel(aModels, nModel);
        break;
    }
    if (nId == (uint8)RPC_ScrCreateObject || nId == (uint8)RPC_ScrSetObjectMaterial)
        AddMaterialTxds(aModels, nId, pParams);
    else if (nId == (uint8)RPC_ScrGivePlayerWeapon)
    {
        int32 nWeapon;
        memcpy(&nWeapon, pParams->input, sizeof(nWeapon));
        AddModel(aModels, GetWeaponModel(nWeapon));
    }
    else if (nId == (uint8)RPC_ScrApplyAnimation && HasPed(GetFirstId(pParams->input, BITS_TO_BYTES(pParams->numberOfBitsOfData))))
        AddAnimations(aModels, pParams);
    return aModels;
}

static bool AreComing(const std::vector<int32>& aModels)
{
    for (int32 nModel : aModels)
        if (CStreaming::IsModelComing(nModel))
            return true;
    return false;
}

// the chat, dialogs, text draws and game texts touch nothing in the world, they needn't wait for it. true if nothing that
// waits would clear, restart or come before what this one shows
static bool CanPass(int nId, const RPCParameters* pParams)
{
    static const std::initializer_list<const char*> s_aPassing = {
        &RPC_ScrClientMessage, &RPC_Chat, &RPC_ScrShowDialog, &RPC_ScrDisplayGametext, &RPC_ScrShowTextDraw, &RPC_ScrHideTextDrawForPlayer, &RPC_ScrTextDrawSetString,
    };
    if (!IsOneOf(nId, s_aPassing))
        return false;
    const size_t nBytes = BITS_TO_BYTES(pParams->numberOfBitsOfData);
    if (nId == (uint8)RPC_ScrShowTextDraw)
    {
        // one with a model loads all that's asked for at once
        static const uint8 STYLE_MODEL = 5;
        const size_t nStyle = sizeof(uint16) + offsetof(TEXT_DRAW_TRANSMIT, byteStyle);
        if (nBytes <= nStyle || pParams->input[nStyle] == STYLE_MODEL)
            return false;
    }
    const uint16 nPlayer = nId == (uint8)RPC_Chat ? GetFirstId(pParams->input, nBytes) : NO_ID;
    for (const SCall& call : s_aCalls)
    {
        // their own order stays
        if (IsOneOf(call.nId, s_aPassing))
            return false;
        // a restart, and what closes or opens the other windows
        if (IsOneOf(call.nId, {&RPC_ScrGamemodeRestart, &RPC_ScrInitGame, &RPC_ConnectionRejected, &RPC_ClickTextDraw, &RPC_EnterEditObject, &RPC_ScrCancelEdit,
                               &RPC_EditAttachedObject, &RPC_EditObject}))
            return false;
        // the name and the colour of who speaks
        if (nPlayer != NO_ID && GetFirstId(call.aData.data(), call.aData.size() - 1) == nPlayer &&
            IsOneOf(call.nId, {&RPC_ScrServerJoin, &RPC_ScrServerQuit, &RPC_ScrSetPlayerName, &RPC_ScrSetPlayerColor, &RPC_ScrWorldPlayerAdd}))
            return false;
    }
    return true;
}

static void Run(int nId, RPCParameters* pParams, bool bModels)
{
    const uint64 nStart = SDL_GetTicksNS();
    RakHookRunIncomingRpc(nId, pParams);
    if (bModels)
        CStreaming::AddFrameTime(SDL_GetTicksNS() - nStart);
}

static void RunFirst()
{
    // it may add to them or clear them
    SCall call = std::move(s_aCalls.front());
    s_aCalls.pop_front();
    call.params.input = call.aData.data();
    Run(call.nId, &call.params, !call.aModels.empty());
    s_nIdleMs = s_nWaitedMs = 0;
    for (SSync& sync : call.aSyncs)
    {
        Packet packet;
        memset((void*)&packet, 0, sizeof(packet));
        packet.data = sync.aData.data();
        packet.length = (unsigned int)sync.aData.size();
        packet.bitSize = packet.length * 8;
        if (pNetGame)
            pNetGame->ProcessSync(&packet);
    }
}

static uint64 GetMoreNs(const SCall& call)
{
    const uint32 nAge = TickCount() - call.nCame;
    return nAge > LATE_MS ? std::min((nAge - LATE_MS) * MORE_NS_PER_MS, MOST_MORE_NS) : 0;
}

// true if something was read since the last time, here or in the streaming's own turn
static bool HasRead()
{
    const uint32 nReads = CStreaming::GetNumReads();
    if (nReads == s_nReads)
        return false;
    s_nReads = nReads;
    s_nIdleMs = 0;
    return true;
}

void CRpcQueue::Add(int nId, RPCParameters* pParams)
{
    std::vector<int32> aModels = GetModels(nId, pParams);
    for (int32 nModel : aModels)
        if (!CStreaming::HasModelLoaded(nModel)) // as their handlers ask for them, a txd is kept by who uses it
            CStreaming::RequestModel(nModel, nModel >= RESOURCE_ID_TXD && nModel < RESOURCE_ID_COL ? STRFLAG_FORCE_LOAD : STRFLAG_MISSION_REQUIRED | STRFLAG_FORCE_LOAD);
    if (s_aCalls.empty() ? !AreComing(aModels) && (aModels.empty() || CStreaming::HasFrameTime()) : CanPass(nId, pParams))
    {
        Run(nId, pParams, !aModels.empty());
        return;
    }
    if (s_aCalls.empty())
        s_nIdleMs = s_nWaitedMs = 0;
    const uint8* pData = pParams->input;
    // the handlers read a byte past the end
    std::vector<uint8> aData(BITS_TO_BYTES(pParams->numberOfBitsOfData) + 1);
    if (pData)
        memcpy(aData.data(), pData, aData.size() - 1);
    s_aCalls.push_back({nId, std::move(aData), *pParams, std::move(aModels), TickCount(), {}});
}

bool CRpcQueue::KeepSync(const Packet* pPacket)
{
    if (s_aCalls.empty())
        return false;
    const uint8* pData = pPacket->data;
    size_t nBytes = pPacket->length;
    if (nBytes > 5 && pData[0] == ID_NET_TIMESTAMP)
    {
        pData += 5;
        nBytes -= 5;
    }
    if (nBytes < 5)
        return false;
    SSync sync = {pData[0], GetFirstId(pData + 1, 2), NO_ID, {}};
    switch (sync.nPacket)
    {
        case ID_NET_UNOCCUPIED_SYNC:
        case ID_NET_TRAILER_SYNC:
            sync.nVehicle = GetFirstId(pData + 3, 2);
            break;
        case ID_NET_PLAYER_SYNC:
        case ID_NET_VEHICLE_SYNC:
        case ID_NET_PASSENGER_SYNC:
        case ID_NET_AIM_SYNC:
            break;
        default:
            return false;
    }
    auto call = std::find_if(s_aCalls.rbegin(), s_aCalls.rend(), [&](const SCall& c) { return Makes(c, sync.nPlayer, sync.nVehicle); });
    if (call == s_aCalls.rend())
        return false;
    auto& aSyncs = call->aSyncs;
    aSyncs.erase(
        std::remove_if(aSyncs.begin(), aSyncs.end(), [&](const SSync& s) { return s.nPacket == sync.nPacket && s.nPlayer == sync.nPlayer && s.nVehicle == sync.nVehicle; }),
        aSyncs.end());
    sync.aData.assign(pPacket->data, pPacket->data + pPacket->length);
    aSyncs.push_back(std::move(sync));
    return true;
}

void CRpcQueue::Process()
{
    ZoneScopedN("CRpcQueue::Process");
    static uint32 s_nLastTime;
    const uint32 nPassed = std::min(TickCount() - s_nLastTime, MOST_FRAME_MS);
    s_nLastTime = TickCount();
    s_nIdleMs += nPassed;
    s_nWaitedMs += nPassed;
    HasRead();
    // the channels take turns, two with nothing read and there's nothing
    int32 nNothingRead = 0;
    while (!s_aCalls.empty())
    {
        const SCall& call = s_aCalls.front();
        if (s_nIdleMs < MOST_IDLE_MS && s_nWaitedMs < MOST_WAIT_MS && AreComing(call.aModels))
        {
            if (nNothingRead == 2 || !CStreaming::HasFrameTime())
                return;
            CStreaming::LoadRequestedModels();
            nNothingRead = HasRead() ? 0 : nNothingRead + 1;
            continue;
        }
        if (!call.aModels.empty() && !CStreaming::HasFrameTime(GetMoreNs(call)))
            return;
        RunFirst();
    }
}

void CRpcQueue::Flush()
{
    while (!s_aCalls.empty())
        RunFirst();
}

void CRpcQueue::Clear()
{
    s_aCalls.clear();
}

bool CRpcQueue::IsEmpty()
{
    return s_aCalls.empty();
}
