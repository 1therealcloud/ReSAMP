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

void CAccidentManager::ReportAccident(CPed* pInjuredPed)
{
    if (pInjuredPed->GetCharCreatedBy() == MISSION_CHAR)
        return;
    if (!pInjuredPed->m_nPedFlags.bAllowMedicsToReviveMe)
        return;
    int i = 0;
    int iFreeSlot = -1;
    for (; i < MAX_NUM_ACCIDENTS; i++)
    {
        if (m_accidents[i].m_pInjuredPed == pInjuredPed)
            return;
        if (!m_accidents[i].m_pInjuredPed && iFreeSlot == -1)
            iFreeSlot = i;
    }
    if (iFreeSlot != -1)
    {
        CAccident& accident = m_accidents[iFreeSlot];
        accident.m_pInjuredPed = pInjuredPed;
        accident.m_bBeingDealtWith = false;
        accident.m_bHealed = false;
        pInjuredPed->RegisterReference((CEntity**)&accident.m_pInjuredPed);
    }
}

CAccidentManager* GetAccidentManager()
{
    static CAccidentManager* spAccidentManager = NULL;
    if (!spAccidentManager)
        spAccidentManager = new CAccidentManager;
    return spAccidentManager;
}
