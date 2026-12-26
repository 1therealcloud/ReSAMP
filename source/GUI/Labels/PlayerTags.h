#pragma once

class CVector;
struct GuiRect;
struct PlayerTagCache;

class CPlayerTags
{
public:
    // puts the bar's rects in rects (up to 6), returns how many
    int DrawHealthBar(const CVector* position, float health, float armour, float distance, GuiRect* rects);
    // into the little font's batch; status 2 draws the paused badge
    void DrawLabel(const CVector* position, const PlayerTagCache& label, float distance, uint8 drawStatus, int status);
};

// walks the player pool for the tags that are seen, once a frame before anything is drawn (GuiBeforeRender)
void PlayerTagsBeforeRender();
// draws them, called once per frame by the gui
void ClientDrawPlayerTags();

extern CPlayerTags* pPlayerTags;
