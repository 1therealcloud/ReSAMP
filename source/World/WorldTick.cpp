#include "WorldTick.h"

#include "../Animation/AnimBlendClumpData.h"
#include "../Animation/RpAnimBlend.h"
#include "../Core/Maths/Maths.h"
#include "../Core/Timer.h"
#include "../ModelInfo/VehicleModelInfo.h"
#include "../Network/NetGame.h"
#include "../Network/RemotePlayer.h"
#include "../Peds/IK/PedIK.h"
#include "../Peds/Ped.h"
#include "../Peds/PlayerPed.h"
#include "../Renderer/Draw.h"
#include "../Renderer/RwStuff/Handy.h"
#include "../Renderer/World/GpuScene.h"
#include "../Vehicles/Automobile.h"
#include "../Vehicles/Bike.h"
#include "../Vehicles/Vehicle.h"
#include "Camera/Camera.h"
#include "Entity/Physical.h"
#include "Pools.h"
#include "World.h"

#include <math.h>
#include <vector>

// what's this near our player or the camera, or can get to our player in this many seconds, is processed every frame
static const float TICK_FULL_RANGE = 15.0f;
static const float TICK_FULL_SECONDS = 1.0f;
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
static const float TICK_UNSEEN_MARGIN_SHARE = 0.2f;
// further from its sync's place than this something holds it, that's its collision's to solve
static const float TICK_MAX_OFFSET = 1.5f;
static const float TICK_MAX_OFFSET_Z = 0.7f;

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
static bool CanVehicleWait(CVehicle* pVehicle)
{
    const int32 type = pVehicle->GetVehicleType();
    if (type != VEHICLE_TYPE_CAR && type != VEHICLE_TYPE_QUADBIKE && type != VEHICLE_TYPE_BIKE && type != VEHICLE_TYPE_BMX)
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
        return CanVehicleWait((CVehicle*)pPhysical);
    CPed* pPed = (CPed*)pPhysical;
    if (pPed->m_nPedFlags.bInVehicle || pPed->m_pAttachToEntity || !pPed->GetUsesCollision() || !pPed->IsAlive())
        return false;
    CRemotePlayer* pRemote = CRemotePlayer::FindFromPed(pPed);
    return pRemote && pRemote->WalksBySync();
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
    if (fDistance < fFullRange || !CanWait(pPhysical))
        return 0.0f;
    bFar = true;
    const float fPeriod = fDistance < CMaths::Max(TICK_NEAR_RANGE, fFullRange) ? TICK_NEAR_PERIOD : TICK_FAR_PERIOD;
    // the frames are about as long, its turn would only jump between one and two of them
    return s_fFrameStep * 1.5f > fPeriod ? 0.0f : fPeriod;
}

// off the screen and out of the mirror, or behind something as the culling had it some frames ago
static bool IsUnseen(CPhysical* pPhysical)
{
    CVector vecCentre;
    float fRadius;
    pPhysical->GetBoundSphere(vecCentre, fRadius);
    fRadius += TICK_UNSEEN_MARGIN + (vecCentre - TheCamera.GetPosition()).Magnitude() * TICK_UNSEEN_MARGIN_SHARE;
    if (TheCamera.m_bMirrorActive && TheCamera.IsSphereVisible(vecCentre, fRadius, &TheCamera.GetMirrorInverseMatrix()))
        return false;
    return !TheCamera.IsSphereVisible(vecCentre, fRadius, &TheCamera.GetInverseMatrix()) || CGpuScene::IsTestHidden(pPhysical);
}

static CRemotePlayer* GetLeader(CPhysical* pPhysical)
{
    return CRemotePlayer::FindFromPed(pPhysical->GetIsTypePed() ? (CPed*)pPhysical : ((CVehicle*)pPhysical)->pDriver);
}

static float* GetWheelRatios(CVehicle* pVehicle)
{
    return pVehicle->GetBaseVehicleType() == VEHICLE_TYPE_BIKE ? ((CBike*)pVehicle)->m_aWheelRatios : ((CAutomobile*)pVehicle)->m_aWheelRatios;
}

