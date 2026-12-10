// Partial: declarations are added as decompiled units need them. The virtuals are in the order of _ZTV4CPed.
#pragma once

#include <stddef.h>

// AnimBlendAssociation.h isn't included: neither Android's Ped.h nor libGTASA's DWARF Ped.h has it, and this header only
// needs the class by pointer. Its readers then reach its copies where the original's do (EventHandler.cpp's IsFlagSet
// and GetBlendDelta at 4b84e0/4b84f0, after Events.h's)
class CAnimBlendAssociation;
#include "../Animation/AnimManagerData.h"
#include "../Audio/AEPedSpeechAudioEntity.h"
#include "../Audio/AEPedWeaponAudioEntity.h"
#include "../Collision/StoredCollPoly.h"
#include "../Core/Physical.h"
#include "../Maths/Vector2D.h"
#include "../Weapons/Weapon.h"
#include "PedIK.h"
// after PedIK.h: Ped.obj has CAEPedAudioEntity's copies (5de8d0-5de980) after CPedIK's (5de840-5de8c0).
// AEPedWeaponAudioEntity.h's (5de990, 5de9e0) come there too, but with it here as well, task objs' callers of
// CPlaceable's inlines wait on the precompiled GetTranslate (12 own functions out of place,
// docs/symptoms/2026-11-24-0211-*), so it stays at the top
#include "../Audio/AEPedAudioEntity.h"
#include "../ModelInfo/PedModelInfo.h"

class CPtrList;
class CPedIntelligence;
class CPlayerPedData;
class CPedStats;
class CWanted;
class CColPoint;
class CPedDamageResponse;
struct AnimBlendFrameData;
class CVehicle;
class CControllerState;
struct ShotData;
struct rw::Clump;

enum ePedState
{
    PED_NONE,
    PED_IDLE,
    PED_LOOK_ENTITY,
    PED_LOOK_HEADING,
    PED_WANDER_RANGE,
    PED_WANDER_PATH,
    PED_SEEK_POSITION,
    PED_SEEK_ENTITY,
    PED_FLEE_POSITION,
    PED_FLEE_ENTITY,
    PED_PURSUE,
    PED_FOLLOW_PATH,
    PED_SNIPER_MODE,
    PED_ROCKETLAUNCHER_MODE,
    PED_DUMMY,
    PED_PAUSE,
    PED_ATTACK,
    PED_FIGHT,
    PED_FACE_PHONE,
    PED_MAKE_PHONECALL,
    PED_CHAT,
    PED_MUG,
    PED_AIMGUN,
    PED_AI_CONTROL,
    PED_SEEK_CAR,
    PED_SEEK_BOAT_POSITION,
    PED_FOLLOW_ROUTE,
    PED_CPR,
    PED_SOLICIT,
    PED_BUY_ICE_CREAM,
    PED_INVESTIGATE_EVENT,
    PED_EVADE_STEP,
    PED_ON_FIRE,
    PED_SUNBATHE,
    PED_FLASH,
    PED_JOG,
    PED_ANSWER_MOBILE,
    PED_HANG_OUT,
    PED_STATES_NO_AI,
    PED_ABSEIL_FROM_HELI,
    PED_SIT,
    PED_JUMP,
    PED_FALL,
    PED_GETUP,
    PED_STAGGER,
    PED_EVADE_DIVE,
    PED_STATES_CAN_SHOOT,
    PED_ENTER_TRAIN,
    PED_EXIT_TRAIN,
    PED_ARREST_PLAYER,
    PED_DRIVING,
    PED_PASSENGER,
    PED_TAXI_PASSENGER,
    PED_OPEN_DOOR,
    PED_DIE,
    PED_DEAD,
    PED_DIE_BY_STEALTH,
    PED_CARJACK,
    PED_DRAGGED_FROM_CAR,
    PED_ENTER_CAR,
    PED_STEAL_CAR,
    PED_EXIT_CAR,
    PED_HANDS_UP,
    PED_DEPLOY_STINGER,
    PED_NUM_STATES,
};

// a ped's weapon slots, WEAPONSLOT_TYPE_UNARMED to WEAPONSLOP_TYPE_DETONATOR (m_WeaponSlots). Real name unknown: the
// DWARF's eWeaponSlot has no count and Android has the literal
#define NUM_WEAPON_SLOTS 13

