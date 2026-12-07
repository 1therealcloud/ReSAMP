#pragma once

#include "CustomPipelinesCommon.h"


// the pipeline's ID (GetPipelineID)
#define CUSTOM_BUILDING_PIPE_ID 0x53F2009C

class CCustomBuildingPipeline
{
    static rwpipe::ObjPipeline* ObjPipeline;

public:
    CCustomBuildingPipeline();
    ~CCustomBuildingPipeline();
    static rw::bool32 CreatePipe();
    static void DestroyPipe();
    static rw::Atomic* CustomPipeAtomicSetup(rw::Atomic* pAtomic);

private:
    static rw::Material* CustomPipeMaterialSetup(rw::Material* pMaterial, void* __unused__);

public:
    static void SetFxEnvTexture(rw::Material* pMaterial, rw::Texture* fxTexture);
    static rw::Texture* GetFxEnvTexture(rw::Material* pMaterial);
    static void SetFxEnvShininess(rw::Material* pMaterial, float envShininess);
    static float GetFxEnvShininess(rw::Material* pMaterial);
    static void SetFxEnvScale(rw::Material* pMaterial, float envScaleX, float envScaleY);
    static float GetFxEnvScaleX(rw::Material* pMaterial);
    static float GetFxEnvScaleY(rw::Material* pMaterial);
    static void SetFxEnvTransScl(rw::Material* pMaterial, float envTransX, float envTransY);
    static float GetFxEnvTransSclX(rw::Material* pMaterial);
    static float GetFxEnvTransSclY(rw::Material* pMaterial);

private:
    static void CustomPipeRenderCB(rw::Atomic* atomic, rwpipe::InstanceDataHeader* header);
    static rwpipe::ObjPipeline* CreateCustomObjPipe();
};
