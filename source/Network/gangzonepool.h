#pragma once

#include "netgame.h"

struct GANG_ZONE
{
    float fRect[4]; // min x, min y, max x, max y
    uint32 dwColor;
    uint32 dwAltColor;
    bool bFlashing;
};

class CGangZonePool
{
public:
    CGangZonePool();
    ~CGangZonePool();

    void New(uint16 wZone, float fMinX, float fMinY, float fMaxX, float fMaxY, uint32 dwColor);
    void Flash(uint16 wZone, uint32 dwColor);
    void StopFlash(uint16 wZone);
    void Delete(uint16 wZone);

    // called from the radar draw (see nethooks.h)
    void Draw(bool bFullMap = false);

private:
    GANG_ZONE* m_pGangZone[MAX_GANG_ZONES];
    bool m_bSlotState[MAX_GANG_ZONES];
};

// draws the net game's gang zones, on the radar or the full map (Frontend.cpp)
void NetDrawGangZones(bool bFullMap);