enum eMoveState
{
    PEDMOVE_NONE,
    PEDMOVE_STILL,
    PEDMOVE_TURN_L,
    PEDMOVE_TURN_R,
    PEDMOVE_WALK,
    PEDMOVE_JOG,
    PEDMOVE_RUN,
    PEDMOVE_SPRINT,
};

// CharCreatedBy values: the DWARF's anonymous enum of Ped.h (line 369)
enum
{
    UNUSED_CHAR,
    RANDOM_CHAR,
    MISSION_CHAR,
};

class CPedFlags
{
public:
    unsigned int bIsStanding : 1;
    unsigned int bWasStanding : 1;
    unsigned int bIsLooking : 1;
    unsigned int bIsRestoringLook : 1;
    unsigned int bIsAimingGun : 1;
    unsigned int bIsRestoringGun : 1;
    unsigned int bCanPointGunAtTarget : 1;
    unsigned int bIsTalking : 1;
    unsigned int bInVehicle : 1;
    unsigned int bIsInTheAir : 1;
    unsigned int bIsLanding : 1;
    unsigned int bHitSomethingLastFrame : 1;
    unsigned int bIsNearCar : 1;
    unsigned int bRenderPedInCar : 1;
    unsigned int bUpdateAnimHeading : 1;
    unsigned int bRemoveHead : 1;
    unsigned int bFiringWeapon : 1;
    unsigned int bHasACamera : 1;
    unsigned int bPedIsBleeding : 1;
    unsigned int bStopAndShoot : 1;
    unsigned int bIsPedDieAnimPlaying : 1;
    unsigned int bStayInSamePlace : 1;
    unsigned int bKindaStayInSamePlace : 1;
    unsigned int bBeingChasedByPolice : 1;
    unsigned int bNotAllowedToDuck : 1;
    unsigned int bCrouchWhenShooting : 1;
    unsigned int bIsDucking : 1;
    unsigned int bGetUpAnimStarted : 1;
    unsigned int bDoBloodyFootprints : 1;
    unsigned int bDontDragMeOutCar : 1;
    unsigned int bStillOnValidPoly : 1;
    unsigned int bAllowMedicsToReviveMe : 1;
    unsigned int bResetWalkAnims : 1;
    unsigned int bOnBoat : 1;
    unsigned int bBusJacked : 1;
    unsigned int bFadeOut : 1;
    unsigned int bKnockedUpIntoAir : 1;
    unsigned int bHitSteepSlope : 1;
    unsigned int bCullExtraFarAway : 1;
    unsigned int bTryingToReachDryLand : 1;
    unsigned int bCollidedWithMyVehicle : 1;
    unsigned int bRichFromMugging : 1;
    unsigned int bChrisCriminal : 1;
    unsigned int bShakeFist : 1;
    unsigned int bNoCriticalHits : 1;
    unsigned int bHasAlreadyBeenRecorded : 1;
    unsigned int bUpdateMatricesRequired : 1;
    unsigned int bFleeWhenStanding : 1;
    unsigned int bMiamiViceCop : 1;
    unsigned int bIsDrowning : 1;
    unsigned int bDrownsInWater : 1;
    unsigned int bHeadStuckInCollision : 1;
    unsigned int bDeadPedInFrontOfCar : 1;
    unsigned int bStayInCarOnJack : 1;
    unsigned int bDontFight : 1;
    unsigned int bDoomAim : 1;
    unsigned int bCanBeShotInVehicle : 1;
    unsigned int bPushedAlongByCar : 1;
    unsigned int bNeverEverTargetThisPed : 1;
    unsigned int bThisPedIsATargetPriority : 1;
    unsigned int bCrouchWhenScared : 1;
    unsigned int bKnockedOffBike : 1;
    unsigned int bDonePositionOutOfCollision : 1;
    unsigned int bDontRender : 1;
    unsigned int bHasBeenAddedToPopulation : 1;
    unsigned int bHasJustLeftCar : 1;
    unsigned int bIsInDisguise : 1;
    unsigned int bDoesntListenToPlayerGroupCommands : 1;
    unsigned int bHasJustSoughtCover : 1;
    unsigned int bKilledByStealth : 1;
    unsigned int bDoesntDropWeaponsWhenDead : 1;
    unsigned int bCalledPreRender : 1;
    unsigned int bBloodPuddleCreated : 1;
    unsigned int bPartOfAttackWave : 1;
    unsigned int bClearRadarBlipOnDeath : 1;
    unsigned int bNeverLeavesGroup : 1;
    unsigned int bTestForBlockedPositions : 1;
    unsigned int bRightArmBlocked : 1;
    unsigned int bLeftArmBlocked : 1;
    unsigned int bDuckRightArmBlocked : 1;
    unsigned int bMidriffBlockedForJump : 1;
    unsigned int bFallenDown : 1;
    unsigned int bUseAttractorInstantly : 1;
    unsigned int bDontAcceptIKLookAts : 1;
    unsigned int bHasAScriptBrain : 1;
    unsigned int bWaitingForScriptBrainToLoad : 1;
    unsigned int bHasGroupDriveTask : 1;
    unsigned int bCanExitCar : 1;
    unsigned int CantBeKnockedOffBike : 2;
    unsigned int bHasBeenRendered : 1;
    unsigned int bIsCached : 1;
    unsigned int bPushOtherPeds : 1;
    unsigned int bHasBulletProofVest : 1;
    unsigned int bUsingMobilePhone : 1;
    unsigned int bUpperBodyDamageAnimsOnly : 1;
    unsigned int bStuckUnderCar : 1;
    unsigned int bKeepTasksAfterCleanUp : 1;
    unsigned int bIsDyingStuck : 1;
    unsigned int bIgnoreHeightCheckOnGotoPointTask : 1;
    unsigned int bForceDieInCar : 1;
    unsigned int bCheckColAboveHead : 1;
    unsigned int bIgnoreWeaponRange : 1;
    unsigned int bDruggedUp : 1;
    unsigned int bWantedByPolice : 1;
    unsigned int bSignalAfterKill : 1;
    unsigned int bCanClimbOntoBoat : 1;
    unsigned int bPedHitWallLastFrame : 1;
    unsigned int bIgnoreHeightDifferenceFollowingNodes : 1;
    unsigned int bMoveAnimSpeedHasBeenSetByTask : 1;
    unsigned int bGetOutUpsideDownCar : 1;
    unsigned int bJustGotOffTrain : 1;
    unsigned int bDeathPickupsPersist : 1;
    unsigned int bTestForShotInVehicle : 1;
    unsigned int bUnknown117 : 1; // PC only: ~CPlayerPed keeps the group when it's set
};

