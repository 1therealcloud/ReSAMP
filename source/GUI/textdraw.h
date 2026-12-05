#pragma once

#include <windows.h>

#include <rwcore.h>

#include <stddef.h>

#define MAX_TEXT_DRAW_TEXTURES 200

#pragma pack(push, 1)
// wire layout of RPC_ShowTextDraw
struct TextDrawTransmit
{
    BYTE flags; // 1 box, 2 left, 4 right, 8 center, 16 proportional
    float letterWidth, letterHeight;
    DWORD letterColor;
    float lineWidth, lineHeight;
    DWORD boxColor;
    BYTE shadow, outline;
    DWORD backgroundColor;
    BYTE style, selectable;
    float x, y;
    short model;
    float rotation[3];
    float zoom;
    short vehicleColor1, vehicleColor2;
};

// colours are kept in CRGBA byte order, as sent
struct TextDrawData
{
    float letterWidth, letterHeight;
    DWORD letterColor;
    BYTE unknown0c, centered, box;
    float lineWidth, lineHeight;
    DWORD boxColor;
    BYTE proportional;
    DWORD backgroundColor;
    BYTE shadow, outline, alignLeft, alignRight;
    DWORD style;
    float x, y;
    BYTE unknown30[8];
    DWORD parameter1, parameter2;
    int textureSlot;
    BYTE selectable;
    short model;
    float rotation[3];
    float zoom;
    short vehicleColor1, vehicleColor2;
};

struct TextDrawState
{
    char text[801];
    char processedText[801];
    BYTE unknown642[801];
    TextDrawData format;
    BYTE unknown9be;
    BYTE hasSelectableRect, hasKeyCodes;
    RECT selectableRect;
    BYTE hovered;
    DWORD hoverColor;
};

class CTextDraw
{
public:
    TextDrawState data;

    CTextDraw(const TextDrawTransmit* info, const char* text);
    ~CTextDraw();

    void SetText(const char* text);
    void LoadTexture();
    void Draw();
    void PrepareModelPreview();
    void OnLostDevice();
    void DrawTexture();
    void DrawText();
};
#pragma pack(pop)

static_assert(sizeof(TextDrawTransmit) == 63, "TextDrawTransmit size");
static_assert(sizeof(TextDrawData) == 91, "TextDrawData size");
static_assert(offsetof(TextDrawData, textureSlot) == 0x40, "TextDrawData::textureSlot");
static_assert(offsetof(TextDrawState, format) == 0x963, "TextDrawState::format");
static_assert(offsetof(TextDrawState, hovered) == 0x9d1, "TextDrawState::hovered");
static_assert(sizeof(CTextDraw) == 0x9d6, "CTextDraw size");

// texture slots shared by style 4 sprites and style 5 previews, each a CSprite2d's texture
extern RwTexture* g_textDrawTextures[MAX_TEXT_DRAW_TEXTURES];
extern DWORD g_textDrawTextureUsed[MAX_TEXT_DRAW_TEXTURES];

int GameAllocateTextDrawTexture();
void GameReleaseTextDrawTexture(int slot);
void GameDestroyTextDrawTexture(RwTexture* texture);
BOOL GameInitializeTextDrawTextures();
