#include "sprite2d.h"

#include "../Maths/Maths.h"
#include "../RwStuff/handy.h"
#include "../RwStuff/setup.h"
#include "../skeleton/skeleton.h"
#include "Sprite.h"
#include "font.h"


#include <stdio.h>
#include <string.h>
// the original's file works out Camera.h's constants at startup (855340, #383)
#include "../Core/Camera.h"

rw::RWDEVICE::Im2DVertex CSprite2d::maVertices[8];
float CSprite2d::RecipNearClip;
float CSprite2d::NearScreenZ;
int32 CSprite2d::nextBufferVertex;
int32 CSprite2d::nextBufferIndex;

CSprite2d::CSprite2d()
{
    mpTexture = NULL;
}

CSprite2d::~CSprite2d()
{
    Delete();
}

void CSprite2d::Delete()
{
    if (mpTexture)
    {
        mpTexture->destroy();
        mpTexture = NULL;
    }
}

void CSprite2d::SetRecipNearClip() {}

void CSprite2d::SetTexture(char* pFilename)
{
    Delete();

    if (pFilename)
    {
        mpTexture = rw::Texture::read(pFilename, NULL);
    }
}

void CSprite2d::SetTexture(char* pFilename, char* pMaskFilename)
{
    if (pFilename && pMaskFilename)
        mpTexture = rw::Texture::read(pFilename, pMaskFilename);
}

rw::Texture* CSprite2d::SetAddressing(rw::Texture::Addressing address)
{
    if (mpTexture)
    {
        mpTexture->setAddressU(address);
        mpTexture->setAddressV(address);

        return mpTexture;
    }

    return NULL;
}

void CSprite2d::InitPerFrame()
{
    nextBufferVertex = 0;
    nextBufferIndex = 0;

    RecipNearClip = 1.0f / Scene.camera->nearPlane;
    NearScreenZ = rw::im2d::GetNearZ();
}

void CSprite2d::AddToBuffer(const CRect& Rectangle, const CRGBA& rgba, float tu1, float tv1, float tu2, float tv2, float tu3, float tv3, float tu4, float tv4)
{
    SetVertices(&TempVertexBuffer.m_2d[nextBufferVertex], Rectangle, rgba, rgba, rgba, rgba, tu1, tv1, tu2, tv2, tu3, tv3, tu4, tv4);
    AddTrilistIndices(&TempBufferRenderIndexList[nextBufferIndex], nextBufferVertex);

    nextBufferIndex += 6;
    nextBufferVertex += 4;

    if (IsVertexBufferFull())
        RenderVertexBuffer();
}

// full when it hasn't room for one more quad (4 vertices, 6 indices)
bool CSprite2d::IsVertexBufferFull()
{
    return nextBufferVertex > TEMPBUFFER2DVERTSIZE - 4 || nextBufferIndex > TEMPBUFFERINDEXSIZE - 6;
}

void CSprite2d::RenderVertexBuffer()
{
    if (nextBufferVertex > 0)
    {
        rw::SetRenderState(rw::TEXTUREFILTER, rw::Texture::LINEAR);
        rw::im2d::RenderIndexedPrimitive(rw::PRIMTYPETRILIST, TempVertexBuffer.m_2d, nextBufferVertex, TempBufferRenderIndexList, nextBufferIndex);
        nextBufferVertex = 0;
        nextBufferIndex = 0;
    }
}

void CSprite2d::Draw(float x, float y, float Width, float Height, const CRGBA& rgba)
{
    SetVertices(CRect(x, y, x + Width, y + Height), rgba, rgba, rgba, rgba);
    SetRenderState();
    rw::im2d::RenderPrimitive(rw::PRIMTYPETRIFAN, maVertices, 4);
    rw::SetRenderStatePtr(rw::TEXTURERASTER, nullptr);
}