// CantBeKnockedOffBike values: the DWARF's anonymous enum of Ped.h
enum
{
    KNOCKOFFBIKE_DEFAULT,
    KNOCKOFFBIKE_NEVER,
    KNOCKOFFBIKE_ALWAYSNORMAL,
    KNOCKOFFBIKE_EASY,
};

// m_fHitHeadHeight when nothing is above the ped's head. Real name unknown: Android has the literal
#define PED_NO_HIT_HEAD_HEIGHT 99999.99f

// 0x79c bytes: CCopPed's own members start at 0x79c (CCopPed's constructor)
class CPedIntelligence;

// Each run of member functions is in libGTASA's DWARF declaration order, the order of the original's copies of the
// inline bodies (cl 13 writes them out in definition order; the virtuals keep the vtable's order)
class CPed : public CPhysical
{
    // CTaskComplexLeaveCarAndDie::CreateFirstSubTask (642280) stores m_nPedState without SetPedState
    friend class CTaskComplexLeaveCarAndDie;

public:
    void SetIsStanding(bool bIsStanding)
    {
        m_nPedFlags.bIsStanding = bIsStanding;
    }
    void SetWasStanding(bool bWasStanding)
    {
        m_nPedFlags.bWasStanding = bWasStanding;
    }
    void KillPedWithCar(CVehicle* pVehicle, float fImpulse, bool bAddAnims);
    static void ShoulderBoneRotation(rw::Clump* pClump);
    CPedIntelligence* GetPedIntelligence() const
    {
        return m_pPedIntelligence;
    }
    CAEPedAudioEntity m_PedAudioEntity;             // 0x138
    CAEPedSpeechAudioEntity m_PedSpeechAudioEntity; // 0x294
    CAEPedWeaponAudioEntity m_PedWeaponAudioEntity; // 0x394
    CStoredCollPoly m_storedCollPoly;               // 0x43c
    CPedFlags m_nPedFlags;                          // 0x468
    CPedIntelligence* m_pPedIntelligence;           // 0x478
protected:
    CPlayerPedData* m_pPlayerData; // 0x47c
    uint8 CharCreatedBy;           // 0x480
public:
    AnimBlendFrameData* m_aPedFrames[19]; // 0x484
    AssocGroupId m_motionAnimGroup;       // 0x4d0
    CVector2D m_extractedVelocity;        // 0x4d4
    rw::Clump* m_pWeaponClump;              // 0x4f0
    rw::Frame* m_pWeaponFlashFrame;         // 0x4f4
    rw::Clump* m_pGogglesClump;             // 0x4f8
    bool* m_pbGogglesEffect;              // 0x4fc
    int16 m_nGunFlashBlendAmount;         // 0x500
    int16 m_nGunFlashBlendOutRate;        // 0x502
    int16 m_nGunFlashBlendAmount2;        // 0x504
    int16 m_nGunFlashBlendOutRate2;       // 0x506
    static uint16 m_sGunFlashBlendStart;
    CPedIK m_ik;             // 0x508
private:
    friend class CTaskSimpleCarSetPedOut;
    friend class CTaskSimpleCarSetPedSlowDraggedOut;
    friend class CTaskSimpleCarSlowDragPedOut;
    friend class CEventHandler; // ComputeReviveResponse stores m_nPedState
    ePedState m_nPedState;      // 0x528 (SetPedState)
public:
    eMoveState m_eMoveState;     // 0x52c
    eMoveState m_eMoveStateAnim; // 0x530
    float m_nHealth;                         // 0x534
    float m_nMaxHealth;                      // 0x538
    float m_nArmour;                         // 0x53c
    CVector2D m_vecCurrentVelocity;          // 0x544
    float m_fCurrentHeading;                 // 0x54c
    float m_fDesiredHeading;                 // 0x550
    float m_fHeadingChangeRate;              // 0x554
    float m_fHeadingChangeRateAccel;         // 0x558
    CPhysical* m_pGroundPhysical;            // 0x55c
    CVector m_vecGroundOffset;               // 0x560
    CVector m_vecGroundNormal;               // 0x56c
    CEntity* m_pEntityStandingOn;            // 0x578
    float m_fHitHeadHeight;                  // 0x57c
    CVehicle* m_pMyVehicle;                  // 0x580
    int32 m_nPedType;                        // 0x58c
    CPedStats* m_pPedStats;                  // 0x590
    CWeapon m_WeaponSlots[NUM_WEAPON_SLOTS]; // 0x594
    eWeaponType m_eStoredWeapon;             // 0x700
    eWeaponType m_eDelayedWeapon;            // 0x704
    uint32 m_delayedAmmo;                    // 0x708
    int8 m_nCurrentWeapon;                   // 0x70c
    uint8 m_nShootRate;                      // 0x70d
    uint8 m_nShootingAccuracy;               // 0x70e
    CEntity* m_pEntLockOnTarget;             // 0x710
    uint8 m_nWeaponSkill;                    // 0x714
    uint8 m_nExtraMeleeCombo;                // 0x715
    uint8 m_nExtraMeleeComboFlags;           // 0x716
    uint8 BleedingFrames;                    // 0x717
    class CFire* m_pFire;                    // 0x718
    float FireDamageMultiplier;              // 0x71c
    CEntity* m_pEntLookEntity;               // 0x720
    float m_fLookHeading;                    // 0x724
    int32 WeaponModelInHand;                 // 0x728
    uint32 m_nLookTimer;                     // 0x72c
    uint32 m_nAttackTimer;                   // 0x730
    uint32 m_nTimeOfDeath;                   // 0x734
    int8 m_nLimbRemoveIndex;                 // 0x738
    float m_wobble;                          // 0x73c
    float m_wobbleSpeed;                     // 0x740
    int8 LastDamagedWeaponType;         // 0x744
    CEntity* pLastDamageEntity;         // 0x748
    uint32 LastDamagedTime;             // 0x74c
    CVector m_vecAttachOffset;          // 0x750
    uint16 m_nAttachLookDirn;           // 0x75c
    float m_fAttachHeadingLimit;        // 0x760
    float m_fAttachVerticalLimit;       // 0x764
    class CEntryExit* m_pLastEntryExit; // 0x768
    int16 StreamedScriptBrainToLoad;    // 0x76c (CScriptsForBrains::StartNewStreamedScriptBrain)
    uint32 LastTalkSfx;                 // 0x770
    uint8 GetPedRadioCategory(uint32);

