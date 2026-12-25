// the other players' peds between themselves, all of a frame's at once: their contacts are found and solved together before
// the collision passes, which then only test them against everything else
#pragma once

class CPhysical;

class CCollisionCrowd
{
public:
    // around the collision passes in CWorld::Process, after CCollisionGrid::Begin
    static void Begin();
    static void End();
    // the ped's contacts with the others of the crowd are solved here
    static bool IsIn(CPhysical* pPhysical);
};
