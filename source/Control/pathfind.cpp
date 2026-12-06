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
#if defined(GTA_PORT)
#include "../Core/Arch64Serialize.h"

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
#endif

// maths.h's RADTODEG

// an interior's nodes and links as the script gives them, until CompleteNewInterior builds its region
#define MAX_NUM_INTERIOR_NODES 64
#define MAX_NUM_INTERIOR_NODE_LINKS 6
#define MAX_NUM_INTERIOR_EXTERIOR_LINKS 8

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

bool bInteriorBeingBuilt = false;
uint32 InteriorIDBeingBuilt;
int32 NewInteriorSlot;
int32 NumNodesGiven;
float XCoorGiven[MAX_NUM_INTERIOR_NODES];
float YCoorGiven[MAX_NUM_INTERIOR_NODES];
float ZCoorGiven[MAX_NUM_INTERIOR_NODES];
bool DontWanderGiven[MAX_NUM_INTERIOR_NODES];
int8 ConnectsToGiven[MAX_NUM_INTERIOR_NODES][MAX_NUM_INTERIOR_NODE_LINKS]; // -1: unused

int32 NumLinksToExteriorNodes;
int32 aInteriorNodeLinkedToExterior[MAX_NUM_INTERIOR_EXTERIOR_LINKS];
CNodeAddress aExteriorNodeLinkedTo[MAX_NUM_INTERIOR_EXTERIOR_LINKS];

void SetOneAdjacentNodeForThisNode(int32 Region, int8 Node, int32 AdjRegion, int32 AdjNode, int32 FreeSlot, int32& CurrentAdjacentNode);

void CPathFind::Init()
{
    int32 C;

    NumTempExternalNodes = 0;
    NumNodeSwitches = 0;
    bActiveRequestForRegions = false;

    for (C = 0; C < NUM_PATH_MAP_AREAS + NUM_PATH_INTERIOR_AREAS; C++)
    {
        pNodes[C] = NULL;
        pLinks[C] = NULL;
        pAdjacentNodes[C] = NULL;
        pAdjacentNodesDist[C] = NULL;
        pAdjacentNodesFlags[C] = NULL;
        pAdjacentLinks[C] = NULL;
        pTNodes[C] = NULL;
    }

    for (C = 0; C < NUM_PATH_INTERIOR_AREAS; C++)
        InteriorID[C] = PF_EMPTY_INTERIOR_ID;
}

void CPathFind::ReInit()
{
    ReleaseRequestedNodes();
    NumNodeSwitches = 0;
}

void CPathFind::PreparePathData() {}

void CPathFind::LoadPathFindData(int32 Region)
{
    CTimer::Suspend();

    sprintf(gString, "data\\paths\\nodes%d.dat", Region);
    RwStream* pStream = RwStreamOpen(rwSTREAMFILENAME, rwSTREAMREAD, gString);

    LoadPathFindData(pStream, Region);

    RwStreamClose(pStream, NULL);

    CTimer::Resume();
}

