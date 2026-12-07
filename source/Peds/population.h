// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/Game.h"
#include "../Core/dma.h"
#include "../Maths/Vector.h"
#include "PedType.h"

class CObject;
class CPed;
class CVehicle;
class CVector;

// the world zone a ped group's models are read for (CPopulation::GetNumPedsInGroup, GetPedGroupPed)
enum
{
    POP_WORLD_ZONE_DEFAULT,
    POP_WORLD_ZONE_SF,
    POP_WORLD_ZONE_VEGAS,
    POP_WORLD_ZONES,
};

// a ped model's race (CPopulation::FindPedRaceFromName)
enum
{
    RACE_UNKNOWN,
    RACE_BLACK,
    RACE_WHITE,
    RACE_ORIENTAL,
    RACE_HISPANIC,
};

// CPopulation's ped and car groups: the type groups' (one for each world zone, but where m_TranslationArray shares
// one), the gangs' and the special ones after them, and the most models one group holds; a group's empty slots hold
// POP_GROUP_EMPTY_SLOT
#define NUM_PED_GROUPS 57
#define NUM_POP_PED_GROUPS 33 // m_TranslationArray's rows, the ped groups before the world zones
#define MAX_PEDS_IN_PED_GROUP 21
#define NUM_CAR_GROUPS 34
#define MAX_CARS_IN_CAR_GROUP 23
#define POP_GROUP_EMPTY_SLOT 2000
// the most models a CLoadedCarGroup holds
#define MAX_LOADED_CAR_GROUP_MEMBERS 23
// the most random peds, as Initialise sets it
#define POP_DEFAULT_MAX_PEDS 25
// gangs are kept this much further out than other peds
#define POP_GANG_EXTRA_DIST 30.0f
// ManagePed: the distances past which a random ped goes (always, unless it's culled extra far away, and when off
// screen), and how long a ped seen on screen keeps the larger range
#define POP_PED_REMOVAL_FAR_DIST 65.0f
#define POP_PED_REMOVAL_DIST 54.5f
#define POP_PED_REMOVAL_OFFSCREEN_DIST 25.0f
#define POP_COP_ONSCREEN_KEEP_TIME 10000
#define POP_PED_ONSCREEN_KEEP_TIME 4000
// how long a dead ped lies before it fades: normally, in a frenzy and in a gang war
#define POP_DEAD_PED_FADE_TIME 30000
// ManageAllPopulation's batches of the object and dummy pools (one a frame), and the free ped slots below which
// RemovePedsIfThePoolGetsFull removes one
#define POP_NUM_MANAGE_BATCHES 32
#define POP_MIN_FREE_PED_SLOTS 8

class CLoadedCarGroup
{
public:
    int16 aMembers[MAX_LOADED_CAR_GROUP_MEMBERS];
    void Clear();
    void AddMember(int32 NewMember);
    void RemoveMember(int32 OldMember);
    int32 GetMember(int32 Member);
    int32 CountMembers();
    void SortBasedOnUsage();
};

