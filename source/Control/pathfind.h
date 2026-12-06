// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"
#include "../Maths/Vector.h"

#include <stddef.h>

// the path map's regions: 8 x 8 regions of 750 m over the 6000 m square map (from -3000, -3000), indexed X + Y * 8,
// then 8 slots for interiors' node lists (regions 64-71)
#define NUM_PATH_MAP_AREA_X 8
#define NUM_PATH_MAP_AREA_Y 8
#define NUM_PATH_MAP_AREAS (NUM_PATH_MAP_AREA_X * NUM_PATH_MAP_AREA_Y)
#define NUM_PATH_INTERIOR_AREAS 8
#define PATH_MAP_AREA_SIZE 750.0f
#define PATH_MAP_HALF_WIDTH 3000.0f // same as WORLD_HALF_SIZE (World.h)

// DoPathSearch's hash table of open nodes, by distance to the target modulo its size
#define PF_HASH_TABLE_SIZE 512

// The areas SwitchRoadsOffInArea remembers, to switch the nodes of regions loaded later
#define MAX_NUM_NODE_SWITCHES 64

// A node given dynamic links has its adjacent nodes moved to a block of spare slots past its region's list
#define PF_DYNAMIC_LINK_BLOCK_SIZE 12
#define PF_NUM_SPARE_ADJ_NODES (CPathFind::MAX_NUM_DYNAMIC_LINKS * PF_DYNAMIC_LINK_BLOCK_SIZE)

// The two node graphs a search can use
#define PFGRAPH_CARS 0
#define PFGRAPH_PEDS 1

// A node's DistanceToTarget while no path search has reached it
#define PF_DISTANCE_UNREACHED 0x7ffe

#define EMPTY_NODE_REGION 0xffff
#define EMPTY_LINK_ADDRESS 0xffff

// InteriorID's value for a free interior slot
#define PF_EMPTY_INTERIOR_ID 0xffffffff

// Nodes' and links' coordinates and nodes' widths are stored in eighths of a unit: a Width over 8 is the width in
// units, over 16 half of it
#define PF_COORS_SCALE 8.0f
#define PF_HALF_WIDTH_SCALE 16.0f

// A node's Density's highest value (4 bits): interior nodes get it, and the ped creation draws its threshold below it
#define PF_MAX_DENSITY 15

// The path searches' distances: no cutoff (and larger than any distance found), the distance given back when there is
// no path, and the closest-node searches' starting distance
#define PF_HUGE_DIST 999999.9f
#define PF_NO_PATH_DIST 100000.0f
#define PF_NODE_SEARCH_START_DIST 10000.0f

// DoPathSearch: it gives up this many nodes short of aNodesToBeCleared's end, and a backtracking step sets its
// neighbour counter past any node's count to end the loop
#define PF_CLEAR_LIST_MARGIN 50
#define PF_NEIGHBOURS_DONE 29030

// CountFloodFillGroups: the group a node gets when the colour count wraps to 0 in Group's byte
#define PF_WRAPPED_COLOUR_GROUP 128

// FindNextNodeWandering: past this distance (or the node's width) from the current node it starts from the nearest
// node instead. Its Direction and the direction it finds are compass octants, 0 north (+y), clockwise to 7 north-west
#define PF_WANDER_MAX_NODE_DIST 7.0f
#define PF_DIR_NORTH 0
#define PF_DIR_NORTH_EAST 1
#define PF_DIR_EAST 2
#define PF_DIR_SOUTH_EAST 3
#define PF_DIR_SOUTH 4
#define PF_DIR_SOUTH_WEST 5
#define PF_DIR_WEST 6
#define PF_DIR_NORTH_WEST 7

