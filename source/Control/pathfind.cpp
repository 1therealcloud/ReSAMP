#include "pathfind.h"

#include "../Collision/Collision.h"
#include "../Core/General.h"
#include "../Core/Pools.h"
#include "../Core/Timer.h"
#include "../Core/World.h"
#include "../Core/player.h"
#include "../ModelInfo/VehicleModelInfo.h"
#include "../Renderer/Streaming.h"
#include "../RwStuff/MemoryMgr.h"
#include "../Vehicles/Vehicle.h"

#include <stdio.h>
#include <string.h>
#include "../Core/Arch64Serialize.h"
#include <tracy/Tracy.hpp>

// CPathNode as nodes*.dat stores it
struct CPathNodeSerialize
{
    fakePtr pNext, pPrevious;
    int16 CoorsX, CoorsY, CoorsZ;
    int16 DistanceToTarget;
    int16 IndexAdjacentNodes;
    CNodeAddress Address;
    uint8 Width;
    uint8 Group;
    uint8 NumberAdjNodes : 4;
    uint8 OnDeadEnd : 1;
    uint8 SwitchedOff : 1;
    uint8 RoadBlock : 1;
    uint8 WaterNode : 1;
    uint8 SwitchedOffOriginal : 1;
    uint8 AlreadyFound : 1;
    uint8 DontWanderHere : 1;
    uint8 InteriorNode : 1;
    uint8 Speed : 2;
    uint8 Dummy : 2;
    uint8 Density : 4;
    uint8 SpecialFunction : 4;
};
static_assert(sizeof(CPathNodeSerialize) == 28, "nodes*.dat's nodes are 28 bytes");
static_assert(sizeof(CPathNode) == sizeof(CPathNodeSerialize) - 2 * sizeof(fakePtr), "CPathNode is a file node less its pointers");

CPathFind ThePaths;

uint8 ToBeStreamed[NUM_PATH_MAP_AREA_X][NUM_PATH_MAP_AREA_Y];

static bool gNeedExtraPaths = false;
static CVector gPathPosn;

void CPathFind::Init()
{
    for (int32 C = 0; C < NUM_PATH_MAP_AREAS; C++)
    {
        pNodes[C] = NULL;
        pAdjacentNodes[C] = NULL;
    }
}

void CPathFind::LoadPathFindData(rw::Stream* pStream, int32 Region)
{
    int32 NumCarPathLinks, NumAdjNodesOnList;

    pStream->read8(&NumNodes[Region], 4);
    pStream->read8(&NumNodesCarNodes[Region], 4);
    // the ped node count, then the car path links' and adjacent nodes'
    pStream->seek(4);
    pStream->read8(&NumCarPathLinks, 4);
    pStream->read8(&NumAdjNodesOnList, 4);

    if (NumNodes[Region])
    {
        pNodes[Region] = (CPathNode*)CMemoryMgr::Malloc(NumNodes[Region] * sizeof(CPathNode), 0);
        CPathNodeSerialize* pFileNodes = (CPathNodeSerialize*)CMemoryMgr::Malloc(NumNodes[Region] * sizeof(CPathNodeSerialize), 0);
        pStream->read8(pFileNodes, NumNodes[Region] * sizeof(CPathNodeSerialize));
        for (int32 i = 0; i < NumNodes[Region]; i++)
            memcpy(&pNodes[Region][i], &pFileNodes[i].CoorsX, sizeof(CPathNode));
        CMemoryMgr::Free(pFileNodes);
    }
    else
    {
        pNodes[Region] = (CPathNode*)CMemoryMgr::Malloc(sizeof(CPathNode), 0);
    }

    // only the nodes and their adjacent nodes are kept: the rest of the file is the links' data
    pStream->seek(NumCarPathLinks * PF_FILE_CAR_PATH_LINK_SIZE);

    if (NumAdjNodesOnList)
    {
        pAdjacentNodes[Region] = (CNodeAddress*)CMemoryMgr::Malloc(NumAdjNodesOnList * sizeof(CNodeAddress), 0);
        pStream->read8(pAdjacentNodes[Region], NumAdjNodesOnList * sizeof(CNodeAddress));
    }
    else
    {
        pAdjacentNodes[Region] = NULL;
    }
}

void CPathFind::UnLoadPathFindData(int32 Region)
{
    if (pNodes[Region])
        CMemoryMgr::Free(pNodes[Region]);
    if (pAdjacentNodes[Region])
        CMemoryMgr::Free(pAdjacentNodes[Region]);

    pNodes[Region] = NULL;
    pAdjacentNodes[Region] = NULL;
}

