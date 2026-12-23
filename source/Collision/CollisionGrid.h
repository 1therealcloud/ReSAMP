// optimisation: the collision passes' ped and vehicle lists, through a finer grid. A sector's lists held every ped
// and car of a crowd, and each CheckCollision and ProcessShift walked all of them for the few its bound sphere
// touches. This gives those of a list that can touch a sphere, in the list's own order, so the passes see the same
// entities in the same order as the walk
#pragma once

#include "../Maths/Vector.h"

class CEntity;
class CPhysical;
class CPtrListDoubleLink;

class CCollisionGrid
{
public:
    // around the collision passes in CWorld::Process: peds and vehicles only move there when they're processed, and
    // each one processed is put back with Update
    static void Begin();
    static void End();
    static void Update(CEntity* pEntity);
    static bool IsActive()
    {
        return ms_bActive;
    }
    // the peds (or vehicles) of pList that are near the sphere, ordered as the list is (latest added first), with
    // those whose m_pNOCollisionVehicle ties them to pThis whether near or not: the walk lets that go when the two
    // don't touch. Returns how many
    static int32 FindInList(CPhysical* pThis, const CVector& centre, float radius, CPtrListDoubleLink* pList, bool bVehicles, CPhysical** apFound, int32 nMaxFound);

private:
    static bool ms_bActive;
};
