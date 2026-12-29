#pragma once

#include "../NetGame.h"

struct DROPPED_WEAPON
{
    bool bDroppedWeapon;
    uint16 fromPlayer;
};

class CPickupPool
{
public:
    CPickupPool();
    ~CPickupPool();

    void Process();

    void New(const PICKUP* pPickup, int iPickup);
    void Destroy(int iPickup);
    // the server's models that have come since the pickups were made
    void RefreshModels();
    void DestroyDropped(uint16 wFromPlayer);

    void PickedUp(int iEnginePickupIndex);            // engine notification, CPickups slot index that the local player collected

    int GetHandle(int iPickup)
    {
        return m_dwHnd[iPickup];
    }

private:
    int GetNumberFromEnginePickupIndex(int iEnginePickupIndex);
    void SendWeaponNotification(int iPickup);

    int m_dwHnd[MAX_PICKUPS];                     // engine pickup handles, 0 when unused
    uint32 m_nNextReport[MAX_PICKUPS];            // when the pickup may be reported again
    bool m_bStandIn[MAX_PICKUPS];                 // shows the question mark for a model that isn't here
    DROPPED_WEAPON m_droppedWeapon[MAX_PICKUPS];
    PICKUP m_Pickups[MAX_PICKUPS];
};
