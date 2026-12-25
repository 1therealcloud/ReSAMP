#include "CollisionGrid.h"

#include "../Core/Templates/PtrList.h"
#include "../Peds/Ped.h"
#include "../Peds/PlayerPed.h"
#include "../Vehicles/Vehicle.h"
#include "../World/EntryInfoNode.h"
#include "../World/Pools.h"
#include "CollisionCrowd.h"

#include <tracy/Tracy.hpp>
#include <unordered_map>

#include <vector>

bool CCollisionGrid::ms_bActive;

struct CGridEntry
{
    // in aSpheres, -1 when it's in no sector
    int32 nPlace;
    uint32 nFoundStamp;
};

struct CGridSphere
{
    CVector centre;
    float radius;
};

// the bound spheres of those there are, in a row: going through all of them is quicker than gathering an entity from
// each of the cells it lies in
struct CGrid
{
    std::vector<CGridSphere> aSpheres;
    // the pool's index of each
    std::vector<int32> aIndices;
    CGridEntry* pEntries;
    bool bVehicles;

    CPhysical* GetSlot(int32 index) const
    {
        if (bVehicles)
            return CPools::GetVehiclePool().GetSlot(index);
        return CPools::GetPedPool().GetSlot(index);
    }

    int32 GetIndex(CPhysical* pPhysical) const
    {
        if (bVehicles)
            return CPools::GetVehiclePool().GetJustIndex((CVehicle*)pPhysical);
        return CPools::GetPedPool().GetJustIndex((CPed*)pPhysical);
    }

    int32 GetSize() const
    {
        return bVehicles ? CPools::GetVehiclePool().GetSize() : CPools::GetPedPool().GetSize();
    }
};

static CGridEntry gaPedEntries[NUM_PEDS];
static CGridEntry gaVehicleEntries[NUM_VEHICLES];
static CGrid gPedGrid = {{}, {}, gaPedEntries, false};
static CGrid gVehicleGrid = {{}, {}, gaVehicleEntries, true};
static uint32 gnFoundStamp;

// the peds and vehicles with an m_pNOCollisionVehicle when the passes began: the passes only clear theirs
static std::vector<CPhysical*> gaNoCollisionPhysicals;

struct CSectorBound
{
    CVector centre;
    float radius;
    CEntity* pEntity;
};

struct CSectorBounds
{
    // the frame they're of, 0 when the list changed
    uint32 nFrame;
    uint32 nChanges;
    std::vector<CSectorBound> aBounds;
};

static const size_t MAX_SECTORS_KEPT = 256;
static std::unordered_map<CPtrList*, CSectorBounds> gaSectorBounds;
static uint32 gnFrame;

// GetIsTouching has the last word, the searches only have to never leave out one it takes
static constexpr float NEAR_SLACK = 0.05f;

static void AddEntity(CGrid& grid, CPhysical* pPhysical, int32 index)
{
    CGridSphere sphere;
    pPhysical->GetBoundSphere(sphere.centre, sphere.radius);

    grid.pEntries[index].nPlace = (int32)grid.aSpheres.size();
    grid.aSpheres.push_back(sphere);
    grid.aIndices.push_back(index);
}

// the last one takes its place
static void RemoveEntity(CGrid& grid, int32 index)
{
    int32 nPlace = grid.pEntries[index].nPlace;
    if (nPlace < 0)
        return;

    grid.aSpheres[nPlace] = grid.aSpheres.back();
    grid.aIndices[nPlace] = grid.aIndices.back();
    grid.pEntries[grid.aIndices[nPlace]].nPlace = nPlace;
    grid.aSpheres.pop_back();
    grid.aIndices.pop_back();
    grid.pEntries[index].nPlace = -1;
}

static void BeginGrid(CGrid& grid)
{
    int32 nSize = grid.GetSize();
    for (int32 i = 0; i < nSize; i++)
    {
        CPhysical* pPhysical = grid.GetSlot(i);
        grid.pEntries[i].nPlace = -1;
        if (!pPhysical)
            continue;
        if (pPhysical->m_listEntryInfo.GetHeadPtr())
            AddEntity(grid, pPhysical, i);
        if (pPhysical->m_pNOCollisionVehicle)
            gaNoCollisionPhysicals.push_back(pPhysical);
    }
}

static void EndGrid(CGrid& grid)
{
    grid.aSpheres.clear();
    grid.aIndices.clear();
}

void CCollisionGrid::Begin()
{
    ZoneScopedN("CCollisionGrid::Begin");
    BeginGrid(gPedGrid);
    BeginGrid(gVehicleGrid);
    if (gaSectorBounds.size() > MAX_SECTORS_KEPT)
        gaSectorBounds.clear();
    if (++gnFrame == 0)
        gnFrame = 1;
    ms_bActive = true;
}

void CCollisionGrid::End()
{
    ZoneScopedN("CCollisionGrid::End");
    EndGrid(gPedGrid);
    EndGrid(gVehicleGrid);
    gaNoCollisionPhysicals.clear();
    ms_bActive = false;
}

void CCollisionGrid::Update(CEntity* pEntity)
{
    if (!ms_bActive || !(pEntity->GetIsTypePed() || pEntity->GetIsTypeVehicle()))
        return;

    CGrid& grid = pEntity->GetIsTypeVehicle() ? gVehicleGrid : gPedGrid;
    CPhysical* pPhysical = (CPhysical*)pEntity;
    int32 index = grid.GetIndex(pPhysical);
    RemoveEntity(grid, index);
    if (pPhysical->m_listEntryInfo.GetHeadPtr())
        AddEntity(grid, pPhysical, index);
}

