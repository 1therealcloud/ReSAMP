#include "../Core/Timer.h"
#include "../Core/World.h"
#include "../Event/Events.h"
#include "../Maths/Maths.h"
#include "../Scripts/ScriptState.h"
#include "../Task/TaskBasic.h"
#include "../Weapons/WeaponInfo.h"
#include "CivilianPed.h"
#include "Ped.h"
#include "PedIntelligence.h"
#include "Population.h"

#define ACTOR_DECISION_MAKER 0x10006 // script handle of DECISION_MAKER_PED_EMPTY

// sa-mp's CActor ctor: COMMAND_CREATE_CHAR and the script setup that follows it
CPed* CPed::CreateScriptActor(int iSkin, const CVector& vecPos, float fRotation)
{
    // COMMAND_CREATE_CHAR, pedtype 5 one unit below the requested position
    CPed* pPed = new CCivilianPed(PEDTYPE_CIVFEMALE, iSkin);
    pPed->GetPedIntelligence()->AddTaskDefault(new CTaskSimpleStandStill(0, true, false, 8.0f), false);
    pPed->SetCharCreatedBy(MISSION_CHAR);
    pPed->m_nPedFlags.bAllowMedicsToReviveMe = false;
    CVector vecPlace = vecPos;
    vecPlace.z -= 1.0f;
    if (vecPlace.z <= -100.0f)
        vecPlace.z = CWorld::FindGroundZForCoord(vecPlace.x, vecPlace.y);
    vecPlace.z += pPed->GetDistanceFromCentreOfMassToBaseOfModel();
    pPed->SetPosition(vecPlace);
    pPed->SetOrientation(0.0f, 0.0f, 0.0f);
    CScriptState::ClearSpaceForMissionEntity(vecPlace, pPed);
    CWorld::Add(pPed);
    CPopulation::ms_nTotalMissionPeds++;

    pPed->SetHeadingDeg(fRotation);
    // COMMAND_SET_CHAR_SUFFERS_CRITICAL_HITS 0
    pPed->m_nPedFlags.bNoCriticalHits = true;
    // COMMAND_SET_CHAR_DECISION_MAKER
    int iDecisionMaker = ACTOR_DECISION_MAKER & 0xFFFF;
    if (CDecisionMakerTypes::ScriptReferenceIndex[iDecisionMaker] != (ACTOR_DECISION_MAKER >> 16) || !CDecisionMakerTypes::m_bIsActive[iDecisionMaker])
        iDecisionMaker = -1;
    pPed->GetPedIntelligence()->SetPedDecisionMakerType(iDecisionMaker);
    return pPed;
}

// sa-mp's CActor dtor
void CPed::DestroyScriptActor(CPed* pPed)
{
    CWorld::Remove(pPed);
    CWorld::RemoveReferencesToDeletedObject(pPed);
    delete pPed;
    CPopulation::ms_nTotalMissionPeds--;
}

void CPed::SetActorProofs(bool bInvulnerable)
{
    // COMMAND_SET_CHAR_PROOFS, sa-mp keeps the collision proof on vulnerable actors
    m_nPhysicalFlags.bNotDamagedByBullets = bInvulnerable;
    m_nPhysicalFlags.bNotDamagedByFlames = bInvulnerable;
    m_nPhysicalFlags.bIgnoresExplosions = bInvulnerable;
    m_nPhysicalFlags.bNotDamagedByCollisions = true;
    m_nPhysicalFlags.bNotDamagedByMelee = bInvulnerable;
}

// CActor::SetHealth, kills through COMMAND_EXPLODE_CHAR_HEAD at <= 0
void CPed::SetActorHealth(float fHealth)
{
    m_nHealth = fHealth;
    if (m_nHealth > 0.0f)
        return;
    CPedDamageResponseCalculator damageResponseCalculator(NULL, 1000.0f, WEAPONTYPE_SNIPERRIFLE, PED_SPHERE_HEAD, false);
    CEventDamage event(NULL, CTimer::GetTimeInMilliseconds(), WEAPONTYPE_SNIPERRIFLE, PED_SPHERE_HEAD, 0, false, m_nPedFlags.bInVehicle);
    if (event.AffectsPed(this))
        damageResponseCalculator.ComputeDamageResponse(this, event.GetDamageResponseData(), true);
    else
        event.GetDamageResponseData().SetDamageCalculated();
    GetPedIntelligence()->AddEvent(event, false);
}

void CPed::NetKill()
{
    // the jetpack task is deleted, not dropped
    CPedIntelligence* pIntel = GetPedIntelligence();
    CTask* pPrimary = pIntel->GetTaskPrimary();
    if (pPrimary && pPrimary->GetTaskType() == CTaskTypes::TASK_SIMPLE_JETPACK)
        pIntel->AddTaskPrimary(nullptr, true);
    ExtinguishPedAndVehicleFire();
    Teleport(GetPosition(), false);
    SetActorHealth(0.0f);
}

void CPed::SetActorRotation(float fAngle)
{
    // as sa-mp's CActor::SetRotation: only the desired heading, the ped turns to it; outside 0..360 is 0
    float fRad;
    if (fAngle > 360.0f || fAngle < 0.0f)
        fRad = 0.0f;
    else if (fAngle > 180.0f)
        fRad = -(PI - (fAngle - 180.0f) * PI / 180.0f);
    else
        fRad = fAngle * PI / 180.0f;
    m_fDesiredHeading = fRad;
}

void CPed::ClearTasksImmediately()
{
    // COMMAND_CLEAR_CHAR_TASKS_IMMEDIATELY
    GetPedIntelligence()->FlushImmediately(true);
}
