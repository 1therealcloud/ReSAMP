#include "CustomBuildingPipeline.h"

#include "../../RwStuff/PipelinePlugin.h"
#include "CustomCarEnvMapPipeline.h"
#include "CustomPipelinesCommon.h"

#include <rpmatfx.h>

// The DirectX 9.0b SDK's d3d9.h (#3339's way to deps), as CustomBuildingDNPipeline.cpp reads it; the original's file has
// none of its IIDs (no <initguid.h>)
#include "d3d9.h"

RxPipeline* CCustomBuildingPipeline::ObjPipeline;

// 0x5D7360 and 0x5D7370, filed under CustomBuildingDNPipeline.cpp's chunk: cl emits a function that calls one defined
// further down after it, so CreatePipe, CustomPipeMaterialSetup and CustomPipeAtomicSetup come out last and these two
// first, right before DestroyPipe
CCustomBuildingPipeline::CCustomBuildingPipeline() {}

CCustomBuildingPipeline::~CCustomBuildingPipeline() {}

RwBool CCustomBuildingPipeline::CreatePipe()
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
        RxPipelineDestroy(ObjPipeline);
        ObjPipeline = NULL;
    }
}

RpMaterial* CCustomBuildingPipeline::CustomPipeMaterialSetup(RpMaterial* pMaterial, void* __unused__)
{
    CBMATFX_SET_PASS_CFG(pMaterial, 0);

    const RpMatFXMaterialFlags effects = RpMatFXMaterialGetEffects(pMaterial);
    if (effects == rpMATFXEFFECTENVMAP)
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

RpAtomic* CCustomBuildingPipeline::CustomPipeAtomicSetup(RpAtomic* pAtomic)
{
    RpGeometry* pGeometry = RpAtomicGetGeometry(pAtomic);

    RpGeometryForAllMaterials(pGeometry, CustomPipeMaterialSetup, NULL);
    pAtomic->pipeline = ObjPipeline;
    SetPipelineID(pAtomic, CUSTOM_BUILDING_PIPE_ID);

    return pAtomic;
}

// 0x5D77A0: the all-in-one node's reinstance callback. Not in Android's source, so its name is invented
// real name unknown: named from what it is: the all-in-one node's reinstance callback (was sub_5d77a0)
static RwBool CustomPipeReinstanceCB(void* object, RwResEntry* resEntry, RxD3D9AllInOneInstanceCallBack instanceCallback)
{
    if (instanceCallback && !instanceCallback(object, (RxD3D9ResEntryHeader*)(resEntry + 1), TRUE))
        return FALSE;

    return TRUE;
}

// PC's D3D9 render callback: Android's is OpenGL's, so only the name and signature carry over and the body is the asm's
void CCustomBuildingPipeline::CustomPipeRenderCB(RwResEntry* repEntry, void* object, RwUInt8 type, RwUInt32 flags)
{
    RxD3D9ResEntryHeader* resEntryHeader;
    RxD3D9InstanceData* instancedData;
    RwInt32 numMeshes;
    RwBool noLighting;
    RwUInt32 lighting = FALSE;

    // The SDK's own render callbacks start with this copy (nodeD3D9AtomicAllInOne.c), and the original's frame shows it
    // (#687): passing object straight on gives C2 the same frame list and lifetimes (frame log) but leaves object's
    // argument slot to itself, so the mesh loop's temporaries need a slot of their own (sub esp, 8 for push ecx)
    RpAtomic* atomic = (RpAtomic*)object;
    _rwD3D9EnableClippingIfNeeded(atomic, type);

    RwD3D9GetRenderState(D3DRS_LIGHTING, &lighting);
    if (!lighting && !(flags & rxGEOMETRY_PRELIT))
    {
        noLighting = TRUE;

        RwD3D9SetTexture(NULL, 0);
        RwD3D9SetRenderState(D3DRS_TEXTUREFACTOR, 0xFF000000);
        RwD3D9SetTextureStageState(0, D3DTSS_COLOROP, D3DTOP_SELECTARG2);
        RwD3D9SetTextureStageState(0, D3DTSS_COLORARG2, D3DTA_TFACTOR);
        RwD3D9SetTextureStageState(0, D3DTSS_ALPHAOP, D3DTOP_SELECTARG2);
        RwD3D9SetTextureStageState(0, D3DTSS_ALPHAARG2, D3DTA_TFACTOR);
    }
    else
    {
        noLighting = FALSE;
    }

    resEntryHeader = (RxD3D9ResEntryHeader*)(repEntry + 1);
    instancedData = (RxD3D9InstanceData*)(resEntryHeader + 1);

    if (resEntryHeader->indexBuffer != NULL)
        RwD3D9SetIndices(resEntryHeader->indexBuffer);

    _rwD3D9SetStreams(resEntryHeader->vertexStream, resEntryHeader->useOffsets);

    RwD3D9SetVertexDeclaration(resEntryHeader->vertexDeclaration);

    numMeshes = resEntryHeader->numMeshes;
    while (numMeshes-- > 0)
    {
        RpMaterial* material = instancedData->material;
        CustomEnvMapPipeMaterialData* pData = ENVMAPPIPEDATAPTR(material);
        // Android's pass mask and bool (#687, as CustomBuildingDNPipeline.cpp's #800): the bool's test of bit 0 is cl's
        // byte load and `and bl, 1`
        const uint32 matPassMask = CBMATFX_GET_PASS_CFG(material);
        const bool envMap = matPassMask & CBMATFX_ENVMAP_PASS_BIT;

        RwD3D9SetTextureStageState(1, D3DTSS_COLOROP, D3DTOP_DISABLE);
        RwD3D9SetTextureStageState(2, D3DTSS_COLOROP, D3DTOP_DISABLE);

        if (envMap)
        {
            // 0xC02C70: a texture transform for the environment map's stage, which nothing else reads. A function
            // static, as the car pipeline's matrices and the DN pipeline's envMatrixDN are, but here only by their
            // analogy: libGTASA's MBR pipeline and Android's text have no such matrix, and a file-scope definition
            // ahead of ObjPipeline gives the same layout (cl 8-aligns the 64-byte array in the file's .bss, c02c70)
            // real name unknown: named from its use in CCustomBuildingPipeline::CustomPipeRenderCB, after the car pipeline's matrix (was unk_c02c70)
            static RwReal envMatrixBuilding[4][4];

            RwRenderStateSet(rwRENDERSTATETEXTUREADDRESS, (void*)rwTEXTUREADDRESSWRAP);

            envMatrixBuilding[0][0] = pData->GetfEnvScaleX();
            envMatrixBuilding[1][1] = pData->GetfEnvScaleY();
            envMatrixBuilding[2][2] = envMatrixBuilding[3][3] = 1.0f;

            RwD3D9SetTexture(pData->pEnvTexture, 1);

            // a literal (through the #define): the exe's one 254.0f is __real@437e0000 (86be90), which
            // CustomCarEnvMapPipeline.cpp's and CustomRoadsignMgr.cpp's literals read too, so it isn't a constant of
            // this file (was the invented SHININESS_SCALE)
            int32 shininess = pData->GetfShininess() * ENVMAP_SHININESS_SCALE;
            if (shininess > 255)
                shininess = 255;

            RwD3D9SetRenderState(D3DRS_TEXTUREFACTOR, D3DCOLOR_ARGB(0xFF, (RwUInt8)shininess, (RwUInt8)shininess, (RwUInt8)shininess));
            RwD3D9SetTextureStageState(1, D3DTSS_COLOROP, D3DTOP_MULTIPLYADD);
            RwD3D9SetTextureStageState(1, D3DTSS_COLORARG0, D3DTA_CURRENT);
            RwD3D9SetTextureStageState(1, D3DTSS_COLORARG1, D3DTA_TEXTURE);
            RwD3D9SetTextureStageState(1, D3DTSS_COLORARG2, D3DTA_TFACTOR);
            RwD3D9SetTextureStageState(1, D3DTSS_ALPHAOP, D3DTOP_SELECTARG2);
            RwD3D9SetTextureStageState(1, D3DTSS_ALPHAARG1, D3DTA_TEXTURE);
            RwD3D9SetTextureStageState(1, D3DTSS_ALPHAARG2, D3DTA_CURRENT);
            RwD3D9SetTextureStageState(1, D3DTSS_TEXCOORDINDEX, D3DTSS_TCI_CAMERASPACENORMAL | 1);
            RwD3D9SetTextureStageState(1, D3DTSS_TEXTURETRANSFORMFLAGS, D3DTTFF_DISABLE);
            RwD3D9SetTextureStageState(2, D3DTSS_COLOROP, D3DTOP_DISABLE);
        }

        if (instancedData->vertexAlpha || instancedData->material->color.alpha != 0xFF)
            _rwD3D9RenderStateVertexAlphaEnable(TRUE);
        else
            _rwD3D9RenderStateVertexAlphaEnable(FALSE);

        if (!noLighting)
        {
            if (lighting)
                RwD3D9SetSurfaceProperties(&instancedData->material->surfaceProps, &instancedData->material->color, flags);

            D3D9RenderPreLit(resEntryHeader, instancedData, flags, instancedData->material->texture);
        }
        else
        {
            D3D9RenderNotLit(resEntryHeader, instancedData);
        }

        instancedData++;
    }

    RwD3D9SetTextureStageState(1, D3DTSS_COLOROP, D3DTOP_DISABLE);
    RwD3D9SetTextureStageState(1, D3DTSS_ALPHAOP, D3DTOP_DISABLE);
    RwD3D9SetTextureStageState(1, D3DTSS_TEXCOORDINDEX, 1);
    RwD3D9SetTextureStageState(1, D3DTSS_TEXTURETRANSFORMFLAGS, D3DTTFF_DISABLE);
}

RxPipeline* CCustomBuildingPipeline::CreateCustomObjPipe()
{
    RxPipeline* pipe = RxPipelineCreate();
    RxNodeDefinition* nodedef = RxNodeDefinitionGetD3D9AtomicAllInOne();

    if (pipe)
    {
        RxLockedPipe* lpipe = RxPipelineLock(pipe);
        if (lpipe && RxLockedPipeAddFragment(lpipe, NULL, nodedef, NULL) && RxLockedPipeUnlock(lpipe))
        {
            RxPipelineNode* allinone = RxPipelineFindNodeByName(pipe, nodedef->name, NULL, NULL);

            RxD3D9AllInOneSetInstanceCallBack(allinone, RxD3D9AllInOneGetInstanceCallBack(allinone));
            RxD3D9AllInOneSetReinstanceCallBack(allinone, CustomPipeReinstanceCB);
            RxD3D9AllInOneSetRenderCallBack(allinone, CustomPipeRenderCB);

            pipe->pluginId = CUSTOM_BUILDING_PIPE_ID;
            pipe->pluginData = CUSTOM_BUILDING_PIPE_ID;

            return pipe;
        }

        RxPipelineDestroy(pipe);
    }

    return NULL;
}

// the material's MatFX environment map texture (its second pass's). cl gives the out-of-line copy (0x5D7B40) its argument
// in eax
static RwTexture* GetFXMatEnvTexture(RpMaterial* pMaterial)
{
    if (!pMaterial)
        return NULL;

    rpMatFXMaterialData* pMaterialData = *MATFXMATERIALGETDATA(pMaterial);

    RwTexture* envTexture = pMaterialData->data[rpSECONDPASS].data.envMap.texture;
    return envTexture;
}

void CCustomBuildingPipeline::SetFxEnvTexture(RpMaterial* pMaterial, RwTexture* fxTexture)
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

    RwTexture* pTexture = pData->pEnvTexture;
    if (pTexture)
    {
        RwTextureSetAddressing(pTexture, rwTEXTUREADDRESSWRAP);
        RwTextureSetFilterMode(pTexture, rwFILTERLINEAR);
    }
}

