// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"


class CPed;
class CPhysical;
class CRealTimeShadow;
class CShadowCamera;

class CShadowCamera
{
    rw::Camera* m_pShadowCamera;
    rw::Texture* m_pShadowTexture;

public:
    CShadowCamera();
    ~CShadowCamera();
    rw::Camera* Create(int32 res);
    void Destroy();
    void ReInitRasters();
    rw::Camera* SetFrustum(float objectRadius);
    rw::Camera* SetLight(rw::Light* light);
    rw::Camera* SetCenter(rw::V3d* center);
    rw::Camera* Update(rw::Clump* pClump);
    rw::Camera* Update(rw::Atomic* pAtomic);
    rw::Raster* ShadowRasterRender(rw::V2d* _vx);
    rw::Raster* GetRwRenderRaster();
    rw::Texture* GetRwRenderTexture();
    rw::Camera* GetRwCamera()
    {
        return m_pShadowCamera;
    }
    operator rw::Camera*();
    rw::Raster* RasterResample(rw::Raster* pSourceRaster);
    rw::Raster* RasterBlur(rw::Raster* pSourceRaster, int numPass);
    rw::Raster* RasterGradient(rw::Raster* pSourceRaster);
    rw::Raster* MakeGradientRaster();
    rw::Raster* DrawOutlineBorder(const rw::RGBA& color);

private:
    void InvertRaster();
};

class CRealTimeShadow
{
public:
    CPhysical* m_pPhysical;
    bool m_usedThisFrame;
    int8 m_fadeVal;

private:
    CShadowCamera m_ShadowCamera;
    bool m_bAAResample;
    CShadowCamera m_ResampleCamera; // placeholder name: 0x14, from Update and Create
    unsigned int m_nNumBlurPass;
    bool m_bGradientDistDisappear;
    uint32 m_rpObjectType;
    rw::Light* m_pDirectionalLight;
    rw::Sphere m_ClumpBoundingSphere;
    rw::Sphere m_ClumpWorldBoundingSphere;
    // CRealTimeShadowManager::Update hands out the cameras (not in the DWARF: friends never are)
    friend class CRealTimeShadowManager;
    // CShadows::RenderStoredShadows reads the world bounding sphere's radius directly
    friend class CShadows;

public:
    CRealTimeShadow();
    ~CRealTimeShadow();
    bool Create(bool bResampleRaster, int NumBlurPass, bool bGradientDistDisappear);
    bool SetShadowedObject(CPhysical* pPhysical);
    void Destroy();
    rw::Texture* Update();
    rw::Texture* GetShadowRwTexture();
    void Render(int32 shadowNum, float ShadowStrength);
    rw::Frame* SetLightProperties(float Azimuth, float Elevation, bool bUpdateCamera);
    void DrawBorderAroundTexture(const rw::RGBA& borderColor);
    rw::Sphere* GetClumpBoundingSphere();
    rw::Sphere* GetClumpWorldBoundingSphere()
    {
        return &m_ClumpWorldBoundingSphere;
    }
    CShadowCamera* GetShadowCamera();
};

// CRealTimeShadowManager's shadows. Real name unknown: Android has the literal
#define MAX_NUM_REALTIME_SHADOWS 16
// CShadowCamera::Create's sizes, as powers of two: a shadow's camera (128 x 128) and the resample and image-processing
// cameras (64 x 64); and each shadow's blur passes. Real names unknown: Android has the literals
#define REALTIME_SHADOW_CAMERA_RES 7
#define REALTIME_SHADOW_RESAMPLE_RES 6
#define REALTIME_SHADOW_BLUR_PASSES 4
// CRealTimeShadowManager::Update: a shadow fades in and out by this much a frame, up to the most. Real names unknown
#define REALTIME_SHADOW_FADE_STEP 3
#define REALTIME_SHADOW_FADE_MAX 100

class CRealTimeShadowManager
{
public:
    bool m_initialised;
    bool m_needReinit; // placeholder name: Update calls ReInit when it's set
    CRealTimeShadow* m_pRealTimeShadows[MAX_NUM_REALTIME_SHADOWS];
    CShadowCamera m_IPCameraMB;
    CShadowCamera m_IPCameraGradient;

public:
    CRealTimeShadowManager();
    ~CRealTimeShadowManager();
    void Init();
    void Exit();
    void Update();
    void ReInit();
    void DoShadowThisFrame(CPhysical* pPhysical);
    CRealTimeShadow* GetRealTimeShadow(CPhysical* pPhysical);
    void ReturnRealTimeShadow(CRealTimeShadow* pRealTimeShadow);
};

// defined in RealTimeShadow.cpp
extern CRealTimeShadowManager g_realTimeShadowMan;
rw::bool32 Im2DRenderQuad(float x1, float y1, float x2, float y2, float z, float recipCamZ, float uvOffset);
