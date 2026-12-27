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
    void DestroyDropped(uint16 wFromPlayer);

    // engine notification, CPickups slot index that the local player collected
    void PickedUp(int iEnginePickupIndex);

    int GetHandle(int iPickup)
    {
        return m_dwHnd[iPickup];
    }
    int GetCount()
    {
        return m_iPickupCount;
    }

private:
    int GetNumberFromEnginePickupIndex(int iEnginePickupIndex);
    void SendWeaponNotification(int iPickup);

    int m_iPickupCount;
    int m_dwHnd[MAX_PICKUPS];     // engine pickup handles, 0 when unused
    int m_iCooldown[MAX_PICKUPS]; // Process calls until the pickup's reported again
    DROPPED_WEAPON m_droppedWeapon[MAX_PICKUPS];
    PICKUP m_Pickups[MAX_PICKUPS];
};
