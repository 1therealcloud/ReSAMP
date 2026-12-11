#include "MotionVectors.h"

#ifdef USE_AMD_FSR
#include "../Core/Camera.h"
#include "../Core/Game.h"
#include "../RwStuff/setup.h"
#include "RenderZone.h"

// a camera that moved further in a frame was put somewhere: a teleport, a respawn
static const float MOTION_RESET_DISTANCE = 30.0f;

static bool s_bWanted;
static bool s_bDebug;
static CVector s_vecLastCamPos;
static int32 s_nLastArea = -1;

void MotionVectorsSetWanted(bool bWanted)
{
    s_bWanted = bWanted;
}

void MotionVectorsSetDebug(bool bDebug)
{
    s_bDebug = bDebug;
}

bool MotionVectorsGetDebug()
{
    return s_bDebug;
}

void MotionVectorsUpdate()
{
#ifdef RW_VULKAN
    rw::vk::setMotionCamera(s_bWanted || s_bDebug ? Scene.camera : NULL);
    // a cut's last frame is somewhere else, as is a teleport's and an interior's
    const CVector& vecCamPos = TheCamera.GetPosition();
    if (TheCamera.Get_Just_Switched_Status() || (vecCamPos - s_vecLastCamPos).Magnitude() > MOTION_RESET_DISTANCE || CGame::currArea != s_nLastArea)
        rw::vk::motionReset();
    s_vecLastCamPos = vecCamPos;
    s_nLastArea = CGame::currArea;
#endif
}

void MotionVectorsResolve()
{
#ifdef RW_VULKAN
    if (!s_bWanted && !s_bDebug)
        return;
    CRenderZone zone("MotionVectorsResolve");
    rw::vk::motionResolve();
#endif
}

void MotionVectorsRenderDebug()
{
#ifdef RW_VULKAN
    if (!s_bDebug)
        return;
    CRenderZone zone("MotionVectorsRenderDebug");
    rw::vk::motionRenderDebug();
#endif
}

#endif
