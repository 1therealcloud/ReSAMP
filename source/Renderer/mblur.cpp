#include "mblur.h"

#include "../Core/Maths/Maths.h"
#include "../Core/Timer.h"
#include "../World/Camera.h"

float CMBlur::Drunkness;
rw::Raster* CMBlur::pFrontBuffer;

static rw::RGBA drunkColor = {128, 128, 128, 255};

CMBlur::CMBlur()
{
    pFrontBuffer = NULL;
}

CMBlur::~CMBlur()
{
    MotionBlurClose();
}

rw::bool32 CMBlur::MotionBlurOpen(rw::Camera* camera)
{
    return TRUE;
}

rw::bool32 CMBlur::MotionBlurClose()
{
    return TRUE;
}

// value is clamped to [0, 1]
void CMBlur::SetDrunkBlur(float value)
{
    value = MIN(value, 1.0f);
    value = MAX(value, 0.0f);

    Drunkness = value;
}

void CMBlur::ClearDrunkBlur()
{
    CTimer::SetTimeScale(1.0f);
    Drunkness = 0.0f;
}