// GeneratePedCreationCoors and its interior form: the margin added to the outer radius for the nodes tried, the tries
// at a node and at a point on its link, the visibility sphere's radius, the ground probe's height above the point and
// the most the ground may differ; interiors' nodes are within 50 units and above 900
#define PF_PED_CREATION_RANGE_MARGIN 30.0f
#define PF_PED_CREATION_TRIES 300
#define PF_PED_CREATION_INTERIOR_TRIES 200
#define PF_PED_CREATION_POINT_TRIES 5
#define PF_PED_CREATION_VISIBLE_RADIUS 2.0f
#define PF_PED_CREATION_GROUND_PROBE 2.0f
#define PF_PED_CREATION_MAX_GROUND_DIFF 3.0f
#define PF_INTERIOR_PED_CREATION_RANGE 50.0f
#define PF_INTERIOR_MIN_Z 900.0f

// TestCoorsCloseness: the search's node cutoff, and the path distance that counts as close
#define PF_CLOSENESS_NODE_CUTOFF 50.0f
#define PF_CLOSENESS_DIST 100.0f

// CalcRoadDensity: the square round the point whose car nodes count, and the lane length that makes a density of 1
#define PF_ROAD_DENSITY_RANGE 80.0f
#define PF_ROAD_DENSITY_SCALE 2500.0f

// The closest-node searches: the scale on a node's distance, the weight of its height difference and of its distance
// to its links, how far out (in rings of regions) FindNodeClosestToCoors looks, the nodes Find2NodesForCarCreation
// takes and the weight FindNodeClosestToCoorsFavourDirection puts on the direction
#define PF_CLOSEST_NODE_DIST_SCALE 0.3f
#define PF_NODE_SEARCH_Z_WEIGHT 3.0f
#define PF_CLOSEST_NODE_LINK_WEIGHT 0.2f
#define PF_NUM_SEARCH_RINGS 5 // rings 1 to 4 round the centre region
#define PF_CAR_CREATION_NUM_NODES 4
#define PF_FAVOUR_DIRECTION_WEIGHT 20.0f

// The node switches TidyUpNodeSwitchesAfterMission keeps (presumably the ones set up before any mission), and the
// neighbours to switch that make a node a junction, where a switch stops spreading along the road
#define PF_NUM_PERMANENT_NODE_SWITCHES 54
#define PF_JUNCTION_NUM_NEIGHBOURS 3

// FindNodeCoorsForScript's offset to the side of a node with width, plus its half width
#define PF_SCRIPT_NODE_SIDE_OFFSET 2.7f
// TakeWidthIntoAccountForWandering/ForCoors: the scale on the seed's nibble (-7 to 8) times the width
#define PF_WANDER_WIDTH_SPREAD 0.00775f
// OneWayLaneOffset: a link's Width over this is its offset in lanes
#define PF_ONE_WAY_LANE_WIDTH_SCALE 86.4f

// UpdateStreaming: it runs when the time crosses a multiple of 512 ms, and loads the regions within these ranges of
// the player (and of LoadSceneForPathNodes' centre), and of the extra position and mission vehicles
#define PF_STREAMING_PERIOD_MASK 511
#define PF_PLAYER_STREAM_RANGE 350.0f
#define PF_EXTRA_STREAM_RANGE 300.0f

// Interiors: the cutoff for an interior node's nearest exterior node, the group an interior's nodes get when it has no
// link outside (its slot added), and the distance a dynamic link is given
#define PF_INTERIOR_EXTERIOR_NODE_RANGE 3.0f
#define PF_INTERIOR_GROUP_BASE 100
#define PF_DYNAMIC_LINK_DIST 5

class CMatrix;
class CNodeRoute;
class CPathInfoForObject;
class CTempNode;
class CTempPathNode;

struct CNodesSwitchedOnOrOff
{
    float MinX;
    float MaxX;
    float MinY;
    float MaxY;
    float MinZ;
    float MaxZ;
    bool bOff;
    bool bCars;
};

class CNodeAddress
{
    uint16 Region;
    uint16 Index;

public:
    CNodeAddress()
    {
        SetEmpty();
    }
    uint32 GetRegion() const
    {
        return Region;
    }
    uint32 GetIndex() const
    {
        return Index;
    }
    void Set(uint32 ArgRegion, uint32 ArgIndex)
    {
        Region = ArgRegion;
        Index = ArgIndex;
    }
    void SetEmpty()
    {
        Region = EMPTY_NODE_REGION;
    }
    bool IsEmpty() const
    {
        return Region == EMPTY_NODE_REGION;
    }
    bool IsInterior();
    bool operator==(const CNodeAddress& Other) const
    {
        return Region == Other.Region && Index == Other.Index;
    }
    bool operator!=(const CNodeAddress& Other) const
    {
        return Region != Other.Region || Index != Other.Index;
    }
    bool operator<(const CNodeAddress& Other) const
    {
        return Region < Other.Region || (Region == Other.Region && Index < Other.Index);
    }
};

