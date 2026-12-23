#pragma once

#include "../Core/_types.h"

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
    static float Drunkness;
    static rw::Raster* pFrontBuffer;
    CMBlur();
    ~CMBlur();
    static rw::bool32 MotionBlurOpen(rw::Camera* camera);
    static rw::bool32 MotionBlurClose();
    static void SetDrunkBlur(float value);
    static void ClearDrunkBlur();
};
