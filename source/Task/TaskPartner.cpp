#include "TaskPartner.h"

#include "../Animation/AnimBlendAssociation.h"
#include "../Animation/AnimManager.h"
#include "../Animation/RpAnimBlend.h"
#include "../Audio/AEPedSpeechAudioEntity.h"
#include "../Audio/PC/GlobalSpeechContexts.h"
#include "../Core/General.h"
#include "../Core/Timer.h"
#include "../Event/EventTypes.h"
#include "../Event/Events.h"
// PedGroup.h for TaskSeekEntity.h's CTaskComplexSeekEntity<T>::ControlSubTask, which uses CPedGroups; right after
// Events.h, whose end brought it in before
#include "../Maths/Maths.h"
#include "../Maths/Vector2D.h"
#include "../Maths/matrix.h"
#include "../ModelInfo/VehicleModelInfo.h"
#include "../Peds/Ped.h"
#include "../Peds/PedGroup.h"
#include "../Peds/PedIntelligence.h"
#include "../Ragdoll/IKChain.h"
#include "../Renderer/Streaming.h"
#include "TaskAnims.h"
#include "TaskBasic.h"
#include "TaskCar.h"
#include "TaskGangs.h"
#include "TaskGoTo.h"
#include "TaskManager.h"
#include "TaskSeekEntity.h"

#include <string.h>

CTaskComplexPartner::CTaskComplexPartner(char* idString, CPed* pPartner, bool isLeader, float meetDist, bool fineTune, int32 numLoops, CVector targetPos) : CTaskComplex()
{
    m_pPartner = pPartner;
    m_isLeader = isLeader;
    m_meetDist = meetDist;
    m_fineTune = fineTune;
    m_numLoops = numLoops;
    m_targetPos = targetPos;

    m_state = PS_WAITING_TO_SYNC;
    m_abortTask = false;
    m_firstToTarget = -1;

    m_animsReferenced = false;
    m_animString[0] = '\0';

    if (m_pPartner)
    {
        REGISTER_REFERENCE(m_pPartner, (CEntity**)&m_pPartner);
    }
}

CTaskComplexPartner::~CTaskComplexPartner()
{
    if (m_pPartner)
    {
        CLEAN_UP_REFERENCE(m_pPartner, (CEntity**)&m_pPartner);
    }
    RemoveStreamedAnims();
}

