// what is left of CTheScripts once the scm interpreter is gone: the state the engine, the native brains and the
// network code still read or write
#include "ScriptState.h"

#include "../Animation/RpAnimBlend.h"
#include "../Collision/ColModel.h"
#include "../Collision/ColPoint.h"
#include "../Collision/Collision.h"
#include "../Control/carctrl.h"
#include "../Core/Camera.h"
#include "../Core/Entity.h"
#include "../Core/Fire.h"
#include "../Core/Pools.h"
#include "../Core/Timer.h"
#include "../Core/World.h"
#include "../Core/player.h"
#include "../Event/Events.h"
#include "../FrontEnd/Frontend.h"
#include "../FrontEnd/Radar.h"
#include "../Maths/Maths.h"
#include "../Maths/Rect.h"
#include "../Maths/matrix.h"
#include "../ModelInfo/ModelInfo.h"
#include "../ModelInfo/VehicleModelInfo.h"
#include "../Objects/Object.h"
#include "../Peds/Ped.h"
#include "../Peds/PedAttractor.h"
#include "../Peds/PedGroup.h"
#include "../Peds/PedIntelligence.h"
#include "../Peds/PlayerPed.h"
#include "../Peds/population.h"
#include "../Renderer/2DEffect.h"
#include "../Renderer/Shadows.h"
#include "../Renderer/font.h"
#include "../Renderer/sprite2d.h"
#include "../RwStuff/TxdStore.h"
#include "../Task/TaskBasic.h"
#include "../Task/TaskCar.h"
#include "../Task/TaskCarAccessories.h"
#include "../Task/TaskGoTo.h"
#include "../Vehicles/Automobile.h"
#include "../Vehicles/Bike.h"
#include "../Vehicles/Heli.h"
#include "../Vehicles/Planes.h"
#include "../Vehicles/Vehicle.h"
#include "../skeleton/skeleton.h"
#include <tracy/Tracy.hpp>

// Camera.cpp
extern "C" bool gAllowScriptedFixedCameraCollision;

bool CScriptState::bUseMessageFormatting;
uint16 CScriptState::MessageCentre;
uint16 CScriptState::MessageWidth;
const bool CScriptState::DbgFlag = FALSE;
bool CScriptState::bPlayerIsOffTheMap;
uint8 CScriptState::RadarZoomValue;
bool CScriptState::RadarShowBlipOnAllLevels;
bool CScriptState::HideAllFrontEndMapBlips;
bool CScriptState::bDisplayHud;
float CScriptState::fCameraHeadingWhenPlayerIsAttached;
float CScriptState::fCameraHeadingStepWhenPlayerIsAttached;
bool CScriptState::bEnableCraneRaise;
bool CScriptState::bEnableCraneLower;
bool CScriptState::bEnableCraneRelease;
EScriptCrossHair CScriptState::bDrawCrossHair;
bool CScriptState::bAddNextMessageToPreviousBriefs;
bool CScriptState::bDrawOddJobTitleBeforeFade;
bool CScriptState::bDrawSubtitlesBeforeFade;
bool CScriptState::bMiniGameInProgress;
int32 CScriptState::bStuntBonusEnabled;
int16 CScriptState::CardStack[NUM_CARDS_IN_STACK];
int16 CScriptState::CardStackPosition;

void CScriptState::Init()
{
    bMiniGameInProgress = false;
    bPlayerIsOffTheMap = false;
    RadarZoomValue = 0;
    RadarShowBlipOnAllLevels = false;
    HideAllFrontEndMapBlips = false;
    bDisplayHud = true;
    fCameraHeadingWhenPlayerIsAttached = 0.0f;
    fCameraHeadingStepWhenPlayerIsAttached = 0.0f;

    bEnableCraneRaise = true;
    bEnableCraneLower = true;
    bEnableCraneRelease = true;

    bDrawCrossHair = SCRIPT_CROSSHAIR_OFF;

    gAllowScriptedFixedCameraCollision = false;

    bAddNextMessageToPreviousBriefs = true;

    bDrawOddJobTitleBeforeFade = true;
    bDrawSubtitlesBeforeFade = true;

    // on until the server turns it off
    bStuntBonusEnabled = 1;

    bUseMessageFormatting = false;
    MessageCentre = 0;
    MessageWidth = 0;

    CScripted2dEffects::Init();
    CTaskSequences::Init();
    CPedGroups::Init();
    CInformFriendsEventQueue::Init();
    CInformGroupEventQueue::Init();
    CDecisionMakerTypes::GetDecisionMakerTypes()->Init();
}

