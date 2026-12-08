#include "pathfind.h"

#include "../Collision/Collision.h"
#include "../Core/Camera.h"
#include "../Core/Debug.h"
#include "../Core/General.h"
#include "../Core/Pools.h"
#include "../Core/Timer.h"
#include "../Core/World.h"
#include "../Core/player.h"
#include "../Maths/Vector2D.h"
#include "../ModelInfo/VehicleModelInfo.h"
#include "../Renderer/Streaming.h"
#include "../RwStuff/MemoryMgr.h"
#include "../Vehicles/Automobile.h"
#include "../Vehicles/Heli.h"
#include "Route.h"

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

// maths.h's RADTODEG

class CTempExternalNode;

CPathFind ThePaths;

bool bDontBuildPaths = false;

CNodeAddress EmptyNodeAddress;

int32 NumTempExternalNodes = 0;

CNodeAddress aNodesToBeCleared[CPathFind::PF_MAXNUMNODES_INSEARCH];

int16 DummyResult2;
CNodeAddress NodeList[32];

uint8 ToBeStreamed[NUM_PATH_MAP_AREA_X][NUM_PATH_MAP_AREA_Y];
uint8 ToBeStreamedForScript[NUM_PATH_MAP_AREA_X][NUM_PATH_MAP_AREA_Y];

static bool gNeedExtraPaths = false;
static CVector gPathPosn;

void CPathFind::Init()
{
    int32 C;

    NumTempExternalNodes = 0;
    NumNodeSwitches = 0;
    bActiveRequestForRegions = false;

    for (C = 0; C < NUM_PATH_MAP_AREAS; C++)
    {
        pNodes[C] = NULL;
        pLinks[C] = NULL;
        pAdjacentNodes[C] = NULL;
        pAdjacentNodesDist[C] = NULL;
        pAdjacentNodesFlags[C] = NULL;
        pAdjacentLinks[C] = NULL;
        pTNodes[C] = NULL;
    }
}

void CPathFind::ReInit()
{
    ReleaseRequestedNodes();
    NumNodeSwitches = 0;
}

void CPathFind::LoadPathFindData(int32 Region)
{
    CTimer::Suspend();

    sprintf(gString, "data\\paths\\nodes%d.dat", Region);
    rw::Stream* pStream = StreamOpenFileRead(gString);

    LoadPathFindData(pStream, Region);

    StreamClose(pStream);

    CTimer::Resume();
}

