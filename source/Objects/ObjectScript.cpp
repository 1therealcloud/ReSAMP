#include "Object.h"
#include "../Core/World.h"
#include "../ModelInfo/ModelInfo.h"
#include "../Maths/Maths.h"

// sa-mp's CObject ctor: COMMAND_CREATE_OBJECT, a non zero draw distance as the model's lod distance
CObject *CObject::CreateScriptObject(int iModel, const CVector &vecPos, const CVector &vecRot, float fDrawDistance)
{
    // COMMAND_CREATE_OBJECT
    CBaseModelInfo *pModel = CModelInfo::GetModelInfo(iModel);
    pModel->SetAlpha(255);
    // as sa-mp, a non zero draw distance becomes the object model's lod distance
    uint8 modelType = pModel->GetModelType();
    if (fDrawDistance != 0.0f && (modelType == MI_TYPE_ATOMIC || modelType == MI_TYPE_TIME || modelType == MI_TYPE_LOD))
        pModel->SetLodDistance(fDrawDistance);
    CObject *pObject = CObject::Create(iModel, false);
    if (!pObject)
        return nullptr;
    pObject->ObjectCreatedBy = MISSION_OBJECT;
    pObject->SetPosition(vecPos);
    pObject->SetOrientation(DEGTORAD(vecRot.x), DEGTORAD(vecRot.y), DEGTORAD(vecRot.z));
    pObject->UpdateRwMatrix();
    pObject->UpdateRwFrame();
    // sa-mp's SetBackendHighFlag, bit 31 of the entity flags
    pObject->m_nFlags.bTunnelTransition = true;
    if (pModel->AsLodAtomicModelInfoPtr())
        pObject->SetupBigBuilding();
    CWorld::Add(pObject);
    return pObject;
}

// sa-mp's CObject dtor
void CObject::DestroyScriptObject(CObject *pObject)
{
    // COMMAND_DELETE_OBJECT
    if (pObject->m_pAttachToEntity)
        pObject->DettachEntityFromEntity(0.0f, 0.0f, 0.0f, false);
    CWorld::Remove(pObject);
    CWorld::RemoveReferencesToDeletedObject(pObject);
    delete pObject;
}

// as sa-mp's CEntity::ApplyMatrix
void CObject::ApplyScriptMatrix(const CMatrix &mat)
{
    CWorld::Remove(this);
    SetMatrix(mat);
    UpdateRwMatrix();
    UpdateRwFrame();
    CWorld::Add(this);
}

void CObject::PlaceAt(const CVector &vecPos, const CVector &vecRot)
{
    // as COMMAND_SET_OBJECT_COORDINATES / COMMAND_SET_OBJECT_ROTATION, rotation in degrees
    CWorld::Remove(this);
    SetPosition(vecPos);
    SetOrientation(DEGTORAD(vecRot.x), DEGTORAD(vecRot.y), DEGTORAD(vecRot.z));
    UpdateRwMatrix();
    UpdateRwFrame();
    CWorld::Add(this);
}