float CPathFind::CalcDistToAnyConnectingLinks(CPathNode* pNode, CVector SearchCoors)
{
    float SmallestDist = PF_HUGE_DIST;

    for (int32 AdjNode = 0; AdjNode < pNode->NumberAdjNodes; AdjNode++)
    {
        CNodeAddress OtherNode = pAdjacentNodes[pNode->Address.GetRegion()][pNode->IndexAdjacentNodes + AdjNode];

        if (IsRegionLoaded(OtherNode))
        {
            CPathNode* pOtherNode = FindNodePointer(OtherNode);

            CVector Crs1 = pNode->GetCoors();
            CVector Crs2 = pOtherNode->GetCoors();

            SmallestDist = CMaths::Min(SmallestDist, CCollision::DistToLineSqr(&Crs1, &Crs2, &SearchCoors));
        }
    }

    return CMaths::Sqrt(SmallestDist);
}

void CPathFind::FindNodeClosestInRegion(CNodeAddress* pNodeFound, uint16 Region, CVector SearchCoors, uint8 GraphType, float* pClosestDist, bool bIgnoreSwitchedOff,
                                        bool bIgnoreAlreadyFound, bool bBoatNodes)
{
    int32 StartNode, EndNode, Node;

    if (pNodes[Region])
    {
        switch (GraphType)
        {
            case PFGRAPH_CARS:
                StartNode = 0;
                EndNode = NumNodesCarNodes[Region];
                break;
            case PFGRAPH_PEDS:
                StartNode = NumNodesCarNodes[Region];
                EndNode = NumNodes[Region];
                break;
        }

        for (Node = StartNode; Node < EndNode; Node++)
        {
            CPathNode* pNode = &pNodes[Region][Node];

            if ((!bIgnoreSwitchedOff || !pNode->SwitchedOff) && (!bIgnoreAlreadyFound || !pNode->AlreadyFound) && bBoatNodes == pNode->WaterNode)
            {
                float DistToNode = PF_CLOSEST_NODE_DIST_SCALE * (CMaths::Abs(pNode->GetCoors().x - SearchCoors.x) + CMaths::Abs(pNode->GetCoors().y - SearchCoors.y) +
                                                                 PF_NODE_SEARCH_Z_WEIGHT * CMaths::Abs(pNode->GetCoors().z - SearchCoors.z));

                if (DistToNode < *pClosestDist)
                {
                    float TotalDist = DistToNode + PF_CLOSEST_NODE_LINK_WEIGHT * CalcDistToAnyConnectingLinks(pNode, SearchCoors);

                    if (TotalDist < *pClosestDist)
                    {
                        *pClosestDist = TotalDist;
                        pNodeFound->Set(Region, Node);
                    }
                }
            }
        }
    }
}