void CSprite2d::Draw(const CRect& Rectangle, const CRGBA& rgba)
{
    SetVertices(Rectangle, rgba, rgba, rgba, rgba);
    SetRenderState();
    rw::im2d::RenderPrimitive(rw::PRIMTYPETRIFAN, maVertices, 4);
    rw::SetRenderStatePtr(rw::TEXTURERASTER, nullptr);
}

void CSprite2d::Draw(const CRect& Rectangle, const CRGBA& rgba, float tu1, float tv1, float tu2, float tv2, float tu3, float tv3, float tu4, float tv4)
{
    SetVertices(Rectangle, rgba, rgba, rgba, rgba, tu1, tv1, tu2, tv2, tu3, tv3, tu4, tv4);
    SetRenderState();
    rw::im2d::RenderPrimitive(rw::PRIMTYPETRIFAN, maVertices, 4);
    rw::SetRenderStatePtr(rw::TEXTURERASTER, nullptr);
}

void CSprite2d::Draw(const CRect& Rectangle, const CRGBA& TopLeftrgba, const CRGBA& TopRightrgba, const CRGBA& BottomLeftrgba, const CRGBA& BottomRightrgba)
{
    SetVertices(Rectangle, TopLeftrgba, TopRightrgba, BottomLeftrgba, BottomRightrgba);
    SetRenderState();
    rw::im2d::RenderPrimitive(rw::PRIMTYPETRIFAN, maVertices, 4);
    rw::SetRenderStatePtr(rw::TEXTURERASTER, nullptr);
}

void CSprite2d::Draw(float x1, float y1, float x2, float y2, float x3, float y3, float x4, float y4, const CRGBA& rgba)
{
    SetVertices(x1, y1, x2, y2, x3, y3, x4, y4, rgba, rgba, rgba, rgba);
    SetRenderState();
    rw::im2d::RenderPrimitive(rw::PRIMTYPETRIFAN, maVertices, 4);
    rw::SetRenderStatePtr(rw::TEXTURERASTER, nullptr);
}

void CSprite2d::Draw2DPolygon(float x1, float y1, float x2, float y2, float x3, float y3, float x4, float y4, const CRGBA& rgba)
{
    SetVertices(x1, y1, x2, y2, x3, y3, x4, y4, rgba, rgba, rgba, rgba);

    rw::SetRenderStatePtr(rw::TEXTURERASTER, nullptr);

    if (rgba.alpha == 255)
        rw::SetRenderState(rw::VERTEXALPHA, FALSE);
    else
        rw::SetRenderState(rw::VERTEXALPHA, TRUE);

    rw::im2d::RenderPrimitive(rw::PRIMTYPETRIFAN, maVertices, 4);
}

// The bar's end and x + w are written out at each use, not kept in locals: cl keeps the common subexpressions in their own
// slots and copies the bar's end into CMaths::Min's argument each time, as the original does
#define BAR_END (x + (value * 0.01f) * w)
// only the hud's bars draw bar charts: their border keeps the hud's aspect
#define BORDER_HEIGHT ScreenSizeY(2.0f)
#define BORDER_WIDTH ScreenSizeX(2.0f)