    uint8 GetCharCreatedBy() const
    {
        return CharCreatedBy;
    }
    explicit CPed(uint32);
    virtual ~CPed();
    static void* operator new(size_t nSize);
    static void* operator new(size_t nSize, int32 index);
    static void operator delete(void* pVoid);
    static void operator delete(void* pVoid, int32 index);
    virtual void SetModelIndex(uint32 index);
    virtual void DeleteRwObject();
    virtual void ProcessControl();
    virtual void Teleport(CVector NewCoors, bool bClearOrientation);
    virtual void SpecialEntityPreCollisionStuff(CPhysical* pPhysical, bool bDoingShift, bool& bSkipTestEntirely, bool& bSkipCol, bool& bForceBuildingCol, bool& bForceSoftCol);
    virtual uint8 SpecialEntityCalcCollisionSteps(bool& bDoPreCheckAtFullSpeed, bool& bDoPreCheckAtHalfSpeed);
    virtual void PreRender();
    virtual void Render();
    rw::Clump* PlaceGoggles();
    virtual bool SetupLighting();
    virtual void RemoveLighting(bool reset);
    virtual void FlagToDestroyWhenNextProcessed();
    void SetJump();
    virtual int32 ProcessEntityCollision(CEntity* pEntity, CColPoint* aColPoints);
    virtual void SetMoveAnim();
    void SetRadioStation();
    void SetCharCreatedBy(const uint8 a);
    int16 Say(uint16 Phrase, uint32 StartTimeDelay, float Probability, bool bOverideSilence, bool bForceAudible, bool bFrontEnd);
    void PlayHitSound(CPed*);
    bool ServiceTalkingWhenDead();
    void ServiceTalking();
    static void Initialise();
    static void Shutdown();
    void SetPedStats(ePedStats nIndex);
    static void Update();
    bool IsPointerValid();
    int32 GetLocalDirection(const CVector2D& dir);
    bool IsPedInControl();
    bool IsPedShootable();
    bool CanStrafeOrMouseControl();
    void DoFootLanded(bool left, bool doWobble);
    void CalculateNewVelocity();
    void UpdatePosition();
    void CalculateNewOrientation();
    CWeapon* GetWeapon()
    {
        return &m_WeaponSlots[m_nCurrentWeapon];
    }
    void SetShootingAccuracy(uint8 nShotAcc)
    {
        m_nShootingAccuracy = nShotAcc;
    }
    // libGTASA's DWARF declares this (Ped.h:936); no libGTASA unit defines it
    CEntity* GetMagnetizeTarget();
    void SetWeaponLockOnTarget(CEntity* pEntLockOnTarget)
    {
        if (m_pEntLockOnTarget)
            m_pEntLockOnTarget->CleanUpOldReference(&m_pEntLockOnTarget);
        m_pEntLockOnTarget = pEntLockOnTarget;
        if (m_pEntLockOnTarget)
            m_pEntLockOnTarget->RegisterReference(&m_pEntLockOnTarget);
    }
    CEntity* GetWeaponLockOnTarget() const
    {
        return m_pEntLockOnTarget;
    }
    // whether there's a lock-on target; PC only, and nothing names it, so the name follows #3299's rule (#2977). Its
    // out-of-line copy is 5098e0, and Camera.cpp's Process_Rocket inlines it (511b86)
    // real name unknown: named from what it does, after Android's GetWeaponLockOnTarget (was sub_5098E0)
    bool HasWeaponLockOnTarget()
    {
        return m_pEntLockOnTarget != NULL;
    }
    void GetHeadAndFootPositions(CVector& vecPedHead, CVector& vecPedFeet, bool bOffset);
    void AddWeaponModel(int32 weaponId);
    void RemoveWeaponModel(int32 weaponId);
    void AddGogglesModel(int32 weaponId, bool* pbEffectFlag);
    void RemoveGogglesModel();
    void PutOnGoggles();
    void TakeOffGoggles();
    void SetCurrentWeapon(eWeaponType weaponType);
    void SetCurrentWeapon(int weaponSlot);
    int32 GiveWeapon(eWeaponType weaponType, uint32 ammoQuantity, bool GenerateOldWeaponPickup);
    void GiveDelayedWeapon(eWeaponType weaponType, uint32 ammo);
    int32 GetWeaponSlot(eWeaponType weaponType);
    void GrantAmmo(eWeaponType weaponType, uint32 ammoQuantity);
    void ClearWeapon(eWeaponType weaponType);
    void ClearWeapons();
    void RemoveWeaponWhenEnteringVehicle(int32 nVehicleType);
    void ReplaceWeaponWhenExitingVehicle();
    bool DoGunFlash(int32 nDuration, bool bLHand);
    void SetGunFlashAlpha(bool bLHand);
    void ResetGunFlashAlpha();
    int8 GetWeaponSkill();
    int8 GetWeaponSkill(eWeaponType weaponType);
    float GetBikeRidingSkill();
    int32 GetPedState() const
    {
        return m_nPedState;
    }
    const char* GetPedStateString();
    void SetPedState(const ePedState pedState);
    void SetLookTimer(uint32 nTime);
    void ClearLook();
    void ClearAimFlag();
    bool CanUseTorsoWhenLooking();
    void SetLookFlag(float fLookHeading, bool isPersistant, bool bOverride);
    void SetLookFlag(CEntity* pLookEntity, bool bIsPersistant, bool bOverride);
    void ClearLookFlag();
    void ClearAll();
    void SetMoveState(eMoveState MoveState);
    void SetMoveAnimSpeed(CAnimBlendAssociation* pAnim);
    void StopNonPartialAnims();
    void RestartNonPartialAnims();
    eMoveState GetMoveState() const
    {
        return m_eMoveState;
    }
    void SetPedType(int32 PedType)
    {
        m_nPedType = PedType;
    }
    int32 GetPedType() const
    {
        return m_nPedType;
    }
    bool GetIsStanding() const
    {
        return m_nPedFlags.bIsStanding;
    }
    bool GetWasStanding() const
    {
        return m_nPedFlags.bWasStanding;
    }
    bool CanBeDeleted();
    bool CanBeDeletedEvenInVehicle();
    bool CanSeeEntity(CEntity* pEntity, float viewAngle);
    void ReactToAttack(CEntity*);
    bool IsPlayer() const;
    bool IsRemotePlayer() const;
    void SetPedPositionInCar();
    void SetPedPositionInTrain();
    void SetStayInSamePlaceFlag(bool bValue)
    {
        m_nPedFlags.bStayInSamePlace = bValue;
    }
    void RemoveBodyPart(int32 index, int8 dirn);
    void SpawnFlyingComponent(int32 index, int8 dirn);
    uint8 IsPedHeadAbovePos(float fTestHeight);
    void SetHeadingRate(float fRate)
    {
        m_fHeadingChangeRate = fRate;
    }
    void RestoreHeadingRate();
    static void RestoreHeadingRateCB(CAnimBlendAssociation* pAnim, void* pData);
    void DeadPedMakesTyresBloody();
    void MakeTyresMuddySectorList(CPtrList& list);
    void RemoveWeaponAnims(int32 nWeaponType, float fBlendDelta);
    bool PositionPedOutOfCollision(int nDoor, CVehicle* pVehicle, bool bUseNodes);
    void UpdateStatEnteringVehicle();
    void UpdateStatLeavingVehicle();
    CEntity* GetEntityThatThisPedIsHolding();
    void DropEntityThatThisPedIsHolding(bool deleteObj);
    bool PedCanPickUpPickUp();
    CPlayerPedData* GetPlayerData() const
    {
        return m_pPlayerData;
    }
    CWanted* GetPlayerWanted() const; // defined after the class: needs CPlayerPedData
    bool IsAlive() const;
    void SetDesiredHeading(const float fDesiredHeading)
    {
        m_fDesiredHeading = fDesiredHeading;
    }
    float GetDesireadHeading() const
    {
        return m_fDesiredHeading;
    }
    void SetCurrentHeading(const float fCurrentHeading)
    {
        m_fCurrentHeading = fCurrentHeading;
    }
    float GetCurrentHeading() const
    {
        return m_fCurrentHeading;
    }
    void SetHeadingChangeRate(const float fRate)
    {
        m_fHeadingChangeRate = fRate;
    }
    float GetHeadingChangeRate() const
    {
        return m_fHeadingChangeRate;
    }
    void SetHealth(const float);
    float GetHealth() const
    {
        return m_nHealth;
    }
    void SetArmour(const float);
    float GetArmour() const;
    void ApplyDamageResponse(const CPedDamageResponse&);
    void GetBonePosition(rw::V3d& posn, uint32 boneTag, bool bCalledFromCamera);
    void GetTransformedBonePosition(rw::V3d& posn, uint32 boneTag, bool bCalledFromCamera);
    class CTaskSimpleHoldEntity* GetHoldingTask();
    bool CanWeRunAndFireWithWeapon();
    void PlayFootSteps();
    void ProcessBuoyancy();
    void RequestDelayedWeapon();
    void PreRenderAfterTest();
    void PositionAttachedPed();
    bool DoesRenderAndPreRenderThroughVehicle()
    {
        return GetPedState() == PED_DRIVING;
    }
    void SetHeadingDeg(float fDegrees);
    void TeleportTo(const CVector& vecPos);
    void WarpFromVehicle(CVector vecPos);
    void SetSkin(int iSkin);
    void RemoveFromVehicle();
    void PutIntoVehicle(CVehicle* pVehicle, int iSeat);
    // sa-mp's CPed::ExitVehicle (animated leave task)
    void ExitVehicle();
    // sa-mp's CPed::EnterVehicle (animated enter task)
    void EnterVehicle(CVehicle* pVehicle, bool bPassenger);
    bool HasLeaveCarTask();
    // sa-mp's CPed::ExtinguishPedAndVehicleFire
    void ExtinguishPedAndVehicleFire();
    // sa-mp's SetArmedWeapon(weapon, 0) and GiveWeapon
    void SetArmedWeapon(int iWeapon);
    bool GiveAndArmWeapon(int iWeapon, int iAmmo);
    // ApplyAnimation for players and actors; false when refused
    bool ApplyScriptAnimation(const char* szLib, const char* szName, float fDelta, bool bLoop, bool bLockX, bool bLockY, bool bFreeze, int iTime);
    // sa-mp's CPed::IsPassenger: not the driver, or in a train carriage
    bool IsPassenger();
    // in a vehicle with m_pMyVehicle set
    bool IsInVehicle();
    // sa-mp's CPed::GetFloor
    CEntity* GetFloor();
    class CTask* GetTaskAtPriority(int iPriority);
    bool IsInCarTransitionOrGettingUp();
    bool IsDoingJumpTask();
    // surfing on a moving vehicle or object
    void RideOnEntity(CPhysical* pEntity, const CVector& vecOffset);
    CVector GetOffsetFromEntity(CPhysical* pEntity);

