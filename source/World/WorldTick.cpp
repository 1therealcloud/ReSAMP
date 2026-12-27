#include "WorldTick.h"

#include "../Animation/AnimBlendAssociation.h"
#include "../Animation/AnimBlendClumpData.h"
#include "../Animation/RpAnimBlend.h"
#include "../Collision/ColPoint.h"
#include "../Collision/ColTriangle.h"
#include "../Collision/SurfaceTable.h"
#include "../Core/Maths/Maths.h"
#include "../Core/Timer.h"
#include "../ModelInfo/VehicleModelInfo.h"
#include "../Multiplayer/NetGame.h"
#include "../Multiplayer/Pools/ActorPool.h"
#include "../Multiplayer/RemotePlayer.h"
#include "../Peds/IK/PedIK.h"
#include "../Peds/Ped.h"
#include "../Peds/PedIntelligence.h"
#include "../Peds/PlayerPed.h"
#include "../Peds/Tasks/Task.h"
#include "../Renderer/Draw.h"
#include "../Renderer/RwStuff/Handy.h"
#include "../Scene/GpuScene.h"
#include "../Vehicles/Automobile.h"
#include "../Vehicles/Bike.h"
#include "../Vehicles/Vehicle.h"
#include "Camera/Camera.h"
#include "Entity/Physical.h"
#include "Pools.h"
#include "World.h"

#include <tracy/Tracy.hpp>

#include <math.h>
#include <vector>

// what's this near our player or the camera, or can get to our player in this many seconds, is processed every frame
static const float TICK_FULL_RANGE = 15.0f;
static const float TICK_FULL_SECONDS = 1.0f;
// what's out of sight and further from our player than this, and can't get to it in this many seconds, isn't
static const float TICK_TOUCH_RANGE = 3.0f;
static const float TICK_TOUCH_SECONDS = 0.5f;
// 60 times a second up to here, 30 further away
static const float TICK_NEAR_RANGE = 40.0f;
static const float TICK_NEAR_PERIOD = TIMER_STEPS_PER_SECOND / 60.0f;
static const float TICK_FAR_PERIOD = TIMER_STEPS_PER_SECOND / 30.0f;
static const float TICK_FOV = 70.0f;
// peds in a square of this size have their turns together, the crowd's contacts are solved between those that have
static const float TICK_CELL = 12.0f;
// what's left of an error after a time step, and the most that's smoothed and not a jump
static const float TICK_ERROR_LEFT = 0.75f;
static const float TICK_MAX_ERROR = 0.5f;
static const float TICK_MIN_ERROR = 0.002f;
// a sync that puts it this far away starts its time anew
static const float TICK_JUMP = 1.0f;
static const float TICK_SPEED_CHANGE = 0.003f;
// how long it has to be out of sight to go without collision, and what's added to its size for a camera that turns: so
// much and a part of the distance
static const float TICK_UNSEEN_TIME = 0.3f * TIMER_STEPS_PER_SECOND;
static const float TICK_UNSEEN_MARGIN = 2.0f;
// one that rests and moves has a turn after so long without packets, it has to stop when none come
static const float TICK_REST_TIME = 0.5f * TIMER_STEPS_PER_SECOND;
static const uint32 TICK_REST_MS = 500;
static const float TICK_UNSEEN_MARGIN_SHARE = 0.2f;
// and how far it gets in this many seconds, so one that runs to a corner is there before it's seen
static const float TICK_UNSEEN_AHEAD = 0.25f;
// an actor this near its heading has turned
static const float TICK_ACTOR_TURNED = 0.01f;
// a vehicle with less health burns
static const float TICK_BURNING_HEALTH = 250.0f;
// further from its sync's place than this something holds it, that's its collision's to solve
static const float TICK_MAX_OFFSET = 1.5f;
static const float TICK_MAX_OFFSET_Z = 0.7f;
// what's left of a led ped's way to its sync's place after a time step
static const float TICK_WALK_ERROR_LEFT = 0.9f;
// a ped that ran into something, jumped or lost the ground has its collision for so long
static const float TICK_COLLIDES_TIME = 0.5f * TIMER_STEPS_PER_SECOND;
// it goes up and down stairs and slopes in one turn no further than this, faster up or down by its sync it's in the air
static const float TICK_MAX_STEP_UP = 0.4f;
static const float TICK_MAX_WALK_SPEED_Z = 0.1f;
static const float TICK_PED_RADIUS = 0.35f;
// what's left after a time step of the way to where a vehicle's sync has it, that's about 200 ms. the most that isn't a jump
static const float TICK_VEHICLE_ERROR_LEFT = 0.9f;
static const float TICK_VEHICLE_JUMP = 15.0f;

static float s_fFrameStep = 1.0f;
// of what's being processed
static float s_fStep = 1.0f;
// in the near periods, a far one is two
static float s_fClock;

// the pose of a ped's last turn. what's done to it after (the ik, the head, the poses of the special actions) is done
// in place each frame, from this again and not on top of itself
struct SPedPose
{
    CPed* pPed = nullptr;
    rw::Clump* pClump = nullptr;
    bool bSlopePitch = false;
    bool bDontUpdateHierarchy = false;
    std::vector<RpHAnimBlendInterpFrame> aFrames;
};
static SPedPose s_aPoses[NUM_PEDS];

static CAnimBlendClumpData* GetSkinnedClumpData(CPed* pPed)
{
    rw::Clump* pClump = (rw::Clump*)pPed->GetRwObject();
    if (!pClump || !IsClumpSkinned(pClump))
        return nullptr;
    CAnimBlendClumpData* pData = RPANIMBLENDCLUMPDATAPTR(pClump);
    return pData && pData->GetFrameDataArray() ? pData : nullptr;
}