void CCollisionGrid::ObjectChanged(CPhysical* pObject)
{
    // Begin makes them all again
    if (!ms_bActive)
        return;

    for (CEntryInfoNode* pNode = pObject->m_listEntryInfo.GetHeadPtr(); pNode; pNode = pNode->GetNextPtr())
    {
        CSectorBounds& sector = gaSectorBounds[pNode->GetListPtr()];
        sector.nFrame = 0;
        sector.nChanges++;
    }
}

const uint32& CCollisionGrid::GetChangeCount(CPtrList* pList)
{
    return gaSectorBounds[pList].nChanges;
}

static bool IsInList(CPhysical* pPhysical, CPtrListDoubleLink* pList)
{
    for (CEntryInfoNode* pNode = pPhysical->m_listEntryInfo.GetHeadPtr(); pNode; pNode = pNode->GetNextPtr())
    {
        if (pNode->GetListPtr() == pList)
            return true;
    }
    return false;
}

static void AddFound(CGrid& grid, CPhysical* pThis, CPhysical* pPhysical, int32 index, CPtrListDoubleLink* pList, CEntity** apFound, int32& nFound, int32 nMaxFound)
{
    CGridEntry& entry = grid.pEntries[index];
    if (entry.nFoundStamp == gnFoundStamp)
        return;
    entry.nFoundStamp = gnFoundStamp;

    if (pPhysical == pThis || nFound == nMaxFound || !IsInList(pPhysical, pList))
        return;

    // latest added first, as the list has them
    int32 j = nFound++;
    while (j > 0 && ((CPhysical*)apFound[j - 1])->m_nSectorListStamp < pPhysical->m_nSectorListStamp)
    {
        apFound[j] = apFound[j - 1];
        j--;
    }
    apFound[j] = pPhysical;
}

int32 CCollisionGrid::FindInList(CPhysical* pThis, const CVector& centre, float radius, CPtrListDoubleLink* pList, bool bVehicles, CEntity** apFound, int32 nMaxFound)
{
    CGrid& grid = bVehicles ? gVehicleGrid : gPedGrid;
    int32 nFound = 0;

    if (++gnFoundStamp == 0)
    {
        for (int32 i = 0; i < NUM_PEDS; i++)
            gaPedEntries[i].nFoundStamp = 0;
        for (int32 i = 0; i < NUM_VEHICLES; i++)
            gaVehicleEntries[i].nFoundStamp = 0;
        gnFoundStamp = 1;
    }

    // the crowd has solved its own contacts
    bool bCrowd = !bVehicles && CCollisionCrowd::IsIn(pThis);
    for (size_t i = 0; i < grid.aSpheres.size(); i++)
    {
        const CGridSphere& sphere = grid.aSpheres[i];
        float reach = sphere.radius + radius + NEAR_SLACK;
        if ((sphere.centre - centre).MagnitudeSqr() > reach * reach)
            continue;
        if (bCrowd && CCollisionCrowd::IsIn(grid.GetSlot(grid.aIndices[i])))
            continue;

        AddFound(grid, pThis, grid.GetSlot(grid.aIndices[i]), grid.aIndices[i], pList, apFound, nFound, nMaxFound);
    }

    CEntity* pNoCollision = pThis->m_pNOCollisionVehicle;
    if (pNoCollision && pNoCollision->GetIsTypeVehicle() == bVehicles && (pNoCollision->GetIsTypePed() || pNoCollision->GetIsTypeVehicle()))
        AddFound(grid, pThis, (CPhysical*)pNoCollision, grid.GetIndex((CPhysical*)pNoCollision), pList, apFound, nFound, nMaxFound);

    for (size_t i = 0; i < gaNoCollisionPhysicals.size(); i++)
    {
        CPhysical* pPhysical = gaNoCollisionPhysicals[i];
        if (pPhysical->m_pNOCollisionVehicle == pThis && pPhysical->GetIsTypeVehicle() == bVehicles)
            AddFound(grid, pThis, pPhysical, grid.GetIndex(pPhysical), pList, apFound, nFound, nMaxFound);
    }

    return nFound;
}

static void CollectBounds(CPtrList* pList, std::vector<CSectorBound>& aBounds)
{
    aBounds.clear();
    for (CPtrNode* pNode = pList->GetHeadPtr(); pNode; pNode = pNode->GetNextPtr())
    {
        CSectorBound bound;
        bound.pEntity = (CEntity*)pNode->GetPtr();
        bound.pEntity->GetBoundSphere(bound.centre, bound.radius);
        // found from anywhere, the walk lets the tie go when the two don't touch
        if (bound.pEntity->GetIsPhysical() && ((CPhysical*)bound.pEntity)->m_pNOCollisionVehicle)
            bound.radius = 1.0e9f;
        aBounds.push_back(bound);
    }
}

int32 CCollisionGrid::FindNearInSector(CPhysical* pThis, const CVector& centre, float radius, CPtrList* pList, CEntity** apFound, int32 nMaxFound)
{
    if (!pList->GetHeadPtr())
        return 0;

    CSectorBounds& sector = gaSectorBounds[pList];
    if (sector.nFrame != gnFrame)
    {
        CollectBounds(pList, sector.aBounds);
        sector.nFrame = gnFrame;
    }

    int32 nFound = 0;
    for (const CSectorBound& bound : sector.aBounds)
    {
        float reach = bound.radius + radius + NEAR_SLACK;
        if ((bound.centre - centre).MagnitudeSqr() > reach * reach && bound.pEntity != pThis->m_pNOCollisionVehicle)
            continue;
        if (nFound == nMaxFound)
            return -1;
        apFound[nFound++] = bound.pEntity;
    }
    return nFound;
}