// it stands on the world, not on something that moves, and its sync has it there too
static bool CanBeLed(CPhysical* pPhysical)
{
    STick& tick = pPhysical->m_tick;
    CRemotePlayer* pRemote = GetLeader(pPhysical);
    CVector vecPos, vecSpeed;
    if (!pRemote || !pRemote->GetSyncedPlace(vecPos, vecSpeed))
        return false;
    tick.vecOffset = pPhysical->GetPosition() - vecPos;
    if (tick.vecOffset.Magnitude2D() > TICK_MAX_OFFSET || fabsf(tick.vecOffset.z) > TICK_MAX_OFFSET_Z)
        return false;
    if (pPhysical->GetIsTypePed())
        return ((CPed*)pPhysical)->GetIsStanding() && !((CPed*)pPhysical)->m_pGroundPhysical;
    const float* pRatios = GetWheelRatios((CVehicle*)pPhysical);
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
    if (!bFar || !IsUnseen(pPhysical))
    {
        tick.fUnseen = 0.0f;
        tick.bLed = false;
        return;
    }
    tick.fUnseen += tick.fStep;
    if (!tick.bLed && tick.fUnseen > TICK_UNSEEN_TIME)
        tick.bLed = CanBeLed(pPhysical);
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

    if ((pPhysical->m_vecMoveSpeed - tick.vecMoveSpeed).MagnitudeSqr() > TICK_SPEED_CHANGE * TICK_SPEED_CHANGE)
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
    // every frame, with nothing left of its turns
    if (tick.fPeriod == 0.0f && !tick.bShown && !tick.bWaits && !tick.bHadTurn && !bFar && !tick.bLed)
        return;

    tick.fStep += s_fFrameStep;
    tick.nMs += CTimer::GetTimeElapsedInMilliseconds();
    tick.nTicks30 += CTimer::GetTicks30();

    // the first one is at once, how it goes on isn't known yet
    bool bTurn = tick.fPeriod == 0.0f || (pRidden ? !tick.bHadTurn || !pRidden->m_tick.bWaits : !tick.bShown || IsItsTurn(pPhysical));
    if (pRidden)
        tick.bShown = false;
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
        ChooseLed(pPhysical, bFar);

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

    const bool bError = tick.vecError.MagnitudeSqr() > TICK_MIN_ERROR * TICK_MIN_ERROR;
    tick.bShown = bError || (tick.fPeriod > 0.0f && !bRides);
    tick.bHadTurn = tick.fPeriod > 0.0f;
    if (!bError)
        tick.vecError = CVector(0.0f, 0.0f, 0.0f);
    tick.vecShown = pos + tick.vecError;
    if (bError)
        Move(pPhysical, tick.vecShown);
    if (tick.fPeriod > 0.0f && pPed)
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

bool CWorldTick::IsLed(CEntity* pEntity)
{
    return pEntity->GetIsPhysical() && ((CPhysical*)pEntity)->m_tick.bLed;
}

void CWorldTick::Lead(CEntity* pEntity)
{
    if (!IsLed(pEntity))
        return;
    CPhysical* pPhysical = (CPhysical*)pEntity;
    STick& tick = pPhysical->m_tick;
    CRemotePlayer* pRemote = GetLeader(pPhysical);
    CVector vecPos, vecSpeed;
    // its control may have got it out of its vehicle or killed it
    if (!pRemote || !pRemote->GetSyncedPlace(vecPos, vecSpeed) || !CanWait(pPhysical))
    {
        tick.bLed = false;
        return;
    }
    // on its way it comes to where its sync has it, but not in height: that was the ground's
    if (vecSpeed.x != 0.0f || vecSpeed.y != 0.0f)
    {
        const float fLeft = CMaths::Pow(TICK_ERROR_LEFT, GetStep(pPhysical));
        tick.vecOffset.x *= fLeft;
        tick.vecOffset.y *= fLeft;
    }
    const CVector vecBefore = pPhysical->GetPosition();
    pPhysical->SetMoveSpeed(vecSpeed);
    pPhysical->SetTurnSpeed(0.0f, 0.0f, 0.0f);
    Move(pPhysical, vecPos + tick.vecOffset);
    pPhysical->m_fTrueDistanceTravelled = (pPhysical->GetPosition() - vecBefore).Magnitude();
    pPhysical->SetIsStuck(false);
    pPhysical->SetIsInSafePosition(true);
    if (pPhysical->GetIsTypeVehicle())
        LeadWheels((CVehicle*)pPhysical);
    else
    {
        ((CPed*)pPhysical)->SetIsStanding(true);
        ((CPed*)pPhysical)->SetWasStanding(true);
        ((CPed*)pPhysical)->m_pGroundPhysical = nullptr;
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