static bool HasOffscreenPose(CPed* pPed)
{
    CAnimBlendClumpData* pData = GetSkinnedClumpData(pPed);
    return pData && (pData->GetFrameDataArray()[0].Flags & ANIMFRAME_UPDATED_OFFSCREEN);
}

static void SavePose(CPed* pPed)
{
    SPedPose& pose = s_aPoses[CPools::GetPedPool().GetJustIndex(pPed)];
    pose.pPed = nullptr;
    CAnimBlendClumpData* pData = GetSkinnedClumpData(pPed);
    // one made off the screen has only a part of the bones, the rest may be made any time
    if (!pData || (pData->GetFrameDataArray()[0].Flags & ANIMFRAME_UPDATED_OFFSCREEN))
        return;
    pose.pPed = pPed;
    pose.pClump = (rw::Clump*)pPed->GetRwObject();
    pose.bSlopePitch = pPed->m_ik.IsFlagSet(PEDIK_SLOPE_PITCH);
    pose.bDontUpdateHierarchy = pPed->m_nFlags.bDontUpdateHierarchy;
    pose.aFrames.resize(pData->GetNumberOfBones());
    const AnimBlendFrameData* pFrames = pData->GetFrameDataArray();
    for (size_t i = 0; i < pose.aFrames.size(); i++)
    {
        if (pFrames[i].pStdKeyFrame)
            pose.aFrames[i] = *pFrames[i].pStdKeyFrame;
    }
}

static void RestorePose(CPed* pPed)
{
    const SPedPose& pose = s_aPoses[CPools::GetPedPool().GetJustIndex(pPed)];
    if (pose.pPed != pPed || pose.pClump != (rw::Clump*)pPed->GetRwObject())
        return;
    CAnimBlendClumpData* pData = GetSkinnedClumpData(pPed);
    if (!pData || (size_t)pData->GetNumberOfBones() != pose.aFrames.size())
        return;
    AnimBlendFrameData* pFrames = pData->GetFrameDataArray();
    for (size_t i = 0; i < pose.aFrames.size(); i++)
    {
        if (pFrames[i].pStdKeyFrame)
            *pFrames[i].pStdKeyFrame = pose.aFrames[i];
    }
    if (pose.bSlopePitch)
        pPed->m_ik.SetFlag(PEDIK_SLOPE_PITCH);
    pPed->m_nFlags.bDontUpdateHierarchy = pose.bDontUpdateHierarchy;
}

// a car or a bike a remote player drives. not what flies, floats or tows, there the frames' forces are finely balanced
static bool IsCraft(CVehicle* pVehicle)
{
    const int32 type = pVehicle->GetVehicleType();
    return type == VEHICLE_TYPE_HELI || type == VEHICLE_TYPE_PLANE || type == VEHICLE_TYPE_BOAT;
}

// what flies or floats does when it's out of sight, long steps are too rough for it
static bool CanVehicleWait(CVehicle* pVehicle, bool bUnseen)
{
    const int32 type = pVehicle->GetVehicleType();
    if (type != VEHICLE_TYPE_CAR && type != VEHICLE_TYPE_QUADBIKE && type != VEHICLE_TYPE_BIKE && type != VEHICLE_TYPE_BMX && !(bUnseen && IsCraft(pVehicle)))
        return false;
    CPed* pPlayer = FindPlayerPed();
    if (pVehicle->m_nVehicleFlags.bIsRCVehicle || pVehicle->GetStatus() == STATUS_WRECKED || !pVehicle->GetUsesCollision() || pVehicle->m_pAttachToEntity ||
        pVehicle->m_pTowingVehicle || pVehicle->m_pVehicleBeingTowed || pVehicle->m_nVehicleFlags.bRestingOnPhysical || pPlayer->m_pMyVehicle == pVehicle ||
        pPlayer->m_pGroundPhysical == pVehicle)
        return false;
    CRemotePlayer* pRemote = CRemotePlayer::FindFromPed(pVehicle->pDriver);
    return pRemote && pRemote->GetState() == PLAYER_STATE_DRIVER && pVehicle->pDriver->m_nPedFlags.bInVehicle && pRemote->GetVehicle() == pVehicle;
}

// the vehicle a remote player sits in, it has its turns with it. null when it's getting out or the vehicle has none
static CVehicle* GetRidden(CPhysical* pPhysical)
{
    if (!pPhysical->GetIsTypePed())
        return nullptr;
    CPed* pPed = (CPed*)pPhysical;
    CVehicle* pVehicle = pPed->m_nPedFlags.bInVehicle ? pPed->m_pMyVehicle : nullptr;
    if (!pVehicle || !pVehicle->m_pMovingListNode || !pPed->IsAlive() || !CRemotePlayer::FindFromPed(pPed) || pPed->HasLeaveCarTask())
        return nullptr;
    return pVehicle;
}

// a remote player on foot, whose place and speed are its sync's
static bool CanWait(CPhysical* pPhysical)
{
    if (pPhysical->GetIsTypeVehicle())
        return CanVehicleWait((CVehicle*)pPhysical, pPhysical->m_tick.fUnseen > TICK_UNSEEN_TIME);
    CPed* pPed = (CPed*)pPhysical;
    if (pPed->m_nPedFlags.bInVehicle || pPed->m_pAttachToEntity || !pPed->GetUsesCollision() || !pPed->IsAlive())
        return false;
    CRemotePlayer* pRemote = CRemotePlayer::FindFromPed(pPed);
    return pRemote && pRemote->WalksBySync();
}

