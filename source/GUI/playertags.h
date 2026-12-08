#pragma once

class CVector;

class CPlayerTags
{
public:
    void DrawHealthBar(const CVector* position, float health, float armour, float distance);
    // status 2 draws the paused badge
    void DrawLabel(const CVector* position, const char* text, uint32 color, float distance, uint8 drawStatus, int status);
};

// walk the player pool and draw tags, called once per frame by the gui
void ClientDrawPlayerTags();

extern CPlayerTags* pPlayerTags;