RwTexture* CCustomBuildingPipeline::GetFxEnvTexture(RpMaterial* pMaterial)
{
    CustomEnvMapPipeMaterialData* pData = ENVMAPPIPEDATAPTR(pMaterial);
    if (!pData)
        return NULL;

    return pData->pEnvTexture;
}

void CCustomBuildingPipeline::SetFxEnvScale(RpMaterial* pMaterial, float envScaleX, float envScaleY)
{
    CustomEnvMapPipeMaterialData* pData = CCustomCarEnvMapPipeline::DuplicateCustomEnvMapPipeMaterialData(ENVMAPPIPEDATAPTRPTR(pMaterial));
    if (!pData)
        return;

    pData->SetfEnvScaleX(envScaleX);
    pData->SetfEnvScaleY(envScaleY);
}

float CCustomBuildingPipeline::GetFxEnvScaleX(RpMaterial* pMaterial)
{
    CustomEnvMapPipeMaterialData* pData = ENVMAPPIPEDATAPTR(pMaterial);
    if (!pData)
        return 0.0f;

    return pData->GetfEnvScaleX();
}

float CCustomBuildingPipeline::GetFxEnvScaleY(RpMaterial* pMaterial)
{
    CustomEnvMapPipeMaterialData* pData = ENVMAPPIPEDATAPTR(pMaterial);
    if (!pData)
        return 0.0f;

    return pData->GetfEnvScaleY();
}