// off the screen and out of the mirror, or behind something as the culling had it some frames ago
static bool IsUnseen(CPhysical* pPhysical)
{
    CVector vecCentre;
    float fRadius;
    pPhysical->GetBoundSphere(vecCentre, fRadius);
    fRadius += TICK_UNSEEN_MARGIN + (vecCentre - TheCamera.GetPosition()).Magnitude() * TICK_UNSEEN_MARGIN_SHARE;
    fRadius += pPhysical->m_vecMoveSpeed.Magnitude() * TIMER_STEPS_PER_SECOND * TICK_UNSEEN_AHEAD;
    if (TheCamera.m_bMirrorActive && TheCamera.IsSphereVisible(vecCentre, fRadius, &TheCamera.GetMirrorInverseMatrix()))
        return false;
    return !TheCamera.IsSphereVisible(vecCentre, fRadius, &TheCamera.GetInverseMatrix()) || CGpuScene::IsTestHidden(pPhysical);
}

static bool IsActor(CPhysical* pPhysical)
{
    return pPhysical->GetIsTypePed() && pNetGame && pNetGame->GetActorPool()->FindIDFromGtaPtr((CPed*)pPhysical) != INVALID_ACTOR_ID;
}

// bFar is whether it's one that may wait, however long the frames are
static float GetPeriod(CPhysical* pPhysical, bool& bFar)
{
    bFar = false;
    CPed* pPlayer = FindPlayerPed();
    if (!pNetGame || !pPlayer)
        return 0.0f;
    CPhysical* pOurs = pPlayer->m_nPedFlags.bInVehicle && pPlayer->m_pMyVehicle ? (CPhysical*)pPlayer->m_pMyVehicle : pPlayer;
    const CVector& pos = pPhysical->GetPosition();
    // through a scope it's as near as it looks
    const float fZoom = CMaths::Min(CDraw::GetFOV() / TICK_FOV, 1.0f);
    const float fDistance = CMaths::Min((pos - pOurs->GetPosition()).Magnitude(), (pos - TheCamera.GetPosition()).Magnitude() * fZoom);
    const float fSpeed = (pPhysical->m_vecMoveSpeed - pOurs->m_vecMoveSpeed).Magnitude() * TIMER_STEPS_PER_SECOND;
    const float fFullRange = TICK_FULL_RANGE + fSpeed * TICK_FULL_SECONDS;
    const float fTouchRange = TICK_TOUCH_RANGE + fSpeed * TICK_TOUCH_SECONDS;
    STick& tick = pPhysical->m_tick;
    const bool bTouches = (pos - pOurs->GetPosition()).Magnitude() < fTouchRange;
    const bool bCanRest = pPhysical->GetIsTypeVehicle() ? CanVehicleWait((CVehicle*)pPhysical, true) : CanWait(pPhysical) || IsActor(pPhysical);
    if (bTouches || !bCanRest || !IsUnseen(pPhysical))
        tick.fUnseen = 0.0f;
    else
        tick.fUnseen += s_fFrameStep;
    if (!CanWait(pPhysical) || (tick.fUnseen <= TICK_UNSEEN_TIME && fDistance < fFullRange))
        return 0.0f;
    bFar = true;
    const float fPeriod = fDistance < CMaths::Max(TICK_NEAR_RANGE, fFullRange) ? TICK_NEAR_PERIOD : TICK_FAR_PERIOD;
    // the frames are about as long, its turn would only jump between one and two of them
    return s_fFrameStep * 1.5f > fPeriod ? 0.0f : fPeriod;
}

static float* GetWheelRatios(CVehicle* pVehicle)
{
    return pVehicle->GetBaseVehicleType() == VEHICLE_TYPE_BIKE ? ((CBike*)pVehicle)->m_aWheelRatios : ((CAutomobile*)pVehicle)->m_aWheelRatios;
}

// it stands on the world, not on something that moves, and its sync has it there too
static bool CanBeLed(CVehicle* pVehicle)
{
    STick& tick = pVehicle->m_tick;
    CRemotePlayer* pRemote = CRemotePlayer::FindFromPed(pVehicle->pDriver);
    CRemotePlayer::SDrivenPlace place;
    if (!pRemote || !pRemote->GetDrivenPlace(place))
        return false;
    // its sync has all of it, there's no ground
    if (IsCraft(pVehicle))
        return true;
    tick.vecOffset = pVehicle->GetPosition() - place.vecPos;
    if (tick.vecOffset.Magnitude2D() > TICK_MAX_OFFSET || fabsf(tick.vecOffset.z) > TICK_MAX_OFFSET_Z)
        return false;
    const float* pRatios = GetWheelRatios(pVehicle);
    int32 nOnGround = 0;
    for (int32 i = 0; i < 4; i++)
    {
        tick.aWheelRatios[i] = pRatios[i];
        nOnGround += pRatios[i] < 1.0f;
    }
    return nOnGround >= 3;
}

static void ChooseLed(CPhysical* pPhysical, bool bFar)
{
    STick& tick = pPhysical->m_tick;
    if (pPhysical->GetIsTypePed())
    {
        tick.fCollides = CMaths::Max(0.0f, tick.fCollides - tick.fStep);
        tick.bLed = bFar && tick.fCollides == 0.0f;
        return;
    }
    if (!bFar || tick.fUnseen <= TICK_UNSEEN_TIME)
        tick.bLed = false;
    else if (!tick.bLed)
        tick.bLed = CanBeLed((CVehicle*)pPhysical);
}

// its own part of the period, 0 to 1
static float GetPhase(CPhysical* pPhysical)
{
    // a vehicle goes through the squares too fast
    if (pPhysical->GetIsTypeVehicle())
        return fmodf(CPools::GetVehiclePool().GetJustIndex((CVehicle*)pPhysical) * 0.618034f, 1.0f);
    const CVector& pos = pPhysical->GetPosition();
    const uint32 cell = (uint32)(int32)floorf(pos.x / TICK_CELL) * 73856093u ^ (uint32)(int32)floorf(pos.y / TICK_CELL) * 19349663u;
    return (float)((cell * 2654435769u) >> 16) / 65536.0f;
}