bool CUpsideDownCarCheck::IsCarUpsideDown(const CVehicle* pVehicleToCheck)
{
    uint32 nNumWheelsOnGround = 0;

    if (pVehicleToCheck->GetBaseVehicleType() == VEHICLE_TYPE_CAR)
        nNumWheelsOnGround = ((CAutomobile*)pVehicleToCheck)->nNoOfContactWheels;
    else if (pVehicleToCheck->GetBaseVehicleType() == VEHICLE_TYPE_BIKE)
        nNumWheelsOnGround = ((CBike*)pVehicleToCheck)->nNoOfContactWheels;

    if ((pVehicleToCheck->GetMatrix().GetUp().z < UPSIDEDOWN_CAR_MAX_UP_Z && nNumWheelsOnGround < 4) || pVehicleToCheck->GetMatrix().GetUp().z < 0.0f)
    {
        if (pVehicleToCheck->CanPedStepOutCar(false))
            return true;
    }
    return false;
}

int32 CScriptState::GetNewUniqueScriptThingIndex(int32 ArrayIndex, uint8 ArrayToUse)
{
    int32 UniqueId = -1;

    switch (ArrayToUse)
    {
        case SCRIPT_THING_FIRE:
            if (gFireManager.m_Fires[ArrayIndex].ScriptReferenceIndex < SCRIPT_THING_MAX_REFERENCE)
                gFireManager.m_Fires[ArrayIndex].ScriptReferenceIndex++;
            else
                gFireManager.m_Fires[ArrayIndex].ScriptReferenceIndex = 1;
            UniqueId = (gFireManager.m_Fires[ArrayIndex].ScriptReferenceIndex << SCRIPT_THING_REFERENCE_SHIFT) | ArrayIndex;
            break;
        case SCRIPT_THING_2D_EFFECT:
            if (CScripted2dEffects::ScriptReferenceIndex[ArrayIndex] < SCRIPT_THING_MAX_REFERENCE)
                CScripted2dEffects::ScriptReferenceIndex[ArrayIndex]++;
            else
                CScripted2dEffects::ScriptReferenceIndex[ArrayIndex] = 1;
            UniqueId = (CScripted2dEffects::ScriptReferenceIndex[ArrayIndex] << SCRIPT_THING_REFERENCE_SHIFT) | ArrayIndex;
            break;
        case SCRIPT_THING_DECISION_MAKER:
            if (CDecisionMakerTypes::GetDecisionMakerTypes()->ScriptReferenceIndex[ArrayIndex] < SCRIPT_THING_MAX_REFERENCE)
                CDecisionMakerTypes::GetDecisionMakerTypes()->ScriptReferenceIndex[ArrayIndex]++;
            else
                CDecisionMakerTypes::GetDecisionMakerTypes()->ScriptReferenceIndex[ArrayIndex] = 1;
            UniqueId = (CDecisionMakerTypes::GetDecisionMakerTypes()->ScriptReferenceIndex[ArrayIndex] << SCRIPT_THING_REFERENCE_SHIFT) | ArrayIndex;
            break;
        case SCRIPT_THING_PED_GROUP:
            if (CPedGroups::ScriptReferenceIndex[ArrayIndex] < SCRIPT_THING_MAX_REFERENCE)
                CPedGroups::ScriptReferenceIndex[ArrayIndex]++;
            else
                CPedGroups::ScriptReferenceIndex[ArrayIndex] = 1;
            UniqueId = (CPedGroups::ScriptReferenceIndex[ArrayIndex] << SCRIPT_THING_REFERENCE_SHIFT) | ArrayIndex;
            break;
    }
    return UniqueId;
}

