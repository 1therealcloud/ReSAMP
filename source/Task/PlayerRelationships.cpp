#include "PlayerRelationships.h"

#include "../Peds/Ped.h"
#include "../Peds/PedIntelligence.h"
#include "TaskTypes.h"

#include <stddef.h>
// the original's file works out Camera.h and handlingMgr.h's constants at startup (851cf0-851d90, #383)
#include "../Core/Camera.h"
#include "../Vehicles/handlingMgr.h"

CPlayerRelationshipRecorder* GetPlayerRelationshipRecorder()
{
    static CPlayerRelationshipRecorder* pRecorder;

    if (pRecorder == NULL)
        pRecorder = new CPlayerRelationshipRecorder;

    return pRecorder;
}

CPlayerRelationshipRecorder::CPlayerRelationshipRecorder()
{
    Flush();
}

CPlayerRelationshipRecorder::~CPlayerRelationshipRecorder()
{
    Flush();
}

void CPlayerRelationshipRecorder::Flush()
{
    int i;
    for (i = 0; i < MAX_PLAYER_RELATIONSHIPS; i++)
    {
        m_records[i].m_pPed = NULL;
        m_records[i].m_iType = 0;
    }
}

void CPlayerRelationshipRecorder::ClearRelationshipWithPlayer(const CPed* pPed)
{
    int i;
    for (i = 0; i < MAX_PLAYER_RELATIONSHIPS; i++)
    {
        if (m_records[i].m_pPed == pPed)
        {
            m_records[i].m_pPed = NULL;
            m_records[i].m_iType = 0;
            return;
        }
    }
}