// by the clock and not by its own time, so they stay spread over the frames at any frame rate
static bool IsItsTurn(CPhysical* pPhysical)
{
    const STick& tick = pPhysical->m_tick;
    const float fPassed = fmodf(s_fClock * TICK_NEAR_PERIOD / tick.fPeriod + GetPhase(pPhysical), 1.0f);
    // the part of the period changes when it moves
    return fPassed < s_fFrameStep / tick.fPeriod || tick.fStep > tick.fPeriod * 1.5f;
}

static bool IsStanding(CPhysical* pPhysical)
{
    return pPhysical->GetIsTypePed() && ((CPed*)pPhysical)->GetIsStanding();
}

// its sync put it somewhere or gave it another speed, or something hit it since the last frame. true when it's far from
// where it was
static bool TakeChanges(CPhysical* pPhysical)
{
    STick& tick = pPhysical->m_tick;
    const float fBefore = tick.fStep - s_fFrameStep;
    const CVector vecSet = pPhysical->GetPosition() - tick.vecShown;
    if (vecSet.x != 0.0f || vecSet.y != 0.0f || vecSet.z != 0.0f)
    {
        tick.vecSpeed = tick.vecMoveSpeed = pPhysical->m_vecMoveSpeed;
        tick.vecError = CVector(0.0f, 0.0f, 0.0f);
        tick.vecShown = pPhysical->GetPosition();
        // its turn moves it for all the time since the last one, that's for the time since now
        const bool bJump = vecSet.MagnitudeSqr() > TICK_JUMP * TICK_JUMP;
        tick.vecPos = tick.vecShown - tick.vecSpeed * (bJump ? 0.0f : fBefore);
        return bJump;
    }

    if (!tick.bRests && (pPhysical->m_vecMoveSpeed - tick.vecMoveSpeed).MagnitudeSqr() > TICK_SPEED_CHANGE * TICK_SPEED_CHANGE)
    {
        // as if it had gone at the old speed till now. up and down it goes with the ground, so there only the change
        // counts, and that not either for a ped that stands on it
        CVector vecSpeed = pPhysical->m_vecMoveSpeed;
        vecSpeed.z = tick.vecSpeed.z + (IsStanding(pPhysical) ? 0.0f : pPhysical->m_vecMoveSpeed.z - tick.vecMoveSpeed.z);
        tick.vecMoveSpeed = pPhysical->m_vecMoveSpeed;
        tick.vecPos += (tick.vecSpeed - vecSpeed) * fBefore;
        tick.vecSpeed = vecSpeed;
    }
    return false;
}

static void Move(CPhysical* pPhysical, const CVector& pos)
{
    pPhysical->GetMatrix().GetTranslate() = pos;
    CWorld::UpdateMoved(pPhysical);
}

static void Turn(CPhysical* pPhysical, const CVector& vecTurn)
{
    CMatrix& mat = pPhysical->GetMatrix();
    mat.GetRight() += CrossProduct(vecTurn, mat.GetRight());
    mat.GetForward() += CrossProduct(vecTurn, mat.GetForward());
    mat.GetUp() += CrossProduct(vecTurn, mat.GetUp());
    mat.Reorthogonalise();
}

// the sync turns a vehicle's matrix each frame, on top of that it goes on turning by its speed, as every frame
static void TurnVehicle(CVehicle* pVehicle)
{
    STick& tick = pVehicle->m_tick;
    if (tick.bWaits)
    {
        const CVector vecTurn = pVehicle->m_vecTurnSpeed * s_fFrameStep;
        Turn(pVehicle, vecTurn);
        tick.vecTurned += vecTurn;
        // the wheels move on their springs once a turn
        pVehicle->m_nVehicleFlags.bVehicleColProcessed = false;
    }
    else if (tick.nFramesWaited)
    {
        // its turn does all of it
        Turn(pVehicle, -tick.vecTurned);
        tick.vecTurned = CVector(0.0f, 0.0f, 0.0f);
        if (tick.bColProcessed)
            pVehicle->m_nVehicleFlags.bVehicleColProcessed = true;
    }
}

static bool StandsStill(CEntity* pEntity)
{
    return !pEntity->GetIsPhysical() || (pEntity->GetIsTypeObject() && pEntity->GetIsStatic());
}

// it walks, runs or stands on something that doesn't move. what jumps, falls, swims, climbs or is knocked down is its
// collision's
static bool IsOnItsFeet(CPed* pPed)
{
    const CTask* pTask = pPed->GetPedIntelligence()->GetTaskActiveSimplest();
    const int32 type = pTask ? pTask->GetTaskType() : CTaskTypes::TASK_NONE;
    if (type != CTaskTypes::TASK_SIMPLE_PLAYER_ON_FOOT && type != CTaskTypes::TASK_SIMPLE_NAMED_ANIM)
        return false;
    if (!pPed->GetIsStanding() || pPed->m_nPhysicalFlags.bIsInWater || pPed->m_nPedFlags.bIsInTheAir || pPed->m_nPedFlags.bKnockedOffBike ||
        pPed->m_nPedFlags.bHeadStuckInCollision)
        return false;
    return !pPed->m_pGroundPhysical || StandsStill(pPed->m_pGroundPhysical);
}

// its animations go round or have ended, and none of them comes or goes: nobody can tell when it's seen again whether they
// went on
static bool HasSettledAnims(CPed* pPed)
{
    for (CAnimBlendAssociation* pAnim = RpAnimBlendClumpGetFirstAssociation((rw::Clump*)pPed->GetRwObject()); pAnim; pAnim = RpAnimBlendGetNextAssociation(pAnim))
    {
        if (pAnim->GetBlendDelta() != 0.0f || (pAnim->IsFlagSet(ABA_FLAG_ISPLAYING) && !pAnim->IsFlagSet(ABA_FLAG_ISLOOPED)))
            return false;
    }
    return true;
}

