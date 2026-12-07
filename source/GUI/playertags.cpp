#include "playertags.h"

#include "../Animation/AnimManagerData.h"
#include "../Core/Camera.h"
#include "../Core/World.h"
#include "../Core/player.h"
#include "../Peds/PlayerPed.h"
#include "../platform/wintypes.h"
#include "DXUT/fontrender.h"
#include "DXUT/guibase.h"
#include "cmdprocs.h"
#include "deathwindow.h"
#include "netapi.h"

#include <stdio.h>
#include <tracy/Tracy.hpp>

CPlayerTags* pPlayerTags;

static const float s_distanceHeight = 0.0475f;
static const float s_heightLift = 0.2f;
static const float s_fillScale = 0.38461539f;

CPlayerTags::CPlayerTags() {}

CPlayerTags::~CPlayerTags() {}

void CPlayerTags::BeginHealthBar() {}

void CPlayerTags::EndHealthBar() {}

void CPlayerTags::BeginLabel() {}

void CPlayerTags::EndLabel() {}

static bool ProjectTag(const CVector* position, float distance, float* x, float* y)
{
    rw::V3d point = {position->x, position->y, position->z + distance * s_distanceHeight + s_heightLift};
    float sx, sy;
    if (!GuiWorldToScreen(point, &sx, &sy))
        return false;
    *x = (float)(int)sx;
    *y = (float)(int)sy;
    return true;
}

void CPlayerTags::DrawHealthBar(const CVector* position, float health, float armour, float distance)
{
    float x, y;
    if (!ProjectTag(position, distance, &x, &y))
        return;
    if (health > 100.0f)
        health = 100.0f;
    if (armour > 100.0f)
        armour = 100.0f;

    // health sits under the armour bar when the player has armour
    float healthY = armour > 0.0f ? y + 8.0f : y;
    GuiDrawRect(x - 20.0f, healthY + 18.0f, 41.0f, 6.0f, 0xff000000);
    GuiDrawRect(x - 19.0f, healthY + 19.0f, 38.0f, 4.0f, 0xff4b0b14);
    GuiDrawRect(x - 19.0f, healthY + 19.0f, health * s_fillScale, 4.0f, 0xffb92228);
    if (armour > 0.0f)
    {
        GuiDrawRect(x - 20.0f, y + 18.0f, 41.0f, 6.0f, 0xff000000);
        GuiDrawRect(x - 19.0f, y + 19.0f, 38.0f, 4.0f, 0xff282828);
        GuiDrawRect(x - 19.0f, y + 19.0f, armour * s_fillScale, 4.0f, 0xffc8c8c8);
    }
}

void CPlayerTags::DrawLabel(const CVector* position, const char* text, uint32 color, float distance, uint8 drawStatus, int status)
{
    float x, y;
    if (!ProjectTag(position, distance, &x, &y))
        return;
    int ix = (int)x, iy = (int)y;
    FontSize size = pDefaultFont->GetLittleTextScreenSize(text, 0);
    RECT rect = {ix - size.cx / 2, iy + 17 - size.cy, ix + size.cx / 2, iy};
    pDefaultFont->DrawLittleText(text, rect, DT_NOCLIP, color, true);
    if (!drawStatus || !pDeathWindow)
        return;
    // paused badge from the SAMPAUX3 glyphs the death window owns
    if (!pDeathWindow->m_bAuxiliaryFontsInitialized)
        pDeathWindow->CreateAuxiliaryFonts();
    CGuiFont *front = pDeathWindow->m_pAuxiliaryFont, *back = pDeathWindow->m_pAuxiliaryBackgroundFont;
    if (!front || !back)
        return;
    RECT bounds = {0, 0, 0, 0};
    back->DrawTextA(false, "C", 1, &bounds, DT_CALCRECT | DT_NOCLIP | DT_VCENTER | DT_CENTER, 0);
    int left = ix - 22 - (bounds.right - bounds.left) / 2;
    int top = iy + 17 + (bounds.bottom - bounds.top) / 2;
    RECT badge = {left, top, left + 1, top + 2};
    if (status == 2)
    {
        back->DrawTextA(true, "C", 1, &badge, DT_NOCLIP | DT_VCENTER | DT_CENTER, 0xff000000);
        badge.top -= 2;
        badge.left -= 1;
        front->DrawTextA(true, "E", 1, &badge, DT_NOCLIP | DT_VCENTER | DT_CENTER, 0xffe3e1e3);
    }
}

// a tagged player as found this frame
struct TaggedPlayer
{
    int id;
    CRemotePlayer* remote;
    CVector position;
    float distance;
};

// optimisation: the bars and the labels share one walk, samp's two passes each did the bone and the line of sight
// test for every player in range, the same answer twice a frame
static int FindTaggedPlayers(TaggedPlayer* tagged)
{
    if (!pNetGame || !pNetGame->GetSettings()->bShowNameTags || !pPlayerTags)
        return 0;
    CPlayerPool* players = pNetGame->GetPlayerPool();
    if (!players || !FindPlayerPed())
        return 0;
    CVector camera = TheCamera.GetPosition();
    float drawDistance = pNetGame->GetSettings()->fNameTagDrawDistance;
    int count = 0;
    for (int id = 0; id <= players->GetLastPlayerId() && id < MAX_PLAYERS; id++)
    {
        CRemotePlayer* remote = players->GetSlotState((uint16)id) ? players->GetAt((uint16)id) : nullptr;
        if (!remote)
            continue;
        CPed* ped = (CPed*)remote->GetPlayerPed();
        if (!ped || !remote->GetState())
            continue;
        float distance = (ped->GetPosition() - camera).Magnitude();
        if (!(distance <= drawDistance))
            continue;
        rw::V3d bone;
        ped->GetBonePosition(bone, BONETAG_HEAD, false);
        CVector position(bone.x, bone.y, bone.z);
        if (!CWorld::GetIsLineOfSightClear(camera, position, true, false, false, true, false, false, false))
            continue;
        tagged[count++] = {id, remote, position, distance};
    }
    return count;
}

void ClientDrawPlayerTags()
{
    ZoneScoped;
    static TaggedPlayer tagged[MAX_PLAYERS];
    int count = FindTaggedPlayers(tagged);
    if (!count)
        return;
    CPlayerPool* players = pNetGame->GetPlayerPool();

    pPlayerTags->BeginHealthBar();
    for (int i = 0; i < count; i++)
        pPlayerTags->DrawHealthBar(&tagged[i].position, tagged[i].remote->GetReportedHealth(), tagged[i].remote->GetReportedArmour(), tagged[i].distance);
    pPlayerTags->EndHealthBar();

    pPlayerTags->BeginLabel();
    for (int i = 0; i < count; i++)
    {
        // a utf-8 name of up to 24 characters and the id
        char name[24 * 4 + 16];
        snprintf(name, sizeof(name), "%s (%d)", players->GetPlayerName((uint16)tagged[i].id), tagged[i].id);
        pPlayerTags->DrawLabel(&tagged[i].position, name, tagged[i].remote->GetPlayerColorAsARGB(), tagged[i].distance, pNetGame->ShowNameTagStatus(),
                               tagged[i].remote->IsPaused() ? 2 : 0);
    }
    pPlayerTags->EndLabel();
}
