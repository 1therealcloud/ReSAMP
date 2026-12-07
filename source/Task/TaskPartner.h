// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"
#include "../Maths/Vector.h"
#include "Task.h"
#include "TaskTimer.h"
#include "TaskTypes.h"

class CEvent;
class CPed;
class CTask;

// the partner tasks' id and anim block name buffers, and their steps: 50 ms stands between them, the go-to the
// meeting point within 0.1 given up after 150 frames, a meeting point searched for 10 times at least 0.7 from both
// peds (pushed out to 0.75), and fine tuning to 0.99 to 1.01 apart in steps of 0.02.
// Real names unknown: Android has the literals
#define PARTNER_ID_STRING_SIZE 32   // m_idString's
#define PARTNER_ANIM_STRING_SIZE 16 // m_animString's, an anim block's name
#define PARTNER_STAND_TIME 50
#define PARTNER_GOTO_TARGET_RADIUS 0.1f
#define PARTNER_GOTO_TIMEOUT 150 // in frames
#define PARTNER_TARGET_MAX_TRIES 10
#define PARTNER_TARGET_MIN_DIST 0.7f
#define PARTNER_TARGET_PUSH_DIST 0.75f
#define PARTNER_FINE_TUNE_DIST_MIN 0.99f
#define PARTNER_FINE_TUNE_DIST_MAX 1.01f
#define PARTNER_FINE_TUNE_STEP 0.02f
// the partner sequences: the deal turns to within 0.02 of its partner, the others to 0.001. The greet's subtypes
// (m_subType, a PT_GREET_* less PT_GREET_A) pick its anim; it waits a second and chats 3 to 7 seconds at a time. The
// audio chat runs 4 loops, its conversation stage counting up to 3; the silent one talks 3.5 seconds and up to 3 more,
// a share in 128 steps of the loop count times 16 and the target position, masked to 127.
// Real names unknown: Android has the literals
#define PARTNER_DEAL_HEADING_TOLERANCE 0.02f
#define PARTNER_HEADING_TOLERANCE 0.001f
#define PARTNER_GREET_SUBTYPE_A 0
#define PARTNER_GREET_SUBTYPE_B 1
#define PARTNER_GREET_SUBTYPE_C 2
#define PARTNER_GREET_SUBTYPE_D 3
#define PARTNER_GREET_SUBTYPE_E 4
#define PARTNER_GREET_SUBTYPE_F 5
#define PARTNER_GREET_WAIT_TIME 1000
#define PARTNER_GREET_CHAT_TIME_MIN 3000
#define PARTNER_GREET_CHAT_TIME_MAX 7000
#define PARTNER_CHAT_AUDIO_LOOPS 4
#define PARTNER_CHAT_LAST_STAGE 3
#define PARTNER_CHAT_LOOP_SEED 16
#define PARTNER_CHAT_SEED_MASK 127
#define PARTNER_CHAT_SEED_RANGE 128.0f
#define PARTNER_CHAT_TIME_MIN 3500.0f
#define PARTNER_CHAT_TIME_RANGE 3000.0f

class CTaskComplexPartner : public CTaskComplex
{
    friend class CTaskComplexPartnerChat;

public:
    enum
    {
        PT_DRUG_DEAL,
        PT_GREET_A,
        PT_GREET_B,
        PT_GREET_C,
        PT_GREET_D,
        PT_GREET_E,
        PT_GREET_F,
        PT_CHAT,
        PT_SHOVE,
    } PartnerType_e; // a member, not a type
    enum
    {
        PS_NOT_READY,
        PS_WAITING_TO_SYNC,
        PS_WAITING_FOR_TARGET_PT,
        PS_GOING_TO_TARGET,
        PS_AT_TARGET,
        PS_FINE_TUNING,
        PS_DOING_PARTNER_SEQ,
    } PartnerState_e; // a member too
protected:
    char m_idString[PARTNER_ID_STRING_SIZE];     // 0x14
    int32 m_taskType;                            // 0x34
    CPed* m_pPartner;                            // 0x38
    float m_meetDist;                            // 0x3c
    CVector m_targetPos;                         // 0x40
    CVector m_targetPosOther;                    // 0x4c
    bool m_isLeader;                             // 0x58
    int8 m_state;                                // 0x59
    int8 m_firstToTarget;                        // 0x5a
    int8 m_numLoops;                             // 0x5b
    bool m_abortTask;                            // 0x5c
    bool m_fineTune;                             // 0x5d
    char m_animString[PARTNER_ANIM_STRING_SIZE]; // 0x5e
    bool m_animsReferenced;                      // 0x6e
    int16 m_timeout;                             // 0x70
public:
    CTaskComplexPartner(char* idString, CPed* pPartner, bool isLeader, float meetDist, bool fineTune, int32 numLoops, CVector targetPos);
    virtual ~CTaskComplexPartner();
    virtual int GetTaskType() const
    {
        return CTaskTypes::TASK_COMPLEX_PARTNER;
    }
    virtual CTask* CreateNextSubTask(CPed* pPed);
    virtual CTask* CreateFirstSubTask(CPed* pPed);
    virtual CTask* ControlSubTask(CPed* pPed);
    virtual void StreamRequiredAnims();
    virtual void RemoveStreamedAnims();

private:
    void CalcTargetPositions(CPed* pPed, CVector* target1, CVector* target2);
    bool IsPartnerStillValid(CPed* pPed);
    int32 GetPartnerState();
    virtual CTask* GetPartnerSequence() = 0;
    void SetTargetPos(CVector* targetPos);
    void SetFirstToTargetFlag(bool val);
};