static bool IsStill(CPhysical* pPhysical)
{
    return pPhysical->m_vecMoveSpeed.x == 0.0f && pPhysical->m_vecMoveSpeed.y == 0.0f && pPhysical->m_vecMoveSpeed.z == 0.0f;
}

static bool HoldsFire(CPed* pPed)
{
    CRemotePlayer* pRemote = pPed ? CRemotePlayer::FindFromPed(pPed) : nullptr;
    return pRemote && pRemote->HoldsFire();
}

// a vehicle that goes by its sync alone, with nobody shooting from it
static bool CanVehicleRest(CVehicle* pVehicle)
{
    if (!pVehicle->m_tick.bLed || pVehicle->m_nHealth < TICK_BURNING_HEALTH || HoldsFire(pVehicle->pDriver))
        return false;
    for (CPed* pPassenger : pVehicle->pPassengers)
    {
        if (HoldsFire(pPassenger))
            return false;
    }
    return CanWait(pVehicle);
}

// nobody sees it and nothing has happened to it: what a player does is all in its packets then, on foot when it only
// walks, runs or stands, maybe in an animation that goes round. an actor stands
static bool CanRest(CPhysical* pPhysical)
{
    if (pPhysical->m_tick.fUnseen <= TICK_UNSEEN_TIME || pPhysical->m_tick.fCollides > 0.0f)
        return false;
    if (pPhysical->GetIsTypeVehicle())
        return CanVehicleRest((CVehicle*)pPhysical);
    CPed* pPed = (CPed*)pPhysical;
    CPedIntelligence* pIntelligence = pPed->GetPedIntelligence();
    if (pPed->m_pFire || pIntelligence->GetNumEventsInQueue() || pIntelligence->GetTaskSecondaryAttack())
        return false;
    CRemotePlayer* pRemote = CRemotePlayer::FindFromPed(pPed);
    if (!pRemote)
    {
        // it turns to where the server wants it
        const bool bTurned = fabsf(CMaths::LimitRadianAngle(pPed->m_fDesiredHeading - pPed->m_fCurrentHeading)) < TICK_ACTOR_TURNED;
        return bTurned && IsActor(pPed) && pPed->GetIsStanding() && IsStill(pPed) && HasSettledAnims(pPed);
    }
    if (!pRemote->OnlyWalks() || !IsOnItsFeet(pPed))
        return false;
    return pIntelligence->GetTaskActiveSimplest()->GetTaskType() == CTaskTypes::TASK_SIMPLE_PLAYER_ON_FOOT || (IsStill(pPed) && HasSettledAnims(pPed));
}

// a packet with something new came, or none for so long that it has to stop
static bool IsRestOver(CPhysical* pPhysical)
{
    STick& tick = pPhysical->m_tick;
    CPed* pPed = pPhysical->GetIsTypePed() ? (CPed*)pPhysical : nullptr;
    CRemotePlayer* pRemote = CRemotePlayer::FindFromPed(pPed ? pPed : ((CVehicle*)pPhysical)->pDriver);
    if (!pRemote)
        return false;
    const bool bPacket = pRemote->GetPacketTime() != tick.nPacketTime;
    tick.nPacketTime = pRemote->GetPacketTime();
    return (bPacket || tick.fStep > TICK_REST_TIME) && (pRemote->HasNewPlace() || (pPed && !HasSettledAnims(pPed)));
}

static float GetErrorLeft()
{
    return CMaths::Pow(TICK_ERROR_LEFT, s_fFrameStep);
}

void CWorldTick::BeginFrame()
{
    s_fFrameStep = s_fStep = CTimer::GetTimeStep();
    s_fClock = fmodf(s_fClock + s_fFrameStep / TICK_NEAR_PERIOD, TICK_FAR_PERIOD / TICK_NEAR_PERIOD);
}