void CCustomBuildingPipeline::SetFxEnvTransScl(RpMaterial* pMaterial, float envTransX, float envTransY)
{
    CustomEnvMapPipeMaterialData* pData = CCustomCarEnvMapPipeline::DuplicateCustomEnvMapPipeMaterialData(ENVMAPPIPEDATAPTRPTR(pMaterial));
    if (!pData)
        return;

    pData->SetfEnvTransSclX(envTransX);
    pData->SetfEnvTransSclY(envTransY);
}

float CCustomBuildingPipeline::GetFxEnvTransSclX(RpMaterial* pMaterial)
{
    CustomEnvMapPipeMaterialData* pData = ENVMAPPIPEDATAPTR(pMaterial);
    if (!pData)
        return 0.0f;

    return pData->GetfEnvTransSclX();
}

float CCustomBuildingPipeline::GetFxEnvTransSclY(RpMaterial* pMaterial)
{
    CustomEnvMapPipeMaterialData* pData = ENVMAPPIPEDATAPTR(pMaterial);
    if (!pData)
        return 0.0f;

    return pData->GetfEnvTransSclY();
}

void CCustomBuildingPipeline::SetFxEnvShininess(RpMaterial* pMaterial, float envShininess)
{
    CustomEnvMapPipeMaterialData* pData = CCustomCarEnvMapPipeline::DuplicateCustomEnvMapPipeMaterialData(ENVMAPPIPEDATAPTRPTR(pMaterial));
    if (pData)
        pData->SetfShininess(envShininess);
}

float CCustomBuildingPipeline::GetFxEnvShininess(RpMaterial* pMaterial)
{
    CustomEnvMapPipeMaterialData* pData = ENVMAPPIPEDATAPTR(pMaterial);
    if (!pData)
        return 0.0f;

    return pData->GetfShininess();
}
