// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"
#include "../Maths/Vector.h"


class CEntity;
class CPhysical;
class CPtrList;
class CRealTimeShadow;
class CVehicle;

enum
{
    SHAD_TYPE_NONE,
    SHAD_TYPE_DARK,
    SHAD_TYPE_ADDITIVE,
    SHAD_TYPE_MASKCOLOR,
    SHAD_TYPE_OIL,
    SHAD_TYPE_OIL_BURNING,
    SHAD_TYPE_OIL_DONE_BURNING,
    SHAD_TYPE_OIL_JUST_IGNITED,
    SHAD_TYPE_SCRIPT_OIL,
};

// CShadows' arrays: the shadows stored to be rendered this frame, the static shadows, the permanent ones (oil, blood)
// and the polygon bunches the static shadows are cut into, with each bunch's greatest number of points. Real names
// unknown: Android has the literals
#define MAX_STORED_SHADOWS 48    // real name unknown
#define MAX_STATIC_SHADOWS 48    // real name unknown
#define MAX_PERMANENT_SHADOWS 48 // real name unknown
#define MAX_POLYBUNCHES 360      // real name unknown
#define MAX_POLYBUNCH_POINTS 7   // real name unknown
// ShadowIndexList: a fan of 8 triangles over a polygon bunch's points, 3 indices each. Real names unknown
#define NUM_SHADOW_FAN_TRIANGLES 8 // real name unknown
#define SHADOW_INDEX_LIST_SIZE 24  // real name unknown

// The shadow texture numbers the script passes to the short StoreShadowToBeRendered. Real names unknown: Android has
// the literals
#define SHADOWTEX_CAR 1        // real name unknown
#define SHADOWTEX_PED 2        // real name unknown
#define SHADOWTEX_EXPLOSION 3  // real name unknown
#define SHADOWTEX_HELI 4       // real name unknown
#define SHADOWTEX_HEADLIGHTS 5 // real name unknown
#define SHADOWTEX_BLOODPOOL 6  // real name unknown

// The usual shadow depth (how far down a shadow is cast) and StoreStaticShadow's usual distance it's drawn up to. Real
// names unknown
#define SHADOW_DEFAULT_DEPTH 15.0f            // real name unknown
#define STATIC_SHADOW_DEFAULT_DRAW_DIST 40.0f // real name unknown

// StoreShadowForVehicle: the shadow's depth, the greatest distance from the camera of a plane's or heli's, a huge
// plane's and any other vehicle's shadow, and a flying player's depth. Real names unknown
#define VEHICLE_SHADOW_DEPTH 4.5f                // real name unknown
#define VEHICLE_SHADOW_FLYING_DIST 144.0f        // real name unknown
#define VEHICLE_SHADOW_HUGEPLANE_DIST 288.0f     // real name unknown
#define VEHICLE_SHADOW_DIST 18.0f                // real name unknown
#define VEHICLE_SHADOW_PLAYER_FLYING_DEPTH 50.0f // real name unknown
// StoreCarLightShadow's greatest distance from the camera. Real name unknown
#define CAR_LIGHT_SHADOW_DIST 27.0f // real name unknown

// UpdateStaticShadows: a tree's static shadow lasts this long (ms) without an update. Real name unknown
#define TREE_SHADOW_KEEP_TIME 5000 // real name unknown
// UpdatePermanentShadows: burnt-out oil stays this long (ms), and its fire spreads to oil this near. Real names unknown
#define OIL_DONE_BURNING_TIME 2000 // real name unknown
#define OIL_FIRE_SPREAD_DIST 3.0f  // real name unknown

// 0x34 bytes
struct CStoredShadow
{
    CVector Coors;                    // 0x00
    float ForwardX;                   // 0x0c
    float ForwardY;                   // 0x10
    float SideX;                      // 0x14
    float SideY;                      // 0x18
    float ShadowDepth;                // 0x1c
    float TextureScale;               // 0x20
    rw::Texture* pTex;                  // 0x24
    CRealTimeShadow* pRealTimeShadow; // 0x28
    int16 Brightness;                 // 0x2c
    uint8 Type;                       // 0x2e
    uint8 Red;                        // 0x2f
    uint8 Green;                      // 0x30
    uint8 Blue;                       // 0x31
    uint8 OnWater : 1;                // 0x32
    uint8 bRendered : 1;
    uint8 bIsPlayer : 1;
};

// 0x68 bytes
struct CPolyBunch
{
    CVector Coors[MAX_POLYBUNCH_POINTS];   // 0x00
    CPolyBunch* pNext;                     // 0x54
    int16 NumPoints;                       // 0x58
    uint8 nTextureX[MAX_POLYBUNCH_POINTS]; // 0x5a
    uint8 nTextureY[MAX_POLYBUNCH_POINTS]; // 0x61
};

