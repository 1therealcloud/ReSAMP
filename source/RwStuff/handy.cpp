#include "handy.h"

#include "../Core/KeyGen.h"
#include "../Core/TimeCycle.h"
#include "../Maths/Vector.h"
#include "../Renderer/2DEffect.h"


#include <string.h>

void CreateDebugFont() {}

void DestroyDebugFont() {}

void FlushObrsPrintfs() {}

void DefinedState()
{
    rw::SetRenderState(rw::TEXTUREADDRESS, rw::Texture::WRAP);
    rw::SetRenderState(rw::ZTESTENABLE, TRUE);
    rw::SetRenderState(rw::ZWRITEENABLE, TRUE);
    rw::SetRenderState(rw::TEXTUREFILTER, rw::Texture::LINEAR);
    rw::SetRenderState(rw::VERTEXALPHA, FALSE);
    rw::SetRenderState(rw::SRCBLEND, rw::BLENDSRCALPHA);
    rw::SetRenderState(rw::DESTBLEND, rw::BLENDINVSRCALPHA);
    rw::SetRenderState(rw::FOGENABLE, FALSE);
    rw::SetRenderState(rw::FOGCOLOR, RWRGBALONG(CTimeCycle::m_CurrentColours.m_nSkyBottomRed, CTimeCycle::m_CurrentColours.m_nSkyBottomGreen,
                                                              CTimeCycle::m_CurrentColours.m_nSkyBottomBlue, 255));

    rw::SetRenderState(rw::CULLMODE, rw::CULLNONE);

    rw::SetRenderState(rw::ALPHATESTFUNC, rw::ALPHAGREATEREQUAL);
    rw::SetRenderState(rw::ALPHATESTREF, 2);
}

void DefinedState2d()
{
    rw::SetRenderState(rw::TEXTUREADDRESS, rw::Texture::WRAP);
    rw::SetRenderState(rw::ZTESTENABLE, FALSE);
    rw::SetRenderState(rw::ZWRITEENABLE, FALSE);
    rw::SetRenderState(rw::TEXTUREFILTER, rw::Texture::LINEAR);
    rw::SetRenderState(rw::VERTEXALPHA, FALSE);
    rw::SetRenderState(rw::SRCBLEND, rw::BLENDSRCALPHA);
    rw::SetRenderState(rw::DESTBLEND, rw::BLENDINVSRCALPHA);
    rw::SetRenderState(rw::FOGENABLE, FALSE);

    rw::SetRenderState(rw::CULLMODE, rw::CULLNONE);

    rw::SetRenderState(rw::ALPHATESTFUNC, rw::ALPHAGREATEREQUAL);
    rw::SetRenderState(rw::ALPHATESTREF, 2);
}

rw::Atomic* GetFirstAtomicCallback(rw::Atomic* pAtomic, void* pData)
{
    *(rw::Atomic**)pData = pAtomic;
    return NULL;
}

rw::Atomic* GetFirstAtomic(rw::Clump* pClump)
{
    rw::Atomic* pAtomic = NULL;

    FORLIST(lnk, pClump->atomics) if (!GetFirstAtomicCallback(rw::Atomic::fromClump(lnk), &pAtomic)) break;
    return pAtomic;
}

rw::Atomic* Get2DEffectAtomicCallback(rw::Atomic* pAtomic, void* pData)
{
    if (RpGeometryGetNum2dEffects(pAtomic->geometry) > 0)
    {
        *(rw::Atomic**)pData = pAtomic;
        return NULL;
    }

    return pAtomic;
}

rw::Atomic* Get2DEffectAtomic(rw::Clump* pClump)
{
    rw::Atomic* pAtomic = NULL;

    FORLIST(lnk, pClump->atomics) if (!Get2DEffectAtomicCallback(rw::Atomic::fromClump(lnk), &pAtomic)) break;
    return pAtomic;
}

rw::Object* GetFirstObjectCallback(rw::Object* pObject, void* pData)
{
    *(rw::Object**)pData = pObject;
    return NULL;
}

rw::Object* GetFirstObject(rw::Frame* pFrame)
{
    rw::Object* pObject = NULL;

    FORLIST(lnk, pFrame->objectList) if (!GetFirstObjectCallback((rw::Object*)rw::ObjectWithFrame::fromFrame(lnk), &pObject)) break;
    return pObject;
}

rw::Frame* GetFirstFrameCallback(rw::Frame* pFrame, void* pData)
{
    *(rw::Frame**)pData = pFrame;
    return NULL;
}

