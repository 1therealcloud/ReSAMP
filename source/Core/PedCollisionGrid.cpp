#include "PedCollisionGrid.h"

#include "../Peds/Ped.h"
#include "../Peds/PlayerPed.h"
#include "EntryInfoNode.h"
#include "Pools.h"
#include "PtrList.h"

#include <vector>

// cells of 4 metres, a ped is in every cell its bound sphere's square overlaps. Cells share buckets by a hash, a
// bucket only gives candidates and each is checked against the list it has to be in
#define PEDGRID_CELL_SIZE 4.0f
#define PEDGRID_NUM_BUCKETS 4096

bool CPedCollisionGrid::ms_bActive;

static std::vector<int16> gaBuckets[PEDGRID_NUM_BUCKETS];
static std::vector<int16> gaUsedBuckets;

struct CPedGridEntry
{
    bool bInGrid;
    int32 nLeft, nBottom, nRight, nTop;
    uint32 nFoundStamp;
};
static CPedGridEntry gaEntries[NUM_PEDS];
static uint32 gnFoundStamp;

static int32 CellFromCoord(float f)
{
    return (int32)CMaths::Floor(f / PEDGRID_CELL_SIZE);
}

static std::vector<int16>& GetBucket(int32 x, int32 y)
{
    uint32 hash = ((uint32)x * 73856093u) ^ ((uint32)y * 19349663u);
    return gaBuckets[hash & (PEDGRID_NUM_BUCKETS - 1)];
}

static void AddPed(CPed* pPed, int32 index)
{
    CVector centre;
    pPed->GetBoundCentre(centre);
    float radius = pPed->GetBoundRadius();

    CPedGridEntry& entry = gaEntries[index];
    entry.bInGrid = true;
    entry.nLeft = CellFromCoord(centre.x - radius);
    entry.nRight = CellFromCoord(centre.x + radius);
    entry.nBottom = CellFromCoord(centre.y - radius);
    entry.nTop = CellFromCoord(centre.y + radius);

    for (int32 y = entry.nBottom; y <= entry.nTop; y++)
    {
        for (int32 x = entry.nLeft; x <= entry.nRight; x++)
        {
            std::vector<int16>& bucket = GetBucket(x, y);
            if (bucket.empty())
                gaUsedBuckets.push_back((int16)(&bucket - gaBuckets));
            bucket.push_back((int16)index);
        }
    }
}

static void RemovePed(int32 index)
{
    CPedGridEntry& entry = gaEntries[index];
    if (!entry.bInGrid)
        return;
    entry.bInGrid = false;

    for (int32 y = entry.nBottom; y <= entry.nTop; y++)
    {
        for (int32 x = entry.nLeft; x <= entry.nRight; x++)
        {
            // a ped overlapping two cells of one bucket is in it twice, each cell takes one out
            std::vector<int16>& bucket = GetBucket(x, y);
            for (size_t i = 0; i < bucket.size(); i++)
            {
                if (bucket[i] == index)
                {
                    bucket[i] = bucket.back();
                    bucket.pop_back();
                    break;
                }
            }
        }
    }
}

void CPedCollisionGrid::Begin()
{
    ms_bActive = false;

    CPedPool& pool = CPools::GetPedPool();
    int32 nSize = pool.GetSize();

    // a ped's m_pNOCollisionVehicle pointing at a ped is let go by the walk when the two don't touch
    // (ProcessCollisionSectorList), which needs the whole list: those frames keep the walk
    for (int32 i = 0; i < nSize; i++)
    {
        CPed* pPed = pool.GetSlot(i);
        if (pPed && pPed->m_pNOCollisionVehicle && pPed->m_pNOCollisionVehicle->GetIsTypePed())
            return;
    }

    for (int32 i = 0; i < nSize; i++)
    {
        CPed* pPed = pool.GetSlot(i);
        gaEntries[i].bInGrid = false;
        if (pPed && pPed->m_listEntryInfo.GetHeadPtr())
            AddPed(pPed, i);
    }

    ms_bActive = true;
}

void CPedCollisionGrid::End()
{
    for (size_t i = 0; i < gaUsedBuckets.size(); i++)
        gaBuckets[gaUsedBuckets[i]].clear();
    gaUsedBuckets.clear();
    ms_bActive = false;
}

void CPedCollisionGrid::Update(CEntity* pEntity)
{
    if (!ms_bActive || !pEntity->GetIsTypePed())
        return;

    CPed* pPed = (CPed*)pEntity;
    int32 index = CPools::GetPedPool().GetJustIndex(pPed);
    RemovePed(index);
    if (pPed->m_listEntryInfo.GetHeadPtr())
        AddPed(pPed, index);
}

static bool IsInList(CPed* pPed, CPtrListDoubleLink* pList)
{
    for (CEntryInfoNode* pNode = pPed->m_listEntryInfo.GetHeadPtr(); pNode; pNode = pNode->GetNextPtr())
    {
        if (pNode->GetListPtr() == pList)
            return true;
    }
    return false;
}

int32 CPedCollisionGrid::FindPedsInList(CPhysical* pThis, const CVector& centre, float radius, CPtrListDoubleLink* pList, CPed** apPeds, int32 nMaxPeds)
{
    CPedPool& pool = CPools::GetPedPool();
    int32 nPeds = 0;

    if (++gnFoundStamp == 0)
    {
        for (int32 i = 0; i < NUM_PEDS; i++)
            gaEntries[i].nFoundStamp = 0;
        gnFoundStamp = 1;
    }

    int32 nLeft = CellFromCoord(centre.x - radius);
    int32 nRight = CellFromCoord(centre.x + radius);
    int32 nBottom = CellFromCoord(centre.y - radius);
    int32 nTop = CellFromCoord(centre.y + radius);

    for (int32 y = nBottom; y <= nTop; y++)
    {
        for (int32 x = nLeft; x <= nRight; x++)
        {
            std::vector<int16>& bucket = GetBucket(x, y);
            for (size_t i = 0; i < bucket.size(); i++)
            {
                int32 index = bucket[i];
                CPedGridEntry& entry = gaEntries[index];

                // a bucket holds other cells too
                if (x < entry.nLeft || x > entry.nRight || y < entry.nBottom || y > entry.nTop)
                    continue;

                if (entry.nFoundStamp == gnFoundStamp)
                    continue;
                entry.nFoundStamp = gnFoundStamp;

                CPed* pPed = pool.GetSlot(index);
                if (pPed == pThis || !IsInList(pPed, pList) || nPeds == nMaxPeds)
                    continue;

                // latest added first, as the list has them
                int32 j = nPeds++;
                while (j > 0 && apPeds[j - 1]->m_nSectorListStamp < pPed->m_nSectorListStamp)
                {
                    apPeds[j] = apPeds[j - 1];
                    j--;
                }
                apPeds[j] = pPed;
            }
        }
    }

    return nPeds;
}
