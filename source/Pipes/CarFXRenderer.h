// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"


class CVehicleModelInfo;

// the dirt levels, from clean to the full grunge texture (name ours, not the original's (unconfirmed))
#define NUM_DIRT_TEXTURES 16

class CCarFXRenderer
{
    static rw::Texture* ms_aDirtTextures[NUM_DIRT_TEXTURES];

public:
    static rw::bool32 Initialise();
    static rw::bool32 RegisterPlugins();
    static void Shutdown();
    static rw::Clump* CustomCarPipeClumpSetup(rw::Clump* pClump);
    static rw::Atomic* CustomCarPipeAtomicSetup(rw::Atomic* pAtomic);
    static rw::bool32 IsCCPCPipelineAttached(rw::Atomic* pAtomic);
    static rw::Atomic* SetCustomFXAtomicRenderPipelinesVMICB(rw::Atomic* pAtomic, void* pData);
    static void SetFxEnvMapLightMult(float m);
    static rw::bool32 InitialiseDirtTexture();
    static void RemapDirt(CVehicleModelInfo* pModelInfo, uint32 dirtLevel);

private:
    static rw::Material* MaterialRemapDirtCB(rw::Material* pMaterial, void* pData);
};

// PC's, where Android's CCarFXRenderer::PreRenderUpdate is: not in Android's source
void DoRWRenderHorizon();