CTask* CTaskComplexPartner::CreateNextSubTask(CPed* pPed)
{
    if (!m_pPartner || !IsPartnerStillValid(pPed))
    {
        return NULL;
    }

    if (m_state == PS_DOING_PARTNER_SEQ)
    {
        if (m_animsReferenced)
        {
            if (m_numLoops)
            {
                m_numLoops--;
                return GetPartnerSequence();
            }
        }
        return NULL;
    }
    else if (m_state == PS_FINE_TUNING)
    {
        if (!m_fineTune)
        {
            int32 partnerState = GetPartnerState();
            if (partnerState >= PS_FINE_TUNING)
            {
                CTask* pDefaultTask = pPed->GetPedIntelligence()->GetTaskDefault();
                if (pDefaultTask && pDefaultTask->GetTaskType() == CTaskTypes::TASK_COMPLEX_WANDER &&
                    ((CTaskComplexWander*)pDefaultTask)->GetWanderType() == CTaskComplexWander::WANDER_TYPE_STANDARD)
                {
                    int32 newDir = CGeneral::GetNodeHeadingFromVector(-pPed->GetForward().x, -pPed->GetForward().y);
                    CTaskComplexWanderStandard* pTaskWander = new CTaskComplexWanderStandard(PEDMOVE_WALK, newDir);
                    pTaskWander->SetNextScanTime(CTimer::GetTimeInMilliseconds() + CTaskComplexWanderStandard::ms_iScanFreeTime);
                    pPed->GetPedIntelligence()->AddTaskDefault(pTaskWander, false);
                }
                m_state = PS_DOING_PARTNER_SEQ;
            }
            return new CTaskSimpleStandStill(PARTNER_STAND_TIME, false, false, 8.0f);
        }
        else if (m_firstToTarget == 1)
        {
            if (GetPartnerState() == PS_DOING_PARTNER_SEQ)
            {
                m_state = PS_DOING_PARTNER_SEQ;
                return new CTaskSimpleStandStill(PARTNER_STAND_TIME, false, false, 8.0f);
            }
            return new CTaskSimpleStandStill(PARTNER_STAND_TIME, false, false, 8.0f);
        }
        else
        {
            CVector2D ourPos = pPed->GetPosition();
            CVector2D partnerPos = m_pPartner->GetPosition();
            CVector2D vec = ourPos - partnerPos;
            float dist = vec.Magnitude();

            if (dist > PARTNER_FINE_TUNE_DIST_MIN && dist < PARTNER_FINE_TUNE_DIST_MAX)
            {
                m_state = PS_DOING_PARTNER_SEQ;
                return new CTaskSimpleStandStill(PARTNER_STAND_TIME, false, false, 8.0f);
            }
            else
            {
                vec.Normalise();
                CVector2D target = partnerPos + vec;
                vec = target - ourPos;
                if (vec.Magnitude() > PARTNER_FINE_TUNE_STEP)
                {
                    vec.Normalise();
                    vec *= PARTNER_FINE_TUNE_STEP;
                }

                CVector pedRight = pPed->m_pMat->GetRight();
                CVector pedForward = pPed->m_pMat->GetForward();
                pPed->m_extractedVelocity.x = DotProduct(vec, pedRight);
                pPed->m_extractedVelocity.y = DotProduct(vec, pedForward);
                return new CTaskSimpleStandStill(PARTNER_STAND_TIME, false, false, 8.0f);
            }
        }
    }
    else if (m_state == PS_AT_TARGET)
    {
        int32 partnerState = GetPartnerState();
        if (partnerState == PS_AT_TARGET || partnerState == PS_FINE_TUNING)
        {
            SetFirstToTargetFlag(false);
            CTaskComplexPartner* pTaskPartner = (CTaskComplexPartner*)m_pPartner->GetPedIntelligence()->FindTaskActiveByType(m_taskType);
            pTaskPartner->SetFirstToTargetFlag(true);
            m_state = PS_FINE_TUNING;
            return new CTaskSimpleStandStill(PARTNER_STAND_TIME, false, false, 8.0f);
        }
        else
        {
            SetFirstToTargetFlag(true);
            CTaskComplexPartner* pTaskPartner = (CTaskComplexPartner*)m_pPartner->GetPedIntelligence()->FindTaskActiveByType(m_taskType);
            pTaskPartner->SetFirstToTargetFlag(false);
            pTaskPartner->SetTargetPos(&m_targetPosOther);
            return new CTaskSimpleStandStill(PARTNER_STAND_TIME, false, false, 8.0f);
        }
    }
    else if (m_state == PS_GOING_TO_TARGET)
    {
        if (m_pSubTask->GetTaskType() == CTaskTypes::TASK_COMPLEX_GO_TO_POINT_AND_STAND_STILL)
        {
            return new CTaskComplexTurnToFaceEntityOrCoord(m_pPartner, CTaskSimpleAchieveHeading::ms_fHeadingChangeRateFrac, CTaskSimpleAchieveHeading::ms_fHeadingTolerance);
        }
        else if (m_pSubTask->GetTaskType() == CTaskTypes::TASK_COMPLEX_TURN_TO_FACE_ENTITY)
        {
            m_state = PS_AT_TARGET;
            return new CTaskSimpleStandStill(PARTNER_STAND_TIME, false, false, 8.0f);
        }
        return NULL;
    }
    else if (m_state == PS_WAITING_FOR_TARGET_PT)
    {
        if (m_pSubTask->GetTaskType() == CTaskTypes::TASK_SIMPLE_STAND_STILL)
        {
            if (m_targetPos.x == 0.0f && m_targetPos.y == 0.0f)
            {
                return new CTaskSimpleStandStill(PARTNER_STAND_TIME, false, false, 8.0f);
            }
            m_state = PS_GOING_TO_TARGET;
            m_timeout = 0;
            return new CTaskComplexGoToPointAndStandStill(PEDMOVE_WALK, m_targetPos, PARTNER_GOTO_TARGET_RADIUS, 0.0f, false, true);
        }
        return NULL;
    }
    else if (m_state == PS_WAITING_TO_SYNC)
    {
        if (m_pSubTask->GetTaskType() == CTaskTypes::TASK_SIMPLE_STAND_STILL)
        {
            if (m_isLeader)
            {
                CalcTargetPositions(pPed, &m_targetPos, &m_targetPosOther);

                CTaskComplexPartner* pTaskPartner = (CTaskComplexPartner*)m_pPartner->GetPedIntelligence()->FindTaskActiveByType(m_taskType);
                pTaskPartner->SetTargetPos(&m_targetPosOther);
                m_state = PS_WAITING_FOR_TARGET_PT;
                return new CTaskSimpleStandStill(PARTNER_STAND_TIME, false, false, 8.0f);
            }
            m_state = PS_WAITING_FOR_TARGET_PT;
            return new CTaskSimpleStandStill(PARTNER_STAND_TIME, false, false, 8.0f);
        }
        return NULL;
    }

    return NULL;
}