rw::Frame* GetFirstChild(rw::Frame* pFrame)
{
    rw::Frame* pChild = NULL;

    pFrame->forAllChildren(GetFirstFrameCallback, &pChild);
    return pChild;
}

rw::Texture* GetFirstTextureCallback(rw::Texture* pTexture, void* pData)
{
    *(rw::Texture**)pData = pTexture;
    return NULL;
}

rw::Texture* GetFirstTexture(rw::TexDictionary* pTxd)
{
    rw::Texture* pTexture = NULL;

    FORLIST(lnk, pTxd->textures) if (!GetFirstTextureCallback(rw::Texture::fromDict(lnk), &pTexture)) break;
    return pTexture;
}

static bool b_cbsUseLTM = true;

static rw::Atomic* cbsCalcMeanBSphereCenterCB(rw::Atomic* pAtomic, void* data)
{
    CVector* pCenter = (CVector*)data;
    rw::Clump* pClump = pAtomic->clump;
    CVector AtomicCenter;

    if (b_cbsUseLTM)
    {
        rw::V3d::transformPoints(&AtomicCenter, &pAtomic->boundingSphere.center, 1, pClump->getFrame()->getLTM());
    }
    else
    {
        rw::V3d::transformPoints(&AtomicCenter, &pAtomic->boundingSphere.center, 1, (&pClump->getFrame()->matrix));
    }

    *pCenter += AtomicCenter;

    return pAtomic;
}

// Definitions in libGTASA's order (its DWARF's decl_lines, as Android's handy.cpp has them). cl holds this function,
// RpClumpGetBoundingSphere and the three Skin*BonePositions* ones for a later pass, so they come out last, where the
// original has them.
static rw::Atomic* cbsCalcMeanBSphereRadiusCB(rw::Atomic* pAtomic, void* data)
{
    rw::Sphere* TestSphere = (rw::Sphere*)data;
    rw::Clump* pClump = pAtomic->clump;
    rw::Sphere* AtomicSphere = (&pAtomic->boundingSphere);
    CVector AtomicCenter;

    if (b_cbsUseLTM)
    {
        rw::V3d::transformPoints(&AtomicCenter, &pAtomic->boundingSphere.center, 1, pClump->getFrame()->getLTM());
    }
    else
    {
        rw::V3d::transformPoints(&AtomicCenter, &pAtomic->boundingSphere.center, 1, (&pClump->getFrame()->matrix));
    }

    CVector PQ = AtomicCenter - CVector(TestSphere->center);
    const float PQlen = PQ.Magnitude() + AtomicSphere->radius;

    if (TestSphere->radius < PQlen)
    {
        TestSphere->radius = PQlen;
    }

    return pAtomic;
}

rw::Clump* RpClumpGetBoundingSphere(rw::Clump* pClump, rw::Sphere* pSphere, bool bUseLTM)
{
    b_cbsUseLTM = bUseLTM;

    if (pClump == NULL || pSphere == NULL)
        return NULL;

    pSphere->radius = 0.0f;
    pSphere->center = CVector(0.0f, 0.0f, 0.0f);

    float NumAtomics = pClump->countAtomics();
    if (NumAtomics < 1.0f)
        return NULL;

    CVector CenterOfSphere(0.0f, 0.0f, 0.0f);
    FORLIST(lnk, pClump->atomics) if (!cbsCalcMeanBSphereCenterCB(rw::Atomic::fromClump(lnk), &CenterOfSphere)) break;
    CenterOfSphere /= NumAtomics;

    rw::Sphere TestSphere;
    TestSphere.center = CenterOfSphere;
    TestSphere.radius = 0.0f;
    FORLIST(lnk, pClump->atomics) if (!cbsCalcMeanBSphereRadiusCB(rw::Atomic::fromClump(lnk), &TestSphere)) break;

    rw::Matrix matW2L;
    if (b_cbsUseLTM)
        rw::Matrix::invert(&matW2L, pClump->getFrame()->getLTM());
    else
        rw::Matrix::invert(&matW2L, (&pClump->getFrame()->matrix));

    rw::V3d::transformPoints(&TestSphere.center, &TestSphere.center, 1, &matW2L);

    pSphere->radius = TestSphere.radius;
    pSphere->center = TestSphere.center;

    return pClump;
}

