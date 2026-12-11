#include "Pools.h"

#include "../Buildings/Building.h"
#include "../Collision/ColModel.h"
#include "../Control/Route.h"
#include "../Objects/Object.h"
#include "../Peds/Ped.h"
#include "../Peds/PedIntelligence.h"
#include "../Peds/PlayerPed.h"
#include "../Task/Task.h"
#include "../Vehicles/Heli.h"
#include "../Weapons/ProjectileInfo.h"
#include "Dummy.h"
#include "EntryInfoNode.h"
#include "PtrList.h"
#include "World.h"

#include <new>
#include <stdio.h>
#include <string.h>

CPtrNodeSingleLinkPool* CPools::ms_pPtrNodeSingleLinkPool = NULL;
CPtrNodeDoubleLinkPool* CPools::ms_pPtrNodeDoubleLinkPool = NULL;
CEntryInfoNodePool* CPools::ms_pEntryInfoNodePool = NULL;
CPedPool* CPools::ms_pPedPool = NULL;
CVehiclePool* CPools::ms_pVehiclePool = NULL;
CBuildingPool* CPools::ms_pBuildingPool = NULL;
CObjectPool* CPools::ms_pObjectPool = NULL;
CDummyPool* CPools::ms_pDummyPool = NULL;
CColModelPool* CPools::ms_pColModelPool = NULL;
CTaskPool* CPools::ms_pTaskPool = NULL;
CEventPool* CPools::ms_pEventPool = NULL;
CPointRoutePool* CPools::ms_pPointRoutePool = NULL;
CPedIntelligencePool* CPools::ms_pPedIntelligencePool = NULL;

void CPools::Initialise()
{
    ms_pPtrNodeSingleLinkPool = new CPtrNodeSingleLinkPool(NUM_PTRNODE_SINGLES, "PtrNode Single");
    ms_pPtrNodeDoubleLinkPool = new CPtrNodeDoubleLinkPool(NUM_PTRNODE_DOUBLES, "PtrNode Double");
    ms_pEntryInfoNodePool = new CEntryInfoNodePool(NUM_ENTRYINFONODES, "EntryInfoNode");
    ms_pPedPool = new CPedPool(NUM_PEDS, "Peds");
    ms_pVehiclePool = new CVehiclePool(NUM_VEHICLES, "Vehicles");
    ms_pBuildingPool = new CBuildingPool(NUM_BUILDINGS, "Buildings");
    ms_pObjectPool = new CObjectPool(NUM_OBJECTS, "Objects");
    ms_pDummyPool = new CDummyPool(NUM_DUMMIES, "Dummys");
    ms_pColModelPool = new CColModelPool(NUM_COLMODELS, "ColModel");
    ms_pTaskPool = new CTaskPool(NUM_TASKS, "Task");
    ms_pEventPool = new CEventPool(NUM_EVENTS, "Event");
    ms_pPointRoutePool = new CPointRoutePool(NUM_POINTROUTES, "PointRoute");
    ms_pPedIntelligencePool = new CPedIntelligencePool(NUM_PEDINTELLIGENCES, "PedIntelligence");
}

void CPools::ShutDown()
{
    int32 spaces = ms_pPtrNodeSingleLinkPool->GetNoOfUsedSpaces();

    printf("Shutdown pool started\n");

    delete ms_pPtrNodeSingleLinkPool;
    ms_pPtrNodeSingleLinkPool = NULL;
    delete ms_pPtrNodeDoubleLinkPool;
    ms_pPtrNodeDoubleLinkPool = NULL;
    delete ms_pEntryInfoNodePool;
    ms_pEntryInfoNodePool = NULL;
    delete ms_pPedPool;
    ms_pPedPool = NULL;
    delete ms_pVehiclePool;
    ms_pVehiclePool = NULL;
    delete ms_pBuildingPool;
    ms_pBuildingPool = NULL;
    delete ms_pObjectPool;
    ms_pObjectPool = NULL;
    delete ms_pDummyPool;
    ms_pDummyPool = NULL;
    delete ms_pColModelPool;
    ms_pColModelPool = NULL;
    delete ms_pTaskPool;
    ms_pTaskPool = NULL;
    delete ms_pEventPool;
    ms_pEventPool = NULL;
    delete ms_pPointRoutePool;
    ms_pPointRoutePool = NULL;
    delete ms_pPedIntelligencePool;
    ms_pPedIntelligencePool = NULL;

    printf("Shutdown pool done\n");
}

int32 CPools::GetPedRef(CPed* pPed)
{
    return ms_pPedPool->GetIndex(pPed);
}

CPed* CPools::GetPed(int32 nRef)
{
    return ms_pPedPool->GetAt(nRef);
}

CVehicle* CPools::GetVehicle(int32 nRef)
{
    return ms_pVehiclePool->GetAt(nRef);
}

void CPools::MakeSureSlotInObjectPoolIsEmpty(int32 Slot)
{
    if (!GetObjectPool().GetIsFree(Slot))
    {
        CObject* pOldObject = GetObjectPool().GetSlot(Slot);
        if (pOldObject->ObjectCreatedBy == TEMP_OBJECT)
        {
            CWorld::Remove(pOldObject);
            delete pOldObject;
        }
        else if (!CProjectileInfo::RemoveIfThisIsAProjectile(pOldObject))
        {
            CObject* pNewObject = new CObject(pOldObject->GetModelIndex(), false);
            CWorld::Remove(pOldObject);
            // a whole pool slot (CObjectPoolSlot's size)
            memcpy((void*)pNewObject, (void*)pOldObject, CObjectPool::GetStorageSize());
            CWorld::Add(pNewObject);
            pOldObject->m_pRwObject = NULL;
            delete pOldObject;
            pNewObject->pReferences = NULL;
        }
    }
}

// the pools sized by hand in Pools.h must hold their largest classes, or a class that outgrew its slot would be
// written past it; checked on 64-bit only
#include "../Event/Events.h"
#include "../Peds/CivilianPed.h"
#include "../Task/TaskGoTo.h"
#include "../Vehicles/Planes.h"
static_assert(sizeof(CCivilianPed) <= sizeof(CPedPool::StorageType), "CPedPool's slot is too small");
static_assert(sizeof(void*) != 8 || sizeof(CEventDamage) <= sizeof(CEventPool::StorageType), "CEventPool's slot is too small");
static_assert(sizeof(void*) != 8 || sizeof(CPlane) <= sizeof(CVehiclePool::StorageType), "CVehiclePool's slot is too small");
static_assert(sizeof(void*) != 8 || sizeof(CHeli) <= sizeof(CVehiclePool::StorageType), "CVehiclePool's slot is too small");