void CPathFind::LoadPathFindData(rw::Stream* pStream, int32 Region)
{
    int32 NodeSwitch;

    pStream->read8(&NumNodes[Region], 4);
    pStream->read8(&NumNodesCarNodes[Region], 4);
    pStream->read8(&NumNodesPedNodes[Region], 4);
    pStream->read8(&NumCarPathLinks[Region], 4);
    pStream->read8(&NumAdjNodesOnList[Region], 4);

    if (NumNodes[Region])
    {
        pNodes[Region] = (CPathNode*)CMemoryMgr::Malloc(NumNodes[Region] * sizeof(CPathNode), 0);
        CPathNodeSerialize* pFileNodes = (CPathNodeSerialize*)CMemoryMgr::Malloc(NumNodes[Region] * sizeof(CPathNodeSerialize), 0);
        pStream->read8(pFileNodes, NumNodes[Region] * sizeof(CPathNodeSerialize));
        for (int32 i = 0; i < NumNodes[Region]; i++)
        {
            memcpy(&pNodes[Region][i].CoorsX, &pFileNodes[i].CoorsX, sizeof(CPathNodeSerialize) - 2 * sizeof(fakePtr));
            pNodes[Region][i].SetNext((CPathNode*)(u_native)pFileNodes[i].pNext);
            pNodes[Region][i].SetPrevious((CPathNode*)(u_native)pFileNodes[i].pPrevious);
        }
        CMemoryMgr::Free(pFileNodes);
    }
    else
    {
        pNodes[Region] = (CPathNode*)CMemoryMgr::Malloc(sizeof(CPathNode), 0);
    }

    if (NumCarPathLinks[Region])
    {
        pLinks[Region] = (CCarPathLink*)CMemoryMgr::Malloc(NumCarPathLinks[Region] * sizeof(CCarPathLink), 0);
        pStream->read8(pLinks[Region], NumCarPathLinks[Region] * sizeof(CCarPathLink));
    }
    else
    {
        pLinks[Region] = NULL;
    }

    if (NumAdjNodesOnList[Region])
    {
        pAdjacentNodes[Region] = (CNodeAddress*)CMemoryMgr::Malloc((NumAdjNodesOnList[Region] + PF_NUM_SPARE_ADJ_NODES) * sizeof(CNodeAddress), 0);
        pAdjacentLinks[Region] = (CLinkAddress*)CMemoryMgr::Malloc(NumAdjNodesOnList[Region] * sizeof(CLinkAddress), 0);
        pAdjacentNodesDist[Region] = (uint8*)CMemoryMgr::Malloc(NumAdjNodesOnList[Region] + PF_NUM_SPARE_ADJ_NODES, 0);
        pAdjacentNodesFlags[Region] = (uint8*)CMemoryMgr::Malloc(NumAdjNodesOnList[Region] + PF_NUM_SPARE_ADJ_NODES, 0);

        pStream->read8(pAdjacentNodes[Region], (NumAdjNodesOnList[Region] + PF_NUM_SPARE_ADJ_NODES) * sizeof(CNodeAddress));
        pStream->read8(pAdjacentLinks[Region], NumAdjNodesOnList[Region] * sizeof(CLinkAddress));
        pStream->read8(pAdjacentNodesDist[Region], NumAdjNodesOnList[Region] + PF_NUM_SPARE_ADJ_NODES);
        pStream->read8(pAdjacentNodesFlags[Region], NumAdjNodesOnList[Region] + PF_NUM_SPARE_ADJ_NODES);
    }
    else
    {
        pAdjacentNodes[Region] = NULL;
        pAdjacentLinks[Region] = NULL;
        pAdjacentNodesDist[Region] = NULL;
        pAdjacentNodesFlags[Region] = NULL;
    }

    for (int32 N = 0; N < NumNodes[Region]; N++)
    {
        pNodes[Region][N].SwitchedOffOriginal = pNodes[Region][N].SwitchedOff;
    }

    for (NodeSwitch = 0; NodeSwitch < NumNodeSwitches; NodeSwitch++)
    {
        SwitchRoadsOffInAreaForOneRegion(NodeSwitches[NodeSwitch].MinX, NodeSwitches[NodeSwitch].MaxX, NodeSwitches[NodeSwitch].MinY, NodeSwitches[NodeSwitch].MaxY,
                                         NodeSwitches[NodeSwitch].MinZ, NodeSwitches[NodeSwitch].MaxZ, NodeSwitches[NodeSwitch].bOff, NodeSwitches[NodeSwitch].bCars, Region,
                                         false);
    }
}

void CPathFind::UnLoadPathFindData(int32 Region)
{
    if (pNodes[Region])
        CMemoryMgr::Free(pNodes[Region]);
    if (pLinks[Region])
        CMemoryMgr::Free(pLinks[Region]);
    if (pAdjacentNodes[Region])
        CMemoryMgr::Free(pAdjacentNodes[Region]);
    if (pAdjacentLinks[Region])
        CMemoryMgr::Free(pAdjacentLinks[Region]);
    if (pAdjacentNodesDist[Region])
        CMemoryMgr::Free(pAdjacentNodesDist[Region]);
    if (pAdjacentNodesFlags[Region])
        CMemoryMgr::Free(pAdjacentNodesFlags[Region]);

    pNodes[Region] = NULL;
    pLinks[Region] = NULL;
    pAdjacentNodes[Region] = NULL;
    pAdjacentLinks[Region] = NULL;
    pAdjacentNodesDist[Region] = NULL;
    pAdjacentNodesFlags[Region] = NULL;
}