class CLinkAddress
{
    uint16 Address;

public:
    CLinkAddress()
    {
        SetEmpty();
    }
    uint32 GetRegion() const
    {
        return Address >> 10;
    }
    uint32 GetIndex() const
    {
        return Address & 0x3ff;
    }
    void Set(uint32, uint32);
    void SetEmpty()
    {
        Address = EMPTY_LINK_ADDRESS;
    }
    bool IsEmpty() const
    {
        return Address == EMPTY_LINK_ADDRESS;
    }
    bool operator==(const CLinkAddress& Other)
    {
        return Address == Other.Address;
    }
    bool operator!=(const CLinkAddress& Other)
    {
        return Address != Other.Address;
    }
};

// a link's direction from its byte
#define DIRB_TO_FLT(d) ((d) * 0.01f)

class CPathNode
{
public:
    // SpecialFunction's values
    enum
    {
        SPECIAL_NONE,
        SPECIAL_PARKING_PARALLEL,
        SPECIAL_PARKING_PERPENDICULAR,
        SPECIAL_VALET,
        SPECIAL_NIGHTCLUB,
        SPECIAL_DELIVERIES,
        SPECIAL_VALET_UNLOAD,
        SPECIAL_NIGHTCLUB_UNLOAD,
        SPECIAL_DRIVE_THROUGH,
        SPECIAL_DRIVE_THROUGH_WINDOW,
        SPECIAL_DELIVERIES_UNLOAD
    };

private:
    CPathNode* pNext;
    CPathNode* pPrevious;

public:
    int16 CoorsX;
    int16 CoorsY;
    int16 CoorsZ;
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
    CPathNode();
    CPathNode* GetPrevious();
    CPathNode* GetNext();
    void SetPrevious(CPathNode* pPtr);
    void SetNext(CPathNode* pPtr);
    void SetCoors(float X, float Y, float Z)
    {
        CoorsX = X * 8.0f;
        CoorsY = Y * 8.0f;
        CoorsZ = Z * 8.0f;
    }
    void SetCoors(CVector);
    CVector GetCoors()
    {
        return CVector((CoorsX / 8.0f), (CoorsY / 8.0f), (CoorsZ / 8.0f));
    }
    void GetCoors(CVector& v) const
    {
        v = CVector((CoorsX / 8.0f), (CoorsY / 8.0f), (CoorsZ / 8.0f));
    }
};

class CCarPathLink
{
public:
    int16 CoorsX;
    int16 CoorsY;
    CNodeAddress Node1;
    int8 DirXb;
    int8 DirYb;
    uint8 Width;
    uint8 LanesTo : 3;
    uint8 LanesFro : 3;
    uint8 TrafficLightsNode1HasMoreNeighbours : 1;
    uint8 Dummy1 : 1;
    uint8 TrafficLightsCycle : 2;
    uint8 BridgeLights : 1;
    float OneWayLaneOffset();
    void SetCoorsX(float);
    void SetCoorsY(float);
    float GetCoorsX()
    {
        return (CoorsX / 8.0f);
    }
    float GetCoorsY()
    {
        return (CoorsY / 8.0f);
    }
    CVector GetCoors()
    {
        return CVector(GetCoorsX(), GetCoorsY(), 0.0f);
    }
};