void CWorldTick::Begin(CEntity* pEntity)
{
    if (!pEntity->GetIsTypePed() && !pEntity->GetIsTypeVehicle())
        return;
    CPhysical* pPhysical = (CPhysical*)pEntity;
    STick& tick = pPhysical->m_tick;
    if (tick.nBegunFrame == CTimer::m_FrameCounter)
        return;
    tick.nBegunFrame = CTimer::m_FrameCounter;
    CVehicle* pRidden = GetRidden(pPhysical);
    if (pRidden)
        Begin(pRidden);
    bool bFar = false;
    tick.fPeriod = pRidden ? pRidden->m_tick.fPeriod : GetPeriod(pPhysical, bFar);
    // it has its turns with a vehicle that rests, however long the frames are
    if (pRidden && pRidden->m_tick.bRests && tick.fPeriod == 0.0f)
        tick.fPeriod = TICK_NEAR_PERIOD;
    // every frame, with nothing left of its turns
    if (tick.fPeriod == 0.0f && !tick.bShown && !tick.bWaits && !tick.bHadTurn && !bFar && !tick.bLed && !tick.bRests && tick.fUnseen <= TICK_UNSEEN_TIME)
        return;

    tick.fStep += s_fFrameStep;
    tick.nMs += CTimer::GetTimeElapsedInMilliseconds();
    tick.nTicks30 += CTimer::GetTicks30();

    // the first one is at once, how it goes on isn't known yet
    bool bTurn = tick.fPeriod == 0.0f || (pRidden ? !tick.bHadTurn || !pRidden->m_tick.bWaits : !tick.bShown || IsItsTurn(pPhysical));
    if (pRidden)
        tick.bShown = false;
    // it starts to rest after a turn, and has one at once when it's over: that brings it to where it is by now
    const bool bRested = tick.bRests;
    const bool bRests = !pRidden && CanRest(pPhysical);
    if (bRests && bRested)
        bTurn = IsRestOver(pPhysical);
    else if (bRested || (bRests && !tick.bShown))
        bTurn = true;
    tick.bWakes = bRested && !bRests;
    tick.bRests = bRests || tick.bWakes;
    if (tick.bShown && TakeChanges(pPhysical))
    {
        tick.fStep = s_fFrameStep;
        tick.nMs = CTimer::GetTimeElapsedInMilliseconds();
        tick.nTicks30 = CTimer::GetTicks30();
        bTurn = true;
    }
    // it came on the screen with the few bones of a pose made off it
    CPed* pPed = pPhysical->GetIsTypePed() ? (CPed*)pPhysical : nullptr;
    if (pPed && !pPed->m_nFlags.bOffscreen && HasOffscreenPose(pPed))
        bTurn = true;

    if (bTurn && !pRidden)
        ChooseLed(pPhysical, bFar || (tick.bRests && CanWait(pPhysical)));
    if (tick.bRests || (pRidden && pRidden->m_tick.bRests))
    {
        // it may have been minutes
        tick.fStep = CMaths::Min(tick.fStep, TICK_REST_TIME * 2.0f);
        tick.nMs = MIN(tick.nMs, TICK_REST_MS);
        tick.nTicks30 = MIN(tick.nTicks30, TICK_REST_MS * 30 / 1000);
    }

    tick.bWaits = !bTurn;
    if (!pPed)
        TurnVehicle((CVehicle*)pPhysical);
    if (tick.bWaits)
    {
        tick.nFramesWaited++;
        tick.nFramesSkipped++;
        // one in a vehicle is put in its seat after the collision passes
        if (!pRidden)
        {
            tick.vecError *= GetErrorLeft();
            tick.vecShown = tick.vecPos + tick.vecSpeed * tick.fStep + tick.vecError;
            if (tick.vecShown != pPhysical->GetPosition())
                Move(pPhysical, tick.vecShown);
        }
        // the others' collisions don't wait for it
        pPhysical->SetIsInSafePosition(true);
        if (pPed)
            RestorePose(pPed);
    }
    else if (!tick.bShown)
        tick.vecPos = pPhysical->GetPosition();
    else if (tick.vecPos != pPhysical->GetPosition())
        Move(pPhysical, tick.vecPos);
}

static void EndTurn(CPhysical* pPhysical)
{
    STick& tick = pPhysical->m_tick;
    const CVector pos = pPhysical->GetPosition();
    CPed* pPed = pPhysical->GetIsTypePed() ? (CPed*)pPhysical : nullptr;
    const bool bRides = pPed && pPed->m_nPedFlags.bInVehicle;
    if (tick.bShown && tick.nFramesWaited)
    {
        tick.vecError = tick.vecShown + tick.vecSpeed * s_fFrameStep - pos;
        if (tick.vecError.MagnitudeSqr() > TICK_MAX_ERROR * TICK_MAX_ERROR)
            tick.vecError = CVector(0.0f, 0.0f, 0.0f);
    }
    // its place is another's now
    if (!tick.bShown || !pPhysical->GetUsesCollision() || pPhysical->m_pAttachToEntity || bRides)
        tick.vecError = CVector(0.0f, 0.0f, 0.0f);
    tick.vecError *= GetErrorLeft();

    // how far it got, what it ran into counts. not much faster than its own speed, a push out of a wall doesn't go on
    tick.vecSpeed = (pos - tick.vecPos) / tick.fStep;
    const float fSpeed = tick.vecSpeed.Magnitude(), fLimit = pPhysical->m_vecMoveSpeed.Magnitude() * 1.5f + 0.02f;
    if (fSpeed > fLimit)
        tick.vecSpeed *= fLimit / fSpeed;
    tick.vecMoveSpeed = pPhysical->m_vecMoveSpeed;

    tick.vecPos = pos;
    tick.fStep = 0.0f;
    tick.nMs = tick.nTicks30 = tick.nFramesWaited = 0;
    if (tick.bWakes)
        tick.bRests = tick.bWakes = false;

    const bool bError = tick.vecError.MagnitudeSqr() > TICK_MIN_ERROR * TICK_MIN_ERROR;
    tick.bShown = bError || ((tick.fPeriod > 0.0f || tick.bRests) && !bRides);
    tick.bHadTurn = tick.fPeriod > 0.0f;
    if (!bError)
        tick.vecError = CVector(0.0f, 0.0f, 0.0f);
    tick.vecShown = pos + tick.vecError;
    if (bError)
        Move(pPhysical, tick.vecShown);
    if ((tick.fPeriod > 0.0f || tick.bRests) && pPed)
        SavePose(pPed);
    if (!pPed)
        tick.bColProcessed = ((CVehicle*)pPhysical)->m_nVehicleFlags.bVehicleColProcessed;
}

void CWorldTick::End()
{
    CPtrNode* pNode = CWorld::ms_listMovingEntityPtrs.GetHeadPtr();
    while (pNode)
    {
        CEntity* pEntity = (CEntity*)pNode->GetPtr();
        pNode = pNode->GetNextPtr();
        // no time is one that's processed every frame
        if (pEntity->GetIsPhysical() && !((CPhysical*)pEntity)->m_tick.bWaits && ((CPhysical*)pEntity)->m_tick.fStep > 0.0f)
            EndTurn((CPhysical*)pEntity);
    }
}