class CPopulation
{
public:
    static int32 ms_nNumEmergency;
    static int32 ms_nTotalCarPassengerPeds;
    static int32 ms_nTotalCivPeds;
    static int32 ms_nTotalGangPeds;
    static int32 ms_nTotalPeds;
    static int32 ms_nTotalMissionPeds;
    static bool m_bIsHospital;
    static bool m_bMoreCarsAndFewerPeds;
    static float PedDensityMultiplier;
    static void Initialise();
    static int32 FindPedRaceFromName(char* NameString);
    static void ManageAllPopulation();
    static void LoadPedGroups();
    static void LoadCarGroups();
    static float FindDummyDistForModel(int32 ModelIndex);
    static bool PedMICanBeCreatedAtAttractor(int32 MI);
    static bool PedMICanBeCreatedInInterior(int32 MI);
    static bool IsMale(const int32 iOccupation);
    static bool IsFemale(const int32 iOccupation);
    static bool IsSkateable(const CVector& vPos);
    static float PedCreationDistMultiplier();
    static bool IsSunbather(const int32 iModelID);
    static void RemoveSpecificDriverModelsForCar(int32 CarMI);
    static void RemoveAllRandomPeds();
    static void ConvertToDummyObject(CObject* pObject);
    static void ConvertToRealObject(class CDummyObject* pDummyObject);
    static bool TestRoomForDummyObject(CObject* pObject);
    static void RemovePedsIfThePoolGetsFull();
    static void ManageDummy(class CDummy* pDummy, const CVector& vecCentre);
    static void ManagePed(CPed* pPed, const CVector& vecCentre);
    static void ManageObject(CObject* pObj, const CVector& vecCentre);
    static void UpdatePedCount(CPed* pPed, uint8 AddOrSub);
    static bool TestSafeForRealObject(class CDummyObject* pDummy);
    static int32 MaxNumberOfPedsInUse;
    static int32 NumMiamiViceCops;
    static uint16 m_PedGroups[NUM_PED_GROUPS][MAX_PEDS_IN_PED_GROUP];

private:
    static int16 m_nNumPedsInGroup[NUM_PED_GROUPS];

public:
    static uint32 m_TranslationArray[NUM_POP_PED_GROUPS][POP_WORLD_ZONES];
    static int32 CurrentWorldZone;
    static int32 m_AllRandomPedsThisType;
    static int32 ms_nNumGang[NUM_GANGS];
    static int32 ms_nNumDealers;
    static int32 ms_nNumCop;
    static int32 ms_nNumCivMale;
    static int32 ms_nNumCivFemale;
    static bool m_bOnlyCreateRandomGangMembers;
    static bool m_bDontCreateRandomGangMembers;
    static bool m_bDontCreateRandomCops;
    static void RemovePed(CPed* pPed);
    // takes the ped out of its vehicle and deletes it
    static void RemoveThisPed(CPed* pPed);

private:
    static uint16 m_CarGroups[NUM_CAR_GROUPS][MAX_CARS_IN_CAR_GROUP];
    static int16 m_nNumCarsInGroup[NUM_CAR_GROUPS];

public:
    static CLoadedCarGroup m_AppropriateLoadedCars;
    static CLoadedCarGroup m_InAppropriateLoadedCars;
    static CLoadedCarGroup m_LoadedBoats;
    // nothing defines or reads them yet
    static CVector RegenerationPoint_a;
    static CVector RegenerationPoint_b;
    static CVector RegenerationFront;
    static bool bZoneChangeHasHappened;
    static void Shutdown();
    static void Update();
    static void ManagePopulation();
    static bool ArePedStatsCompatible(int32 pedStat1, int32 pedStat2);
    static bool PedMICanBeCreatedAtThisAttractor(int32 MI, char* pBrain);
    static void MoveCarsAndPedsOutOfAbandonedZones();
    // declared only
    static void FindCollisionZoneForCoors(CVector*, int32*, eLevelName*);
    static bool IsPointInSafeZone(CVector*);
    static void FindClosestZoneForCoors(CVector*, int32*, eLevelName, eLevelName);
    // the group accessors
    static int32 GetPedGroupPed(int32 PedGroup, int32 PedWithinGroup, int32 WorldZone)
    {
        int32 Result = m_PedGroups[m_TranslationArray[PedGroup][WorldZone]][PedWithinGroup];
        return Result;
    }
    static void SetPedGroupPed(int32 TotalPedGroup, int32 PedWithinGroup, int32 MI)
    {
        m_PedGroups[TotalPedGroup][PedWithinGroup] = MI;
    }
    static void SetPedGroupPedIsEmpty(int32 TotalPedGroup, int32 PedWithinGroup)
    {
        m_PedGroups[TotalPedGroup][PedWithinGroup] = POP_GROUP_EMPTY_SLOT;
    }
    static void SetCarGroupCar(int32 CarGroup, int32 CarWithinGroup, int32 MI)
    {
        m_CarGroups[CarGroup][CarWithinGroup] = MI;
    }
    static void SetCarGroupCarIsEmpty(int32 CarGroup, int32 CarWithinGroup)
    {
        m_CarGroups[CarGroup][CarWithinGroup] = POP_GROUP_EMPTY_SLOT;
    }
    static int32 GetNumPedsInGroup(int32 PedGroup, int32 WorldZone)
    {
        return m_nNumPedsInGroup[m_TranslationArray[PedGroup][WorldZone]];
    }
    static void SetNumPedsInGroup(int32 TotalPedGroup, int32 Num)
    {
        m_nNumPedsInGroup[TotalPedGroup] = Num;
    }
    static void SetNumCarsInGroup(int32 CarGroup, int32 Num);
    static bool IsCarInCarGroup(int32 CarGroup, int32 MI);
};

inline void CPopulation::SetNumCarsInGroup(int32 CarGroup, int32 Num)
{
    m_nNumCarsInGroup[CarGroup] = Num;
}

inline bool CPopulation::IsCarInCarGroup(int32 CarGroup, int32 MI)
{
    for (int32 C = 0; C < m_nNumCarsInGroup[CarGroup]; C++)
    {
        if (m_CarGroups[CarGroup][C] == MI)
            return true;
    }
    return false;
}
