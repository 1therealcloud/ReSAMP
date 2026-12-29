#pragma once

#include "../../Core/Templates/NetPool.h"
#include "../NetGame.h"

#include <stddef.h>

struct GANG_ZONE
{
    float fRect[4];            // min x, min y, max x, max y
    uint32 dwColor;
    uint32 dwAltColor;
    bool bFlashing;
};

// sa-mp's own pool, which scripts read by offset (IGame::GetGangZonePool): a pointer for each zone, then a byte for each
// that's in use
struct GANG_ZONE_LIST
{
    GANG_ZONE* apZones[MAX_GANG_ZONES];
    bool abInUse[MAX_GANG_ZONES];
};
static_assert(offsetof(GANG_ZONE, dwColor) == 16 && offsetof(GANG_ZONE, dwAltColor) == 20 && sizeof(bool) == 1 &&
                  offsetof(GANG_ZONE_LIST, abInUse) == MAX_GANG_ZONES * sizeof(void*),
              "scripts read these by offset");

class CGangZonePool : public CNetPool<GANG_ZONE, MAX_GANG_ZONES>
{
public:
    void New(uint16 wZone, float fMinX, float fMinY, float fMaxX, float fMaxY, uint32 dwColor);
    void Flash(uint16 wZone, uint32 dwColor);
    void StopFlash(uint16 wZone);
    void Delete(uint16 wZone);

    void BeforeRender();

    GANG_ZONE_LIST* GetList()
    {
        return &m_list;
    }

private:
    GANG_ZONE_LIST m_list = {}; // kept by New and Delete
};

void NetGangZonesBeforeRender();            // copies the zones for the radar's drawing (CRadar::BeforeRender)

void NetDrawGangZones(bool bFullMap);
