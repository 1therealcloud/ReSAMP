#include "CustomBuildingPipeline.h"

#include "../../RwStuff/PipelinePlugin.h"
#include "CustomCarEnvMapPipeline.h"
#include "CustomPipelinesCommon.h"


rw::gl3::ObjPipeline* CCustomBuildingPipeline::ObjPipeline;

// 0x5D7360 and 0x5D7370, filed under CustomBuildingDNPipeline.cpp's chunk: cl emits a function that calls one defined
// further down after it, so CreatePipe, CustomPipeMaterialSetup and CustomPipeAtomicSetup come out last and these two
// first, right before DestroyPipe
CCustomBuildingPipeline::CCustomBuildingPipeline() {}

CCustomBuildingPipeline::~CCustomBuildingPipeline() {}

rw::bool32 CCustomBuildingPipeline::CreatePipe()
{
    ObjPipeline = CreateCustomObjPipe();
    if (!ObjPipeline)
        return FALSE;

    return TRUE;
}

void CCustomBuildingPipeline::DestroyPipe()
{
    if (ObjPipeline)
    {
        ObjPipeline->destroy();
        ObjPipeline = NULL;
        CustomPipeClose();
    }
}

rw::Material* CCustomBuildingPipeline::CustomPipeMaterialSetup(rw::Material* pMaterial, void* __unused__)
{
    CBMATFX_SET_PASS_CFG(pMaterial, 0);

    const uint32 effects = rw::MatFX::getEffects(pMaterial);
    if (effects == rw::MatFX::ENVMAP)
        SetFxEnvTexture(pMaterial, NULL);

    uint32 passMask = 0;

    if (GetFxEnvShininess(pMaterial) != 0.0f && GetFxEnvTexture(pMaterial))
        passMask |= CBMATFX_ENVMAP_PASS_BIT;

    uint32 matPassMask = CBMATFX_GET_PASS_CFG(pMaterial);
    matPassMask &= ~CBMATFX_PASS_BITS;
    matPassMask |= passMask;
    CBMATFX_SET_PASS_CFG(pMaterial, matPassMask);

    return pMaterial;
}

rw::Atomic* CCustomBuildingPipeline::CustomPipeAtomicSetup(rw::Atomic* pAtomic)
{
    rw::Geometry* pGeometry = pAtomic->geometry;

    for (rw::int32 i_ = 0; i_ < pGeometry->matList.numMaterials; i_++) if (!CustomPipeMaterialSetup(pGeometry->matList.materials[i_], NULL)) break;
    pAtomic->pipeline = ObjPipeline;
    SetPipelineID(pAtomic, CUSTOM_BUILDING_PIPE_ID);

    return pAtomic;
}

// the env map pass: the camera space normal map, times the shininess, added (d3d9 MULTIPLYADD with the texture factor)
static void BuildingPipeMeshParams(rw::Atomic* pAtomic, rw::gl3::InstanceData* pInst, CPipeMeshParams* pParams, rw::RGBA* pColour)
{
    rw::Material* material = pInst->material;
    if (!(CBMATFX_GET_PASS_CFG(material) & CBMATFX_ENVMAP_PASS_BIT))
        return;

    CustomEnvMapPipeMaterialData* pEnvMatData = ENVMAPPIPEDATAPTR(material);

    // the original sets a scale on the env map's texture transform too, but with the transform off
    int32 shininess = pEnvMatData->GetfShininess() * ENVMAP_SHININESS_SCALE;
    if (shininess > 255)
        shininess = 255;

    pParams->envMode = PIPE_ENV_NORMAL;
    pParams->pEnvTexture = pEnvMatData->pEnvTexture;
    pParams->envFactor[0] = pParams->envFactor[1] = pParams->envFactor[2] = (uint8)shininess / 255.0f;
    pParams->envFactor[3] = 1.0f;
    pParams->envFactorDiffuse = false;
}

// PC's D3D9 render callback, here gl3's
void CCustomBuildingPipeline::CustomPipeRenderCB(rw::Atomic* atomic, rw::gl3::InstanceDataHeader* header)
{
    CustomPipeRender(atomic, header, BuildingPipeMeshParams);
}

rw::gl3::ObjPipeline* CCustomBuildingPipeline::CreateCustomObjPipe()
{
    return CustomPipeCreate(CUSTOM_BUILDING_PIPE_ID, CustomPipeRenderCB);
}

