#include "textdrawpool.h"

#include "../GUI/gui.h"
#include <tracy/Tracy.hpp>

// ShowTextDraw is read as TEXT_DRAW_TRANSMIT and handed to CTextDraw as TextDrawTransmit, field for field
NET_WIRE_SIZE(TextDrawTransmit, 63);
NET_WIRE_OFFSET(TextDrawTransmit, flags, offsetof(TEXT_DRAW_TRANSMIT, byteFlags));
NET_WIRE_OFFSET(TextDrawTransmit, letterWidth, offsetof(TEXT_DRAW_TRANSMIT, fLetterWidth));
NET_WIRE_OFFSET(TextDrawTransmit, letterHeight, offsetof(TEXT_DRAW_TRANSMIT, fLetterHeight));
NET_WIRE_OFFSET(TextDrawTransmit, letterColor, offsetof(TEXT_DRAW_TRANSMIT, dwLetterColor));
NET_WIRE_OFFSET(TextDrawTransmit, lineWidth, offsetof(TEXT_DRAW_TRANSMIT, fLineWidth));
NET_WIRE_OFFSET(TextDrawTransmit, lineHeight, offsetof(TEXT_DRAW_TRANSMIT, fLineHeight));
NET_WIRE_OFFSET(TextDrawTransmit, boxColor, offsetof(TEXT_DRAW_TRANSMIT, dwBoxColor));
NET_WIRE_OFFSET(TextDrawTransmit, shadow, offsetof(TEXT_DRAW_TRANSMIT, byteShadow));
NET_WIRE_OFFSET(TextDrawTransmit, outline, offsetof(TEXT_DRAW_TRANSMIT, byteOutline));
NET_WIRE_OFFSET(TextDrawTransmit, backgroundColor, offsetof(TEXT_DRAW_TRANSMIT, dwBackgroundColor));
NET_WIRE_OFFSET(TextDrawTransmit, style, offsetof(TEXT_DRAW_TRANSMIT, byteStyle));
NET_WIRE_OFFSET(TextDrawTransmit, selectable, offsetof(TEXT_DRAW_TRANSMIT, byteSelectable));
NET_WIRE_OFFSET(TextDrawTransmit, x, offsetof(TEXT_DRAW_TRANSMIT, fX));
NET_WIRE_OFFSET(TextDrawTransmit, y, offsetof(TEXT_DRAW_TRANSMIT, fY));
NET_WIRE_OFFSET(TextDrawTransmit, model, offsetof(TEXT_DRAW_TRANSMIT, wModelID));
NET_WIRE_OFFSET(TextDrawTransmit, rotation, offsetof(TEXT_DRAW_TRANSMIT, vecRot));
NET_WIRE_OFFSET(TextDrawTransmit, zoom, offsetof(TEXT_DRAW_TRANSMIT, fZoom));
NET_WIRE_OFFSET(TextDrawTransmit, vehicleColor1, offsetof(TEXT_DRAW_TRANSMIT, wColor1));
NET_WIRE_OFFSET(TextDrawTransmit, vehicleColor2, offsetof(TEXT_DRAW_TRANSMIT, wColor2));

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
    ZoneScoped;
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
