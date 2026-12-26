// optimisation: what's far and goes by its sync is processed 30 or 60 times a second in place of every frame, by turns.
// its turn gets all the time since the last one, in between it goes on at the speed it had there and keeps its pose
#pragma once

#include "../Core/Maths/Vector.h"
#include "../Core/_types.h"

class CEntity;
class CPhysical;

struct STick
{
    // since the last turn, as CTimer has it for a frame. all 0 while it's processed every frame
    float fStep = 0.0f;
    uint32 nMs = 0;
    uint32 nTicks30 = 0;
    uint32 nFramesWaited = 0;
    // ever, so what's done once in some frames is done once in as many turns
    uint32 nFramesSkipped = 0;
    // between its turns, 0 when it's processed every frame
    float fPeriod = 0.0f;
    // it isn't processed this frame
    bool bWaits = false;
    // it's shown at vecShown, on from vecPos where its last turn left it. the rest is of use only then
    bool bShown = false;
    CVector vecPos = CVector(0.0f, 0.0f, 0.0f);
    CVector vecShown = CVector(0.0f, 0.0f, 0.0f);
    CVector vecSpeed = CVector(0.0f, 0.0f, 0.0f);
    // what's left of the way from where it was shown to where its turn put it
    CVector vecError = CVector(0.0f, 0.0f, 0.0f);
    // its own speed when last looked at, another now is its sync's or a hit
    CVector vecMoveSpeed = CVector(0.0f, 0.0f, 0.0f);
    // it had a turn and may wait after it, for one in a vehicle: it's shown where the vehicle is
    bool bHadTurn = false;
    // a vehicle's: how far it was turned on since its last turn, whether its wheels' springs were looked at then, and the
    // frame it was begun in, those inside may come before it
    CVector vecTurned = CVector(0.0f, 0.0f, 0.0f);
    bool bColProcessed = false;
    uint32 nBegunFrame = 0;
    // it goes by its sync alone, without collision and gravity: a ped on foot that's far away, with a look at the ground
    // and the walls on its way, a vehicle that's far away and out of sight for a while. vecOffset is where a vehicle was
    // from its sync's place then, aWheelRatios how its wheels stood
    bool bLed = false;
    float fUnseen = 0.0f;
    // it's out of sight and can't get to us soon: it has a turn only for a packet with something new, the last one came at
    // nPacketTime, and only goes on at its speed till then. an actor has none
    bool bRests = false;
    // this turn is the last of its rest
    bool bWakes = false;
    uint32 nPacketTime = 0;
    // how long a ped still has its collision after there was something for it
    float fCollides = 0.0f;
    CVector vecOffset = CVector(0.0f, 0.0f, 0.0f);
    float aWheelRatios[4] = {1.0f, 1.0f, 1.0f, 1.0f};
};

class CWorldTick
{
public:
    // CWorld::Process's start, each moving entity before its animation, and all of them after the collision passes
    static void BeginFrame();
    static void Begin(CEntity* pEntity);
    static void End();
    static bool Waits(CEntity* pEntity);
    // after everything's control: puts those that are led where their sync has them, in place of their collision
    static void Lead();
    static bool IsLed(CEntity* pEntity);
    // off the moving list it's nobody's turn
    static void Forget(CPhysical* pPhysical);
    // the time step it's processed with this frame
    static float GetStep(const CPhysical* pPhysical);
    // that to the time step of what's being processed now
    static float GetStepShare(const CPhysical* pPhysical);
};

// the time since the entity's last turn as the frame's, around what's done with it
class CWorldTickTime
{
public:
    CWorldTickTime(CEntity* pEntity);
    ~CWorldTickTime();

private:
    bool m_bSet;
    float m_fStep;
    uint32 m_nMs;
    uint32 m_nTicks30;
    uint32 m_nPrevious;
};
