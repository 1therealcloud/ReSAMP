#include "HandObject.h"

#include "../Animation/AnimManagerData.h"
#include "../Animation/RpAnimBlend.h"
#include "../ModelInfo/BaseModelInfo.h"
#include "../ModelInfo/ModelInfo.h"
#include "../Peds/Ped.h"
#include "../RwStuff/TxdStore.h"
#include "../RwStuff/handy.h"
#include "../Vehicles/handlingMgr.h"


CHandObject::CHandObject(int32 modelId, CPed* pPed, bool bLeft)
{
    rw::Clump* pClump = (rw::Clump*)pPed->GetRwObject();

    rw::HAnimHierarchy* pHierarchy = GetAnimHierarchyFromSkinClump(pClump);

    m_pOwner = pPed;
    pPed->UpdateRpHAnim();

    if (bLeft)
        m_boneIndex = pHierarchy->getIndex(BONETAG_L_FOREARM);
    else
        m_boneIndex = pHierarchy->getIndex(BONETAG_R_FOREARM);

    SetModelIndex(modelId);

    RpAnimBlendClumpInit((rw::Clump*)m_pRwObject);

    rw::TexDictionary* pTxd = CTxdStore::GetTxd(CModelInfo::GetModelInfo(pPed->GetModelIndex())->GetTexDictionary());
    m_pTexture = RwTexDictionaryFindHashNamedTexture(pTxd, CModelInfo::GetModelInfo(pPed->GetModelIndex())->GetHashKey());
    if (m_pTexture == NULL)
        m_pTexture = GetFirstTexture(pTxd);

    SetStatus(STATUS_SIMPLE);
    SetUsesCollision(false);
    m_nFlags.bStreamingDontDelete = true;
    m_nFlags.bLightObject = true;
    ObjectCreatedBy = GAME_OBJECT;
    SetIsStatic(false);

    CModelInfo::GetModelInfo(modelId)->SetAlpha(255);

    m_firstFrame = true;
}

void CHandObject::ProcessControl()
{
    rw::HAnimHierarchy* pHierarchy = GetAnimHierarchyFromSkinClump((rw::Clump*)m_pOwner->GetRwObject());

    rw::Matrix* pMatrix = &pHierarchy->matrices[m_boneIndex];
    GetMatrix() = pMatrix;

    SetIsInSafePosition(true);
    RemoveAndAdd();
}

void CHandObject::PreRender()
{
    rw::Clump* pClump = (rw::Clump*)m_pOwner->GetRwObject();
    rw::HAnimHierarchy* pHierarchy = GetAnimHierarchyFromSkinClump(pClump);

    m_pOwner->UpdateRpHAnim();
    m_pOwner->m_nFlags.bDontUpdateHierarchy = true;

    rw::Matrix* pMatrix = &pHierarchy->matrices[m_boneIndex];
    GetMatrix() = pMatrix;

    int32 index = m_boneIndex + 1;
    pMatrix++;

    if (m_firstFrame)
    {
        m_firstFrame = false;
    }
    else
    {
        int32 stackDepth = 0;
        do
        {
            rw::V3d zeroScale = {0.0f, 0.0f, 0.0f};
            pMatrix->at = zeroScale;
            pMatrix->up = zeroScale;
            pMatrix->right = zeroScale;

            if (pHierarchy->nodeInfo[index].flags & rw::HAnimHierarchy::PUSH)
                stackDepth++;
            else if (pHierarchy->nodeInfo[index].flags & rw::HAnimHierarchy::POP)
                stackDepth--;

            index++;
            pMatrix++;
        }
        while (stackDepth >= 0);
    }

    m_lightingFromCollision = m_pOwner->m_lightingFromCollision;

    UpdateRwMatrix();
    UpdateRwFrame();
    UpdateRpHAnim();
}

void CHandObject::Render()
{
    rw::Atomic* pAtomic = GetFirstAtomic((rw::Clump*)m_pRwObject);
    rw::Geometry* pGeometry = pAtomic->geometry;
    rw::Material* pMaterial = pGeometry->matList.materials[0];

    pMaterial->setTexture(m_pTexture);

    CObject::Render();
}
