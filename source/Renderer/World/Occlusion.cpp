#include "Occlusion.h"

#include "../../Core/Timer.h"
#include "../../World/Camera/Camera.h"
#include "../RenderZone.h"
#include "FrameView.h"
#include "GpuScene.h"

// past this the camera's view differs too much from the depth's
static const float DEPTH_CULL_MAX_CAMERA_MOVE = 5.0f;
static const float DEPTH_CULL_MARGIN = 0.5f;
// ms, what it saw has moved since: the first frames after a pause or after it was turned on
static const uint32 DEPTH_CULL_MAX_AGE = 300;
// optimisation: the gpu's capture costs more than the culling saves every frame at high fps
static const uint32 DEPTH_CULL_CAPTURE_INTERVAL = 8;

static uint32 s_nLastCapture;

void COcclusion::CaptureDepth()
{
    CRenderZone zone("COcclusion::CaptureDepth");
    uint32 now = g_view.time;
    if (!CGpuScene::IsEnabled() || (now - s_nLastCapture < DEPTH_CULL_CAPTURE_INTERVAL && now >= s_nLastCapture))
        return;
    s_nLastCapture = now;
    rw::vk::occlusionCapture(now);
}

int32 COcclusion::GetDepthAge()
{
    if (!CGpuScene::IsEnabled())
        return -1;
    uint64 address;
    float margin;
    const rw::vk::OcclusionDepth* pDepth = GetDepth(&address, &margin);
    return pDepth ? (int32)(CTimer::GetTimeInMilliseconds() - pDepth->tag) : -2;
}

const rw::vk::OcclusionDepth* COcclusion::GetDepth(uint64* pAddress, float* pMargin)
{
    rw::uint64 address;
    const rw::vk::OcclusionDepth* pDepth = rw::vk::occlusionDepth(&address);
    *pAddress = address;
    if (pDepth == NULL || TheCamera.m_bMirrorActive || CTimer::GetTimeInMilliseconds() - pDepth->tag > DEPTH_CULL_MAX_AGE)
        return NULL;
    float fMove = (TheCamera.GetPosition() - CVector(pDepth->camPos.x, pDepth->camPos.y, pDepth->camPos.z)).Magnitude();
    *pMargin = fMove + DEPTH_CULL_MARGIN;
    return fMove <= DEPTH_CULL_MAX_CAMERA_MOVE ? pDepth : NULL;
}