int32 CScriptState::GetActualScriptThingIndex(int32 Index, uint8 ArrayToUse)
{
    uint32 ReferenceIndexOfThisThing;
    int32 ArrayIndex;

    if (Index == -1)
        return -1;

    ArrayIndex = Index & SCRIPT_THING_INDEX_MASK;
    ReferenceIndexOfThisThing = (uint32)Index >> SCRIPT_THING_REFERENCE_SHIFT;

    // a miss breaks out to the one `return -1`: the original has a single exit for every miss, and its own return for each hit
    switch (ArrayToUse)
    {
        case SCRIPT_THING_FIRE:
            if (ReferenceIndexOfThisThing != gFireManager.m_Fires[ArrayIndex].ScriptReferenceIndex)
                break;
            if (gFireManager.m_Fires[ArrayIndex].m_bCreatedByScript == FALSE)
                break;
            return ArrayIndex;
        case SCRIPT_THING_2D_EFFECT:
            if (ReferenceIndexOfThisThing != CScripted2dEffects::ScriptReferenceIndex[ArrayIndex])
                break;
            if (CScripted2dEffects::ms_activated[ArrayIndex] == FALSE)
                break;
            return ArrayIndex;
        case SCRIPT_THING_DECISION_MAKER:
            if (ReferenceIndexOfThisThing != CDecisionMakerTypes::GetDecisionMakerTypes()->ScriptReferenceIndex[ArrayIndex])
                break;
            if (CDecisionMakerTypes::GetDecisionMakerTypes()->m_bIsActive[ArrayIndex] == FALSE)
                break;
            return ArrayIndex;
        case SCRIPT_THING_PED_GROUP:
            if (ReferenceIndexOfThisThing != CPedGroups::ScriptReferenceIndex[ArrayIndex])
                break;
            if (CPedGroups::ms_activeGroups[ArrayIndex] == FALSE)
                break;
            return ArrayIndex;
    }
    return -1;
}

void CScriptState::HighlightImportantArea(u_native AreaID, float X1, float Y1, float X2, float Y2, float CentreZ)
{
    float MinX, MaxX, MinY, MaxY;
    CVector Temp;

    if (X1 > X2)
    {
        MinX = X2;
        MaxX = X1;
    }
    else
    {
        MinX = X1;
        MaxX = X2;
    }

    if (Y1 > Y2)
    {
        MinY = Y2;
        MaxY = Y1;
    }
    else
    {
        MinY = Y1;
        MaxY = Y2;
    }

    Temp.x = (MinX + MaxX) * 0.5f;
    Temp.y = (MinY + MaxY) * 0.5f;

    if (CentreZ <= SCRIPT_FIND_GROUND_Z)
        Temp.z = CWorld::FindGroundZForCoord(Temp.x, Temp.y) + 2.0f;
    else
        Temp.z = CentreZ;

    CShadows::RenderIndicatorShadow(AreaID, SHAD_TYPE_ADDITIVE, NULL, &Temp, MaxX - Temp.x, 0.0f, 0.0f, Temp.y - MaxY, 0);
}

bool CScriptState::IsPedStopped(CPed* pPedToCheck)
{
    eMoveState PedMoveState;

    if (pPedToCheck->m_nPedFlags.bInVehicle && pPedToCheck->m_pMyVehicle)
    {
        if (pPedToCheck->m_pMyVehicle->GetDistanceTravelled() <= 0.01f * CTimer::GetTimeStep())
            return TRUE;
    }
    else
    {
        if (pPedToCheck->IsPlayer())
        {
            CAnimBlendAssociation* pTempAnim;

            pTempAnim = RpAnimBlendClumpGetAssociation((rw::Clump*)pPedToCheck->m_pRwObject, ANIM_STD_RUNSTOP1);
            if (pTempAnim)
                return FALSE;
            pTempAnim = RpAnimBlendClumpGetAssociation((rw::Clump*)pPedToCheck->m_pRwObject, ANIM_STD_RUNSTOP2);
            if (pTempAnim)
                return FALSE;
            pTempAnim = RpAnimBlendClumpGetAssociation((rw::Clump*)pPedToCheck->m_pRwObject, ANIM_STD_JUMP_LAUNCH);
            if (pTempAnim)
                return FALSE;
            pTempAnim = RpAnimBlendClumpGetAssociation((rw::Clump*)pPedToCheck->m_pRwObject, ANIM_STD_JUMP_GLIDE);
            if (pTempAnim)
                return FALSE;
        }

        PedMoveState = pPedToCheck->GetMoveState();

        if (PedMoveState >= PEDMOVE_WALK)
            return FALSE;

        if (!pPedToCheck->m_nPedFlags.bIsInTheAir && !pPedToCheck->m_nPedFlags.bIsLanding && pPedToCheck->m_nPedFlags.bIsStanding)
        {
            if (pPedToCheck->m_extractedVelocity.x == 0.0f && pPedToCheck->m_extractedVelocity.y == 0.0f)
                return TRUE;
        }
    }

    return FALSE;
}