class CTaskComplexPartnerDeal : public CTaskComplexPartner
{
public:
    CTaskComplexPartnerDeal(char* idString, CPed* pPartner, bool isLeader, float meetDist, CVector targetPos);
    virtual ~CTaskComplexPartnerDeal();
    virtual CTask* Clone() const
    {
        return new CTaskComplexPartnerDeal((char*)m_idString, m_pPartner, m_isLeader, m_meetDist, m_targetPos);
    }
    virtual int GetTaskType() const
    {
        return CTaskTypes::TASK_COMPLEX_PARTNER_DEAL;
    }
    virtual CTask* CreateFirstSubTask(CPed* pPed);
    virtual void StreamRequiredAnims();

private:
    virtual CTask* GetPartnerSequence();
};

class CTaskComplexPartnerGreet : public CTaskComplexPartner
{
    int32 m_subType; // 0x74
public:
    CTaskComplexPartnerGreet(char* idString, CPed* pPartner, bool isLeader, float meetDist, int32 subType, CVector targetPos);
    virtual ~CTaskComplexPartnerGreet();
    virtual CTask* Clone() const
    {
        return new CTaskComplexPartnerGreet((char*)m_idString, m_pPartner, m_isLeader, m_meetDist, m_subType, m_targetPos);
    }
    virtual int GetTaskType() const
    {
        return CTaskTypes::TASK_COMPLEX_PARTNER_GREET;
    }
    virtual CTask* CreateFirstSubTask(CPed* pPed);
    virtual void StreamRequiredAnims();

private:
    virtual CTask* GetPartnerSequence();
};

// CTaskComplexChat: the speaker ends a dismissal with one of 3 end chat anims, else talks (and the listener stands)
// for 999999 ms, 4 seconds being the fallback; a speaker that has gone quiet ends it after 50 frames.
// Real names unknown: Android has the literals
#define CHAT_NUM_END_ANIMS 3
#define CHAT_UNTIL_DONE_TIME 999999
#define CHAT_FALLBACK_TIME 4000
#define CHAT_QUIET_TIMEOUT 50 // in frames

// CTaskComplexWalkAlongsidePed seeks its spot for up to 50 seconds, re-checking every second, with 10 ms stands
// between; stuck after 8 frames standing still within 2 units, it stops. It goes to points 3 units ahead and behind a
// moving target aims 2 further. Real names unknown: Android has the literals
#define WALK_ALONGSIDE_SEEK_TIME 50000
#define WALK_ALONGSIDE_SEEK_PERIOD 1000
#define WALK_ALONGSIDE_STAND_TIME 10
#define WALK_ALONGSIDE_MAX_STATIC_COUNTER 8
#define WALK_ALONGSIDE_STUCK_DIST_SQR 4.0f
#define WALK_ALONGSIDE_GOTO_POINT_DIST 3.0f
#define WALK_ALONGSIDE_TARGET_EXTEND_DIST 2.0f

// CTaskComplexWaitForPed stands for 999999 ms and turns to the ped every 11th frame.
// Real names unknown: Android has the literals
#define WAIT_FOR_PED_STAND_TIME 999999
#define WAIT_FOR_PED_HEADING_FRAMES 10

// CTaskComplexBeInCouple: a leader more than 2 units ahead waits up to 20 seconds for its partner to come within 0.75;
// within 1.5 they hold hands, the arm on the partner's side pointing (IKChainManager_c's arm 0 is the right, 1 the
// left), and each looks at the other for 2 to 4 seconds on a roll over 80 of 100.
// Real names unknown: Android has the literals
#define COUPLE_WAIT_DIST_SQR 4.0f
#define COUPLE_WAIT_TARGET_DIST 0.75f
#define COUPLE_WAIT_TIME 20000
#define COUPLE_HOLD_HANDS_DIST_SQR 2.25f
#define COUPLE_RIGHT_ARM 0
#define COUPLE_LEFT_ARM 1
#define COUPLE_LOOK_ROLL 80
#define COUPLE_LOOK_TIME_MIN 2000
#define COUPLE_LOOK_TIME_MAX 4000