    // sa-mp's special actions (PedSpecialActions.cpp)
    // true while a scripted (named) anim runs on the ped
    bool HasNamedAnim();
    int GetStuff();
    void GiveStuff(int iType);
    void DropStuff();
    // disarms; for the local ped plays the drink/smoke anim on fire, true when it did
    bool ApplyStuff(bool bLocal, bool bFire);
    bool IsUrinating();
    void StartUrinating(bool bLocal);
    void StopUrinating();
    bool IsDancing();
    int GetDanceStyle();
    void StartDancing(int iStyle, bool bLocal);
    void StopDancing();
    // local only: dance moves from the stick, sprint picks the alternate set
    void ProcessDancing(const CControllerState& pad);
    bool IsCuffed();
    void SetCuffed(bool bOn);
    bool IsCarrying();
    void SetCarrying(bool bOn);
    // cuffed blocks sprint, carry blocks jump/sprint/crouch (sa-mp clears those pad buttons)
    void BlockInput(CControllerState& pad);
    // remote parachute canopy object
    void ProcessParachuteEvent(const char* szName);
    void CheckParachuteWeapon();
    void DestroyParachute();
    bool HasJetpack();
    void SetJetpack(bool bOn);
    bool UsingCellphone();
    void SetCellphone(bool bOn);
    bool HasHandsUp();
    void SetHandsUp(bool bOn);
    // passenger drive-by as sa-mp's COMMAND_TASK_DRIVE_BY ped -1 -1 0 0 0 300 8 1 20
    bool HasDriveBy();
    bool StartDriveBy();
    void StopDriveBy();
    // sa-mp's ProcessHead: refresh the look direction from the aim front each second, re-issue the
    // "FollowPedSA" look-at every 200ms (iTime is how long each look lasts)
    void ProcessHead(const CVector& vecAimFront, int iTime);
    // as COMMAND_GIVE_MELEE_ATTACK_TO_CHAR ped style 6
    void SetFightingStyle(int iStyle);
    // weapon skill stats 0..10 (pistol .. sniper), as SetPlayerSkillLevel
    void SetWeaponSkillLevel(int iSkill, uint16 wValue);
    // drops everything above, for respawn / ped destruction
    void ResetSpecialState();