void CPathFind::LoadPathFindData(RwStream* pStream, int32 Region)
{
    int32 NodeSwitch;

    RwStreamRead(pStream, &NumNodes[Region], 4);
    RwStreamRead(pStream, &NumNodesCarNodes[Region], 4);
    RwStreamRead(pStream, &NumNodesPedNodes[Region], 4);
    RwStreamRead(pStream, &NumCarPathLinks[Region], 4);
    RwStreamRead(pStream, &NumAdjNodesOnList[Region], 4);

    if (NumNodes[Region])
    {
        pNodes[Region] = (CPathNode*)CMemoryMgr::Malloc(NumNodes[Region] * sizeof(CPathNode), 0);
#if !defined(GTA_PORT)
        RwStreamRead(pStream, pNodes[Region], NumNodes[Region] * sizeof(CPathNode));
#else
        CPathNodeSerialize* pFileNodes = (CPathNodeSerialize*)CMemoryMgr::Malloc(NumNodes[Region] * sizeof(CPathNodeSerialize), 0);
        RwStreamRead(pStream, pFileNodes, NumNodes[Region] * sizeof(CPathNodeSerialize));
        for (int32 i = 0; i < NumNodes[Region]; i++)
        {
            memcpy(&pNodes[Region][i].CoorsX, &pFileNodes[i].CoorsX, sizeof(CPathNodeSerialize) - 2 * sizeof(fakePtr));
            pNodes[Region][i].SetNext((CPathNode*)(u_native)pFileNodes[i].pNext);
            pNodes[Region][i].SetPrevious((CPathNode*)(u_native)pFileNodes[i].pPrevious);
        }
        CMemoryMgr::Free(pFileNodes);
#endif
    }
    else
    {
        pNodes[Region] = (CPathNode*)CMemoryMgr::Malloc(sizeof(CPathNode), 0);
    }

    if (NumCarPathLinks[Region])
    {
        pLinks[Region] = (CCarPathLink*)CMemoryMgr::Malloc(NumCarPathLinks[Region] * sizeof(CCarPathLink), 0);
        RwStreamRead(pStream, pLinks[Region], NumCarPathLinks[Region] * sizeof(CCarPathLink));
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

        RwStreamRead(pStream, pAdjacentNodes[Region], (NumAdjNodesOnList[Region] + PF_NUM_SPARE_ADJ_NODES) * sizeof(CNodeAddress));
        RwStreamRead(pStream, pAdjacentLinks[Region], NumAdjNodesOnList[Region] * sizeof(CLinkAddress));
        RwStreamRead(pStream, pAdjacentNodesDist[Region], NumAdjNodesOnList[Region] + PF_NUM_SPARE_ADJ_NODES);
        RwStreamRead(pStream, pAdjacentNodesFlags[Region], NumAdjNodesOnList[Region] + PF_NUM_SPARE_ADJ_NODES);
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

    for (int32 C = 0; C < MAX_NUM_DYNAMIC_LINKS; C++)
        OldAdjNodeIndex[Region][C] = NewAdjNodeIndex[Region][C] = -1;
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

void CPathFind::ComputeRoute(const uint8 GraphType, const CVector& StartCoors, const CVector& TargetCoors, const CNodeAddress& StartNode, CNodeRoute& route)
{
    int16 iPathSize = 0;

    CNodeAddress pathNodes[8];

    DoPathSearch(GraphType, StartCoors, StartNode, TargetCoors, pathNodes, &iPathSize, 8, NULL, PF_HUGE_DIST, NULL, PF_HUGE_DIST, false, EmptyNodeAddress, false, false);

    int i;
    route.Clear();
    for (i = 0; i < iPathSize; i++)
        route.Add(pathNodes[i]);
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

void CPathFind::RemoveBadStartNode(CVector StartCoors, CNodeAddress* pNodeList, int16* pNumNodes)
{
    float DeltaX1, DeltaY1, DeltaX2, DeltaY2;
    int16 C;

    if (*pNumNodes < 2)
        return;

    if (!IsRegionLoaded(pNodeList[0]))
        return;
    if (!IsRegionLoaded(pNodeList[1]))
        return;

    CPathNode* pNode0 = FindNodePointer(pNodeList[0]);
    CPathNode* pNode1 = FindNodePointer(pNodeList[1]);

    DeltaX1 = pNode0->GetCoors().x - StartCoors.x;
    DeltaY1 = pNode0->GetCoors().y - StartCoors.y;
    DeltaX2 = pNode1->GetCoors().x - StartCoors.x;
    DeltaY2 = pNode1->GetCoors().y - StartCoors.y;

    if (DeltaX1 * DeltaX2 + DeltaY1 * DeltaY2 < 0.0f)
    {
        (*pNumNodes)--;

        for (C = 0; C < *pNumNodes; C++)
        {
            pNodeList[C] = pNodeList[C + 1];
        }
    }
}

void CPathFind::FindNextNodeWandering(uint8 GraphType, CVector CurrentCoors, CNodeAddress* pCurrentNode, CNodeAddress* pResultNode, uint8 Direction, uint8* pDirectionFound)
{
    float DiffX, DiffY, Length, DirX, DirY;
    float DotProd, HighestDotProd;
    int16 Neighbours;
    CNodeAddress StartNode, AdjNode, OriginalNode;
    CPathNode *pStartNode, *pAdjNode;
    CVector vecStart, vecEnd;

    if (pCurrentNode)
    {
        OriginalNode = *pCurrentNode;
    }

    if (pCurrentNode && !pCurrentNode->IsEmpty())
    {
        if (!IsRegionLoaded(*pCurrentNode))
        {
            pResultNode->SetEmpty();
            *pDirectionFound = 0;
            return;
        }
    }

    if (!pCurrentNode || pCurrentNode->IsEmpty() ||
        (CurrentCoors - FindNodePointer(*pCurrentNode)->GetCoors()).Magnitude() > CMaths::Max(PF_WANDER_MAX_NODE_DIST, FindNodePointer(*pCurrentNode)->Width / PF_COORS_SCALE))
        StartNode = FindNodeClosestToCoors(CurrentCoors, GraphType, PF_HUGE_DIST, false, false, false, false, false);
    else
        StartNode = *pCurrentNode;

    if (StartNode.IsEmpty() || !IsRegionLoaded(StartNode))
    {
        pResultNode->SetEmpty();
        StartNode.SetEmpty();
    }
    else
    {
        pStartNode = FindNodePointer(StartNode);
        DirX = CMaths::Sin(Direction * (PI / 4.0f));
        DirY = CMaths::Cos(Direction * (PI / 4.0f));

        pResultNode->SetEmpty();

        HighestDotProd = -999999.0f;

        for (Neighbours = 0; Neighbours < pStartNode->NumberAdjNodes; Neighbours++)
        {
            AdjNode = pAdjacentNodes[pStartNode->Address.GetRegion()][pStartNode->IndexAdjacentNodes + Neighbours];

            if (IsRegionLoaded(AdjNode))
            {
                pAdjNode = FindNodePointer(AdjNode);

                if ((pStartNode->SwitchedOff || !pAdjNode->SwitchedOff) && (pStartNode->DontWanderHere || !pAdjNode->DontWanderHere))
                {
                    DiffX = pAdjNode->GetCoors().x - pStartNode->GetCoors().x;
                    DiffY = pAdjNode->GetCoors().y - pStartNode->GetCoors().y;

                    Length = CMaths::Sqrt(DiffX * DiffX + DiffY * DiffY);

                    DiffX /= Length;
                    DiffY /= Length;

                    DotProd = DiffX * DirX + DiffY * DirY;
                    if (DotProd >= HighestDotProd)
                    {
                        HighestDotProd = DotProd;
                        *pResultNode = AdjNode;

                        // the link's compass octant: 0 north (+y), clockwise to 7 north-west
                        if (DiffX >= 0.0f)
                        {
                            if (DiffX > CMaths::Abs(DiffY) * 2.0f)
                                *pDirectionFound = PF_DIR_EAST;
                            else if (DiffY > DiffX * 2.0f)
                                *pDirectionFound = PF_DIR_NORTH;
                            else if (DiffY < DiffX * -2.0f)
                                *pDirectionFound = PF_DIR_SOUTH;
                            else if (DiffY > 0.0f)
                                *pDirectionFound = PF_DIR_NORTH_EAST;
                            else
                                *pDirectionFound = PF_DIR_SOUTH_EAST;
                        }
                        else
                        {
                            if ((-DiffX) > CMaths::Abs(DiffY) * 2.0f)
                                *pDirectionFound = PF_DIR_WEST;
                            else if (DiffY > -DiffX * 2.0f)
                                *pDirectionFound = PF_DIR_NORTH;
                            else if (DiffY < DiffX * 2.0f)
                                *pDirectionFound = PF_DIR_SOUTH;
                            else if (DiffY > 0.0f)
                                *pDirectionFound = PF_DIR_NORTH_WEST;
                            else
                                *pDirectionFound = PF_DIR_SOUTH_WEST;
                        }
                    }
                }
            }
        }

        *pCurrentNode = StartNode;
    }

    if (pResultNode->IsEmpty())
    {
        *pDirectionFound = 0;
        *pResultNode = StartNode;
    }

    if (*pResultNode == OriginalNode)
    {
        if (OriginalNode.IsEmpty() || !IsRegionLoaded(OriginalNode))
            return;

        CPathNode* pSourceNode = FindNodePointer(OriginalNode);

        for (int32 N = 0; N < pSourceNode->NumberAdjNodes; N++)
        {
            AdjNode = pAdjacentNodes[pSourceNode->Address.GetRegion()][pSourceNode->IndexAdjacentNodes + N];
            if (IsRegionLoaded(AdjNode))
            {
                *pResultNode = AdjNode;
                return;
            }
        }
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

    if (!bIgnoreInteriors)
    {
        for (Region = NUM_PATH_MAP_AREAS; Region < NUM_PATH_MAP_AREAS + NUM_PATH_INTERIOR_AREAS; Region++)
        {
            FindNodeClosestInRegion(&ClosestNode, Region, SearchCoors, GraphType, &ClosestDist, bIgnoreSwitchedOff, bIgnoreAlreadyFound, bBoatNodes, bIgnoreInteriors);
        }
    }

    return ClosestNode;
}

bool CPathFind::These2NodesAreAdjacent(CNodeAddress Node1, CNodeAddress Node2)
{
    CPathNode* pNode = ThePaths.FindNodePointer(Node1);

    for (int32 Neighbour = 0; Neighbour < pNode->NumberAdjNodes; Neighbour++)
    {
        if (ThePaths.pAdjacentNodes[Node1.GetRegion()][pNode->IndexAdjacentNodes + Neighbour] == Node2)
        {
            return true;
        }
    }
    return false;
}

void CPathFind::RecordNodesClosestToCoors(CVector SearchCoors, uint8 GraphType, int32 NoOfNodes, CNodeAddress* ClosestNodes, float CutoffDist, bool bIgnoreSwitchedOff,
                                          bool bIgnoreBetweenLevels, bool bWaterNode, bool bIgnoreInteriors)
{
    int32 Region, StartNode, EndNode, Node;
    CNodeAddress NodeFound;

    for (Region = 0; Region < NUM_PATH_MAP_AREAS + NUM_PATH_INTERIOR_AREAS; Region++)
    {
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
                pNodes[Region][Node].AlreadyFound = false;
            }
        }
    }

    int32 N = NoOfNodes;
    while (N > 0)
    {
        NodeFound = FindNodeClosestToCoors(SearchCoors, GraphType, CutoffDist, bIgnoreSwitchedOff, bIgnoreBetweenLevels, true, bWaterNode, bIgnoreInteriors);
        if (NodeFound.IsEmpty())
        {
            return;
        }
        else
        {
            FindNodePointer(NodeFound)->AlreadyFound = true;
            ClosestNodes[NoOfNodes - N] = NodeFound;
            N--;
        }
    }
}

CNodeAddress CPathFind::FindNodeClosestToCoorsFavourDirection(CVector SearchCoors, uint8 GraphType, float DirX, float DirY)
{
    int32 Region, Node;
    float ClosestDist, ThisDist;
    int32 StartNode, EndNode;
    float DiffX, DiffY, Length;

    Length = CMaths::Sqrt(DirX * DirX + DirY * DirY);
    if (Length != 0.0f)
    {
        DirX /= Length;
        DirY /= Length;
    }
    else
    {
        DirX = 1.0f;
    }

    CNodeAddress ClosestNode;
    ClosestDist = PF_NODE_SEARCH_START_DIST;

    for (Region = 0; Region < NUM_PATH_MAP_AREAS + NUM_PATH_INTERIOR_AREAS; Region++)
    {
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

                ThisDist = CMaths::Abs(pNode->GetCoors().x - SearchCoors.x) + CMaths::Abs(pNode->GetCoors().y - SearchCoors.y) +
                           PF_NODE_SEARCH_Z_WEIGHT * CMaths::Abs(pNode->GetCoors().z - SearchCoors.z);

                if (ThisDist < ClosestDist)
                {
                    DiffX = pNode->GetCoors().x - SearchCoors.x;
                    DiffY = pNode->GetCoors().y - SearchCoors.y;
                    Length = CMaths::Sqrt(DiffX * DiffX + DiffY * DiffY);
                    if (Length != 0.0f)
                    {
                        DiffX /= Length;
                        DiffY /= Length;
                    }
                    else
                    {
                        DiffX = 1.0f;
                    }

                    ThisDist += (DirX * DiffX + DirY * DiffY - 1.0f) * -PF_FAVOUR_DIRECTION_WEIGHT;

                    if (ThisDist < ClosestDist)
                    {
                        ClosestDist = ThisDist;
                        ClosestNode.Set(Region, Node);
                    }
                }
            }
        }
    }

    return ClosestNode;
}

