// optimisation: the collision passes' ped lists, through a finer grid. A sector's ped list held every ped of a crowd,
// and each ped's CheckCollision walked all of them for the few its bound sphere touches. This gives those of a list
// that can touch a sphere, in the list's own order, so the passes see the same peds in the same order as the walk
#pragma once

#include "../Maths/Vector.h"

class CEntity;
class CPed;
class CPhysical;
class CPtrListDoubleLink;

class CPedCollisionGrid
{
public:
    // around the collision passes in CWorld::Process: peds only move there when they're processed, and each one
    // processed is put back with Update
    static void Begin();
    static void End();
    static void Update(CEntity* pEntity);
    static bool IsActive()
    {
        return ms_bActive;
    }
    // the peds of pList that are near the sphere, ordered as the list is (latest added first). Returns how many
    static int32 FindPedsInList(CPhysical* pThis, const CVector& centre, float radius, CPtrListDoubleLink* pList, CPed** apPeds, int32 nMaxPeds);

private:
    static bool ms_bActive;
};