// libGTASA DWARF: handy.cpp:433 (was skinAtomicGetHAnimHierarchCB, the label's name)
static rw::Atomic* GetSkinHierarchy(rw::Atomic* pAtomic, void* data)
{
    *(rw::HAnimHierarchy**)data = rw::Skin::getHierarchy(pAtomic);
    return NULL;
}

rw::HAnimHierarchy* GetAnimHierarchyFromSkinClump(rw::Clump* pClump)
{
    rw::HAnimHierarchy* pHierarchy = NULL;

    FORLIST(lnk, pClump->atomics) if (!GetSkinHierarchy(rw::Atomic::fromClump(lnk), &pHierarchy)) break;
    return pHierarchy;
}

// libGTASA DWARF: handy.cpp:462 (was frameGetHAnimHierarchyCB, the label's name)
static rw::Frame* GetChildFrameHierarchy(rw::Frame* pFrame, void* data)
{
    rw::HAnimHierarchy* hierarchy = rw::HAnimHierarchy::get(pFrame);

    if (hierarchy == NULL)
    {
        pFrame->forAllChildren(GetChildFrameHierarchy, data);
    }
    else
    {
        *(rw::HAnimHierarchy**)data = hierarchy;
        pFrame = NULL;
    }

    return pFrame;
}

rw::HAnimHierarchy* GetAnimHierarchyFromFrame(rw::Frame* pFrame)
{
    rw::HAnimHierarchy* pHierarchy = NULL;

    GetChildFrameHierarchy(pFrame, &pHierarchy);

    if (pHierarchy)
    {
        return pHierarchy;
    }

    pFrame->forAllChildren(GetChildFrameHierarchy, &pHierarchy);

    return pHierarchy;
}

rw::HAnimHierarchy* GetAnimHierarchyFromClump(rw::Clump* pClump)
{
    return GetAnimHierarchyFromFrame(pClump->getFrame());
}

static void SkinGetSkinToBoneMatrix(rw::Matrix* target, rw::Skin* pSkin, int32 index)
{
    const rw::Matrix* const SkinToBoneMatrices = ((const rw::Matrix*)pSkin->inverseMatrices);

    *target = SkinToBoneMatrices[index];
}

static void SkinGetBoneToSkinMatrix(rw::Matrix* target, rw::Skin* pSkin, int32 index)
{
    rw::Matrix SkinToBone;

    SkinGetSkinToBoneMatrix(&SkinToBone, pSkin, index);

    rw::Matrix::invert(target, &SkinToBone);
}

struct _boneTranslation
{
    uint32 parent; // 0x0
    rw::V3d offset;    // 0x4
};

static _boneTranslation BoneTranslations[64];

void SkinGetBonePositionsToTable(rw::Clump* pClump, rw::V3d* TransTable)
{
    if (TransTable == NULL)
        return;

    rw::Atomic* pAtomic = GETATOMICFROMCLUMP(pClump);
    rw::Skin* pSkin = GETSKINFROMATOMIC(pAtomic);
    rw::HAnimHierarchy* pHierarchy = GETANIMHIERARCHYFROMSKINCLUMP(pClump);

    uint32 stack[32];
    uint32 nStack = 0;
    int32 parentIndex = 0;

    TransTable[0].x = 0.0f;
    TransTable[0].y = 0.0f;
    TransTable[0].z = 0.0f;

    int32 numBones = pSkin->numBones;

    for (int32 currentIndex = 1; currentIndex < numBones; currentIndex++)
    {
        rw::Matrix currentBoneToSkin;
        rw::Matrix parentSkinToBone;

        SkinGetBoneToSkinMatrix(&currentBoneToSkin, pSkin, currentIndex);
        SkinGetSkinToBoneMatrix(&parentSkinToBone, pSkin, parentIndex);

        rw::V3d::transformPoints(&TransTable[currentIndex], &currentBoneToSkin.pos, 1, &parentSkinToBone);

        uint32 flags = pHierarchy->nodeInfo[currentIndex].flags;

        if (flags & rw::HAnimHierarchy::PUSH)
            stack[++nStack] = parentIndex;

        if (flags & rw::HAnimHierarchy::POP)
            parentIndex = stack[nStack--];
        else
            parentIndex = currentIndex;
    }
}