// 0x40 bytes
class CStaticShadow
{
public:
    u_native ID;             // 0x00
    CPolyBunch* pFirstBunch; // 0x04
    uint32 TimeAdded;        // 0x08
    CVector Coors;           // 0x0c
    float ForwardX;          // 0x18
    float ForwardY;          // 0x1c
    float SideX;             // 0x20
    float SideY;             // 0x24
    float ShadowDepth;       // 0x28
    float TextureScale;      // 0x2c
    rw::Texture* pTex;         // 0x30
    int16 Brightness;        // 0x34
    uint8 Type;              // 0x36
    uint8 Red;               // 0x37
    uint8 Green;             // 0x38
    uint8 Blue;              // 0x39
    uint8 UpdatedThisFrame;  // 0x3a
    bool bRendered;          // 0x3b
    bool bFromTree;          // 0x3c
    uint8 lightingMult;      // 0x3d
    void Free();
};

// 0x38 bytes
struct CPermanentShadow
{
    CVector Coors;      // 0x00
    float ForwardX;     // 0x0c
    float ForwardY;     // 0x10
    float SideX;        // 0x14
    float SideY;        // 0x18
    float ShadowDepth;  // 0x1c
    float TextureScale; // 0x20
    uint32 StartTime;   // 0x24
    uint32 Duration;    // 0x28
    rw::Texture* pTex;    // 0x2c
    int16 Brightness;   // 0x30
    uint8 Type;         // 0x32
    uint8 Red;          // 0x33
    uint8 Green;        // 0x34
    uint8 Blue;         // 0x35
};

enum VEH_SHD_TYPE
{
    VEHICLE_SHADOW_CAR,
    VEHICLE_SHADOW_BIKE,
    VEHICLE_SHADOW_HELI,
    VEHICLE_SHADOW_PLANE,
    VEHICLE_SHADOW_RCBARON,
    VEHICLE_SHADOW_HUGEPLANE,
    VEHICLE_SHADOW_DEFAULT = 0,
};