void CSprite2d::DrawBarChart(float x, float y, uint16 w, uint8 h, float value, int8 increase, bool legend, bool border, CRGBA c, CRGBA c2)
{
    rw::SetRenderStatePtr(rw::TEXTURERASTER, nullptr);

    if (value < 0.0f)
        value = 0.0f;

    DrawRect(CRect(x, y, CMaths::Min(BAR_END, x + w), y + h), c);
    DrawRect(CRect(CMaths::Min(BAR_END, x + w), y, x + w, y + h), CRGBA(c.red * 0.5f, c.green * 0.5f, c.blue * 0.5f, c.alpha));

    if (increase)
        DrawRect(CRect(CMaths::Max(CMaths::Min(BAR_END, x + w) - increase, x - 1.0f), y, CMaths::Min(BAR_END, x + w), y + h), CRGBA(c2.red, c2.green, c2.blue, c.alpha));

    if (border)
    {
        // ME (#3296): libGTASA's fBorderWidth is mobile's screen-scaled border, one width for all four edges
        // (max(height / 448, 1), Android's text); PC's are 2 * height / 448 and 2 * width / 640 (rvn2, 2026-11-21)
        DrawRect(CRect(x, y, x + w, y + BORDER_HEIGHT), CRGBA(0, 0, 0, c.alpha));
        DrawRect(CRect(x, y + h, x + w, y + h - BORDER_HEIGHT), CRGBA(0, 0, 0, c.alpha));
        DrawRect(CRect(x, y, x + BORDER_WIDTH, y + h), CRGBA(0, 0, 0, c.alpha));
        DrawRect(CRect(x + w, y, x + w - BORDER_WIDTH, y + h), CRGBA(0, 0, 0, c.alpha));
    }

    if (legend)
    {
        char bufGxt[10];
        char ttext[10];

        sprintf(ttext, "%d%%", (int)value);
        AsciiToGxtChar(ttext, bufGxt);

        CFont::SetWrapx(x);
        CFont::SetRightJustifyWrap(x + w);
        CFont::SetColor(CRGBA(0, 0, 0, c.alpha));
        CFont::SetEdge(0);
        CFont::SetFontStyle(FO_FONT_STYLE_STANDARD);
        CFont::SetScale(h * BAR_LEGEND_SCALE_X, h * BAR_LEGEND_SCALE_Y);

        uint16 text_pos = BAR_END;
        if (text_pos < x + BAR_LEGEND_MIN_WIDTH)
        {
            CFont::SetOrientation(FO_LEFT);
            text_pos += BAR_LEGEND_OFFSET_X;
        }
        else
        {
            CFont::SetOrientation(FO_RIGHT);
        }

        CFont::PrintString(text_pos, y + BAR_LEGEND_OFFSET_Y, bufGxt);
    }
}

void CSprite2d::SetVertices(const CRect& Rectangle, const CRGBA& TopLeftrgba, const CRGBA& TopRightrgba, const CRGBA& BottomLeftrgba, const CRGBA& BottomRightrgba)
{
    float fScreenZ = NearScreenZ;
    float fRecipCameraZ = RecipNearClip;

    maVertices[0].setScreenX(Rectangle.left);
    maVertices[0].setScreenY(Rectangle.bottom);
    maVertices[0].setScreenZ(fScreenZ);
    maVertices[0].setRecipCameraZ(fRecipCameraZ);
    maVertices[0].setU(0.0009765625f, fRecipCameraZ);
    maVertices[0].setV(0.0009765625f, fRecipCameraZ);
    maVertices[0].setColor(BottomLeftrgba.red, BottomLeftrgba.green, BottomLeftrgba.blue, BottomLeftrgba.alpha);

    maVertices[1].setScreenX(Rectangle.right);
    maVertices[1].setScreenY(Rectangle.bottom);
    maVertices[1].setScreenZ(fScreenZ);
    maVertices[1].setRecipCameraZ(fRecipCameraZ);
    maVertices[1].setU(1.0009765625f, fRecipCameraZ);
    maVertices[1].setV(0.0009765625f, fRecipCameraZ);
    maVertices[1].setColor(BottomRightrgba.red, BottomRightrgba.green, BottomRightrgba.blue, BottomRightrgba.alpha);

    maVertices[2].setScreenX(Rectangle.right);
    maVertices[2].setScreenY(Rectangle.top);
    maVertices[2].setScreenZ(fScreenZ);
    maVertices[2].setRecipCameraZ(fRecipCameraZ);
    maVertices[2].setU(1.0009765625f, fRecipCameraZ);
    maVertices[2].setV(1.0009765625f, fRecipCameraZ);
    maVertices[2].setColor(TopRightrgba.red, TopRightrgba.green, TopRightrgba.blue, TopRightrgba.alpha);

    maVertices[3].setScreenX(Rectangle.left);
    maVertices[3].setScreenY(Rectangle.top);
    maVertices[3].setScreenZ(fScreenZ);
    maVertices[3].setRecipCameraZ(fRecipCameraZ);
    maVertices[3].setU(0.0009765625f, fRecipCameraZ);
    maVertices[3].setV(1.0009765625f, fRecipCameraZ);
    maVertices[3].setColor(TopLeftrgba.red, TopLeftrgba.green, TopLeftrgba.blue, TopLeftrgba.alpha);
}

