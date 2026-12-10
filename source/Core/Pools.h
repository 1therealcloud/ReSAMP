#pragma once

#include "../Templates/Pool.h"
#include "dma.h"

class CBuilding;
class CColModel;
class CPlayerPed;
class CDummy;
class CEntryInfoNode;
class CEvent;
class CHeli;
class CPlane;
class CObject;
class CObjectPoolSlot;
class CPed;
class CPedIntelligence;
class CPointRoute;
class CPtrNodeDoubleLink;
class CPtrNodeSingleLink;
class CTask;
class CVehicle;

// CPools::Initialise's pool sizes
#define NUM_PTRNODE_SINGLES 300000
#define NUM_PTRNODE_DOUBLES 210000
#define NUM_ENTRYINFONODES 50000
#define NUM_PEDS 240
#define NUM_VEHICLES 710
#define NUM_BUILDINGS 20000
#define NUM_OBJECTS 3100
#define NUM_DUMMIES 16000
#define NUM_COLMODELS 0x7EFF
#define NUM_TASKS 1524
#define NUM_EVENTS 456
#define NUM_POINTROUTES 64
#define NUM_PEDINTELLIGENCES NUM_PEDS

// the slots sized by hand, in bytes: each is its pool's largest class's size (Pools.cpp checks them on 64-bit)
#if !defined(__aarch64__) && !defined(_WIN64) && !defined(__LP64__)
#define TASK_POOL_SLOT_SIZE 128
#define EVENT_POOL_SLOT_SIZE 68
#else
#define TASK_POOL_SLOT_SIZE 168
#define EVENT_POOL_SLOT_SIZE 88
#endif
// the 64-bit vehicle slot: CPlane's size on x86-64, with CPhysical::m_nSectorListStamp
#define VEHICLE_POOL_SLOT_SIZE_64 3144

typedef class CPool<CPtrNodeSingleLink, CPtrNodeSingleLink> CPtrNodeSingleLinkPool;

typedef class CPool<CPtrNodeDoubleLink, CPtrNodeDoubleLink> CPtrNodeDoubleLinkPool;

typedef class CPool<CEntryInfoNode, CEntryInfoNode> CEntryInfoNodePool;

// sa-mp: players and actors (civilians) are the only peds, so the slot is a player's, not a cop's
typedef class CPool<CPed, CPlayerPed> CPedPool;

// each pool's second argument is its largest class, which 64-bit pointers change. On 64-bit the vehicle slot is sized
// by hand: CPlane as the argument would need its header in every unit that reads the pool
#if !defined(__aarch64__) && !defined(_WIN64) && !defined(__LP64__)
typedef class CPool<CVehicle, CHeli> CVehiclePool;
#else
typedef class CPool<CVehicle, char[VEHICLE_POOL_SLOT_SIZE_64]> CVehiclePool;
#endif

typedef class CPool<CBuilding, CBuilding> CBuildingPool;

typedef class CPool<CObject, CObjectPoolSlot> CObjectPool;

typedef class CPool<CDummy, CDummy> CDummyPool;

typedef class CPool<CColModel, CColModel> CColModelPool;

typedef class CPool<CTask, char[TASK_POOL_SLOT_SIZE]> CTaskPool;

typedef class CPool<CEvent, char[EVENT_POOL_SLOT_SIZE]> CEventPool;

typedef class CPool<CPointRoute, CPointRoute> CPointRoutePool;


typedef class CPool<CPedIntelligence, CPedIntelligence> CPedIntelligencePool;

class CPools
{
public:
    static CPtrNodeSingleLinkPool* ms_pPtrNodeSingleLinkPool;
    static CPtrNodeDoubleLinkPool* ms_pPtrNodeDoubleLinkPool;
    static CEntryInfoNodePool* ms_pEntryInfoNodePool;
    static CPedPool* ms_pPedPool;
    static CVehiclePool* ms_pVehiclePool;
    static CBuildingPool* ms_pBuildingPool;
    static CObjectPool* ms_pObjectPool;
    static CDummyPool* ms_pDummyPool;
    static CColModelPool* ms_pColModelPool;
    static CTaskPool* ms_pTaskPool;
    static CEventPool* ms_pEventPool;
    static CPointRoutePool* ms_pPointRoutePool;
    static CPedIntelligencePool* ms_pPedIntelligencePool;
    // saves only the ped and object pools, and stops if the peds fail
    static bool Save()
    {
        if (!SavePedPool())
            return false;
        return SaveObjectPool();
    }
    static bool Load()
    {
        if (!LoadPedPool())
            return false;
        return LoadObjectPool();
    }
    static bool SavePedPool();
    static bool LoadPedPool();
    static bool SaveVehiclePool();
    static bool LoadVehiclePool();
    static bool SaveObjectPool();
    static bool LoadObjectPool();
    static bool SavePedTasks();
    static bool LoadPedTasks();
    static void MakeSureSlotInObjectPoolIsEmpty(int32 Slot);
    static void Initialise();
    static void ShutDown();
    static CPtrNodeSingleLinkPool& GetPtrNodeSingleLinkPool()
    {
        return *ms_pPtrNodeSingleLinkPool;
    }
    static CPtrNodeDoubleLinkPool& GetPtrNodeDoubleLinkPool()
    {
        return *ms_pPtrNodeDoubleLinkPool;
    }
    static CEntryInfoNodePool& GetEntryInfoNodePool()
    {
        return *ms_pEntryInfoNodePool;
    }
    static CPedPool& GetPedPool()
    {
        return *ms_pPedPool;
    }
    static CVehiclePool& GetVehiclePool()
    {
        return *ms_pVehiclePool;
    }
    static CBuildingPool& GetBuildingPool()
    {
        return *ms_pBuildingPool;
    }
    static CObjectPool& GetObjectPool()
    {
        return *ms_pObjectPool;
    }
    static CDummyPool& GetDummyPool()
    {
        return *ms_pDummyPool;
    }
    static CColModelPool& GetColModelPool()
    {
        return *ms_pColModelPool;
    }
    static CTaskPool& GetTaskPool()
    {
        return *ms_pTaskPool;
    }
    static CEventPool& GetEventPool()
    {
        return *ms_pEventPool;
    }
    static CPointRoutePool& GetPointRoutePool()
    {
        return *ms_pPointRoutePool;
    }
    static CPedIntelligencePool& GetPedIntelligencePool()
    {
        return *ms_pPedIntelligencePool;
    }
    static int32 GetPedRef(CPed* pPed);
    static CPed* GetPed(int32 nRef);
    static CVehicle* GetVehicle(int32 nRef);
};