// the wheels stay on the ground they were on, or the engine would race and the tyres squeal
static void LeadWheels(CVehicle* pVehicle)
{
    const bool bBike = pVehicle->GetBaseVehicleType() == VEHICLE_TYPE_BIKE;
    const CCollisionData* pColData = pVehicle->GetColModel().GetCollisionData();
    float* pRatios = GetWheelRatios(pVehicle);
    CColPoint* pPoints = bBike ? ((CBike*)pVehicle)->m_aWheelColPoints : ((CAutomobile*)pVehicle)->m_aWheelColPoints;
    for (int32 i = 0; i < 4; i++)
    {
        pRatios[i] = pVehicle->m_tick.aWheelRatios[i];
        if (!pColData || pColData->m_useDisksNotLines || i >= pColData->m_nNoOfLines)
            continue;
        const CColLine& line = pColData->m_pLineArray[i];
        pPoints[i].GetPosition() = pVehicle->TransformIntoWorldSpace(line.m_vecStart + (line.m_vecEnd - line.m_vecStart) * pRatios[i]);
        pPoints[i].GetNormal() = pVehicle->GetUp();
    }
    pVehicle->m_nVehicleFlags.bVehicleColProcessed = true;
}

// each packet puts it a little elsewhere than it was going, the difference goes over some turns
static bool LeadVehicle(CVehicle* pVehicle)
{
    STick& tick = pVehicle->m_tick;
    CRemotePlayer* pRemote = CRemotePlayer::FindFromPed(pVehicle->pDriver);
    CRemotePlayer::SDrivenPlace place;
    // its control may have got the driver out or killed it
    if (!pRemote || !pRemote->GetDrivenPlace(place) || !CanWait(pVehicle))
        return false;
    const CVector vecBefore = pVehicle->GetPosition();
    const float fStep = CWorldTick::GetStep(pVehicle);
    const CVector vecTurn(0.0f, 0.0f, place.fTurnSpeed);
    pVehicle->SetTurnSpeed(vecTurn.x, vecTurn.y, vecTurn.z);
    pVehicle->SetMoveSpeed(place.vecSpeed);
    pVehicle->SetIsStuck(false);
    pVehicle->SetIsInSafePosition(true);
    if (IsCraft(pVehicle))
    {
        CMatrix& mat = pVehicle->GetMatrix();
        mat.GetRight() = place.mat.GetRight();
        mat.GetForward() = place.mat.GetForward();
        mat.GetUp() = place.mat.GetUp();
        Move(pVehicle, place.vecPos);
        pVehicle->m_fTrueDistanceTravelled = (pVehicle->GetPosition() - vecBefore).Magnitude();
        return true;
    }
    Turn(pVehicle, vecTurn * fStep);

    CVector vecOffset = pVehicle->GetPosition() + place.vecSpeed * fStep - place.vecPos;
    vecOffset *= vecOffset.Magnitude2D() > TICK_VEHICLE_JUMP ? 0.0f : CMaths::Pow(TICK_VEHICLE_ERROR_LEFT, fStep);
    if (tick.bRests)
        vecOffset = CVector(0.0f, 0.0f, 0.0f);
    // not in height: that was the ground's
    vecOffset.z = tick.vecOffset.z;
    tick.vecOffset = vecOffset;
    Move(pVehicle, place.vecPos + vecOffset);
    pVehicle->m_fTrueDistanceTravelled = (pVehicle->GetPosition() - vecBefore).Magnitude();
    LeadWheels(pVehicle);
    return true;
}

bool CWorldTick::IsLed(CEntity* pEntity)
{
    return pEntity->GetIsPhysical() && ((CPhysical*)pEntity)->m_tick.bLed;
}

// what its leg line does in CPed::ProcessEntityCollision. false when there's nothing to stand on or it's too high to step on
static bool PutOnGround(CPed* pPed, CVector& pos, CEntity*& pGround, float fStep)
{
    CColPoint point;
    pGround = nullptr;
    if (!CWorld::ProcessVerticalLine(pos, pos.z - 1.0f - 0.15f * fStep, point, pGround, true, true, false, true, false, false, nullptr))
        return false;
    const float z = point.GetPosition().z + 1.0f;
    const uint8 surface = point.GetSurfaceTypeB();
    if (z > pos.z + TICK_MAX_STEP_UP || !StandsStill(pGround) || g_surfaceInfos.IsSteepSlope(surface))
        return false;
    pos.z = z;
    pPed->m_LastMaterialToHaveBeenStandingOn = surface;
    pPed->m_vecGroundNormal = point.GetNormal();
    const float fChange = 0.1f * fStep;
    pPed->m_lightingFromCollision = fChange * CColTriangle::CalculateLighting(point.GetLightingB(), 0.5f) + (1.0f - fChange) * pPed->m_lightingFromCollision;
    return true;
}

// what a led ped's way came to, for the main thread to do
struct SWalk
{
    CPed* pPed;
    CVector pos;
    CEntity* pGround;
    // or its collision has to say where it goes
    bool bWalks;
};