CTask* CTaskComplexPartner::CreateFirstSubTask(CPed* pPed)
{
    pPed->StopPlayingHandSignal();
    return new CTaskSimpleStandStill(PARTNER_STAND_TIME, false, false, 8.0f);
}

CTask* CTaskComplexPartner::ControlSubTask(CPed* pPed)
{
    if (m_state > PS_WAITING_TO_SYNC || !m_pPartner || m_abortTask)
    {
        if (!IsPartnerStillValid(pPed) || m_abortTask)
        {
            if (m_pSubTask->MakeAbortable(pPed, ABORT_PRIORITY_URGENT, NULL))
            {
                return NULL;
            }
        }
    }

    if (m_pSubTask->GetTaskType() == CTaskTypes::TASK_COMPLEX_GO_TO_POINT_AND_STAND_STILL)
    {
        m_timeout++;
        if (m_timeout > PARTNER_GOTO_TIMEOUT)
        {
            if (m_pSubTask->MakeAbortable(pPed, ABORT_PRIORITY_URGENT, NULL))
            {
                return NULL;
            }
        }
    }

    pPed->DropEntityThatThisPedIsHolding(true);
    StreamRequiredAnims();

    if (g_ikChainMan.IsLooking(pPed))
    {
        g_ikChainMan.AbortLookAt(pPed, 500);
    }

    return m_pSubTask;
}

void CTaskComplexPartner::CalcTargetPositions(CPed* pPed, CVector* target1, CVector* target2)
{
    CVector pos1 = pPed->GetPosition();
    CVector pos2 = m_pPartner->GetPosition();

    CVector vec = pos2 - pos1;
    CVector target = pos1 + vec * m_meetDist;
    vec.Normalise();

    if (GetTaskType() != CTaskTypes::TASK_COMPLEX_PARTNER_CHAT)
    {
        bool foundPt = false;
        int32 tries = 0;
        while (!foundPt)
        {
            if (tries > PARTNER_TARGET_MAX_TRIES)
            {
                m_abortTask = true;
                return;
            }

            bool errorFound = false;

            CVector distVec;
            float dist;

            distVec = target - pos1;
            dist = distVec.Magnitude2D();
            if (dist < PARTNER_TARGET_MIN_DIST)
            {
                target += vec * (PARTNER_TARGET_PUSH_DIST - dist);
                errorFound = true;
            }

            distVec = target - pos2;
            dist = distVec.Magnitude2D();
            if (dist < PARTNER_TARGET_MIN_DIST)
            {
                target -= vec * (PARTNER_TARGET_PUSH_DIST - dist);
                errorFound = true;
            }

            if (!errorFound)
            {
                foundPt = true;
            }
            tries++;
        }
    }

    *target1 = target - vec * 0.5f;
    *target2 = target + vec * 0.5f;
}