class CShadows
{
public:
    static uint16 ShadowsStoredToBeRendered;
    static CStoredShadow asShadowsStored[MAX_STORED_SHADOWS];
    static CPolyBunch aPolyBunches[MAX_POLYBUNCHES];
    static CStaticShadow aStaticShadows[MAX_STATIC_SHADOWS];
    static CPolyBunch* pEmptyBunchList;
    static CPermanentShadow aPermanentShadows[MAX_PERMANENT_SHADOWS];
    static void Init();
    static void Shutdown();
    static void AddPermanentShadow(uint8 Type, rw::Texture* pTexture, CVector* pCoors, float ForwardX, float ForwardY, float SideX, float SideY, int16 Brightness, uint8 Red,
                                   uint8 Green, uint8 Blue, float ShadowDepth, uint32 Duration, float TextureScale);
    static bool StoreStaticShadow(u_native ID, uint8 Type, rw::Texture* pTexture, CVector* pCoors, float ForwardX, float ForwardY, float SideX, float SideY, int16 Brightness,
                                  uint8 Red, uint8 Green, uint8 Blue, float ShadowDepth, float TextureScale, float MaxDist, bool bFromTree, float Margin);
    static void StoreShadowToBeRendered(uint8 Type, CVector* pCoors, float ForwardX, float ForwardY, float SideX, float SideY, int16 Brightness, uint8 Red, uint8 Green,
                                        uint8 Blue);
    static void StoreShadowToBeRendered(uint8 Type, rw::Texture* pTexture, CVector* pCoors, float ForwardX, float ForwardY, float SideX, float SideY, int16 Brightness, uint8 Red,
                                        uint8 Green, uint8 Blue, float ShadowDepth, bool OnWater, float TextureScale, CRealTimeShadow* pRealTimeShadow, bool bIsPlayer);
    static void StoreShadowForVehicle(CVehicle* pVehicle, VEH_SHD_TYPE VehicleShadowType);
    static void StoreCarLightShadow(CVehicle* pCar, s_native ID, rw::Texture* pTexture, CVector* pShadowPos, float ForwardX, float ForwardY, float SideX, float SideY, uint8 Red,
                                    uint8 Green, uint8 Blue, float Radius);
    static void StoreShadowForPedObject(CEntity* pPed, float ShadowDisplacementX, float ShadowDisplacementY, float ShadowFrontX, float ShadowFrontY, float ShadowSideX,
                                        float ShadowSideY);
    // bool in Android, but PC's leaves al alone and CRealTimeShadowManager::Update never asks
    static void StoreRealTimeShadow(CPhysical* pPhysical, float ShadowDisplacementX, float ShadowDisplacementY, float ShadowFrontX, float ShadowFrontY, float ShadowSideX,
                                    float ShadowSideY);
    static void StoreShadowForPole(CEntity* pPole, float OffsetX, float OffsetY, float ShiftUp, float Length, float Width, uint32 Number);
    static void SetRenderModeForShadowType(uint8 ShadowType);
    static void RenderStoredShadows();
    static void RenderStaticShadows();
    static void GeneratePolysForStaticShadow(int16 ShadowNum);
    static void CastShadowSectorList(CPtrList& list, float XMin, float YMin, float XMax, float YMax, CVector* pShadowPos, float ForwardX, float ForwardY, float SideX, float SideY,
                                     int16 Brightness, uint8 Red, uint8 Green, uint8 Blue, float ShadowDepth, float TextureScale, CPolyBunch** ppBunch, uint8* lightingMult,
                                     int32 ShadowType);
    static void CastPlayerShadowSectorList(CPtrList& list, float XMin, float YMin, float XMax, float YMax, CVector* pShadowPos, float ForwardX, float ForwardY, float SideX,
                                           float SideY, int16 Brightness, uint8 Red, uint8 Green, uint8 Blue, float ShadowDepth, float TextureScale, CPolyBunch** ppBunch,
                                           uint8* lightingMult, int32 ShadowType);
    static void CastRealTimeShadowSectorList(CPtrList& list, float XMin, float YMin, float XMax, float YMax, CVector* pShadowPos, float ForwardX, float ForwardY, float SideX,
                                             float SideY, int16 Brightness, uint8 Red, uint8 Green, uint8 Blue, float ShadowDepth, float TextureScale, CPolyBunch** ppBunch,
                                             CRealTimeShadow* pRealTimeShadow, uint8* lightingMult);
    static void CastShadowEntityXY(CEntity* pEntity, float XMin, float YMin, float XMax, float YMax, CVector* pShadowPos, float ForwardX, float ForwardY, float SideX, float SideY,
                                   int16 Brightness, uint8 Red, uint8 Green, uint8 Blue, float ShadowDepth, float TextureScale, CPolyBunch** ppBunch, uint8* lightingMult,
                                   int32 ShadowType);
    static void CastShadowEntityXYZ(CEntity* pEntity, CVector* pShadowPos, float ForwardX, float ForwardY, float SideX, float SideY, int16 Brightness, uint8 Red, uint8 Green,
                                    uint8 Blue, float ShadowDepth, float TextureScale, CPolyBunch** ppBunch, CRealTimeShadow* pRealTimeShadow, uint8* lightingMult);
    static void UpdateStaticShadows();
    static void UpdatePermanentShadows();
    static void CalcPedShadowValues(CVector UnitVecToLight, float* pShadowFrontX, float* pShadowFrontY, float* pShadowSideX, float* pShadowSideY, float* pShadowDisplacementX,
                                    float* pShadowDisplacementY);
    static void RenderExtraPlayerShadows();
    static void RenderIndicatorShadow(u_native ID, uint8 Type, rw::Texture* pTexture, CVector* pCoors, float ForwardX, float ForwardY, float SideX, float SideY, int16 Brightness);
    static void TidyUpShadows();
    static void GunShotSetsOilOnFire(const CVector* pShotStart, const CVector* pShotEnd);
    static void AffectColourWithLighting(uint8 shadowType, uint8 lightingMult, uint8 origR, uint8 origG, uint8 origB, uint8* r, uint8* g, uint8* b);
};

class RenderBuffer
{
    static int32 IndicesToBeStored;
    static int32 VerticesToBeStored;

public:
    static void ClearRenderBuffer();
    static void StartStoring(int32 IndicesWeNeed, int32 VerticesWeNeed, uint16** ppIndex, rw::RWDEVICE::Im3DVertex** ppVertex);
    static void StopStoring();
    static void RenderStuffInBuffer();
};

extern rw::Texture* gpShadowCarTex;
extern rw::Texture* gpShadowPedTex;
extern rw::Texture* gpShadowHeliTex;
extern rw::Texture* gpShadowBikeTex;
extern rw::Texture* gpShadowBaronTex;
extern rw::Texture* gpShadowExplosionTex;
extern rw::Texture* gpShadowHeadLightsTex;
extern rw::Texture* gpShadowHeadLightsTex2;
extern rw::Texture* gpBloodPoolTex;
extern rw::Texture* gpHandManTex;
extern rw::Texture* gpCrackedGlassTex;
extern rw::Texture* gpPostShadowTex;
extern float MAX_DISTANCE_PED_SHADOWS;
extern float MAX_DISTANCE_PED_SHADOWS_SQR;
