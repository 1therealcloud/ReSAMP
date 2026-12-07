#include "TaskSeekEntity.h"

#include "../Collision/ColModel.h"
#include "../Control/Route.h"
#include "../Core/General.h"
#include "../Core/World.h"
#include "../Maths/Maths.h"
#include "../ModelInfo/BaseModelInfo.h"
#include "../ModelInfo/ModelInfo.h"
#include "../ModelInfo/VehicleModelInfo.h"
#include "../Peds/Ped.h"
#include "../Peds/PedGeometryAnalyser.h"
#include "../Peds/PedIntelligence.h"
#include "../Vehicles/Vehicle.h"
#include "TaskAttack.h"
#include "TaskBasic.h"
#include "TaskCar.h"
#include "TaskCollisionResponse.h"
#include "TaskGoTo.h"

void CEntitySeekPosCalculatorXYOffset::ComputeEntitySeekPos(const CPed& ped, const CEntity& entity, CVector& vSeekPos) const
{
    CVector vTarget;
    vTarget.FromAdd(entity.GetPosition(), m_vOffset);

    CPedGeometryAnalyser::ComputeClearTarget(ped, vTarget, vSeekPos);
}

// vDir's components are set one by one: built with the constructor, cl loads cos before m_fRadius for y
void CEntitySeekPosCalculatorRadiusAngleOffset::ComputeEntitySeekPos(const CPed& ped, const CEntity& entity, CVector& vSeekPos) const
{
    const CVector& vForward = entity.GetForward();
    float fEntityHeading = CGeneral::GetRadianAngleBetweenPoints(vForward.x, vForward.y, 0.0f, 0.0f);
    fEntityHeading = CGeneral::LimitRadianAngle(fEntityHeading);
    float fTargetHeading = fEntityHeading + m_fAngle;
    fTargetHeading = CGeneral::LimitRadianAngle(fTargetHeading);

    CVector vDir;
    vDir.x = -CMaths::Sin(fTargetHeading);
    vDir.y = CMaths::Cos(fTargetHeading);
    vDir.z = 0.0f;
    vDir *= m_fRadius;

    CVector vTarget;
    vTarget.FromAdd(entity.GetPosition(), vDir);

    CPedGeometryAnalyser::ComputeClearTarget(ped, vTarget, vSeekPos);
}

void CEntitySeekPosCalculatorDriving::ComputeEntitySeekPos(const CPed& ped, const CEntity& entity, CVector& vSeekPos) const
{
    CPedGeometryAnalyser::ComputeClearTarget(ped, entity.GetPosition(), vSeekPos);
}

void CEntitySeekPosCalculatorVehicleId::ComputeEntitySeekPos(const CPed& ped, const CEntity& entity, CVector& vSeekPos) const
{
    CVector pos = entity.GetPosition();
    CVector forward = entity.GetForward();
    CVector right = entity.GetRight();

    CColModel* colModel = &CModelInfo::GetColModel(entity.GetModelIndex());
    CVector bBoxMin = colModel->GetBoundBoxMin();
    CVector bBoxMax = colModel->GetBoundBoxMax();

    // m_posId 0 to 2: beside the left side, at its front, middle and back; 3 to 5: the same beside the right side
    CVector vTarget;
    if (m_posId < 3)
    {
        vTarget.FromAdd(pos, right * (bBoxMin.x - 0.5f));

        if (m_posId == 0)
            vTarget.FromAdd(forward * (bBoxMax.y * 0.5f), vTarget);
        else if (m_posId == 2)
            vTarget.FromAdd(forward * (bBoxMin.y * 0.5f), vTarget);
    }
    else
    {
        vTarget.FromAdd(pos, right * (bBoxMax.x + 0.5f));

        if (m_posId == 3)
            vTarget.FromAdd(forward * (bBoxMax.y * 0.5f), vTarget);
        else if (m_posId == 5)
            vTarget.FromAdd(forward * (bBoxMin.y * 0.5f), vTarget);
    }

    vSeekPos = vTarget;
}

void CEntitySeekPosCalculatorEntitySurface::ComputeEntitySeekPos(const CPed& ped, const CEntity& entity, CVector& vSeekPos) const
{
    CPedGeometryAnalyser::ComputeClosestSurfacePoint(ped, (CEntity&)entity, vSeekPos);
}

void CEntitySeekPosCalculatorFixedPos::ComputeEntitySeekPos(const CPed& ped, const CEntity& entity, CVector& vSeekPos) const
{
    CPedGeometryAnalyser::ComputeClearTarget(ped, m_vecPos, vSeekPos);
}