class CPathFind
{
public:
    enum
    {
        PF_MAXNUMNODES_INSEARCH = 5000,
    };
    void SetLinksBridgeLights(float MinX, float MaxX, float MinY, float MaxY, bool Value);
    void AllocatePathFindInfoMem();
    uint8 ColourGroups[2];
    CPathNode* apHashTable[512];
    CPathNode* pNodes[NUM_PATH_MAP_AREAS + NUM_PATH_INTERIOR_AREAS];
    CCarPathLink* pLinks[NUM_PATH_MAP_AREAS + NUM_PATH_INTERIOR_AREAS];
    CNodeAddress* pAdjacentNodes[NUM_PATH_MAP_AREAS + NUM_PATH_INTERIOR_AREAS];
    uint8* pAdjacentNodesDist[NUM_PATH_MAP_AREAS + NUM_PATH_INTERIOR_AREAS];
    uint8* pAdjacentNodesFlags[NUM_PATH_MAP_AREAS + NUM_PATH_INTERIOR_AREAS];
    // pAdjacentNodesFlags' bits
    enum
    {
        ANFLAG_CROSSESROAD = 1,
        ANFLAG_TRAFFICLIGHT,
    };
    // 0xda4 and 0xea4, 64 entries each (Init's loop still clears 72 of each)
    CLinkAddress* pAdjacentLinks[NUM_PATH_MAP_AREAS];
    CTempPathNode* pTNodes[NUM_PATH_MAP_AREAS];
    int32 NumNodes[NUM_PATH_MAP_AREAS + NUM_PATH_INTERIOR_AREAS];
    int32 NumNodesCarNodes[NUM_PATH_MAP_AREAS + NUM_PATH_INTERIOR_AREAS];
    int32 NumNodesPedNodes[NUM_PATH_MAP_AREAS + NUM_PATH_INTERIOR_AREAS];
    int32 NumCarPathLinks[NUM_PATH_MAP_AREAS + NUM_PATH_INTERIOR_AREAS];
    int32 NumAdjNodesOnList[NUM_PATH_MAP_AREAS + NUM_PATH_INTERIOR_AREAS];
    enum
    {
        MAX_NUM_DYNAMIC_LINKS = 16,
    };
    int32 OldAdjNodeIndex[NUM_PATH_MAP_AREAS][MAX_NUM_DYNAMIC_LINKS];
    int32 NewAdjNodeIndex[NUM_PATH_MAP_AREAS][MAX_NUM_DYNAMIC_LINKS];
    int32 NodesOnListDuringPathfinding; // 0x3544
    uint32 InteriorID[NUM_PATH_INTERIOR_AREAS];
    int32 NumNodeSwitches; // 0x3568
    CNodesSwitchedOnOrOff NodeSwitches[MAX_NUM_NODE_SWITCHES];
    bool bActiveRequestForRegions; // 0x3c6c
    float RequestMinX;
    float RequestMaxX;
    float RequestMinY;
    float RequestMaxY;
    CPathFind() {}
    void Init();
    void PreparePathData();
    void SavePathFindData();
    void TryToMergeExternalNode(float, float, float, CPathInfoForObject*, float, CTempNode*, int32, uint8);
    void PreparePathDataForType(uint8, CTempNode*, float, CPathInfoForObject*, int32);
    void RemoveNodeFromList(CPathNode* pNode);
    void AddNodeToList(CPathNode* pNode, int32 Dist);
    bool These2NodesAreAdjacent(CNodeAddress Node1, CNodeAddress Node2);
    float CalcDistToAnyConnectingLinks(CPathNode* pNode, CVector SearchCoors);
    int16 FindHashValue(int32 Dist)
    {
        return Dist & (PF_HASH_TABLE_SIZE - 1);
    }
    void StoreNodeInfoCar(int16 ObjectNum, int16 NodeNum, int8 TypeOfNode, int8 LinkedTo, int16 X, int16 Y, int16 Z, float Width, int8 LanesIn, int8 LanesOut, bool bSwitchedOff,
                          bool bBetweenLevels, uint8 Speed, bool bRoadBlock, bool bWaterNode, uint8 Density, uint8 SpecialFunction);
    void StoreNodeInfoPed(int16 ObjectNum, int16 NodeNum, int8 TypeOfNode, int8 LinkedTo, int16 X, int16 Y, int16 Z, float Width, bool OnRoad, uint8 Density, bool bDontWanderHere,
                          uint8 SpecialFunction);
    void StoreDetachedNodeInfoPed(int32 NodeNumber, int8 TypeOfNode, int32 LinkedTo, float X, float Y, float Z, float Width, bool OnRoad, bool bSwitchedOff, bool bBetweenLevels,
                                  uint8 Density, bool bDontWanderHere, uint8 ArgSpecialFunction, bool bInteriorNode);
    void StoreDetachedNodeInfoCar(int32 NodeNumber, int8 TypeOfNode, int32 LinkedTo, float X, float Y, float Z, float Width, int8 LanesIn, int8 LanesOut, bool bSwitchedOff,
                                  bool bBetweenLevels, uint8 Speed, bool bRoadBlock, bool bWaterNode, uint8 Density, bool bUnderBridge, uint8 ArgSpecialFunction);
    void ArrangeOneNodeList(CPathInfoForObject*, int16);
    bool ThisNodeHasToBeSwitchedOff(CPathNode* pNode);
    bool TestForPedTrafficLight(CNodeAddress Node1, CNodeAddress Node2);
    bool TestCrossesRoad(CNodeAddress Node1, CNodeAddress Node2);
    void FindNextNodeWandering(uint8 GraphType, CVector CurrentCoors, CNodeAddress* pCurrentNode, CNodeAddress* pResultNode, uint8 Direction, uint8* pDirectionFound);
    CVector TakeWidthIntoAccountForWandering(CNodeAddress Node, uint16 RandomSeed);
    int32 FindRegionForCoors(float X, float Y);
    int32 FindXRegionForCoors(float X);
    int32 FindYRegionForCoors(float Y);
    float FindXCoorsForRegion(int32 Region);
    float FindYCoorsForRegion(int32 Region);
    void MarkRegionsForCoors(CVector Coors, float Range);
    void SetPathsNeededAtPosition(const CVector& posn);
    void ReleaseRequestedNodes();
    void AddDynamicLinkBetween2Nodes_For1Node(CNodeAddress Node, CNodeAddress LinkedToNode);
    void ReInit();
    void ComputeRoute(const uint8 GraphType, const CVector& StartCoors, const CVector& TargetCoors, const CNodeAddress& StartNode, CNodeRoute& route);
    void RemoveBadStartNode(CVector StartCoors, CNodeAddress* pNodeList, int16* pNumNodes);
    void DoPathSearch(uint8 GraphType, CVector StartCoors, CNodeAddress StartNode, CVector TargetCoors, CNodeAddress* pNodeList, int16* pNumNodesGiven, int32 NumNodesRequested,
                      float* pDistance, float CutoffDistForNodeSearch, CNodeAddress* pGivenTargetNode, float MaxSearchDistance, bool bDontGoAgainstTraffic,
                      CNodeAddress NodeToAvoid, bool bAmphibiousVehicle, bool bBoat);
    void FindNodeClosestInRegion(CNodeAddress* pNodeFound, uint16 Region, CVector SearchCoors, uint8 GraphType, float* pClosestDist, bool bIgnoreSwitchedOff,
                                 bool bIgnoreAlreadyFound, bool bBoatNodes, bool bIgnoreInteriors);
    CNodeAddress FindNodeClosestToCoors(CVector SearchCoors, uint8 GraphType, float CutoffDist, bool bIgnoreSwitchedOff, bool bIgnoreBetweenLevels, bool bIgnoreAlreadyFound,
                                        bool bBoatNodes, bool bIgnoreInteriors);
    void RecordNodesClosestToCoors(CVector SearchCoors, uint8 GraphType, int32 NoOfNodes, CNodeAddress* ClosestNodes, float CutoffDist, bool bIgnoreSwitchedOff,
                                   bool bIgnoreBetweenLevels, bool bWaterNode, bool bIgnoreInteriors);
    CNodeAddress FindNodeClosestToCoorsFavourDirection(CVector SearchCoors, uint8 GraphType, float DirX, float DirY);
    int32 FindNodeNearCoors(CVector, uint8, float, float);
    uint8 GenerateCarCreationCoors(float, float, float, float, float, float, bool, CVector*, CNodeAddress*, CNodeAddress*, float*, bool);
    float CalcRoadDensity(float TestX, float TestY);
    void SwitchRoadsOffInArea(float MinX, float MaxX, float MinY, float MaxY, float MinZ, float MaxZ, bool SwitchRoadsOff, bool bCars, bool bBackToOriginal);
    void SwitchPedRoadsOffInArea(float MinX, float MaxX, float MinY, float MaxY, float MinZ, float MaxZ, bool SwitchRoadsOff, bool bBackToOriginal);
    void SwitchRoadsOffInAreaForOneRegion(float MinX, float MaxX, float MinY, float MaxY, float MinZ, float MaxZ, bool SwitchRoadsOff, bool bCars, int32 Region,
                                          bool bBackToOriginal);
    void SwitchOffNodeAndNeighbours(CPathNode* pNode, CPathNode** ppNextNode1, CPathNode** ppNextNode2, bool bWhatToSwitchTo, bool bBackToOriginal);
    int32 CountNeighboursToBeSwitchedOff(CPathNode* pNode);
    CVector FindNodeCoorsForScript(CNodeAddress Node, bool* pSuccess);
    CVector FindNodeCoorsForScript(CNodeAddress CurrentNode, CNodeAddress NewNode, float* pOrientation, bool* pSuccess);
    void AddDynamicLinkBetween2Nodes(CNodeAddress NodeAddress1, CNodeAddress NodeAddress2);
    CLinkAddress FindLinkBetweenNodes(CNodeAddress Node1, CNodeAddress Node2);
    void LoadPathFindData(int32 Region);
    void LoadPathFindData(rw::Stream* pStream, int32 Region);
    void UnLoadPathFindData(int32 Region);
    void LoadSceneForPathNodes(CVector CenterCoors);
    bool IsWaterNodeNearby(CVector Coors, float Range);
    void Shutdown();
    void UpdateStreaming(bool bForceLoad);
    void StartNewInterior(uint32 ID);
    CNodeAddress AddNodeToNewInterior(float X, float Y, float Z, bool bDontWander, int8 ConnectsTo1, int8 ConnectsTo2, int8 ConnectsTo3, int8 ConnectsTo4, int8 ConnectsTo5,
                                      int8 ConnectsTo6);
    void AddInteriorLink(int32 Node1, int32 Node2);
    void AddInteriorLinkToExternalNode(int32 Node, CNodeAddress ExternalNode);
    void RemoveInteriorLinks(int32 Node);
    CNodeAddress FindNearestExteriorNodeToInteriorNode(int32 Node);
    void CompleteNewInterior(CNodeAddress* pNearestExteriorNode);
    void RemoveInterior(uint32 ID);
    bool AreNodesLoadedForArea(float MinX, float MaxX, float MinY, float MaxY);
    bool IsRegionLoaded(CNodeAddress Node)
    {
        return pNodes[Node.GetRegion()] != NULL;
    }
    bool IsRegionLoaded(CLinkAddress Link)
    {
        return pNodes[Link.GetRegion()] != NULL;
    }
    CPathNode* FindNodePointer(CNodeAddress Node)
    {
        return &pNodes[Node.GetRegion()][Node.GetIndex()];
    }
    CCarPathLink* FindLinkPointer(CLinkAddress Link)
    {
        return &pLinks[Link.GetRegion()][Link.GetIndex()];
    }
    bool Save();
    bool Load();
};

extern CPathFind ThePaths;
extern CNodeAddress EmptyNodeAddress;
// pathfind.cpp's (C linkage, as pathfind.cpp defines it)
extern "C" bool bDontBuildPaths;

inline CPathNode* CPathNode::GetPrevious()
{
    return pPrevious;
}
inline CPathNode* CPathNode::GetNext()
{
    return pNext;
}
inline void CPathNode::SetPrevious(CPathNode* pPtr)
{
    pPrevious = pPtr;
}
inline void CPathNode::SetNext(CPathNode* pPtr)
{
    pNext = pPtr;
}