void CSprite2d::SetVertices(float x1, float y1, float x2, float y2, float x3, float y3, float x4, float y4, const CRGBA& TopLeftrgba, const CRGBA& TopRightrgba,
                            const CRGBA& BottomLeftrgba, const CRGBA& BottomRightrgba)
{
    float fNearScreenZ = NearScreenZ;

    maVertices[0].setScreenX(x3);
    maVertices[0].setScreenY(y3);
    maVertices[0].setScreenZ(fNearScreenZ);
    maVertices[0].setRecipCameraZ(RecipNearClip);
    maVertices[0].setU(0.0f, RecipNearClip);
    maVertices[0].setV(0.0f, RecipNearClip);
    maVertices[0].setColor(BottomLeftrgba.red, BottomLeftrgba.green, BottomLeftrgba.blue, BottomLeftrgba.alpha);

    maVertices[1].setScreenX(x4);
    maVertices[1].setScreenY(y4);
    maVertices[1].setScreenZ(fNearScreenZ);
    maVertices[1].setRecipCameraZ(RecipNearClip);
    maVertices[1].setU(1.0f, RecipNearClip);
    maVertices[1].setV(0.0f, RecipNearClip);
    maVertices[1].setColor(BottomRightrgba.red, BottomRightrgba.green, BottomRightrgba.blue, BottomRightrgba.alpha);

    maVertices[2].setScreenX(x2);
    maVertices[2].setScreenY(y2);
    maVertices[2].setScreenZ(fNearScreenZ);
    maVertices[2].setRecipCameraZ(RecipNearClip);
    maVertices[2].setU(1.0f, RecipNearClip);
    maVertices[2].setV(1.0f, RecipNearClip);
    maVertices[2].setColor(TopRightrgba.red, TopRightrgba.green, TopRightrgba.blue, TopRightrgba.alpha);

    maVertices[3].setScreenX(x1);
    maVertices[3].setScreenY(y1);
    maVertices[3].setScreenZ(fNearScreenZ);
    maVertices[3].setRecipCameraZ(RecipNearClip);
    maVertices[3].setU(0.0f, RecipNearClip);
    maVertices[3].setV(1.0f, RecipNearClip);
    maVertices[3].setColor(TopLeftrgba.red, TopLeftrgba.green, TopLeftrgba.blue, TopLeftrgba.alpha);
}