void CPathFind::DoPathSearch(uint8 GraphType, CVector StartCoors, CNodeAddress StartNode, CVector TargetCoors, CNodeAddress* pNodeList, int16* pNumNodesGiven,
                             int32 NumNodesRequested, float* pDistance, float CutoffDistForNodeSearch, CNodeAddress* pGivenTargetNode, float MaxSearchDistance,
                             bool bDontGoAgainstTraffic, CNodeAddress NodeToAvoid, bool bAmphibiousVehicle, bool bBoat)
{
    int32 NumNodesToBeCleared;
    int32 CandidateDist, Node;
    // CurrentRoughDist first
    int32 CurrentRoughDist, CurrentHashValue, C;
    int32 Neighbours, LanesGoingOurWay;
    int32 dbgNodesProcessed;
    bool bStartNodeFound, bDontConsiderThisNeighbour;
    CPathNode *pCurrNode, *pCandidateNode, *pNeighbourNode, *pBacktrackNode;
    CNodeAddress TargetNode, CandidateNode, NeighbourNode;
    CLinkAddress CandidateLink;
    CCarPathLink* pCandidateLink;

    NodesOnListDuringPathfinding = 0;
    dbgNodesProcessed = 0;
    NumNodesToBeCleared = 0;

    if (!pGivenTargetNode || pGivenTargetNode->IsEmpty() || !IsRegionLoaded(*pGivenTargetNode))
    {
        TargetNode = FindNodeClosestToCoors(TargetCoors, GraphType, CutoffDistForNodeSearch, false, false, false, bBoat, false);
    }
    else
    {
        TargetNode = *pGivenTargetNode;
    }

    if (TargetNode.IsEmpty())
    {
        *pNumNodesGiven = 0;
        if (pDistance)
            *pDistance = PF_NO_PATH_DIST;
        return;
    }

    if (StartNode.IsEmpty() || !IsRegionLoaded(StartNode))
    {
        StartNode = FindNodeClosestToCoors(StartCoors, GraphType, CutoffDistForNodeSearch, false, false, false, bBoat, false);
    }

    if (StartNode.IsEmpty())
    {
        *pNumNodesGiven = 0;
        if (pDistance)
            *pDistance = PF_NO_PATH_DIST;
        return;
    }

    if (StartNode == TargetNode)
    {
        *pNumNodesGiven = 0;
        if (pDistance)
            *pDistance = 0.0f;
        return;
    }

    CPathNode* pTargetNode = FindNodePointer(TargetNode);
    CPathNode* pStartNode = FindNodePointer(StartNode);

    if (pTargetNode->Group != pStartNode->Group)
    {
        *pNumNodesGiven = 0;
        if (pDistance)
            *pDistance = PF_NO_PATH_DIST;
        return;
    }

    for (C = 0; C < PF_HASH_TABLE_SIZE; C++)
        apHashTable[C] = NULL;

    AddNodeToList(pTargetNode, 0);
    aNodesToBeCleared[0] = pTargetNode->Address;
    NumNodesToBeCleared = 1;

    CurrentHashValue = 0;
    CurrentRoughDist = 0;

    uint16 dbgNumberOfLoops = 0;

    bStartNodeFound = false;

    while (!bStartNodeFound)
    {
        pCurrNode = apHashTable[CurrentHashValue];

        while (pCurrNode)
        {
            if (pCurrNode == pStartNode)
            {
                bStartNodeFound = true;
            }

            for (Neighbours = 0; Neighbours < pCurrNode->NumberAdjNodes; Neighbours++)
            {
                const int iRegionIndex = pCurrNode->Address.GetRegion();

                CNodeAddress* pNodeAddress = pAdjacentNodes[iRegionIndex];

                const int iNeighbourIndex = pCurrNode->IndexAdjacentNodes + Neighbours;

                CandidateNode = pNodeAddress[iNeighbourIndex];

                if (IsRegionLoaded(CandidateNode))
                {
                    pCandidateNode = FindNodePointer(CandidateNode);

                    bDontConsiderThisNeighbour = false;

                    if (bDontGoAgainstTraffic)
                    {
                        CLinkAddress* pLinkAddress = pAdjacentLinks[iRegionIndex];
                        CandidateLink = pLinkAddress[iNeighbourIndex];

                        if (IsRegionLoaded(CandidateLink))
                        {
                            pCandidateLink = FindLinkPointer(CandidateLink);

                            if (pCandidateLink->Node1 == CandidateNode)
                            {
                                LanesGoingOurWay = pCandidateLink->LanesFro;
                            }
                            else
                            {
                                LanesGoingOurWay = pCandidateLink->LanesTo;
                            }

                            if (LanesGoingOurWay == 0)
                                bDontConsiderThisNeighbour = true;
                        }
                    }

                    if (NodeToAvoid == CandidateNode)
                        bDontConsiderThisNeighbour = true;

                    if (pCandidateNode->WaterNode != pCurrNode->WaterNode && !bAmphibiousVehicle)
                        bDontConsiderThisNeighbour = true;

                    if (!bDontConsiderThisNeighbour)
                    {
                        CandidateDist = pCurrNode->DistanceToTarget + pAdjacentNodesDist[pCurrNode->Address.GetRegion()][pCurrNode->IndexAdjacentNodes + Neighbours];

                        if (CandidateDist < pCandidateNode->DistanceToTarget)
                        {
                            if (pCandidateNode->DistanceToTarget != PF_DISTANCE_UNREACHED)
                            {
                                RemoveNodeFromList(pCandidateNode);
                            }

                            if (pCandidateNode->DistanceToTarget == PF_DISTANCE_UNREACHED && NumNodesToBeCleared < PF_MAXNUMNODES_INSEARCH)
                            {
                                aNodesToBeCleared[NumNodesToBeCleared++] = pCandidateNode->Address;
                            }

                            AddNodeToList(pCandidateNode, CandidateDist);
                        }
                    }
                }
            }

            RemoveNodeFromList(pCurrNode);
            pCurrNode = pCurrNode->GetNext();
        }

        CurrentRoughDist++;
        CurrentHashValue = CurrentRoughDist & (PF_HASH_TABLE_SIZE - 1);

        if (NodesOnListDuringPathfinding == 0 || CurrentRoughDist > MaxSearchDistance || NumNodesToBeCleared >= PF_MAXNUMNODES_INSEARCH - PF_CLEAR_LIST_MARGIN)
        {
            *pNumNodesGiven = 0;

            for (Node = 0; Node < NumNodesToBeCleared; Node++)
            {
                FindNodePointer(aNodesToBeCleared[Node])->DistanceToTarget = PF_DISTANCE_UNREACHED;
            }
            return;
        }
    }

    pNumNodesGiven[0] = 0;
    if (pDistance)
        *pDistance = pStartNode->DistanceToTarget;

    if (pNodeList)
    {
        pNodeList[(pNumNodesGiven[0])++] = pStartNode->Address;
    }

    pBacktrackNode = pStartNode;
    while ((pNumNodesGiven[0] < NumNodesRequested) && (pBacktrackNode != pTargetNode))
    {
        for (Neighbours = 0; Neighbours < pBacktrackNode->NumberAdjNodes; Neighbours++)
        {
            NeighbourNode = pAdjacentNodes[pBacktrackNode->Address.GetRegion()][pBacktrackNode->IndexAdjacentNodes + Neighbours];

            if (IsRegionLoaded(NeighbourNode))
            {
                pNeighbourNode = FindNodePointer(NeighbourNode);

                if (pBacktrackNode->DistanceToTarget - pAdjacentNodesDist[pBacktrackNode->Address.GetRegion()][pBacktrackNode->IndexAdjacentNodes + Neighbours] ==
                    pNeighbourNode->DistanceToTarget)
                {
                    pBacktrackNode = pNeighbourNode;
                    pNodeList[(pNumNodesGiven[0])++] = pBacktrackNode->Address;
                    Neighbours = PF_NEIGHBOURS_DONE; // ends the loop: on to the next step
                }
            }
        }
    }

    for (Node = 0; Node < NumNodesToBeCleared; Node++)
    {
        FindNodePointer(aNodesToBeCleared[Node])->DistanceToTarget = PF_DISTANCE_UNREACHED;
    }
}

