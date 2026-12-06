#pragma once

#include "netgame.h"

#define MAX_LABELS_TOTAL MAX_LABELS

struct TEXT_LABELS
{
    char* text;
    uint32 color;
    CVector pos;
    float drawDistance;
    bool useLineOfSight;
    uint16 attachedToPlayerID;
    uint16 attachedToVehicleID;
};

class CLabelPool
{
public:
    CLabelPool();
    ~CLabelPool();

    void New(uint16 wLabelID, const char* szText, uint32 dwColor, CVector vecPos, float fDrawDistance, bool bUseLOS, uint16 wAttachedToPlayerID, uint16 wAttachedToVehicleID);
    bool Delete(uint16 wLabelID);
    void Draw();

    TEXT_LABELS* GetAt(uint16 wLabelID)
    {
        return wLabelID < MAX_LABELS_TOTAL && m_bSlotState[wLabelID] ? &m_Labels[wLabelID] : nullptr;
    }
    bool GetSlotState(uint16 wLabelID)
    {
        return wLabelID < MAX_LABELS_TOTAL && m_bSlotState[wLabelID];
    }

private:
    TEXT_LABELS m_Labels[MAX_LABELS_TOTAL];
    bool m_bSlotState[MAX_LABELS_TOTAL];
};