void CScriptState::RemoveThisPed(CPed* pPed)
{
    if (pPed)
    {
        bool bIsMissionPed = (pPed->GetCharCreatedBy() == MISSION_CHAR);

        if (pPed->m_nPedFlags.bInVehicle)
        {
            if (pPed->m_pMyVehicle)
            {
                if (pPed->m_pMyVehicle->pDriver == pPed)
                {
                    pPed->m_pMyVehicle->RemoveDriver(false);
                    pPed->m_pMyVehicle->SetStatus(STATUS_ABANDONED);
                    if (pPed->m_pMyVehicle->m_eDoorLockState == CARLOCK_LOCKED_INITIALLY)
                        pPed->m_pMyVehicle->m_eDoorLockState = CARLOCK_UNLOCKED;
                    if (pPed->GetPedType() == PEDTYPE_COP && pPed->m_pMyVehicle->IsLawEnforcementVehicle())
                        pPed->m_pMyVehicle->ChangeLawEnforcerState(FALSE);
                }
                else
                {
                    pPed->m_pMyVehicle->RemovePassenger(pPed);
                }
            }
        }

        CWorld::RemoveReferencesToDeletedObject(pPed);

        delete pPed;

        if (bIsMissionPed)
            CPopulation::ms_nTotalMissionPeds--;
    }
}

void CScriptState::CleanUpThisVehicle(CVehicle* pVehicle)
{
    if (pVehicle)
    {
        if (pVehicle->GetVehicleCreatedBy() == MISSION_VEHICLE)
        {
            pVehicle->m_nVehicleFlags.bIsLocked = FALSE;
            pVehicle->m_nPhysicalFlags.bInfiniteMass = FALSE;
            pVehicle->m_nPhysicalFlags.bCoorsFrozenByScript = FALSE;
            CCarCtrl::RemoveFromInterestingVehicleList(pVehicle);

            pVehicle->SetVehicleCreatedBy(RANDOM_VEHICLE);
        }
    }
}

void CScriptState::CleanUpThisObject(CObject* pObj)
{
    if (pObj)
    {
        if (pObj->ObjectCreatedBy == MISSION_OBJECT || pObj->ObjectCreatedBy == MISSION_BRAIN_OBJECT)
        {
            pObj->ObjectCreatedBy = TEMP_OBJECT;
            pObj->m_nEndOfLifeTime = CTimer::GetTimeInMilliseconds() + 20000000; // about five and a half hours
            pObj->m_nParentModelIndex = -1;
            pObj->m_nObjectFlags.bParentIsACar = FALSE;
            CObject::nNoTempObjects++;
        }
    }
}