void CSprite2d::SetVertices(const CRect& Rectangle, const CRGBA& TopLeftrgba, const CRGBA& TopRightrgba, const CRGBA& BottomLeftrgba, const CRGBA& BottomRightrgba, float tu1,
                            float tv1, float tu2, float tv2, float tu3, float tv3, float tu4, float tv4)
{
    float fNearScreenZ = NearScreenZ;

    maVertices[0].setScreenX(Rectangle.left);
    maVertices[0].setScreenY(Rectangle.bottom);
    maVertices[0].setScreenZ(fNearScreenZ);
    maVertices[0].setRecipCameraZ(RecipNearClip);
    maVertices[0].setU(tu1, RecipNearClip);
    maVertices[0].setV(tv1, RecipNearClip);
    maVertices[0].setColor(BottomLeftrgba.red, BottomLeftrgba.green, BottomLeftrgba.blue, BottomLeftrgba.alpha);

    maVertices[1].setScreenX(Rectangle.right);
    maVertices[1].setScreenY(Rectangle.bottom);
    maVertices[1].setScreenZ(fNearScreenZ);
    maVertices[1].setRecipCameraZ(RecipNearClip);
    maVertices[1].setU(tu2, RecipNearClip);
    maVertices[1].setV(tv2, RecipNearClip);
    maVertices[1].setColor(BottomRightrgba.red, BottomRightrgba.green, BottomRightrgba.blue, BottomRightrgba.alpha);

    maVertices[2].setScreenX(Rectangle.right);
    maVertices[2].setScreenY(Rectangle.top);
    maVertices[2].setScreenZ(fNearScreenZ);
    maVertices[2].setRecipCameraZ(RecipNearClip);
    maVertices[2].setU(tu4, RecipNearClip);
    maVertices[2].setV(tv4, RecipNearClip);
    maVertices[2].setColor(TopRightrgba.red, TopRightrgba.green, TopRightrgba.blue, TopRightrgba.alpha);

    maVertices[3].setScreenX(Rectangle.left);
    maVertices[3].setScreenY(Rectangle.top);
    maVertices[3].setScreenZ(fNearScreenZ);
    maVertices[3].setRecipCameraZ(RecipNearClip);
    maVertices[3].setU(tu3, RecipNearClip);
    maVertices[3].setV(tv3, RecipNearClip);
    maVertices[3].setColor(TopLeftrgba.red, TopLeftrgba.green, TopLeftrgba.blue, TopLeftrgba.alpha);
}

void CSprite2d::SetVertices(int32 number, float* pVert, float* pTc, const CRGBA& rgba)
{
    float fNearScreenZ = NearScreenZ;

    for (int32 i = 0; i < number; i++)
    {
        maVertices[i].setScreenX(pVert[i * 2]);
        maVertices[i].setScreenY(pVert[i * 2 + 1]);
        maVertices[i].setScreenZ(fNearScreenZ + 0.0001f);
        maVertices[i].setRecipCameraZ(RecipNearClip);
        maVertices[i].setU(pTc[i * 2], RecipNearClip);
        maVertices[i].setV(pTc[i * 2 + 1], RecipNearClip);
        maVertices[i].setColor(rgba.red, rgba.green, rgba.blue, rgba.alpha);
    }
}

void CSprite2d::SetVertices(int32 number, float* pVert, CRGBA* pRGBA)
{
    float fNearScreenZ = NearScreenZ;

    for (int32 i = 0; i < number; i++)
    {
        maVertices[i].setScreenX(pVert[i * 2]);
        maVertices[i].setScreenY(pVert[i * 2 + 1]);
        maVertices[i].setScreenZ(fNearScreenZ);
        maVertices[i].setRecipCameraZ(RecipNearClip);
        maVertices[i].setU(1.0f, RecipNearClip);
        maVertices[i].setV(1.0f, RecipNearClip);
        maVertices[i].setColor(pRGBA[i].red, pRGBA[i].green, pRGBA[i].blue, pRGBA[i].alpha);
    }
}

void CSprite2d::SetMaskVertices(int32 number, float* pVert, float z)
{
    for (int32 i = 0; i < number; i++)
    {
        maVertices[i].setScreenX(pVert[i * 2]);
        maVertices[i].setScreenY(pVert[i * 2 + 1]);
        maVertices[i].setScreenZ(z);
        maVertices[i].setRecipCameraZ(RecipNearClip);
        maVertices[i].setColor(0, 0, 0, 0);
    }
}