void CPathFind::AllocatePathFindInfoMem() {}

void CPathFind::StoreNodeInfoCar(int16 ObjectNum, int16 NodeNum, int8 TypeOfNode, int8 LinkedTo, int16 X, int16 Y, int16 Z, float Width, int8 LanesIn, int8 LanesOut,
                                 bool bSwitchedOff, bool bBetweenLevels, uint8 Speed, bool bRoadBlock, bool bWaterNode, uint8 Density, uint8 SpecialFunction)
{}

void CPathFind::StoreNodeInfoPed(int16 ObjectNum, int16 NodeNum, int8 TypeOfNode, int8 LinkedTo, int16 X, int16 Y, int16 Z, float Width, bool OnRoad, uint8 Density,
                                 bool bDontWanderHere, uint8 SpecialFunction)
{}

void CPathFind::StoreDetachedNodeInfoPed(int32 NodeNumber, int8 TypeOfNode, int32 LinkedTo, float X, float Y, float Z, float Width, bool OnRoad, bool bSwitchedOff,
                                         bool bBetweenLevels, uint8 Density, bool bDontWanderHere, uint8 ArgSpecialFunction, bool bInteriorNode)
{}

void CPathFind::StoreDetachedNodeInfoCar(int32 NodeNumber, int8 TypeOfNode, int32 LinkedTo, float X, float Y, float Z, float Width, int8 LanesIn, int8 LanesOut, bool bSwitchedOff,
                                         bool bBetweenLevels, uint8 Speed, bool bRoadBlock, bool bWaterNode, uint8 Density, bool bUnderBridge, uint8 ArgSpecialFunction)
{}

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