void CScriptState::ClearSpaceForMissionEntity(const CVector& Coors, CEntity* pEnt)
{
    static CColPoint aTempColPoints[MAX_COLLISION_POINTS];

    float Range;
    int16 NumberOfCollisions;
    int32 NumOfCollisionsForCurrentEnt;
    CEntity* pCollidingEnts[SCRIPT_MAX_ENTITIES_FOUND];
    CEntity* pCurrentEnt;

    CPed* pPed;
    CVehicle* pVehicle;
    uint16 loop;

    CBaseModelInfo* pModelInfo; // unused

    Range = pEnt->GetBoundRadius();

    NumberOfCollisions = 0;

    CWorld::FindObjectsKindaColliding(Coors, Range, false, &NumberOfCollisions, SCRIPT_MAX_ENTITIES_FOUND, pCollidingEnts, false, true, true, false, false);

    if (NumberOfCollisions > 0)
    {
        for (loop = 0; loop < NumberOfCollisions; loop++)
        {
            pCurrentEnt = pCollidingEnts[loop];

            if (pCurrentEnt != pEnt)
            {
                // the original spelled the entity types as numbers here (the unit's DWARF has no entity type enum),
                // ENTITY_TYPE_PED as 3. A switch: libGTASA's compare is at the keyword's column (6065:5) and the body
                // one level deeper (6071:11, 6073:29)
                switch (pCurrentEnt->GetType())
                {
                    case ENTITY_TYPE_PED:
                        pPed = (CPed*)pCurrentEnt;

                        if (pPed->m_nPedFlags.bInVehicle)
                            pCollidingEnts[loop] = NULL;
                        break;
                }
            }
        }

        for (loop = 0; loop < NumberOfCollisions; loop++)
        {
            pCurrentEnt = pCollidingEnts[loop];

            if (pCurrentEnt != pEnt && pCurrentEnt != NULL)
            {
                CColModel& colModel = pEnt->GetColModel();
                CCollisionData* pColData = colModel.GetCollisionData();

                if (pColData)
                {
                    float nStoreLines = pColData->m_nNoOfLines;
                    if (pColData->m_nNoOfLines > 0)
                        pColData->m_nNoOfLines = 0;

                    NumOfCollisionsForCurrentEnt =
                        CCollision::ProcessColModels(pEnt->GetMatrix(), colModel, pCurrentEnt->GetMatrix(), pCurrentEnt->GetColModel(), aTempColPoints, NULL, NULL, false);

                    if (nStoreLines > 0)
                        pColData->m_nNoOfLines = nStoreLines;

                    if (NumOfCollisionsForCurrentEnt > 0)
                    {
                        switch (pCurrentEnt->GetType())
                        {
                            case 2: // ENTITY_TYPE_VEHICLE
                                pVehicle = (CVehicle*)pCurrentEnt;

                                if (!pVehicle->m_nVehicleFlags.bIsLocked && pVehicle->CanBeDeleted())
                                {
                                    if (pVehicle->pDriver)
                                    {
                                        CPopulation::RemovePed(pVehicle->pDriver);
                                        CLEAR_REFERENCE(pVehicle->pDriver);
                                        pVehicle->pDriver = NULL;
                                    }

                                    for (int i = 0; i < pVehicle->m_nMaxPassengers; i++)
                                    {
                                        if (pVehicle->pPassengers[i])
                                        {
                                            CPed* pTempPed = pVehicle->pPassengers[i];

                                            pVehicle->RemovePassenger(pTempPed);
                                            CPopulation::RemovePed(pTempPed);
                                        }
                                    }

                                    CCarCtrl::RemoveFromInterestingVehicleList(pVehicle);

                                    CWorld::Remove(pVehicle);
                                    delete pVehicle;
                                }
                                break;

                            case ENTITY_TYPE_PED:
                                pPed = (CPed*)pCurrentEnt;

                                if (!pPed->IsPlayer() && pPed->CanBeDeleted())
                                    CPopulation::RemovePed(pPed);
                                break;
                        }
                    }
                }
            }
        }
    }
}

void CScriptState::ScriptConnectLodsFunction(int32 ObjectId1, int32 ObjectId2)
{
    CObject *pObj, *pSecondObj;

    pObj = CPools::GetObjectPool().GetAt(ObjectId1);
    pSecondObj = CPools::GetObjectPool().GetAt(ObjectId2);

    pObj->SetLod(pSecondObj);
    pSecondObj->AddLodChild();
    CWorld::Remove(pSecondObj);
    pSecondObj->SetupBigBuilding();
    CWorld::Add(pSecondObj);
}