bool CTaskComplexPartner::IsPartnerStillValid(CPed* pPed)
{
    if (m_pPartner)
    {
        CTaskComplexPartner* pTaskPartner = (CTaskComplexPartner*)m_pPartner->GetPedIntelligence()->FindTaskActiveByType(m_taskType);
        if (pTaskPartner && pTaskPartner->m_pPartner == pPed)
        {
            return true;
        }
    }
    return false;
}

int32 CTaskComplexPartner::GetPartnerState()
{
    CTaskComplexPartner* pTaskPartner = (CTaskComplexPartner*)m_pPartner->GetPedIntelligence()->FindTaskActiveByType(m_taskType);
    if (pTaskPartner)
    {
        return pTaskPartner->m_state;
    }
    return PS_NOT_READY;
}

void CTaskComplexPartner::SetTargetPos(CVector* targetPos)
{
    m_targetPos = *targetPos;
}

void CTaskComplexPartner::SetFirstToTargetFlag(bool val)
{
    if (m_firstToTarget == -1)
    {
        m_firstToTarget = val;
    }
}

// the first test wraps the rest
void CTaskComplexPartner::StreamRequiredAnims()
{
    if (!m_animsReferenced)
    {
        if (strcmp(m_animString, "") == 0)
        {
            m_animsReferenced = true;
        }
        else
        {
            int32 blockIndex = CAnimManager::GetAnimationBlockIndex(m_animString);
            CAnimBlock* pAnimBlock = &CAnimManager::ms_aAnimBlocks[blockIndex];
            if (pAnimBlock->m_loaded != true)
            {
                CStreaming::RequestAnimations(blockIndex, STRFLAG_FORCE_LOAD);
            }
            else
            {
                CAnimManager::AddAnimBlockRef(blockIndex);
                m_animsReferenced = true;
            }
        }
    }
}

// an else arm, not a return
void CTaskComplexPartner::RemoveStreamedAnims()
{
    if (m_animsReferenced)
    {
        if (strcmp(m_animString, "") == 0)
        {
            m_animsReferenced = false;
        }
        else
        {
            int32 blockIndex = CAnimManager::GetAnimationBlockIndex(m_animString);
            CAnimManager::RemoveAnimBlockRef(blockIndex);
            m_animsReferenced = false;
        }
    }
}

CTaskComplexPartnerDeal::CTaskComplexPartnerDeal(char* idString, CPed* pPartner, bool isLeader, float meetDist, CVector targetPos) :
    CTaskComplexPartner(idString, pPartner, isLeader, meetDist, true, 1, targetPos)
{
    m_taskType = GetTaskType();
    strcpy(m_animString, "gangs");
}

CTaskComplexPartnerDeal::~CTaskComplexPartnerDeal() {}

CTask* CTaskComplexPartnerDeal::CreateFirstSubTask(CPed* pPed)
{
    return CTaskComplexPartner::CreateFirstSubTask(pPed);
}