bool CPathFind::TestForPedTrafficLight(CNodeAddress Node1, CNodeAddress Node2)
{
    int16 Neighbours;

    if (!IsRegionLoaded(Node1) || !IsRegionLoaded(Node2))
        return false;

    for (Neighbours = 0; Neighbours < FindNodePointer(Node1)->NumberAdjNodes; Neighbours++)
    {
        if (pAdjacentNodes[Node1.GetRegion()][FindNodePointer(Node1)->IndexAdjacentNodes + Neighbours] == Node2)
        {
            return pAdjacentNodesFlags[Node1.GetRegion()][FindNodePointer(Node1)->IndexAdjacentNodes + Neighbours] & ANFLAG_TRAFFICLIGHT ? true : false;
        }
    }
    return false;
}

bool CAutomobile::HasCarStoppedBecauseOfLight() const
{
    if (GetStatus() == STATUS_SIMPLE || GetStatus() == STATUS_PHYSICS)
    {
        int32 Neighbours;

        if (ThePaths.IsRegionLoaded(AutoPilot.OldNode) && ThePaths.IsRegionLoaded(AutoPilot.NewNode))
        {
            for (Neighbours = 0; Neighbours < ThePaths.FindNodePointer(AutoPilot.OldNode)->NumberAdjNodes; Neighbours++)
            {
                if (ThePaths.pAdjacentNodes[AutoPilot.OldNode.GetRegion()][ThePaths.FindNodePointer(AutoPilot.OldNode)->IndexAdjacentNodes + Neighbours] == AutoPilot.NewNode)
                {
                    CLinkAddress Link = ThePaths.pAdjacentLinks[AutoPilot.OldNode.GetRegion()][ThePaths.FindNodePointer(AutoPilot.OldNode)->IndexAdjacentNodes + Neighbours];
                    if (ThePaths.IsRegionLoaded(Link) && ThePaths.FindLinkPointer(Link)->TrafficLightsCycle)
                        return true;
                }
            }

            if (!AutoPilot.VeryOldNode.IsEmpty() && ThePaths.IsRegionLoaded(AutoPilot.VeryOldNode))
            {
                for (Neighbours = 0; Neighbours < ThePaths.FindNodePointer(AutoPilot.VeryOldNode)->NumberAdjNodes; Neighbours++)
                {
                    if (ThePaths.pAdjacentNodes[AutoPilot.VeryOldNode.GetRegion()][ThePaths.FindNodePointer(AutoPilot.VeryOldNode)->IndexAdjacentNodes + Neighbours] ==
                        AutoPilot.OldNode)
                    {
                        CLinkAddress Link =
                            ThePaths.pAdjacentLinks[AutoPilot.VeryOldNode.GetRegion()][ThePaths.FindNodePointer(AutoPilot.VeryOldNode)->IndexAdjacentNodes + Neighbours];
                        if (ThePaths.IsRegionLoaded(Link) && ThePaths.FindLinkPointer(Link)->TrafficLightsCycle)
                            return true;
                    }
                }
            }
        }
    }
    return false;
}

bool CPathFind::TestCrossesRoad(CNodeAddress Node1, CNodeAddress Node2)
{
    int16 Neighbours;

    if (!IsRegionLoaded(Node1) || !IsRegionLoaded(Node2))
        return false;

    for (Neighbours = 0; Neighbours < FindNodePointer(Node1)->NumberAdjNodes; Neighbours++)
    {
        if (pAdjacentNodes[Node1.GetRegion()][FindNodePointer(Node1)->IndexAdjacentNodes + Neighbours] == Node2)
        {
            // `? true : false` as in TestForPedTrafficLight
            return pAdjacentNodesFlags[Node1.GetRegion()][FindNodePointer(Node1)->IndexAdjacentNodes + Neighbours] & ANFLAG_CROSSESROAD ? true : false;
        }
    }
    return false;
}

