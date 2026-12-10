#include "textdrawpool.h"

#include "../GUI/gui.h"

// ShowTextDraw is read as TEXT_DRAW_TRANSMIT and handed to CTextDraw as TextDrawTransmit, field for field
static_assert(sizeof(TextDrawTransmit) == 63, "TextDrawTransmit wire size");

CTextDrawPool::CTextDrawPool()
{
    for (int i = 0; i != MAX_TEXT_DRAWS_TOTAL; ++i)
    {
        draws[i] = nullptr;
        active[i] = 0;
    }
    GameInitializeTextDrawTextures();
}

void CTextDrawPool::Delete(uint16 id)
{
    // samp indexes unchecked
    if (id >= MAX_TEXT_DRAWS_TOTAL)
        return;
    CTextDraw* draw = draws[id];
    if (!draw)
        return;
    delete draw;
    draws[id] = nullptr;
    active[id] = 0;
}

CTextDrawPool::~CTextDrawPool()
{
    for (int i = 0; i < MAX_TEXT_DRAWS_TOTAL; ++i)
    {
        CTextDraw* draw = draws[i];
        if (!draw)
            continue;
        delete draw;
        draws[i] = nullptr;
        active[i] = 0;
    }
}

CTextDraw* CTextDrawPool::Create(uint16 id, const TextDrawTransmit* info, const char* text)
{
    // samp indexes unchecked
    if (id >= MAX_TEXT_DRAWS_TOTAL)
        return nullptr;
    if (draws[id])
        Delete(id);
    CTextDraw* draw = new CTextDraw(info, text);
    draws[id] = draw;
    active[id] = 1;
    return draw;
}

void CTextDrawPool::Draw()
{
    // no textdraws under the scoreboard
    if (pScoreBoard && pScoreBoard->m_bToggle)
        return;
    for (int i = 0; i != MAX_TEXT_DRAWS_TOTAL; ++i)
        if (active[i])
            draws[i]->Draw();
}

void CTextDrawPool::PrepareModelPreviews()
{
    for (int i = 0; i != MAX_TEXT_DRAWS_TOTAL; i++)
        if (active[i])
            draws[i]->PrepareModelPreview();
}

void CTextDrawPool::OnLostDevice()
{
    for (int i = 0; i != MAX_TEXT_DRAWS_TOTAL; i++)
        if (active[i])
            draws[i]->OnLostDevice();
}