void CTaskComplexPartnerDeal::StreamRequiredAnims()
{
    if (!m_animsReferenced)
    {
        if (CTaskComplexGangLeader::ShouldLoadGangAnims())
        {
            int32 blockIndex = CAnimManager::GetAnimationBlockIndex(m_animString);
            CAnimBlock* pAnimBlock = &CAnimManager::ms_aAnimBlocks[blockIndex];
            if (pAnimBlock->m_loaded != true)
            {
                CStreaming::RequestAnimations(blockIndex, STRFLAG_FORCE_LOAD);
            }
            else
            {
                CAnimManager::AddAnimBlockRef(blockIndex);
                m_animsReferenced = true;
            }
        }
    }
    else
    {
        if (!CTaskComplexGangLeader::ShouldLoadGangAnims())
        {
            int32 blockIndex = CAnimManager::GetAnimationBlockIndex(m_animString);
            CAnimManager::RemoveAnimBlockRef(blockIndex);
            m_animsReferenced = false;
        }
    }
}

CTask* CTaskComplexPartnerDeal::GetPartnerSequence()
{
    CTaskComplexSequence* pTaskSeq = new CTaskComplexSequence();

    if (m_isLeader)
    {
        pTaskSeq->AddTask(new CTaskComplexTurnToFaceEntityOrCoord(m_pPartner, CTaskSimpleAchieveHeading::ms_fHeadingChangeRateFrac, PARTNER_DEAL_HEADING_TOLERANCE));
        pTaskSeq->AddTask(new CTaskSimpleRunAnim(ANIM_GANG_PED, ANIM_GANG_DRUGS_DEAL, 4.0f, false));
    }
    else
    {
        pTaskSeq->AddTask(new CTaskComplexTurnToFaceEntityOrCoord(m_pPartner, CTaskSimpleAchieveHeading::ms_fHeadingChangeRateFrac, PARTNER_DEAL_HEADING_TOLERANCE));
        pTaskSeq->AddTask(new CTaskSimpleRunAnim(ANIM_GANG_PED, ANIM_GANG_DRUGS_BUY, 4.0f, false));
    }

    return pTaskSeq;
}

CTaskComplexPartnerGreet::CTaskComplexPartnerGreet(char* idString, CPed* pPartner, bool isLeader, float meetDist, int32 subType, CVector targetPos) :
    CTaskComplexPartner(idString, pPartner, isLeader, meetDist, true, 1, targetPos)
{
    m_subType = subType;
    // the call, not the constant, as in CTaskComplexPartnerDeal's constructor
    m_taskType = GetTaskType();
    strcpy(m_animString, "gangs");
}

CTaskComplexPartnerGreet::~CTaskComplexPartnerGreet() {}

CTask* CTaskComplexPartnerGreet::CreateFirstSubTask(CPed* pPed)
{
    return CTaskComplexPartner::CreateFirstSubTask(pPed);
}

void CTaskComplexPartnerGreet::StreamRequiredAnims()
{
    if (!m_animsReferenced)
    {
        if (CTaskComplexGangLeader::ShouldLoadGangAnims())
        {
            int32 blockIndex = CAnimManager::GetAnimationBlockIndex(m_animString);
            CAnimBlock* pAnimBlock = &CAnimManager::ms_aAnimBlocks[blockIndex];
            if (pAnimBlock->m_loaded != true)
            {
                CStreaming::RequestAnimations(blockIndex, STRFLAG_FORCE_LOAD);
            }
            else
            {
                CAnimManager::AddAnimBlockRef(blockIndex);
                m_animsReferenced = true;
            }
        }
    }
    else
    {
        if (!CTaskComplexGangLeader::ShouldLoadGangAnims())
        {
            int32 blockIndex = CAnimManager::GetAnimationBlockIndex(m_animString);
            CAnimManager::RemoveAnimBlockRef(blockIndex);
            m_animsReferenced = false;
        }
    }
}

