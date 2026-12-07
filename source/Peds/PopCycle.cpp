#include "PopCycle.h"

#include "../Control/gamelogic.h"
#include "../Core/Clock.h"
#include "../Core/General.h"
#include "../Core/Timer.h"
#include "../Core/World.h"
#include "../Maths/Maths.h"
#include "../ModelInfo/ClumpModelInfo.h"
#include "../ModelInfo/ModelInfo.h"
#include "../ModelInfo/PedModelInfo.h"
#include "../Pipes/CustomBuildingRenderer.h"
#include "../Renderer/Streaming.h"
#include "../Renderer/weather.h"
#include "../Vehicles/Vehicle.h"
#include "PlayerPed.h"
#include "population.h"

uint8 CPopCycle::m_nMaxNumPeds[POPCYCLE_TIMESLOTS][POPCYCLE_TIMESOFWEEK][POPCYCLE_ZONETYPES];
uint8 CPopCycle::m_nMaxNumCars[POPCYCLE_TIMESLOTS][POPCYCLE_TIMESOFWEEK][POPCYCLE_ZONETYPES];
uint8 CPopCycle::m_nPercDealers[POPCYCLE_TIMESLOTS][POPCYCLE_TIMESOFWEEK][POPCYCLE_ZONETYPES];
uint8 CPopCycle::m_nPercCops[POPCYCLE_TIMESLOTS][POPCYCLE_TIMESOFWEEK][POPCYCLE_ZONETYPES];
uint8 CPopCycle::m_nPercOther[POPCYCLE_TIMESLOTS][POPCYCLE_TIMESOFWEEK][POPCYCLE_ZONETYPES];
uint8 CPopCycle::m_nPercTypeGroup[POPCYCLE_TIMESLOTS][POPCYCLE_TIMESOFWEEK][POPCYCLE_ZONETYPES][POPCYCLE_TYPEGROUPS];
int32 CPopCycle::m_nCurrentTimeIndex;
int32 CPopCycle::m_nCurrentTimeOfWeek;
int32 CPopCycle::m_nCurrentZoneType;
CZoneInfo* CPopCycle::m_pCurrZoneInfo;
CZone* CPopCycle::m_pCurrZone;

// unconfirmed: none of these names is in the DWARF; the values are the ones the original uses
enum
{
    POPCYCLE_GROUP_DEALERS = 28,
};

enum
{
    MI_TAXI = 420,
    MI_CABBIE = 438,
};

#include "../Core/Globals.h"

void CPopCycle::Update()
{
    switch (CClock::CurrentDay)
    {
        case 0:
        case 7:
            m_nCurrentTimeOfWeek = POPCYCLE_WEEKEND;
            break;
        case 1:
            if (CClock::GetGameClockHours() < 20)
                m_nCurrentTimeOfWeek = POPCYCLE_WEEKEND;
            else
                m_nCurrentTimeOfWeek = POPCYCLE_WEEKDAY;
            break;
        case 2:
        case 3:
        case 4:
        case 5:
            m_nCurrentTimeOfWeek = POPCYCLE_WEEKDAY;
            break;
        case 6:
            if (CClock::GetGameClockHours() >= 20)
                m_nCurrentTimeOfWeek = POPCYCLE_WEEKEND;
            else
                m_nCurrentTimeOfWeek = POPCYCLE_WEEKDAY;
            break;
    }

    m_nCurrentTimeIndex = CClock::GetGameClockHours() / 2;

    CPlayerInfo* pPlayer;
    CVector PlayerPos = FindPlayerCentreOfWorld(CWorld::PlayerInFocus);

    if (PlayerPos.z < WORLD_INTERIOR_MIN_Z || m_pCurrZoneInfo == NULL)
    {
        m_pCurrZoneInfo = CTheZones::GetZoneInfo(&PlayerPos, &m_pCurrZone);
        m_nCurrentZoneType = m_pCurrZoneInfo->ZonePopulationType;
    }
}

void CPopCycle::Display() {}

bool CPopCycle::IsPedInGroup(int32 PedMI, int32 PopGroup)
{
    for (int32 WorldZone = 0; WorldZone < 3; WorldZone++)
    {
        for (int32 PedInGroup = 0; PedInGroup < CPopulation::GetNumPedsInGroup(PopGroup, WorldZone); PedInGroup++)
        {
            if (PedMI == CPopulation::GetPedGroupPed(PopGroup, PedInGroup, WorldZone))
                return true;
        }
    }

    return false;
}