    // sa-mp's packed animations (Animation/PedAnims.cpp)
    // low word anim id, bits 16-23 blend delta, bits 24-31 loop/lockx/locky/freeze/time direction
    uint32 GetPackedAnimation();
    void ApplyPackedAnimation(uint32 dwPacked);
    // as sa-mp's CPed::ApplyAnimation (COMMAND_TASK_PLAY_ANIM), loads the anim block synchronously
    void ApplyAnimation(const char* szLibrary, const char* szName, float fDelta, bool bLoop, bool bLockX, bool bLockY, bool bFreeze, int iTime);

    // sa-mp's CPed::FireWeapon (Weapons/PedShots.cpp), pData for a remote ped's synced shot, from the left hand for
    // twin weapons' shots from it
    void FireWeapon(const ShotData* pData, bool bLHand);

    // sa-mp's CActor (PedActors.cpp)
    static CPed* CreateScriptActor(int iSkin, const CVector& vecPos, float fRotation);
    static void DestroyScriptActor(CPed* pPed);
    void SetActorProofs(bool bInvulnerable);
    // CActor::SetHealth, kills through COMMAND_EXPLODE_CHAR_HEAD at <= 0
    void SetActorHealth(float fHealth);
    // sa-mp's CPed::Kill: jetpack and fire cleared, then COMMAND_EXPLODE_CHAR_HEAD
    void NetKill();
    // as sa-mp's CActor::SetRotation: only the desired heading, the ped turns to it; outside 0..360 is 0
    void SetActorRotation(float fAngle);
    // COMMAND_CLEAR_CHAR_TASKS_IMMEDIATELY
    void ClearTasksImmediately();
};