CNodeAddress CPathFind::FindNodeClosestToCoors(CVector SearchCoors, uint8 GraphType, float CutoffDist, bool bIgnoreSwitchedOff, bool bIgnoreBetweenLevels, bool bIgnoreAlreadyFound,
                                               bool bBoatNodes, bool bIgnoreInteriors)
{
    int32 CenterRegionX, CenterRegionY, RegionX, RegionY;
    int32 Area;
    CNodeAddress ClosestNode;
    float ClosestDist = CutoffDist, DistToBorderOfRegion;
    uint16 Region;

    ClosestNode.SetEmpty();

    CenterRegionX = FindXRegionForCoors(SearchCoors.x);
    CenterRegionY = FindYRegionForCoors(SearchCoors.y);
    Region = CenterRegionX + CenterRegionY * NUM_PATH_MAP_AREA_X;

    DistToBorderOfRegion = SearchCoors.x - FindXCoorsForRegion(CenterRegionX);
    DistToBorderOfRegion = MIN(DistToBorderOfRegion, FindXCoorsForRegion(CenterRegionX + 1) - SearchCoors.x);
    DistToBorderOfRegion = MIN(DistToBorderOfRegion, SearchCoors.y - FindYCoorsForRegion(CenterRegionY));
    DistToBorderOfRegion = MIN(DistToBorderOfRegion, FindYCoorsForRegion(CenterRegionY + 1) - SearchCoors.y);
    FindNodeClosestInRegion(&ClosestNode, Region, SearchCoors, GraphType, &ClosestDist, bIgnoreSwitchedOff, bIgnoreAlreadyFound, bBoatNodes);

    if (ClosestDist > DistToBorderOfRegion)
    {
        for (Area = 1; Area < PF_NUM_SEARCH_RINGS; Area++)
        {
            RegionX = CenterRegionX - Area;
            if (RegionX >= 0 && RegionX < NUM_PATH_MAP_AREA_X)
            {
                for (RegionY = CenterRegionY - Area; RegionY <= CenterRegionY + Area; RegionY++)
                {
                    if (RegionY >= 0 && RegionY < NUM_PATH_MAP_AREA_Y)
                    {
                        FindNodeClosestInRegion(&ClosestNode, RegionX + RegionY * NUM_PATH_MAP_AREA_X, SearchCoors, GraphType, &ClosestDist, bIgnoreSwitchedOff,
                                                bIgnoreAlreadyFound, bBoatNodes);
                    }
                }
            }

            RegionX = CenterRegionX + Area;
            if (RegionX >= 0 && RegionX < NUM_PATH_MAP_AREA_X)
            {
                for (RegionY = CenterRegionY - Area; RegionY <= CenterRegionY + Area; RegionY++)
                {
                    if (RegionY >= 0 && RegionY < NUM_PATH_MAP_AREA_Y)
                    {
                        FindNodeClosestInRegion(&ClosestNode, RegionX + RegionY * NUM_PATH_MAP_AREA_X, SearchCoors, GraphType, &ClosestDist, bIgnoreSwitchedOff,
                                                bIgnoreAlreadyFound, bBoatNodes);
                    }
                }
            }

            RegionY = CenterRegionY - Area;
            if (RegionY >= 0 && RegionY < NUM_PATH_MAP_AREA_Y)
            {
                for (RegionX = CenterRegionX - Area + 1; RegionX < CenterRegionX + Area; RegionX++)
                {
                    if (RegionX >= 0 && RegionX < NUM_PATH_MAP_AREA_X)
                    {
                        FindNodeClosestInRegion(&ClosestNode, RegionX + RegionY * NUM_PATH_MAP_AREA_X, SearchCoors, GraphType, &ClosestDist, bIgnoreSwitchedOff,
                                                bIgnoreAlreadyFound, bBoatNodes);
                    }
                }
            }

            RegionY = CenterRegionY + Area;
            if (RegionY >= 0 && RegionY < NUM_PATH_MAP_AREA_Y)
            {
                for (RegionX = CenterRegionX - Area + 1; RegionX < CenterRegionX + Area; RegionX++)
                {
                    if (RegionX >= 0 && RegionX < NUM_PATH_MAP_AREA_X)
                    {
                        FindNodeClosestInRegion(&ClosestNode, RegionX + RegionY * NUM_PATH_MAP_AREA_X, SearchCoors, GraphType, &ClosestDist, bIgnoreSwitchedOff,
                                                bIgnoreAlreadyFound, bBoatNodes);
                    }
                }
            }

            DistToBorderOfRegion += PATH_MAP_AREA_SIZE;

            if (ClosestDist < DistToBorderOfRegion)
                break;
        }
    }

    return ClosestNode;
}

int32 CPathFind::FindXRegionForCoors(float X)
{
    int32 ResultX = (X - -PATH_MAP_HALF_WIDTH) / PATH_MAP_AREA_SIZE;
    ResultX = MAX(ResultX, 0);
    ResultX = MIN(ResultX, NUM_PATH_MAP_AREA_X - 1);
    return ResultX;
}

int32 CPathFind::FindYRegionForCoors(float Y)
{
    int32 ResultY = (Y - -PATH_MAP_HALF_WIDTH) / PATH_MAP_AREA_SIZE;
    ResultY = MAX(ResultY, 0);
    ResultY = MIN(ResultY, NUM_PATH_MAP_AREA_Y - 1);
    return ResultY;
}

float CPathFind::FindXCoorsForRegion(int32 Region)
{
    return Region * PATH_MAP_AREA_SIZE - PATH_MAP_HALF_WIDTH;
}

float CPathFind::FindYCoorsForRegion(int32 Region)
{
    return Region * PATH_MAP_AREA_SIZE - PATH_MAP_HALF_WIDTH;
}

void CPathFind::Shutdown()
{
    for (int32 RegionX = 0; RegionX < NUM_PATH_MAP_AREA_X; RegionX++)
    {
        for (int32 RegionY = 0; RegionY < NUM_PATH_MAP_AREA_Y; RegionY++)
        {
            int32 RegionIndex = RegionX + RegionY * NUM_PATH_MAP_AREA_X;
            if (pNodes[RegionIndex])
            {
                CStreaming::RemovePathRegion(RegionIndex);
            }
        }
    }
}

void CPathFind::MarkRegionsForCoors(CVector Coors, float Range)
{
    int32 MinRegionX = MAX(0, FindXRegionForCoors(Coors.x - Range));
    int32 MaxRegionX = MIN(NUM_PATH_MAP_AREA_X - 1, FindXRegionForCoors(Coors.x + Range));
    int32 MinRegionY = MAX(0, FindXRegionForCoors(Coors.y - Range));
    int32 MaxRegionY = MIN(NUM_PATH_MAP_AREA_Y - 1, FindYRegionForCoors(Coors.y + Range));

    for (int32 RegionX = MinRegionX; RegionX <= MaxRegionX; RegionX++)
    {
        for (int32 RegionY = MinRegionY; RegionY <= MaxRegionY; RegionY++)
        {
            ToBeStreamed[RegionX][RegionY] = true;
        }
    }
}