rw::Atomic* AtomicRemoveAnimFromSkinCB(rw::Atomic* pAtomic, void* data)
{
    rw::Skin* pSkin = rw::Skin::get(pAtomic->geometry);

    if (pSkin)
    {
        rw::HAnimHierarchy* pHierarchy = GETANIMHIERARCHYFROMATOMIC(pAtomic);

        if (pHierarchy)
        {
            if (pHierarchy->interpolator->currentAnim)
                pHierarchy->interpolator->currentAnim->destroy();
            pHierarchy->interpolator->currentAnim = NULL;
        }
    }

    return pAtomic;
}

bool RpAtomicConvertGeometryToTL(rw::Atomic* pAtomic)
{
    rw::Geometry* pGeom = pAtomic->geometry;

    uint32 flags = pGeom->flags;

    if ((flags & rw::Geometry::NATIVE) || !(flags & rw::Geometry::TRISTRIP))
    {
        return false;
    }

    pGeom->lock(rw::Geometry::LOCKALL);

    flags &= ~rw::Geometry::TRISTRIP;
    pGeom->flags = flags;

    pGeom->unlock();

    return true;
}

bool RpAtomicConvertGeometryToTS(rw::Atomic* pAtomic)
{
    rw::Geometry* pGeom = pAtomic->geometry;

    uint32 flags = pGeom->flags;

    if ((flags & rw::Geometry::NATIVE) || (flags & rw::Geometry::TRISTRIP))
    {
        return false;
    }

    pGeom->lock(rw::Geometry::LOCKALL);

    flags |= rw::Geometry::TRISTRIP;
    pGeom->flags = flags;

    pGeom->unlock();

    return true;
}

static rw::Atomic* atomicConvertToTLcb(rw::Atomic* atomic, void* pData)
{
    bool* pretval = (bool*)pData;

    if (!RpAtomicConvertGeometryToTL(atomic))
    {
        *pretval = false;
    }

    return atomic;
}

static rw::Atomic* atomicConvertToTScb(rw::Atomic* atomic, void* pData)
{
    bool* pretval = (bool*)pData;

    if (!RpAtomicConvertGeometryToTS(atomic))
    {
        *pretval = false;
    }

    return atomic;
}

rw::Material* forceLinearFilteringMatTexturesCB(rw::Material* pMaterial, void* data)
{
    rw::Texture* pTexture = pMaterial->texture;

    if (pTexture)
    {
        pTexture->setFilter((rw::Texture::FilterMode)(u_native)data);
    }

    return pMaterial;
}

bool SetFilterModeOnAtomicsTextures(rw::Atomic* pAtomic, rw::Texture::FilterMode filterMode)
{
    rw::Geometry* pGeometry = pAtomic->geometry;

    for (rw::int32 i_ = 0; i_ < pGeometry->matList.numMaterials; i_++) if (!forceLinearFilteringMatTexturesCB(pGeometry->matList.materials[i_], (void*)filterMode)) break;
    return true;
}

rw::Atomic* forceLinearFilteringAtomicsCB(rw::Atomic* pAtomic, void* data)
{
    rw::Geometry* pGeometry = pAtomic->geometry;

    for (rw::int32 i_ = 0; i_ < pGeometry->matList.numMaterials; i_++) if (!forceLinearFilteringMatTexturesCB(pGeometry->matList.materials[i_], data)) break;
    return pAtomic;
}

bool RpGeometryReplaceOldMaterialWithNewMaterial(rw::Geometry* pGeometry, rw::Material* pOldMaterial, rw::Material* pNewMaterial)
{
    rw::Mesh* pMesh = pGeometry->meshHeader->getMeshes();
    // libGTASA's DWARF has retval and the return type bool (lines 1008 and 999); retval bool under a bool return
    // is 19 bytes off (registers)
    bool retval = false;

    const int32 numMeshes = pGeometry->meshHeader->numMeshes;
    for (int32 i = 0; i < numMeshes; i++, pMesh++)
    {
        if (pMesh->material == pOldMaterial)
        {
            const int32 index = pGeometry->matList.findIndex(pMesh->material);

            pMesh->material->destroy();

            pGeometry->matList.materials[index] = pNewMaterial;
            pMesh->material = pNewMaterial;

            pNewMaterial->refCount++;

            retval = true;
        }
    }

    return retval;
}

rw::Texture* RwTexDictionaryFindHashNamedTexture(rw::TexDictionary* pTxd, uint32 hashKey)
{
    FORLIST(lnk, pTxd->textures)
    {
        rw::Texture* result = rw::Texture::fromDict(lnk);

        if (result->name[0] && CKeyGen::GetUppercaseKey(result->name) == hashKey)
        {
            return result;
        }
    }

    return NULL;
}