#include "../Core/Arch64Serialize.h"

// 0x18c bytes (CPed::Save writes it with that size): Android's without the heading and the ped flags, laid out in
// another order. Here, after CPed, where libGTASA's DWARF declares it (Ped.h:549) and Android's Ped.h has it
class CPedSaveStructure
{
public:
    CVector m_Position; // 0x00
    float m_nHealth;    // 0x0c
    float m_nArmour;    // 0x10
    // the ports save PC's 32-bit CWeapon (Arch64Serialize.h, #4421)
    CWeaponSaveStructure m_WeaponSlots[NUM_WEAPON_SLOTS];
    int8 m_nCurrentWeapon;         // 0x180
    int32 m_lastEntryExit;         // 0x184
    uint8 m_nExtraMeleeCombo;      // 0x188
    uint8 m_nExtraMeleeComboFlags; // 0x189

    void Construct(CPed* pPed);
    void Extract(CPed* pPed);
};

// SetAtomicVisibilityCB isn't declared here: Android's Ped.h doesn't, Ped.cpp defines it (libGTASA's DWARF too), and
// nothing else calls it
bool IsPedPointerValid(CPed* pPed);
bool IsPedPointerValid_NotInWorld(CPed* pPed);
// RemoveAnimsFromAnimationBlock and PlayRandomAnimationsFromAnimBlock aren't declared here: Android's Ped.h has
// neither (Ped.cpp defines them, as libGTASA's DWARF has it), and nothing outside Ped.cpp calls them

#include "../Core/player.h"

inline CWanted* CPed::GetPlayerWanted() const
{
    return m_pPlayerData ? m_pPlayerData->m_Wanted : NULL;
}