void CSprite2d::SetVertices(rw::RWDEVICE::Im2DVertex* pVerts, const CRect& Rectangle, const CRGBA& TopLeftrgba, const CRGBA& TopRightrgba, const CRGBA& BottomLeftrgba,
                            const CRGBA& BottomRightrgba, float tu1, float tv1, float tu2, float tv2, float tu3, float tv3, float tu4, float tv4)
{
    float fNearScreenZ = NearScreenZ;

    pVerts[0].setScreenX(Rectangle.left);
    pVerts[0].setScreenY(Rectangle.bottom);
    pVerts[0].setScreenZ(fNearScreenZ);
    pVerts[0].setRecipCameraZ(RecipNearClip);
    pVerts[0].setU(tu1, RecipNearClip);
    pVerts[0].setV(tv1, RecipNearClip);
    pVerts[0].setColor(BottomLeftrgba.red, BottomLeftrgba.green, BottomLeftrgba.blue, BottomLeftrgba.alpha);

    pVerts[1].setScreenX(Rectangle.right);
    pVerts[1].setScreenY(Rectangle.bottom);
    pVerts[1].setScreenZ(fNearScreenZ);
    pVerts[1].setRecipCameraZ(RecipNearClip);
    pVerts[1].setU(tu2, RecipNearClip);
    pVerts[1].setV(tv2, RecipNearClip);
    pVerts[1].setColor(BottomRightrgba.red, BottomRightrgba.green, BottomRightrgba.blue, BottomRightrgba.alpha);

    pVerts[2].setScreenX(Rectangle.right);
    pVerts[2].setScreenY(Rectangle.top);
    pVerts[2].setScreenZ(fNearScreenZ);
    pVerts[2].setRecipCameraZ(RecipNearClip);
    pVerts[2].setU(tu4, RecipNearClip);
    pVerts[2].setV(tv4, RecipNearClip);
    pVerts[2].setColor(TopRightrgba.red, TopRightrgba.green, TopRightrgba.blue, TopRightrgba.alpha);

    pVerts[3].setScreenX(Rectangle.left);
    pVerts[3].setScreenY(Rectangle.top);
    pVerts[3].setScreenZ(fNearScreenZ);
    pVerts[3].setRecipCameraZ(RecipNearClip);
    pVerts[3].setU(tu3, RecipNearClip);
    pVerts[3].setV(tv3, RecipNearClip);
    pVerts[3].setColor(TopLeftrgba.red, TopLeftrgba.green, TopLeftrgba.blue, TopLeftrgba.alpha);
}

void CSprite2d::SetRenderState()
{
    if (mpTexture == NULL)
        rw::SetRenderStatePtr(rw::TEXTURERASTER, nullptr);
    else
        rw::SetRenderStatePtr(rw::TEXTURERASTER, mpTexture->raster);
}

void CSprite2d::DrawRect(const CRect& Rectangle, const CRGBA& rgba)
{
    rw::SetRenderStatePtr(rw::TEXTURERASTER, nullptr);

    SetVertices(Rectangle, rgba, rgba, rgba, rgba);

    if (rgba.alpha == 255)
        rw::SetRenderState(rw::VERTEXALPHA, FALSE);
    else
        rw::SetRenderState(rw::VERTEXALPHA, TRUE);

    rw::im2d::RenderPrimitive(rw::PRIMTYPETRIFAN, maVertices, 4);

    rw::SetRenderState(rw::VERTEXALPHA, FALSE);
}

void CSprite2d::DrawRect(const CRect& Rectangle, const CRGBA& topleftrgba, const CRGBA& toprightrgba, const CRGBA& bottomleftrgba, const CRGBA& bottomrightrgba)
{
    rw::SetRenderStatePtr(rw::TEXTURERASTER, nullptr);

    SetVertices(Rectangle, topleftrgba, toprightrgba, bottomleftrgba, bottomrightrgba);

    rw::im2d::RenderPrimitive(rw::PRIMTYPETRIFAN, maVertices, 4);
}

// Maths.h's DEGTORAD: libGTASA's row 969:16 puts the multiply and the divide in one column (was the pre-folded
// `((x) * (PI / 180.0f))`, which has no divide; Android's body gives the same bytes)