int32 CPathFind::FindRegionForCoors(float X, float Y)
{
    int32 ResultX = (X - -PATH_MAP_HALF_WIDTH) / PATH_MAP_AREA_SIZE;
    ResultX = MAX(ResultX, 0);
    ResultX = MIN(ResultX, NUM_PATH_MAP_AREA_X - 1);
    int32 ResultY = (Y - -PATH_MAP_HALF_WIDTH) / PATH_MAP_AREA_SIZE;
    ResultY = MAX(ResultY, 0);
    ResultY = MIN(ResultY, NUM_PATH_MAP_AREA_Y - 1);

    return ResultX + ResultY * NUM_PATH_MAP_AREA_X;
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

CVector CPathFind::FindNodeCoorsForScript(CNodeAddress Node, bool* pSuccess)
{
    if (Node.IsEmpty() || !IsRegionLoaded(Node))
    {
        if (pSuccess)
        {
            *pSuccess = false;
        }
        return CVector(0.0f, 0.0f, 0.0f);
    }

    if (pSuccess)
    {
        *pSuccess = true;
    }

    CPathNode* pNode = FindNodePointer(Node);

    if (pNode->Width == 0)
        return pNode->GetCoors();
    else
    {
        // a node with width: beside it, to the right of the way to its first neighbour (taken eastwards)
        if (pNode->NumberAdjNodes == 0)
            return pNode->GetCoors();

        CNodeAddress AdjNode;
        CVector2D Dir;
        AdjNode = pAdjacentNodes[Node.GetRegion()][ThePaths.FindNodePointer(Node)->IndexAdjacentNodes];
        if (!IsRegionLoaded(AdjNode))
        {
            return pNode->GetCoors();
        }
        CPathNode* pAdjNode = FindNodePointer(AdjNode);
        Dir.x = pAdjNode->GetCoors().x - pNode->GetCoors().x;
        Dir.y = pAdjNode->GetCoors().y - pNode->GetCoors().y;
        Dir.Normalise();

        if (Dir.x < 0.0f)
        {
            Dir.x = -Dir.x;
            Dir.y = -Dir.y;
        }

        return pNode->GetCoors() + CVector(-Dir.y, Dir.x, 0.0f) * (PF_SCRIPT_NODE_SIDE_OFFSET + pNode->Width / PF_HALF_WIDTH_SCALE);
    }
}

CVector CPathFind::FindNodeCoorsForScript(CNodeAddress CurrentNode, CNodeAddress NewNode, float* pOrientation, bool* pSuccess)
{
    if (CurrentNode.IsEmpty() || NewNode.IsEmpty() || !IsRegionLoaded(CurrentNode) || !IsRegionLoaded(NewNode))
    {
        if (pSuccess)
        {
            *pSuccess = false;
        }
        return CVector(0.0f, 0.0f, 0.0f);
    }

    if (pSuccess)
    {
        *pSuccess = true;
    }

    CPathNode* pCurrentNode = FindNodePointer(CurrentNode);
    CPathNode* pNewNode = FindNodePointer(NewNode);

    *pOrientation = RADTODEG(CMaths::ATan2(-(pNewNode->GetCoors().x - pCurrentNode->GetCoors().x), pNewNode->GetCoors().y - pCurrentNode->GetCoors().y));

    if (pCurrentNode->Width == 0)
    {
        return pCurrentNode->GetCoors();
    }

    {
        CVector Dir;
        Dir.x = pNewNode->GetCoors().x - pCurrentNode->GetCoors().x;
        Dir.y = pNewNode->GetCoors().y - pCurrentNode->GetCoors().y;
        Dir.Normalise();
        return pCurrentNode->GetCoors() + CVector(Dir.y, -Dir.x, 0.0f) * (PF_SCRIPT_NODE_SIDE_OFFSET + pCurrentNode->Width / PF_HALF_WIDTH_SCALE);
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

CVector CPathFind::TakeWidthIntoAccountForWandering(CNodeAddress Node, uint16 RandomSeed)
{
    if (Node.IsEmpty() || !IsRegionLoaded(Node))
        return CVector(0.0f, 0.0f, 0.0f);

    CPathNode* pNode = FindNodePointer(Node);

    CVector Result = pNode->GetCoors();
    Result.x += (((int16)RandomSeed & 15) - 7) * pNode->Width * PF_WANDER_WIDTH_SPREAD;
    Result.y += ((((int16)RandomSeed >> 4) & 15) - 7) * pNode->Width * PF_WANDER_WIDTH_SPREAD;
    return Result;
}

float CCarPathLink::OneWayLaneOffset()
{
    if (LanesTo == 0)
        return 0.5f - LanesFro * 0.5f;
    if (LanesFro == 0)
        return 0.5f - LanesTo * 0.5f;
    return 0.5f + Width / PF_ONE_WAY_LANE_WIDTH_SCALE;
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

bool CPathFind::IsWaterNodeNearby(CVector Coors, float Range)
{
    int32 Block, Node;

    for (Block = 0; Block < NUM_PATH_MAP_AREAS; Block++)
    {
        if (pNodes[Block])
        {
            for (Node = 0; Node < NumNodesCarNodes[Block]; Node++)
            {
                if (pNodes[Block][Node].WaterNode)
                {
                    if ((Coors - pNodes[Block][Node].GetCoors()).Magnitude2D() < Range)
                    {
                        return true;
                    }
                }
            }
        }
    }
    return false;
}

void CPathFind::StartNewInterior(uint32 ID)
{
    bInteriorBeingBuilt = true;
    InteriorIDBeingBuilt = ID;
    NumNodesGiven = 0;
    NumLinksToExteriorNodes = 0;

    NewInteriorSlot = 0;
    while (InteriorID[NewInteriorSlot] != PF_EMPTY_INTERIOR_ID)
    {
        NewInteriorSlot++;
    }
}

CNodeAddress CPathFind::AddNodeToNewInterior(float X, float Y, float Z, bool bDontWander, int8 ConnectsTo1, int8 ConnectsTo2, int8 ConnectsTo3, int8 ConnectsTo4, int8 ConnectsTo5,
                                             int8 ConnectsTo6)
{
    XCoorGiven[NumNodesGiven] = X;
    YCoorGiven[NumNodesGiven] = Y;
    ZCoorGiven[NumNodesGiven] = Z;
    DontWanderGiven[NumNodesGiven] = bDontWander;
    ConnectsToGiven[NumNodesGiven][0] = ConnectsTo1;
    ConnectsToGiven[NumNodesGiven][1] = ConnectsTo2;
    ConnectsToGiven[NumNodesGiven][2] = ConnectsTo3;
    ConnectsToGiven[NumNodesGiven][3] = ConnectsTo4;
    ConnectsToGiven[NumNodesGiven][4] = ConnectsTo5;
    ConnectsToGiven[NumNodesGiven][5] = ConnectsTo6;

    CNodeAddress ReturnVal;
    ReturnVal.Set(NewInteriorSlot + NUM_PATH_MAP_AREAS, NumNodesGiven);

    NumNodesGiven++;
    return ReturnVal;
}

void CPathFind::AddInteriorLink(int32 Node1, int32 Node2)
{
    int32 FreeLink;

    FreeLink = 0;
    while (ConnectsToGiven[Node1][FreeLink] >= 0 && FreeLink < MAX_NUM_INTERIOR_NODE_LINKS)
    {
        FreeLink++;
    }
    ConnectsToGiven[Node1][FreeLink] = Node2;

    FreeLink = 0;
    while (ConnectsToGiven[Node2][FreeLink] >= 0 && FreeLink < MAX_NUM_INTERIOR_NODE_LINKS)
    {
        FreeLink++;
    }
    ConnectsToGiven[Node2][FreeLink] = Node1;
}

void CPathFind::AddInteriorLinkToExternalNode(int32 Node, CNodeAddress ExternalNode)
{
    aInteriorNodeLinkedToExterior[NumLinksToExteriorNodes] = Node;
    aExteriorNodeLinkedTo[NumLinksToExteriorNodes] = ExternalNode;

    NumLinksToExteriorNodes++;
}

void CPathFind::RemoveInteriorLinks(int32 Node)
{
    int32 TestNode, Link;

    for (TestNode = 0; TestNode < NumNodesGiven; TestNode++)
    {
        for (Link = 0; Link < MAX_NUM_INTERIOR_NODE_LINKS; Link++)
        {
            if (TestNode == Node || ConnectsToGiven[TestNode][Link] == Node)
            {
                ConnectsToGiven[TestNode][Link] = -1;
            }
        }
    }
}

CNodeAddress CPathFind::FindNearestExteriorNodeToInteriorNode(int32 Node)
{
    CNodeAddress NearestWorldNode = ThePaths.FindNodeClosestToCoors(CVector(XCoorGiven[Node], YCoorGiven[Node], ZCoorGiven[Node]), PFGRAPH_PEDS, PF_INTERIOR_EXTERIOR_NODE_RANGE,
                                                                    false, false, false, false, true);

    return NearestWorldNode;
}

void MakeSureLinkExists(int8 Node, int8 LinkedTo)
{
    int32 C;

    for (C = 0; C < MAX_NUM_INTERIOR_NODE_LINKS; C++)
    {
        if (ConnectsToGiven[LinkedTo][C] == Node)
            return;
    }

    for (C = 0; C < MAX_NUM_INTERIOR_NODE_LINKS; C++)
    {
        if (ConnectsToGiven[LinkedTo][C] < 0)
        {
            ConnectsToGiven[LinkedTo][C] = Node;
            return;
        }
    }
}

void SetOneAdjacentNodeForThisNode(int32 Region, int8 Node, int32 AdjRegion, int32 AdjNode, int32 FreeSlot, int32& CurrentAdjacentNode)
{
    ThePaths.pAdjacentNodes[FreeSlot + NUM_PATH_MAP_AREAS][CurrentAdjacentNode].Set(AdjRegion, AdjNode);
    ThePaths.pAdjacentNodesDist[FreeSlot + NUM_PATH_MAP_AREAS][CurrentAdjacentNode] =
        MAX(1, (uint8)MIN(255.0f, (ThePaths.pNodes[Region][Node].GetCoors() - ThePaths.pNodes[AdjRegion][AdjNode].GetCoors()).Magnitude()));
    ThePaths.pAdjacentNodesFlags[FreeSlot + NUM_PATH_MAP_AREAS][CurrentAdjacentNode] = 0;
    ThePaths.pNodes[FreeSlot + NUM_PATH_MAP_AREAS][Node].NumberAdjNodes++;
    CurrentAdjacentNode++;
}

void CPathFind::CompleteNewInterior(CNodeAddress* pNearestExteriorNode)
{
    int32 TotalAdjacentNodes, Node, C, CurrentAdjacentNode;

    if (pNearestExteriorNode)
    {
        pNearestExteriorNode->SetEmpty();
    }

    if (!NumNodesGiven)
    {
        bInteriorBeingBuilt = false;
        return;
    }

    uint8 InteriorGroup = NewInteriorSlot + PF_INTERIOR_GROUP_BASE;
    if (NumLinksToExteriorNodes > 0)
    {
        CPathNode* pNode = FindNodePointer(aExteriorNodeLinkedTo[0]);
        InteriorGroup = pNode->Group;
    }

    InteriorID[NewInteriorSlot] = InteriorIDBeingBuilt;

    pNodes[NewInteriorSlot + NUM_PATH_MAP_AREAS] = (CPathNode*)CMemoryMgr::Malloc(NumNodesGiven * sizeof(CPathNode), 0);

    for (Node = 0; Node < NumNodesGiven; Node++)
    {
        pNodes[NewInteriorSlot + NUM_PATH_MAP_AREAS][Node].SetCoors(XCoorGiven[Node], YCoorGiven[Node], ZCoorGiven[Node]);
        pNodes[NewInteriorSlot + NUM_PATH_MAP_AREAS][Node].Address.Set(NewInteriorSlot + NUM_PATH_MAP_AREAS, Node);
        pNodes[NewInteriorSlot + NUM_PATH_MAP_AREAS][Node].Width = 0;
        pNodes[NewInteriorSlot + NUM_PATH_MAP_AREAS][Node].Group = InteriorGroup;
        pNodes[NewInteriorSlot + NUM_PATH_MAP_AREAS][Node].OnDeadEnd = false;
        pNodes[NewInteriorSlot + NUM_PATH_MAP_AREAS][Node].SwitchedOff = true;
        pNodes[NewInteriorSlot + NUM_PATH_MAP_AREAS][Node].SwitchedOffOriginal = true;
        pNodes[NewInteriorSlot + NUM_PATH_MAP_AREAS][Node].RoadBlock = false;

        pNodes[NewInteriorSlot + NUM_PATH_MAP_AREAS][Node].WaterNode = false;

        pNodes[NewInteriorSlot + NUM_PATH_MAP_AREAS][Node].AlreadyFound = false;
        pNodes[NewInteriorSlot + NUM_PATH_MAP_AREAS][Node].DontWanderHere = DontWanderGiven[Node];
        pNodes[NewInteriorSlot + NUM_PATH_MAP_AREAS][Node].InteriorNode = true;

        pNodes[NewInteriorSlot + NUM_PATH_MAP_AREAS][Node].Speed = 0;
        pNodes[NewInteriorSlot + NUM_PATH_MAP_AREAS][Node].Density = PF_MAX_DENSITY;
        pNodes[NewInteriorSlot + NUM_PATH_MAP_AREAS][Node].SpecialFunction = CPathNode::SPECIAL_NONE;
        pNodes[NewInteriorSlot + NUM_PATH_MAP_AREAS][Node].DistanceToTarget = PF_DISTANCE_UNREACHED;
    }

    for (Node = 0; Node < NumNodesGiven; Node++)
    {
        for (C = 0; C < MAX_NUM_INTERIOR_NODE_LINKS; C++)
        {
            if (ConnectsToGiven[Node][C] >= 0)
            {
                MakeSureLinkExists(Node, ConnectsToGiven[Node][C]);
            }
        }
    }

    TotalAdjacentNodes = 0;
    for (Node = 0; Node < NumNodesGiven; Node++)
    {
        for (C = 0; C < MAX_NUM_INTERIOR_NODE_LINKS; C++)
        {
            if (ConnectsToGiven[Node][C] >= 0)
                TotalAdjacentNodes++;
        }
    }

    pAdjacentNodes[NewInteriorSlot + NUM_PATH_MAP_AREAS] = (CNodeAddress*)CMemoryMgr::Malloc((TotalAdjacentNodes + PF_NUM_SPARE_ADJ_NODES) * sizeof(CNodeAddress), 0);
    pAdjacentNodesDist[NewInteriorSlot + NUM_PATH_MAP_AREAS] = (uint8*)CMemoryMgr::Malloc(TotalAdjacentNodes + PF_NUM_SPARE_ADJ_NODES, 0);
    pAdjacentNodesFlags[NewInteriorSlot + NUM_PATH_MAP_AREAS] = (uint8*)CMemoryMgr::Malloc(TotalAdjacentNodes + PF_NUM_SPARE_ADJ_NODES, 0);

    CurrentAdjacentNode = 0;
    for (Node = 0; Node < NumNodesGiven; Node++)
    {
        pNodes[NewInteriorSlot + NUM_PATH_MAP_AREAS][Node].IndexAdjacentNodes = CurrentAdjacentNode;
        pNodes[NewInteriorSlot + NUM_PATH_MAP_AREAS][Node].NumberAdjNodes = 0;

        for (C = 0; C < MAX_NUM_INTERIOR_NODE_LINKS; C++)
        {
            if (ConnectsToGiven[Node][C] >= 0)
            {
                SetOneAdjacentNodeForThisNode(NewInteriorSlot + NUM_PATH_MAP_AREAS, Node, NewInteriorSlot + NUM_PATH_MAP_AREAS, ConnectsToGiven[Node][C], NewInteriorSlot,
                                              CurrentAdjacentNode);
            }
        }
    }

    for (C = TotalAdjacentNodes; C < TotalAdjacentNodes + PF_NUM_SPARE_ADJ_NODES; C++)
    {
        pAdjacentNodes[NewInteriorSlot + NUM_PATH_MAP_AREAS][C].SetEmpty();
    }

    NumNodes[NewInteriorSlot + NUM_PATH_MAP_AREAS] = NumNodesGiven;
    NumNodesCarNodes[NewInteriorSlot + NUM_PATH_MAP_AREAS] = 0;
    NumNodesPedNodes[NewInteriorSlot + NUM_PATH_MAP_AREAS] = NumNodesGiven;
    NumCarPathLinks[NewInteriorSlot + NUM_PATH_MAP_AREAS] = 0;
    NumAdjNodesOnList[NewInteriorSlot + NUM_PATH_MAP_AREAS] = TotalAdjacentNodes;

    for (int32 C = 0; C < NumLinksToExteriorNodes; C++)
    {
        CNodeAddress Temp;
        Temp.Set(NewInteriorSlot + NUM_PATH_MAP_AREAS, aInteriorNodeLinkedToExterior[C]);
        AddDynamicLinkBetween2Nodes(Temp, aExteriorNodeLinkedTo[C]);
    }

    bInteriorBeingBuilt = false;
}

void CPathFind::AddDynamicLinkBetween2Nodes(CNodeAddress NodeAddress1, CNodeAddress NodeAddress2)
{
    AddDynamicLinkBetween2Nodes_For1Node(NodeAddress1, NodeAddress2);
    AddDynamicLinkBetween2Nodes_For1Node(NodeAddress2, NodeAddress1);
}

void CPathFind::AddDynamicLinkBetween2Nodes_For1Node(CNodeAddress Node, CNodeAddress LinkedToNode)
{
    CPathNode* pNode = &pNodes[Node.GetRegion()][Node.GetIndex()];
    int32 Region = Node.GetRegion();
    int32 FromIndex, ToIndex;

    if (pNode->IndexAdjacentNodes < NumAdjNodesOnList[Region])
    {
        int32 FreeBlock = 0;

        while (!pAdjacentNodes[Region][NumAdjNodesOnList[Region] + FreeBlock * PF_DYNAMIC_LINK_BLOCK_SIZE].IsEmpty())
        {
            FreeBlock++;
        }

        FromIndex = pNode->IndexAdjacentNodes;
        ToIndex = NumAdjNodesOnList[Region] + FreeBlock * PF_DYNAMIC_LINK_BLOCK_SIZE;

        for (int32 C = 0; C < pNode->NumberAdjNodes; C++)
        {
            pAdjacentNodes[Region][ToIndex + C] = pAdjacentNodes[Region][FromIndex + C];
            pAdjacentNodesDist[Region][ToIndex + C] = pAdjacentNodesDist[Region][FromIndex + C];
            pAdjacentNodesFlags[Region][ToIndex + C] = pAdjacentNodesFlags[Region][FromIndex + C];
        }

        if (Region < NUM_PATH_MAP_AREAS)
        {
            for (int32 k = 0; k < MAX_NUM_DYNAMIC_LINKS; k++)
            {
                if (OldAdjNodeIndex[Region][k] < 0)
                {
                    OldAdjNodeIndex[Region][k] = pNode->IndexAdjacentNodes;
                    NewAdjNodeIndex[Region][k] = ToIndex;
                    break;
                }
            }
        }
    }
    else
    {
        ToIndex = pNode->IndexAdjacentNodes;
    }

    pAdjacentNodes[Region][ToIndex + pNode->NumberAdjNodes] = LinkedToNode;
    pAdjacentNodesDist[Region][ToIndex + pNode->NumberAdjNodes] = PF_DYNAMIC_LINK_DIST;
    pAdjacentNodesFlags[Region][ToIndex + pNode->NumberAdjNodes] = 0;

    pNode->NumberAdjNodes++;
    pNode->IndexAdjacentNodes = ToIndex;
}

void CPathFind::RemoveInterior(uint32 ID)
{
    int32 Slot;

    for (Slot = 0; Slot < NUM_PATH_INTERIOR_AREAS; Slot++)
    {
        if (InteriorID[Slot] == ID)
        {
            InteriorID[Slot] = -1;

            for (int32 Region = 0; Region < NUM_PATH_MAP_AREAS; Region++)
            {
                if (pNodes[Region])
                {
                    for (int32 Node = NumNodesCarNodes[Region]; Node < NumNodes[Region]; Node++)
                    {
                        CPathNode* pNode = &pNodes[Region][Node];

                        if (pNode->IndexAdjacentNodes >= NumAdjNodesOnList[Region])
                        {
                            bool bRemovedOne = false;
                            bool bStillOneLeft = false;

                            for (int32 C = 0; C < pNode->NumberAdjNodes; C++)
                            {
                                CNodeAddress TestNode = pAdjacentNodes[Region][pNode->IndexAdjacentNodes + C];

                                if (TestNode.GetRegion() == Slot + NUM_PATH_MAP_AREAS)
                                {
                                    for (int32 Clear = C; Clear < pNode->NumberAdjNodes - 1; Clear++)
                                    {
                                        pAdjacentNodes[pNode->IndexAdjacentNodes + Clear] = pAdjacentNodes[pNode->IndexAdjacentNodes + Clear + 1];
                                    }
                                    pNode->NumberAdjNodes--;
                                    C--;
                                    bRemovedOne = true;
                                }
                                else if (TestNode.GetRegion() >= NUM_PATH_MAP_AREAS)
                                {
                                    bStillOneLeft = true;
                                }
                            }

                            if (bRemovedOne && !bStillOneLeft)
                            {
                                int32 k;
                                for (k = 0; k < PF_DYNAMIC_LINK_BLOCK_SIZE; k++)
                                {
                                    pAdjacentNodes[Region][pNode->IndexAdjacentNodes + k].SetEmpty();
                                }

                                for (k = 0; k < MAX_NUM_DYNAMIC_LINKS; k++)
                                {
                                    if (NewAdjNodeIndex[Region][k] == pNode->IndexAdjacentNodes)
                                    {
                                        pNode->IndexAdjacentNodes = OldAdjNodeIndex[Region][k];
                                        NewAdjNodeIndex[Region][k] = OldAdjNodeIndex[Region][k] = -1;
                                        break;
                                    }
                                }
                            }
                        }
                    }
                }
            }

            CMemoryMgr::Free(pNodes[Slot + NUM_PATH_MAP_AREAS]);
            pNodes[Slot + NUM_PATH_MAP_AREAS] = NULL;

            CMemoryMgr::Free(pAdjacentNodes[Slot + NUM_PATH_MAP_AREAS]);
            pAdjacentNodes[Slot + NUM_PATH_MAP_AREAS] = NULL;

            CMemoryMgr::Free(pAdjacentNodesDist[Slot + NUM_PATH_MAP_AREAS]);
            pAdjacentNodesDist[Slot + NUM_PATH_MAP_AREAS] = NULL;

            CMemoryMgr::Free(pAdjacentNodesFlags[Slot + NUM_PATH_MAP_AREAS]);
            pAdjacentNodesFlags[Slot + NUM_PATH_MAP_AREAS] = NULL;

            NumNodes[Slot + NUM_PATH_MAP_AREAS] = 0;
            NumNodesCarNodes[Slot + NUM_PATH_MAP_AREAS] = 0;
            NumNodesPedNodes[Slot + NUM_PATH_MAP_AREAS] = 0;
            NumCarPathLinks[Slot + NUM_PATH_MAP_AREAS] = 0;
            NumAdjNodesOnList[Slot + NUM_PATH_MAP_AREAS] = 0;
        }
    }
}

CLinkAddress CPathFind::FindLinkBetweenNodes(CNodeAddress Node1, CNodeAddress Node2)
{
    CLinkAddress ReturnVal;

    if (!IsRegionLoaded(Node1))
        return ReturnVal;
    if (!IsRegionLoaded(Node2))
        return ReturnVal;

    int32 Link = 0;
    while (ThePaths.pAdjacentNodes[Node1.GetRegion()][ThePaths.FindNodePointer(Node1)->IndexAdjacentNodes + Link] != Node2)
    {
        Link++;
    }

    ReturnVal = ThePaths.pAdjacentLinks[Node1.GetRegion()][ThePaths.FindNodePointer(Node1)->IndexAdjacentNodes + Link];

    return ReturnVal;
}
