#include "RpcQueue.h"

#include "../Core/Timer.h"
#include "../ModelInfo/ModelInfo.h"
#include "../ModelInfo/VehicleModelInfo.h"
#include "../World/Streaming/Streaming.h"
#include "Pools/VehiclePool.h"
#include "RPCIDs.h"
#include "RakHook.h"

#include <SDL3/SDL_timer.h>
#include <deque>
#include <tracy/Tracy.hpp>

#include <vector>

// what the calls for the world and their models may take of a frame, the rest is the next one's
static const uint64 MOST_NS = 2000000;
// nothing has come for that long: the first one loads its models itself then, as sa-mp does
static const uint32 MOST_WAIT_MS = 1000;

struct SCall
{
    int nId;
    std::vector<uint8> aData;
    RPCParameters params;
    std::vector<int32> aModels;
};
static std::deque<SCall> s_aCalls;
static uint64 s_nSpentNs;
// when something was last read for them or run
static uint32 s_nLastCame;

// where in a call its model's number is, in bits
static const struct
{
    const char* pId;
    int32 nModelBit;
} s_aModelCalls[] = {
    {&RPC_ScrWorldVehicleAdd, 16}, {&RPC_ScrWorldPlayerAdd, 24},          {&RPC_ScrCreateObject, 16}, {&RPC_ScrCreateActor, 16}, {&RPC_ScrCreatePickup, 32},
    {&RPC_ScrSetPlayerSkin, 32},   {&RPC_ScrSetPlayerAttachedObject, 49},
};

static void AddModel(std::vector<int32>& aModels, int32 nModel)
{
    if (nModel >= 0 && nModel < NUM_MODEL_INFOS && CModelInfo::GetModelInfo(nModel))
        aModels.push_back(nModel);
}

static std::vector<int32> GetModels(int nId, const RPCParameters* pParams)
{
    std::vector<int32> aModels;
    for (const auto& call : s_aModelCalls)
    {
        if ((uint8)*call.pId != nId)
            continue;
        RakNet::BitStream bs(pParams->input, BITS_TO_BYTES(pParams->numberOfBitsOfData), false);
        bs.SetWriteOffset(pParams->numberOfBitsOfData);
        bs.IgnoreBits(call.nModelBit);
        int32 nModel = -1;
        if (bs.Read(nModel))
            AddModel(aModels, nModel);
        if (call.pId == &RPC_ScrWorldVehicleAdd && pParams->numberOfBitsOfData >= sizeof(NEW_VEHICLE) * 8)
        {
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
    }
    return aModels;
}

static bool AreComing(const std::vector<int32>& aModels)
{
    for (int32 nModel : aModels)
        if (CStreaming::IsModelComing(nModel))
            return true;
    return false;
}

static void Run(int nId, RPCParameters* pParams, bool bModels)
{
    const uint64 nStart = SDL_GetTicksNS();
    RakHookRunIncomingRpc(nId, pParams);
    if (bModels)
        s_nSpentNs += SDL_GetTicksNS() - nStart;
}

static void RunFirst()
{
    // it may add to them or clear them
    SCall call = std::move(s_aCalls.front());
    s_aCalls.pop_front();
    call.params.input = call.aData.data();
    Run(call.nId, &call.params, !call.aModels.empty());
    s_nLastCame = TickCount();
}

void CRpcQueue::Add(int nId, RPCParameters* pParams)
{
    std::vector<int32> aModels = GetModels(nId, pParams);
    for (int32 nModel : aModels)
        if (!CStreaming::HasModelLoaded(nModel)) // as LoadModel asks for them
            CStreaming::RequestModel(nModel, STRFLAG_MISSION_REQUIRED | STRFLAG_FORCE_LOAD);
    if (s_aCalls.empty() && !AreComing(aModels) && (aModels.empty() || s_nSpentNs < MOST_NS))
    {
        Run(nId, pParams, !aModels.empty());
        return;
    }
    if (s_aCalls.empty())
        s_nLastCame = TickCount();
    const uint8* pData = pParams->input;
    // the handlers read a byte past the end
    std::vector<uint8> aData(BITS_TO_BYTES(pParams->numberOfBitsOfData) + 1);
    if (pData)
        memcpy(aData.data(), pData, aData.size() - 1);
    s_aCalls.push_back({nId, std::move(aData), *pParams, std::move(aModels)});
}

void CRpcQueue::Process()
{
    ZoneScopedN("CRpcQueue::Process");
    s_nSpentNs = 0;
    // the channels take turns, two with nothing read and there's nothing
    int32 nNothingRead = 0;
    while (!s_aCalls.empty())
    {
        const SCall& call = s_aCalls.front();
        if (!call.aModels.empty() && s_nSpentNs >= MOST_NS)
            return;
        if (AreComing(call.aModels) && TickCount() - s_nLastCame < MOST_WAIT_MS)
        {
            // the streaming takes one read a frame, that's too slow for them
            if (nNothingRead == 2)
                return;
            const uint64 nStart = SDL_GetTicksNS();
            if (CStreaming::LoadRequestedModels())
            {
                nNothingRead = 0;
                s_nLastCame = TickCount();
            }
            else
                nNothingRead++;
            s_nSpentNs += SDL_GetTicksNS() - nStart;
            continue;
        }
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
