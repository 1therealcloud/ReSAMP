#include "CarFXRenderer.h"
// Ahead of the others: the original's CVehicleModelInfo::GetDirtMaterial copy (5d5a90) comes ahead of the precompiled
// CCustomCarEnvMapPipeline::SetEnvMapLightingMult and GetEnvMapLightingMult (5d5aa0/5d5ab0), so the unit's own text
// ahead of it was shorter than those copies' offset in the precompiled header
#include "../Clothes/ClothesBuilder.h"
#include "../ModelInfo/VehicleModelInfo.h"
#include "../Renderer/clouds.h"
#include "../RwStuff/PipelinePlugin.h"
#include "../RwStuff/TxdStore.h"
#include "MBR/CustomCarEnvMapPipeline.h"

rw::Texture* CCarFXRenderer::ms_aDirtTextures[NUM_DIRT_TEXTURES];

rw::bool32 CCarFXRenderer::Initialise()
{
    if (!CCustomCarEnvMapPipeline::CreatePipe())
        return FALSE;

    return TRUE;
}

void CCarFXRenderer::Shutdown()
{
    for (int32 i = 0; i < NUM_DIRT_TEXTURES; i++)
    {
        if (ms_aDirtTextures[i])
        {
            ms_aDirtTextures[i]->destroy();
            ms_aDirtTextures[i] = NULL;
        }
    }

    CCustomCarEnvMapPipeline::DestroyPipe();
}

rw::bool32 CCarFXRenderer::RegisterPlugins()
{
    if (!CCustomCarEnvMapPipeline::RegisterPlugin())
        return FALSE;

    return TRUE;
}

void DoRWRenderHorizon()
{
    CClouds::RenderHorizon();
}

rw::Atomic* CCarFXRenderer::CustomCarPipeAtomicSetup(rw::Atomic* pAtomic)
{
    return CCustomCarEnvMapPipeline::CustomPipeAtomicSetup(pAtomic);
}

static rw::Atomic* customCarPipelineSetupAtomicCB(rw::Atomic* pAtomic, void* data)
{
    return CCarFXRenderer::CustomCarPipeAtomicSetup(pAtomic);
}

rw::Clump* CCarFXRenderer::CustomCarPipeClumpSetup(rw::Clump* pClump)
{
    FORLIST(lnk, pClump->atomics) if (!customCarPipelineSetupAtomicCB(rw::Atomic::fromClump(lnk), NULL)) break;

    return pClump;
}

rw::Atomic* CCarFXRenderer::SetCustomFXAtomicRenderPipelinesVMICB(rw::Atomic* pAtomic, void* pData)
{
    CustomCarPipeAtomicSetup(pAtomic);

    return pAtomic;
}

rw::bool32 CCarFXRenderer::IsCCPCPipelineAttached(rw::Atomic* pAtomic)
{
    uint32 pipeID = GetPipelineID(pAtomic);
    if (pipeID == CUSTOM_CAR_ENVMAP_PIPE_ID)
        return TRUE;
    return FALSE;
}

void CCarFXRenderer::SetFxEnvMapLightMult(float m)
{
    CCustomCarEnvMapPipeline::SetEnvMapLightingMult(m);
}

rw::bool32 CCarFXRenderer::InitialiseDirtTexture()
{
    int32 vehicleTxdId = CTxdStore::FindTxdSlot("vehicle");
    CTxdStore::PushCurrentTxd();
    CTxdStore::SetCurrentTxd(vehicleTxdId);

    rw::Texture* pDirtTex;
    pDirtTex = rw::Texture::read("vehiclegrunge256", NULL);
    pDirtTex->setFilter(rw::Texture::LINEAR);

    rw::Raster* pOldDirtRaster = pDirtTex->raster;

    const int32 drDepth = 4;
    const int32 drWidth = pOldDirtRaster->width;
    const int32 drHeight = pOldDirtRaster->height;

    for (int32 i = 0; i < NUM_DIRT_TEXTURES; i++)
    {
        ms_aDirtTextures[i] = CClothesBuilder::CopyTexture(pDirtTex);
        strncpy(ms_aDirtTextures[i]->name, "vehiclegrunge256", sizeof(ms_aDirtTextures[i]->name));

        rw::Raster* pDirtRaster = ms_aDirtTextures[i]->raster;
        uint8* pPixelData = pDirtRaster->lock(0, (rw::Raster::LOCKREAD | rw::Raster::LOCKWRITE));

        uint32 pixelIndex = 0;
        float scale, invScale;

        // texture i fades the grunge from white (i = 0, clean) towards the full texture: each colour is i/16 of
        // the grunge's and (NUM_DIRT_TEXTURES - i)/16 of white (the alpha is left as it is)
        for (int j = 0; j < drHeight; j++)
        {
            for (int k = 0; k < drWidth; k++)
            {
                pixelIndex = (j * drWidth + k) * drDepth;

                pPixelData[pixelIndex] = pPixelData[pixelIndex] * i / NUM_DIRT_TEXTURES + (NUM_DIRT_TEXTURES - i) * 255 / NUM_DIRT_TEXTURES;
                pPixelData[pixelIndex + 1] = pPixelData[pixelIndex + 1] * i / NUM_DIRT_TEXTURES + (NUM_DIRT_TEXTURES - i) * 255 / NUM_DIRT_TEXTURES;
                pPixelData[pixelIndex + 2] = pPixelData[pixelIndex + 2] * i / NUM_DIRT_TEXTURES + (NUM_DIRT_TEXTURES - i) * 255 / NUM_DIRT_TEXTURES;
                // Not in Android's source, but the original's: it computes a pointer for the alpha byte in the loop's
                // preheader and throws it away, which only a store of the byte's own value gives (cl deletes it after
                // strength reduction), and libGTASA's rows leave room for one more statement at line 261
                pPixelData[pixelIndex + 3] = pPixelData[pixelIndex + 3];
            }
        }

        pDirtRaster->unlock(0);
    }

    CTxdStore::PopCurrentTxd();

    return TRUE;
}

// pData is the dirt level: the index of the dirt texture to use
rw::Material* CCarFXRenderer::MaterialRemapDirtCB(rw::Material* pMaterial, void* pData)
{
    uint32 dirtLevel = (uint32)(u_native)pData;
    rw::Texture* pTexture = pMaterial->texture;

    if (pTexture)
    {
        if (strcmp(pTexture->name, "vehiclegrunge256") == 0)
        {
            pMaterial->setTexture(ms_aDirtTextures[dirtLevel]);
        }
    }

    return pMaterial;
}

void CCarFXRenderer::RemapDirt(CVehicleModelInfo* pModelInfo, uint32 dirtLevel)
{
    // every slot of the model's dirt materials (m_aDirtMaterials): 16 here, where Android has 64
    for (int32 i = 0; i < 16; i++)
    {
        rw::Material* pMaterial = pModelInfo->GetDirtMaterial(i);

        if (pMaterial)
            pMaterial->setTexture(ms_aDirtTextures[dirtLevel]);
    }
}
