#include "Accident.h"

#include "../Peds/Ped.h"
// the original's file works out Camera.h and handlingMgr.h's constants at startup (84ea60-84eb00, #383)
#include "../Vehicles/handlingMgr.h"

#include <float.h>

// An accident is free for a medic while its injured ped is still there, nobody is dealing with it, it hasn't been
// healed and the ped isn't in water
bool CAccident::IsFree() const
{
    return m_pInjuredPed && !m_bBeingDealtWith && !m_bHealed && !m_pInjuredPed->m_nPhysicalFlags.bIsInWater;
}

CAccidentManager::CAccidentManager()
{
    for (int i = 0; i < MAX_NUM_ACCIDENTS; i++)
    {
        m_accidents[i].m_pInjuredPed = NULL;
        m_accidents[i].m_bBeingDealtWith = false;
        m_accidents[i].m_bHealed = false;
    }
}

CAccidentManager::~CAccidentManager() {}

CAccidentManager* GetAccidentManager()
{
    static CAccidentManager* spAccidentManager = NULL;
    if (!spAccidentManager)
        spAccidentManager = new CAccidentManager;
    return spAccidentManager;
}