CTask* CTaskComplexPartnerGreet::GetPartnerSequence()
{
    CTaskComplexSequence* pTaskSeq = new CTaskComplexSequence();

    pTaskSeq->AddTask(new CTaskComplexTurnToFaceEntityOrCoord(m_pPartner, CTaskSimpleAchieveHeading::ms_fHeadingChangeRateFrac, PARTNER_HEADING_TOLERANCE));

    if (m_subType == PARTNER_GREET_SUBTYPE_A)
    {
        pTaskSeq->AddTask(new CTaskSimpleRunAnim(ANIM_GANG_PED, ANIM_GANG_GREET_A, 4.0f, false));
    }
    else if (m_subType == PARTNER_GREET_SUBTYPE_B)
    {
        pTaskSeq->AddTask(new CTaskSimpleRunAnim(ANIM_GANG_PED, ANIM_GANG_GREET_B, 4.0f, false));
    }
    else if (m_subType == PARTNER_GREET_SUBTYPE_C)
    {
        if (m_isLeader)
        {
            pTaskSeq->AddTask(new CTaskSimpleRunAnim(ANIM_GANG_PED, ANIM_GANG_GREET_CA, 4.0f, false));
        }
        else
        {
            pTaskSeq->AddTask(new CTaskSimpleRunAnim(ANIM_GANG_PED, ANIM_GANG_GREET_CB, 4.0f, false));
        }
    }
    else if (m_subType == PARTNER_GREET_SUBTYPE_D)
    {
        pTaskSeq->AddTask(new CTaskSimpleRunAnim(ANIM_GANG_PED, ANIM_GANG_GREET_D, 4.0f, false));
    }
    else if (m_subType == PARTNER_GREET_SUBTYPE_E)
    {
        pTaskSeq->AddTask(new CTaskSimpleRunAnim(ANIM_GANG_PED, ANIM_GANG_GREET_E, 4.0f, false));
    }
    else if (m_subType == PARTNER_GREET_SUBTYPE_F)
    {
        pTaskSeq->AddTask(new CTaskSimpleRunAnim(ANIM_GANG_PED, ANIM_GANG_GREET_F, 4.0f, false));
    }

    int32 time1 = CGeneral::GetRandomNumberInRange(PARTNER_GREET_CHAT_TIME_MIN, PARTNER_GREET_CHAT_TIME_MAX);
    int32 time2 = CGeneral::GetRandomNumberInRange(PARTNER_GREET_CHAT_TIME_MIN, PARTNER_GREET_CHAT_TIME_MAX);
    int32 time3 = CGeneral::GetRandomNumberInRange(PARTNER_GREET_CHAT_TIME_MIN, PARTNER_GREET_CHAT_TIME_MAX);
    int32 time4 = CGeneral::GetRandomNumberInRange(PARTNER_GREET_CHAT_TIME_MIN, PARTNER_GREET_CHAT_TIME_MAX);
    bool doTwo = CGeneral::GetRandomTrueFalse();

    if (m_isLeader)
    {
        pTaskSeq->AddTask(new CTaskSimpleDoHandSignal());
        pTaskSeq->AddTask(new CTaskSimpleStandStill(PARTNER_GREET_WAIT_TIME, false, false, 8.0f));
        pTaskSeq->AddTask(new CTaskSimpleStandStill(time1, false, false, 8.0f));
        pTaskSeq->AddTask(new CTaskSimpleChat(time2));
        if (doTwo)
        {
            pTaskSeq->AddTask(new CTaskSimpleStandStill(time3, false, false, 8.0f));
            pTaskSeq->AddTask(new CTaskSimpleChat(time4));
        }
    }
    else
    {
        pTaskSeq->AddTask(new CTaskSimpleStandStill(PARTNER_GREET_WAIT_TIME, false, false, 8.0f));
        pTaskSeq->AddTask(new CTaskSimpleDoHandSignal());
        pTaskSeq->AddTask(new CTaskSimpleChat(time1));
        pTaskSeq->AddTask(new CTaskSimpleStandStill(time2, false, false, 8.0f));
        if (doTwo)
        {
            pTaskSeq->AddTask(new CTaskSimpleStandStill(time3, false, false, 8.0f));
            pTaskSeq->AddTask(new CTaskSimpleChat(time4));
        }
    }

    return pTaskSeq;
}