// The angle is DEGTORAD's radians scaled to the table once, not a second macro round DEGTORAD: each pair of brackets
// that keeps a float product from being re-associated is a pseudo-instruction in cl's scheduler, and its regions are
// 80 instructions long, so two more of them moved the loop's region break two instructions earlier, leaving the
// colour's first `or`/`shl` to the next region, after the fld of the cosine (logging compiler, `sched region`).
void CSprite2d::DrawCircleAtNearClip(const CVector2D& CenterOfCircle, float Radius, const CRGBA& rgba, int NumOfSectionsToCircle)
{
    int counter;
    float AngleWeAreAt = 0.0f;
    float NumDegreesEachSection = 0.0f;

    maVertices[0].setScreenX(CenterOfCircle.x);
    maVertices[0].setScreenY(CenterOfCircle.y);
    maVertices[0].setScreenZ(NearScreenZ);
    maVertices[0].setRecipCameraZ(RecipNearClip);
    maVertices[0].setU(0.5f, RecipNearClip);
    maVertices[0].setV(0.5f, RecipNearClip);
    maVertices[0].setColor(rgba.red, rgba.green, rgba.blue, rgba.alpha);

    NumDegreesEachSection = 360 / NumOfSectionsToCircle;

    rw::SetRenderStatePtr(rw::TEXTURERASTER, nullptr);
    rw::SetRenderState(rw::VERTEXALPHA, TRUE);

    for (counter = 0; counter < NumOfSectionsToCircle; counter++)
    {
        // the angle is in the table's units, so the table is read here: neither CMaths::SinTabel/CosTabel (radians)
        // nor an inline of the file's own (the original has no copy of one) fits
        AngleWeAreAt = DEGTORAD(counter * NumDegreesEachSection) * (SIN_TABLE_SIZE / TWOPI);

        maVertices[1].setScreenX(CenterOfCircle.x + CMaths::ms_SinTable[(int32)(AngleWeAreAt + SIN_TABLE_SIZE / 4) & 0xff] * Radius);
        maVertices[1].setScreenY(CenterOfCircle.y + CMaths::ms_SinTable[(int32)AngleWeAreAt & 0xff] * Radius);
        maVertices[1].setScreenZ(NearScreenZ);
        maVertices[1].setRecipCameraZ(RecipNearClip);
        maVertices[1].setColor(rgba.red, rgba.green, rgba.blue, rgba.alpha);
        maVertices[1].setU((CMaths::ms_SinTable[(int32)(AngleWeAreAt + SIN_TABLE_SIZE / 4) & 0xff] + 1.0f) * 0.5f, RecipNearClip);
        maVertices[1].setV((CMaths::ms_SinTable[(int32)AngleWeAreAt & 0xff] + 1.0f) * 0.5f, RecipNearClip);

        AngleWeAreAt += DEGTORAD(NumDegreesEachSection) * (SIN_TABLE_SIZE / TWOPI);

        maVertices[2].setScreenX(CenterOfCircle.x + CMaths::ms_SinTable[(int32)(AngleWeAreAt + SIN_TABLE_SIZE / 4) & 0xff] * Radius);
        maVertices[2].setScreenY(CenterOfCircle.y + CMaths::ms_SinTable[(int32)AngleWeAreAt & 0xff] * Radius);
        maVertices[2].setScreenZ(NearScreenZ);
        maVertices[2].setRecipCameraZ(RecipNearClip);
        maVertices[2].setColor(rgba.red, rgba.green, rgba.blue, rgba.alpha);
        maVertices[2].setU((CMaths::ms_SinTable[(int32)(AngleWeAreAt + SIN_TABLE_SIZE / 4) & 0xff] + 1.0f) * 0.5f, RecipNearClip);
        maVertices[2].setV((CMaths::ms_SinTable[(int32)AngleWeAreAt & 0xff] + 1.0f) * 0.5f, RecipNearClip);

        rw::im2d::RenderTriangle(maVertices, 3, 2, 1, 0);
    }
}

void CSprite2d::OffsetTexCoordForBilinearFiltering(float xsize, float ysize)
{
    for (int32 i = 0; i < 4; i++)
    {
        maVertices[i].u += 1.0f / (xsize * 2.0f);
        maVertices[i].v += 1.0f / (ysize * 2.0f);
    }
}
