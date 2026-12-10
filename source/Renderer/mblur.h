#pragma once

#include "../Core/dma.h"


typedef enum
{
    MB_FX_WATERDROP_1,
    MB_FX_WATERDROP_2,
    MB_FX_BLOODDROP_1,
    MB_FX_BLOODDROP_2,
    MB_FX_HEATHAZE,
    MB_FX_WATER_HYDRANT_1,
    MB_FX_WATER_HYDRANT_2,
    MB_FX_WATER_HYDRANT_3,
    MB_FX_MAXNUM,
} FxType;

class CMBlur
{
public:
    static bool BlurOn;
    static float Drunkness;
    static bool ms_bJustInitialised;
    static int32 pBufVertCount;
    static rw::Raster* pFrontBuffer;
    CMBlur();
    ~CMBlur();
    static void Initialise();
    static void MotionBlurRender(rw::Camera* camera, uint32 m_BlurRed, uint32 m_BlurGreen, uint32 m_BlurBlue, uint32 alpha, int BlurType, uint32 AddAlpha);
    static rw::bool32 MotionBlurOpen(rw::Camera* camera);
    static rw::bool32 MotionBlurClose();
    static void SetDrunkBlur(float value);
    static void ClearDrunkBlur();

private:
};
