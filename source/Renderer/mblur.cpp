#include "mblur.h"

#include "../Core/Camera.h"
#include "../Core/Timer.h"
#include "../Maths/Maths.h"

// nothing reads these; a quad's two triangles, as specialfx.cpp's MirrorIndex
static uint16 BlurIndices[6] = {0, 1, 2, 0, 2, 3};
bool CMBlur::BlurOn = true;
// nothing reads ms_bJustInitialised or pBufVertCount
int32 CMBlur::pBufVertCount;
float CMBlur::Drunkness;
rw::Raster* CMBlur::pFrontBuffer;
bool CMBlur::ms_bJustInitialised;

static rw::RGBA drunkColor = {128, 128, 128, 255};

CMBlur::CMBlur()
{
    pFrontBuffer = NULL;
}

CMBlur::~CMBlur()
{
    MotionBlurClose();
}

// Motion blur is compiled out of this build too: these keep their signatures and do nothing
void CMBlur::CreateImmediateModeData(rw::Camera* camera, rw::Rect* rect) {}

void CMBlur::CreateImmediateModeData(rw::Camera* camera, rw::Rect* rect, rw::RWDEVICE::Im2DVertex* vertex, rw::RGBA col, float du, float dv, float dU, float dV, float ZValue, rw::bool32 Mask) {}

void CMBlur::MotionBlurRender(rw::Camera* camera, uint32 m_BlurRed, uint32 m_BlurGreen, uint32 m_BlurBlue, uint32 alpha, int BlurType, uint32 AddAlpha) {}

rw::bool32 CMBlur::MotionBlurOpen(rw::Camera* camera)
{
    rw::Rect rect;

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