void CCustomBuildingPipeline::SetFxEnvTexture(rw::Material* pMaterial, rw::Texture* fxTexture)
{
    CustomEnvMapPipeMaterialData* pData = CCustomCarEnvMapPipeline::DuplicateCustomEnvMapPipeMaterialData(ENVMAPPIPEDATAPTRPTR(pMaterial));
    if (!pData)
        return;

    // PC's is shaped like Android's CCustomCarEnvMapPipeline::SetFxEnvTexture (the texture read back from pData) and sets
    // the addressing before the filter mode
    if (fxTexture)
        pData->pEnvTexture = fxTexture;
    else
        pData->pEnvTexture = GetFXMatEnvTexture(pMaterial);

    rw::Texture* pTexture = pData->pEnvTexture;
    if (pTexture)
    {
        pTexture->setAddressU(rw::Texture::WRAP);
        pTexture->setAddressV(rw::Texture::WRAP);
        pTexture->setFilter(rw::Texture::LINEAR);
    }
}

rw::Texture* CCustomBuildingPipeline::GetFxEnvTexture(rw::Material* pMaterial)
{
    CustomEnvMapPipeMaterialData* pData = ENVMAPPIPEDATAPTR(pMaterial);
    if (!pData)
        return NULL;

    return pData->pEnvTexture;
}

void CCustomBuildingPipeline::SetFxEnvScale(rw::Material* pMaterial, float envScaleX, float envScaleY)
{
    CustomEnvMapPipeMaterialData* pData = CCustomCarEnvMapPipeline::DuplicateCustomEnvMapPipeMaterialData(ENVMAPPIPEDATAPTRPTR(pMaterial));
    if (!pData)
        return;

    pData->SetfEnvScaleX(envScaleX);
    pData->SetfEnvScaleY(envScaleY);
}

float CCustomBuildingPipeline::GetFxEnvScaleX(rw::Material* pMaterial)
{
    CustomEnvMapPipeMaterialData* pData = ENVMAPPIPEDATAPTR(pMaterial);
    if (!pData)
        return 0.0f;

    return pData->GetfEnvScaleX();
}

float CCustomBuildingPipeline::GetFxEnvScaleY(rw::Material* pMaterial)
{
    CustomEnvMapPipeMaterialData* pData = ENVMAPPIPEDATAPTR(pMaterial);
    if (!pData)
        return 0.0f;

    return pData->GetfEnvScaleY();
}

void CCustomBuildingPipeline::SetFxEnvTransScl(rw::Material* pMaterial, float envTransX, float envTransY)
{
    CustomEnvMapPipeMaterialData* pData = CCustomCarEnvMapPipeline::DuplicateCustomEnvMapPipeMaterialData(ENVMAPPIPEDATAPTRPTR(pMaterial));
    if (!pData)
        return;

    pData->SetfEnvTransSclX(envTransX);
    pData->SetfEnvTransSclY(envTransY);
}

float CCustomBuildingPipeline::GetFxEnvTransSclX(rw::Material* pMaterial)
{
    CustomEnvMapPipeMaterialData* pData = ENVMAPPIPEDATAPTR(pMaterial);
    if (!pData)
        return 0.0f;

    return pData->GetfEnvTransSclX();
}

float CCustomBuildingPipeline::GetFxEnvTransSclY(rw::Material* pMaterial)
{
    CustomEnvMapPipeMaterialData* pData = ENVMAPPIPEDATAPTR(pMaterial);
    if (!pData)
        return 0.0f;

    return pData->GetfEnvTransSclY();
}

void CCustomBuildingPipeline::SetFxEnvShininess(rw::Material* pMaterial, float envShininess)
{
    CustomEnvMapPipeMaterialData* pData = CCustomCarEnvMapPipeline::DuplicateCustomEnvMapPipeMaterialData(ENVMAPPIPEDATAPTRPTR(pMaterial));
    if (pData)
        pData->SetfShininess(envShininess);
}

float CCustomBuildingPipeline::GetFxEnvShininess(rw::Material* pMaterial)
{
    CustomEnvMapPipeMaterialData* pData = ENVMAPPIPEDATAPTR(pMaterial);
    if (!pData)
        return 0.0f;

    return pData->GetfShininess();
}