void CPathFind::SetPathsNeededAtPosition(const CVector& posn)
{
    gPathPosn = posn;
    gNeedExtraPaths = true;
}

void CPathFind::UpdateStreaming(bool bForceLoad)
{
    ZoneScoped;
    if (bForceLoad || gNeedExtraPaths || (CTimer::GetTimeInMilliseconds() & ~PF_STREAMING_PERIOD_MASK) != (CTimer::GetPreviousTimeInMilliseconds() & ~PF_STREAMING_PERIOD_MASK))
    {
        int32 RegionY, RegionX;

        for (RegionX = 0; RegionX < NUM_PATH_MAP_AREA_X; RegionX++)
        {
            for (RegionY = 0; RegionY < NUM_PATH_MAP_AREA_Y; RegionY++)
            {
                ToBeStreamed[RegionX][RegionY] = false;
            }
        }

        if (FindPlayerPed())
        {
            MarkRegionsForCoors(FindPlayerCoors(), PF_PLAYER_STREAM_RANGE);
        }

        if (gNeedExtraPaths)
        {
            MarkRegionsForCoors(gPathPosn, PF_EXTRA_STREAM_RANGE);
            gNeedExtraPaths = false;
        }

        CVehiclePool& VehPool = CPools::GetVehiclePool();
        CVehicle* pVehicle;
        int32 i = VehPool.GetSize();
        while (i--)
        {
            pVehicle = VehPool.GetSlot(i);
            if (pVehicle)
            {
                if (pVehicle->GetVehicleType() != VEHICLE_TYPE_HELI && pVehicle->GetVehicleType() != VEHICLE_TYPE_PLANE && pVehicle->GetVehicleType() != VEHICLE_TYPE_BOAT &&
                    pVehicle->GetVehicleType() != VEHICLE_TYPE_TRAIN && pVehicle->GetVehicleType() != VEHICLE_TYPE_FAKE_PLANE)
                {
                    if (pVehicle->GetVehicleCreatedBy() == MISSION_VEHICLE)
                    {
                        MarkRegionsForCoors(pVehicle->GetPosition(), PF_EXTRA_STREAM_RANGE);
                    }
                }
            }
        }

        for (RegionX = 0; RegionX < NUM_PATH_MAP_AREA_X; RegionX++)
        {
            for (RegionY = 0; RegionY < NUM_PATH_MAP_AREA_Y; RegionY++)
            {
                int32 RegionIndex = RegionX + RegionY * NUM_PATH_MAP_AREA_X;
                if (ToBeStreamed[RegionX][RegionY])
                {
                    if (!pNodes[RegionIndex])
                        CStreaming::RequestPathRegion(RegionIndex, STRFLAG_FORCE_LOAD);
                }
                else
                {
                    if (pNodes[RegionIndex])
                    {
                        CStreaming::RemovePathRegion(RegionIndex);
                    }
                }
            }
        }
    }
}

bool CPathFind::AreNodesLoadedForArea(float MinX, float MaxX, float MinY, float MaxY)
{
    int32 BlockXMin, BlockYMin, BlockXMax, BlockYMax, LoopX, LoopY;

    BlockXMin = FindXRegionForCoors(MinX);
    BlockYMin = FindYRegionForCoors(MinY);
    BlockXMax = FindXRegionForCoors(MaxX);
    BlockYMax = FindYRegionForCoors(MaxY);

    for (LoopX = BlockXMin; LoopX <= BlockXMax; LoopX++)
    {
        for (LoopY = BlockYMin; LoopY <= BlockYMax; LoopY++)
        {
            if (!pNodes[LoopX + LoopY * NUM_PATH_MAP_AREA_X])
                return false;
        }
    }
    return true;
}

void CPathFind::LoadSceneForPathNodes(CVector CenterCoors)
{
    int32 RegionX, RegionY;

    memset(ToBeStreamed, 0, sizeof(ToBeStreamed));

    MarkRegionsForCoors(CenterCoors, PF_PLAYER_STREAM_RANGE);

    for (RegionX = 0; RegionX < NUM_PATH_MAP_AREA_X; RegionX++)
    {
        for (RegionY = 0; RegionY < NUM_PATH_MAP_AREA_Y; RegionY++)
        {
            if (ToBeStreamed[RegionX][RegionY])
            {
                int32 RegionIndex = RegionX + RegionY * NUM_PATH_MAP_AREA_X;

                CStreaming::RequestPathRegion(RegionIndex, 0);
            }
        }
    }
}