float CPathFind::CalcRoadDensity(float TestX, float TestY)
{
    float DensityCount = 0.0f;
    int32 Region, Node, Link;
    int32 DbgNodesInArea = 0;
    float DeltaX, DeltaY, Length;
    CPathNode *pNode, *pOtherNode;
    CNodeAddress OtherNode;

    for (Region = 0; Region < NUM_PATH_MAP_AREAS; Region++)
    {
        if (pNodes[Region])
        {
            for (Node = 0; Node < NumNodesCarNodes[Region]; Node++)
            {
                pNode = &pNodes[Region][Node];
                if (CMaths::Abs(pNode->GetCoors().x - TestX) < PF_ROAD_DENSITY_RANGE && CMaths::Abs(pNode->GetCoors().y - TestY) < PF_ROAD_DENSITY_RANGE)
                {
                    if (pNode->NumberAdjNodes)
                    {
                        for (Link = 0; Link < pNode->NumberAdjNodes; Link++)
                        {
                            OtherNode = pAdjacentNodes[Region][pNode->IndexAdjacentNodes + Link];
                            if (IsRegionLoaded(OtherNode))
                            {
                                pOtherNode = FindNodePointer(OtherNode);

                                DeltaX = pNode->GetCoors().x - pOtherNode->GetCoors().x;
                                DeltaY = pNode->GetCoors().y - pOtherNode->GetCoors().y;
                                Length = CMaths::Sqrt(DeltaX * DeltaX + DeltaY * DeltaY);

                                CLinkAddress AdjacentLink = pAdjacentLinks[Region][pNode->IndexAdjacentNodes + Link];
                                if (IsRegionLoaded(AdjacentLink))
                                {
                                    DensityCount += Length * FindLinkPointer(AdjacentLink)->LanesTo;
                                    DensityCount += Length * FindLinkPointer(AdjacentLink)->LanesFro;
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    return DensityCount / PF_ROAD_DENSITY_SCALE;
}

void CPathFind::RemoveNodeFromList(CPathNode* pNode)
{
    pNode->GetPrevious()->SetNext(pNode->GetNext());
    if (pNode->GetNext())
        pNode->GetNext()->SetPrevious(pNode->GetPrevious());

    NodesOnListDuringPathfinding--;
}

void CPathFind::AddNodeToList(CPathNode* pNode, int32 Dist)
{
    int16 HashEntry = FindHashValue(Dist);

    pNode->SetNext(apHashTable[HashEntry]);
    pNode->SetPrevious((CPathNode*)&apHashTable[HashEntry]);

    if (apHashTable[HashEntry])
        apHashTable[HashEntry]->SetPrevious(pNode);

    apHashTable[HashEntry] = pNode;

    pNode->DistanceToTarget = Dist;

    NodesOnListDuringPathfinding++;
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
                                        bool bIgnoreAlreadyFound, bool bBoatNodes, bool bIgnoreInteriors)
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
    FindNodeClosestInRegion(&ClosestNode, Region, SearchCoors, GraphType, &ClosestDist, bIgnoreSwitchedOff, bIgnoreAlreadyFound, bBoatNodes, bIgnoreInteriors);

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
                                                bIgnoreAlreadyFound, bBoatNodes, bIgnoreInteriors);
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
                                                bIgnoreAlreadyFound, bBoatNodes, bIgnoreInteriors);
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
                                                bIgnoreAlreadyFound, bBoatNodes, bIgnoreInteriors);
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
                                                bIgnoreAlreadyFound, bBoatNodes, bIgnoreInteriors);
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

void CPathFind::SwitchRoadsOffInArea(float MinX, float MaxX, float MinY, float MaxY, float MinZ, float MaxZ, bool SwitchRoadsOff, bool bCars, bool bBackToOriginal)
{
    int32 Region;
    int32 OldSwitch, ClearSwitch;

    for (Region = 0; Region < NUM_PATH_MAP_AREAS; Region++)
    {
        SwitchRoadsOffInAreaForOneRegion(MinX, MaxX, MinY, MaxY, MinZ, MaxZ, SwitchRoadsOff, bCars, Region, bBackToOriginal);
    }

    for (OldSwitch = 0; OldSwitch < NumNodeSwitches; OldSwitch++)
    {
        if (NodeSwitches[OldSwitch].MinX >= MinX && NodeSwitches[OldSwitch].MinY >= MinY && NodeSwitches[OldSwitch].MinZ >= MinZ && NodeSwitches[OldSwitch].MaxX <= MaxX &&
            NodeSwitches[OldSwitch].MaxY <= MaxY && NodeSwitches[OldSwitch].MaxZ <= MaxZ)
        {
            for (ClearSwitch = OldSwitch; ClearSwitch < NumNodeSwitches - 1; ClearSwitch++)
            {
                // original bug
                NodeSwitches[OldSwitch] = NodeSwitches[OldSwitch + 1];
            }
            NumNodeSwitches--;
            OldSwitch--;
        }
    }

    if (!bBackToOriginal && NumNodeSwitches < MAX_NUM_NODE_SWITCHES)
    {
        NodeSwitches[NumNodeSwitches].MinX = MinX;
        NodeSwitches[NumNodeSwitches].MaxX = MaxX;
        NodeSwitches[NumNodeSwitches].MinY = MinY;
        NodeSwitches[NumNodeSwitches].MaxY = MaxY;
        NodeSwitches[NumNodeSwitches].MinZ = MinZ;
        NodeSwitches[NumNodeSwitches].MaxZ = MaxZ;
        NodeSwitches[NumNodeSwitches].bOff = SwitchRoadsOff;
        NodeSwitches[NumNodeSwitches].bCars = bCars;
        NumNodeSwitches++;
    }
}

void CPathFind::SwitchPedRoadsOffInArea(float MinX, float MaxX, float MinY, float MaxY, float MinZ, float MaxZ, bool SwitchRoadsOff, bool bBackToOriginal)
{
    SwitchRoadsOffInArea(MinX, MaxX, MinY, MaxY, MinZ, MaxZ, SwitchRoadsOff, false, bBackToOriginal);
}

// A node switched in the box carries the change along the road on both sides of it, beyond the box, until a junction
// (a node with more than two neighbours to switch).
void CPathFind::SwitchRoadsOffInAreaForOneRegion(float MinX, float MaxX, float MinY, float MaxY, float MinZ, float MaxZ, bool SwitchRoadsOff, bool bCars, int32 Region,
                                                 bool bBackToOriginal)
{
    int32 StartNode, EndNode, Node;

    if (pNodes[Region])
    {
        if (bCars)
        {
            StartNode = 0;
            EndNode = NumNodesCarNodes[Region];
        }
        else
        {
            StartNode = NumNodesCarNodes[Region];
            EndNode = NumNodes[Region];
        }

        for (Node = StartNode; Node < EndNode; Node++)
        {
            CPathNode* pNode = &pNodes[Region][Node];

            if (pNode->GetCoors().x >= MinX && pNode->GetCoors().x <= MaxX && pNode->GetCoors().y >= MinY && pNode->GetCoors().y <= MaxY && pNode->GetCoors().z >= MinZ &&
                pNode->GetCoors().z <= MaxZ)
            {
                if (ThisNodeHasToBeSwitchedOff(pNode))
                {
                    bool bNeedsChanged = false;

                    if (bBackToOriginal)
                    {
                        if (pNode->SwitchedOff != pNode->SwitchedOffOriginal)
                            bNeedsChanged = true;
                    }
                    else
                    {
                        if (pNode->SwitchedOff != SwitchRoadsOff)
                            bNeedsChanged = true;
                    }

                    if (bNeedsChanged)
                    {
                        CPathNode *pNextNodeToBeSwitchedOff1, *pNextNodeToBeSwitchedOff2;

                        SwitchOffNodeAndNeighbours(pNode, &pNextNodeToBeSwitchedOff1, &pNextNodeToBeSwitchedOff2, SwitchRoadsOff, bBackToOriginal);

                        CPathNode* pNodeToBeSwitchedOff = pNextNodeToBeSwitchedOff1;
                        while (pNodeToBeSwitchedOff)
                        {
                            SwitchOffNodeAndNeighbours(pNodeToBeSwitchedOff, &pNextNodeToBeSwitchedOff1, NULL, SwitchRoadsOff, bBackToOriginal);
                            pNodeToBeSwitchedOff = pNextNodeToBeSwitchedOff1;
                        }

                        pNodeToBeSwitchedOff = pNextNodeToBeSwitchedOff2;
                        while (pNodeToBeSwitchedOff)
                        {
                            SwitchOffNodeAndNeighbours(pNodeToBeSwitchedOff, &pNextNodeToBeSwitchedOff2, NULL, SwitchRoadsOff, bBackToOriginal);
                            pNodeToBeSwitchedOff = pNextNodeToBeSwitchedOff2;
                        }
                    }
                }
            }
        }
    }
}

void CPathFind::SwitchOffNodeAndNeighbours(CPathNode* pNode, CPathNode** ppNextNode1, CPathNode** ppNextNode2, bool bWhatToSwitchTo, bool bBackToOriginal)
{
    int32 Neighbour;
    CNodeAddress NeighbourNode;

    if (bBackToOriginal)
    {
        pNode->SwitchedOff = pNode->SwitchedOffOriginal;
    }
    else
    {
        pNode->SwitchedOff = bWhatToSwitchTo;
    }

    *ppNextNode1 = NULL;
    if (ppNextNode2)
        *ppNextNode2 = NULL;

    if (CountNeighboursToBeSwitchedOff(pNode) < PF_JUNCTION_NUM_NEIGHBOURS)
    {
        for (Neighbour = 0; Neighbour < pNode->NumberAdjNodes; Neighbour++)
        {
            NeighbourNode = pAdjacentNodes[pNode->Address.GetRegion()][pNode->IndexAdjacentNodes + Neighbour];
            if (IsRegionLoaded(NeighbourNode))
            {
                CPathNode* pNeighbourNode = FindNodePointer(NeighbourNode);

                if (ThisNodeHasToBeSwitchedOff(pNeighbourNode))
                {
                    bool bNeedsChanged = false;
                    if (bBackToOriginal)
                    {
                        if (pNeighbourNode->SwitchedOff != pNeighbourNode->SwitchedOffOriginal)
                            bNeedsChanged = true;
                    }
                    else
                    {
                        if (pNeighbourNode->SwitchedOff != bWhatToSwitchTo)
                            bNeedsChanged = true;
                    }

                    if (bNeedsChanged && CountNeighboursToBeSwitchedOff(pNeighbourNode) < PF_JUNCTION_NUM_NEIGHBOURS)
                    {
                        if (*ppNextNode1 == NULL)
                            *ppNextNode1 = pNeighbourNode;
                        else
                            *ppNextNode2 = pNeighbourNode;
                    }
                }
            }
        }
    }
}

int32 CPathFind::CountNeighboursToBeSwitchedOff(CPathNode* pNode)
{
    int32 Result = 0;

    for (int32 Neighbour = 0; Neighbour < pNode->NumberAdjNodes; Neighbour++)
    {
        CNodeAddress NeighbourNode = pAdjacentNodes[pNode->Address.GetRegion()][pNode->IndexAdjacentNodes + Neighbour];

        if (IsRegionLoaded(NeighbourNode))
        {
            CPathNode* pNeighbourNode = FindNodePointer(NeighbourNode);

            if (ThisNodeHasToBeSwitchedOff(pNeighbourNode))
            {
                Result++;
            }
        }
    }

    return Result;
}

bool CPathFind::ThisNodeHasToBeSwitchedOff(CPathNode* pNode)
{
    if (pNode->SpecialFunction == CPathNode::SPECIAL_PARKING_PARALLEL || pNode->SpecialFunction == CPathNode::SPECIAL_PARKING_PERPENDICULAR)
        return false;
    return true;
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

void CPathFind::SetLinksBridgeLights(float MinX, float MaxX, float MinY, float MaxY, bool Value)
{
    int32 Links;

    for (int32 Region = 0; Region < NUM_PATH_MAP_AREAS; Region++)
    {
        if (pNodes[Region])
        {
            for (Links = 0; Links < NumCarPathLinks[Region]; Links++)
            {
                CCarPathLink* pLink = &pLinks[Region][Links];
                if (pLink->GetCoorsX() > MinX && pLink->GetCoorsX() < MaxX && pLink->GetCoorsY() > MinY && pLink->GetCoorsY() < MaxY)
                {
                    pLink->BridgeLights = Value;
                }
            }
        }
    }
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
                ToBeStreamedForScript[RegionX][RegionY] = false;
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

        int32 NumRegionsToBeLoaded = 0;

        if (bActiveRequestForRegions)
        {
            int32 MinRegionX = FindXRegionForCoors(RequestMinX);
            int32 MaxRegionX = FindXRegionForCoors(RequestMaxX);
            int32 MinRegionY = FindYRegionForCoors(RequestMinY);
            int32 MaxRegionY = FindYRegionForCoors(RequestMaxY);

            for (RegionX = MinRegionX; RegionX <= MaxRegionX; RegionX++)
            {
                for (RegionY = MinRegionY; RegionY <= MaxRegionY; RegionY++)
                {
                    ToBeStreamed[RegionX][RegionY] = true;
                    ToBeStreamedForScript[RegionX][RegionY] = true;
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
                    {
                        if (ToBeStreamedForScript[RegionX][RegionY])
                            CStreaming::RequestPathRegion(RegionIndex, STRFLAG_MISSION_REQUIRED);
                        else
                            CStreaming::RequestPathRegion(RegionIndex, STRFLAG_FORCE_LOAD);
                    }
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

void CPathFind::ReleaseRequestedNodes()
{
    bActiveRequestForRegions = false;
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
