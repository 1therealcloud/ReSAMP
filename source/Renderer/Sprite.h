// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"
#include "../Maths/Rect.h"
#include "color.h"


// the shared immediate-mode buffers' sizes
#define TEMPBUFFERVERTSIZE 2048
#define TEMPBUFFERINDEXSIZE 4096
// the 2D half is 1536 vertices; CSprite2d's buffer is full at 1532
#define TEMPBUFFER2DVERTSIZE 1536
// CSprite's buffered quads: CheckSpriteBufferLoad flushes at this many (a quad is 4 vertices and 6 indices). Real name
// unknown
#define MAX_SPRITES_IN_BUFFER 384
// CalcHorizonCoors: the point on the horizon is this far ahead of the camera, at sea level. Real name unknown
#define SPRITE_HORIZON_DIST 3000.0f

typedef struct
{
    rw::RWDEVICE::Im3DVertex m_3d[TEMPBUFFERVERTSIZE];
    rw::RWDEVICE::Im2DVertex m_2d[TEMPBUFFER2DVERTSIZE];
} VertexBuffer;

extern VertexBuffer TempVertexBuffer;
extern uint16 TempBufferRenderIndexList[TEMPBUFFERINDEXSIZE];
extern int32 TempBufferIndicesStored;
extern int32 TempBufferVerticesStored;

class CSprite
{
public:
    CSprite();
    static float m_f2DNearScreenZ;
    static float m_f2DFarScreenZ;

private:
    static float m_fRecipNearClipPlane;
    static bool m_bFlushSpriteBufferSwitchZTest;

public:
    static void Initialise();
    static bool CalcScreenCoors(const rw::V3d& In, rw::V3d* pResult, float* pScaleX, float* pScaleY, bool ClipFarPlane, bool ClipNearPlane);
    static float CalcHorizonCoors();
    static void RenderOneXLUSprite(float ScreenX, float ScreenY, float ScreenZ, float SizeX, float SizeY, uint8 R, uint8 G, uint8 B, int16 Intensity16, float RecipZ, uint8 Alpha,
                                   bool FlipU,
                                   bool FlipV); // no uvPad1 and uvPad2 here: CClouds::Render pushes two arguments fewer
    static void RenderOneXLUSprite_Triangle(float ScreenX1, float ScreenY1, float ScreenX2, float ScreenY2, float ScreenX3, float ScreenY3, float ScreenZ, uint8 R, uint8 G,
                                            uint8 B, int16 Intensity16, float RecipZ, uint8 Alpha);
    static void RenderOneXLUSprite_Rotate_Aspect(float ScreenX, float ScreenY, float ScreenZ, float SizeX, float SizeY, uint8 R, uint8 G, uint8 B, int16 Intensity16, float RecipZ,
                                                 float Rotation, uint8 Alpha);
    static void Set4Vertices2D(rw::RWDEVICE::Im2DVertex* maVertices, const CRect& Rectangle, const CRGBA& TopLeftrgba, const CRGBA& TopRightrgba, const CRGBA& BottomLeftrgba,
                               const CRGBA& BottomRightrgba);
    static void Set6Vertices2D(rw::RWDEVICE::Im2DVertex*, const CRect&, const CRGBA&, const CRGBA&, const CRGBA&, const CRGBA&);
    static void Set4Vertices2D(rw::RWDEVICE::Im2DVertex* maVertices, float x1, float y1, float x2, float y2, float x3, float y3, float x4, float y4, const CRGBA& TopLeftrgba,
                               const CRGBA& TopRightrgba, const CRGBA& BottomLeftrgba, const CRGBA& BottomRightrgba);
    static void Set6Vertices2D(rw::RWDEVICE::Im2DVertex*, float, float, float, float, float, float, float, float, const CRGBA&, const CRGBA&, const CRGBA&, const CRGBA&);
    static void RenderBufferedOneXLUSprite(float ScreenX, float ScreenY, float ScreenZ, float SizeX, float SizeY, uint8 R, uint8 G, uint8 B, int16 Intensity16, float RecipZ,
                                           uint8 Alpha);
    static void RenderBufferedOneXLUSprite_Rotate_Aspect(float ScreenX, float ScreenY, float ScreenZ, float SizeX, float SizeY, uint8 R, uint8 G, uint8 B, int16 Intensity16,
                                                         float RecipZ, float Rotation, uint8 Alpha);
    static void RenderBufferedOneXLUSprite_Rotate_Dimension(float ScreenX, float ScreenY, float ScreenZ, float SizeX, float SizeY, uint8 R, uint8 G, uint8 B, int16 Intensity16,
                                                            float RecipZ, float Rotation, uint8 Alpha);
    static void RenderBufferedOneXLUSprite2D(float ScreenX, float ScreenY, float SizeX, float SizeY, const rw::RGBA& rgbaColor, int16 Intensity16, uint8 Alpha);
    static void InitSpriteBuffer();
    static void FlushSpriteBuffer();

private:
    static void CheckSpriteBufferLoad();
};