// writes only what's the ped's own and nobody else looks at meanwhile, so it may be a job
static bool Walk(SWalk& walk, uint32 nNow)
{
    CPed* pPed = walk.pPed;
    CRemotePlayer* pRemote = CRemotePlayer::FindFromPed(pPed);
    CVector vecSynced, vecSpeed;
    if (!pRemote || !pRemote->GetWalkedPlace(nNow, vecSynced, vecSpeed) || !CanWait(pPed) || !IsOnItsFeet(pPed) || fabsf(vecSpeed.z) > TICK_MAX_WALK_SPEED_Z)
        return false;

    // it goes on from where it is, a packet that has it elsewhere only bends its way there
    const float fStep = CWorldTick::GetStep(pPed);
    const CVector vecBefore = pPed->GetPosition();
    CVector vecOffset = vecBefore + vecSpeed * fStep - vecSynced;
    if ((vecOffset.Magnitude2D() > TICK_MAX_OFFSET && !pPed->m_tick.bRests) || fabsf(vecOffset.z) > TICK_MAX_OFFSET_Z)
        return false;
    // nobody sees one that rests get there
    vecOffset *= pPed->m_tick.bRests ? 0.0f : CMaths::Pow(TICK_WALK_ERROR_LEFT, fStep);
    CVector& pos = walk.pos;
    pos = CVector(vecSynced.x + vecOffset.x, vecSynced.y + vecOffset.y, vecBefore.z);

    CVector vecWay = pos - vecBefore;
    const float fWay = vecWay.Magnitude();
    if (fWay > 0.001f && !CWorld::GetIsLineOfSightClear(vecBefore, pos + vecWay * (TICK_PED_RADIUS / fWay), true, true, false, true, false, false, false))
        return false;
    if (!PutOnGround(pPed, pos, walk.pGround, fStep))
        return false;

    vecSpeed.z = 0.0f;
    pPed->SetMoveSpeed(vecSpeed);
    pPed->SetTurnSpeed(0.0f, 0.0f, 0.0f);
    pPed->m_fTrueDistanceTravelled = (pos - vecBefore).Magnitude();
    pPed->SetIsStuck(false);
    pPed->SetIsInSafePosition(true);
    pPed->SetIsStanding(true);
    pPed->SetWasStanding(true);
    pPed->m_pGroundPhysical = nullptr;
    return true;
}

static void EndWalk(const SWalk& walk)
{
    CPed* pPed = walk.pPed;
    if (!walk.bWalks)
    {
        pPed->m_tick.bLed = false;
        pPed->m_tick.fCollides = TICK_COLLIDES_TIME;
        return;
    }
    if (pPed->m_pEntityStandingOn != walk.pGround)
    {
        pPed->m_pEntityStandingOn = walk.pGround;
        REGISTER_REFERENCE(pPed->m_pEntityStandingOn, &pPed->m_pEntityStandingOn);
    }
    Move(pPed, walk.pos);
}

// first all the peds find their ways, in a world where nothing moves, then it's done in the moving list's order
void CWorldTick::Lead()
{
    ZoneScopedN("CWorldTick::Lead");
    static std::vector<SWalk> s_aWalks;
    static std::vector<CVehicle*> s_aVehicles;
    s_aWalks.clear();
    s_aVehicles.clear();
    for (CPtrNode* pNode = CWorld::ms_listMovingEntityPtrs.GetHeadPtr(); pNode; pNode = pNode->GetNextPtr())
    {
        CEntity* pEntity = (CEntity*)pNode->GetPtr();
        if (!IsLed(pEntity) || Waits(pEntity))
            continue;
        if (pEntity->GetIsTypePed())
            s_aWalks.push_back({(CPed*)pEntity, CVector(0.0f, 0.0f, 0.0f), nullptr, false});
        else
            s_aVehicles.push_back((CVehicle*)pEntity);
    }

    // the same time for all, whenever each one is
    const uint32 nNow = TickCount();
    for (SWalk& walk : s_aWalks)
        walk.bWalks = Walk(walk, nNow);

    for (const SWalk& walk : s_aWalks)
        EndWalk(walk);
    for (CVehicle* pVehicle : s_aVehicles)
    {
        if (!LeadVehicle(pVehicle))
            pVehicle->m_tick.bLed = false;
    }
}

bool CWorldTick::Waits(CEntity* pEntity)
{
    return pEntity->GetIsPhysical() && ((CPhysical*)pEntity)->m_tick.bWaits;
}

void CWorldTick::Forget(CPhysical* pPhysical)
{
    const uint32 nFramesSkipped = pPhysical->m_tick.nFramesSkipped;
    pPhysical->m_tick = STick();
    pPhysical->m_tick.nFramesSkipped = nFramesSkipped;
}

float CWorldTick::GetStep(const CPhysical* pPhysical)
{
    // at most 3, as a frame's
    const float fStep = pPhysical->m_tick.fStep;
    return fStep > s_fFrameStep ? CMaths::Min(fStep, 3.0f) : s_fFrameStep;
}

float CWorldTick::GetStepShare(const CPhysical* pPhysical)
{
    return GetStep(pPhysical) / s_fStep;
}

CWorldTickTime::CWorldTickTime(CEntity* pEntity) : m_bSet(false)
{
    if (!pEntity->GetIsPhysical())
        return;
    const CPhysical* pPhysical = (CPhysical*)pEntity;
    const float fStep = CWorldTick::GetStep(pPhysical);
    if (fStep == s_fFrameStep)
        return;
    m_bSet = true;
    m_fStep = CTimer::ms_fTimeStep;
    m_nMs = CTimer::ms_nTimeStepMs;
    m_nTicks30 = CTimer::ms_nTicks30;
    m_nPrevious = CTimer::m_snPreviousTimeInMilliseconds;
    s_fStep = fStep;
    CTimer::SetTimeStep(fStep);
    CTimer::ms_nTimeStepMs = pPhysical->m_tick.nMs;
    CTimer::ms_nTicks30 = pPhysical->m_tick.nTicks30;
    CTimer::m_snPreviousTimeInMilliseconds = CTimer::m_snTimeInMilliseconds - pPhysical->m_tick.nMs;
}

CWorldTickTime::~CWorldTickTime()
{
    if (!m_bSet)
        return;
    s_fStep = s_fFrameStep;
    CTimer::ms_fTimeStep = m_fStep;
    CTimer::ms_nTimeStepMs = m_nMs;
    CTimer::ms_nTicks30 = m_nTicks30;
    CTimer::m_snPreviousTimeInMilliseconds = m_nPrevious;
}
