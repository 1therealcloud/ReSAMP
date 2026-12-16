#pragma once

#define ENTITY_SIDE_FRONT 0
#define ENTITY_SIDE_LEFT 1
#define ENTITY_SIDE_BACK 2
#define ENTITY_SIDE_RIGHT 3

class CColSphere;
class CEntity;
class CPed;
class CPhysical;
class CPointRoute;
class CVector;

class CPedGeometryAnalyser
{
public:
    static bool CanPedTargetPoint(const CPed& ped, const CVector& vTarget, const bool bUseDirectionTest);
    static bool CanPedTargetPed(CPed& targetter, CPed& targettee, const bool bUseDirectionTest);
    static const float ms_fInAirOffset;
    static const float ms_fTargetRange;
    static const float ms_fClearTargetSearchDistance;
    static float ms_fPedNominalRadius;
    CPedGeometryAnalyser();
    ~CPedGeometryAnalyser();
    static int ComputePedHitSide(const CPed& ped, const CPhysical& physical);
    static int ComputePedHitSide(const CPed& ped, const CVector& vHitVel);
    static int ComputeEntityHitSide(const CPed& ped, CEntity& entity);
    static int ComputeEntityHitSide(const CVector& vPos, CEntity& entity);
    static int ComputeEntityHitSide(const CVector& vPos, const CVector* segmentplane_normals, const float* segmentplane_ds);
    static void ComputeEntityDirs(const CEntity& entity, CVector* dirs);
    static void ComputeEntityBoundingBoxCentre(const float fHeight, CEntity& entity, CVector& vCentre);
    static void ComputeEntityBoundingBoxCorners(const float fHeight, CEntity& entity, CVector* corners);
    static void ComputeEntityBoundingBoxPlanes(const float fHeight, CEntity& entity, CVector* out_normals, float* out_ds);
    static void ComputeEntityBoundingBoxSegmentPlanes(const float fHeight, CEntity& entity, CVector* normals, float* ds);
    static void ComputeEntityBoundingSphere(const CPed& ped, CEntity& entity, CColSphere& sphere);
    static int ComputeRouteRoundEntityBoundingBox(const CPed& ped, CEntity& entity, const CVector& vTargetPos, CPointRoute& route, int iForceDirection);
    static int ComputeRouteRoundEntityBoundingBox(const CPed& ped, const CVector& vStartPos, CEntity& entity, const CVector& vTargetPos, CPointRoute& route, int iForceDirection);
    static bool ComputeClosestSurfacePoint(const CPed& ped, CEntity& entity, CVector& vClosestPoint);
    static bool ComputeClosestSurfacePoint(const CVector& pos, CEntity& entity, CVector& vClosestPoint);
    static bool ComputeClosestSurfacePoint(const CVector& pos, const CVector* corners, CVector& vClosestPoint);
    static bool GetIsLineOfSightClear(const CPed& ped, const CVector& vTarget, CEntity& entity, float& fIntersectionLength);
    static bool GetIsLineOfSightClear(const CVector& vStart, const CVector& vTarget, CEntity& entity);
    static int ComputePedShotSide(const CPed& ped, const CVector& ShotOrigin);
    static bool IsInAir(const CPed& ped);
    static bool LiesInsideBoundingBox(const CPed& ped, const CVector& vPos, CEntity& entity);
    static bool IsEntityBlockingTarget(CEntity* pEntity, const CVector& pos, float radius);
    // ComputeEntityBoundingBoxCorners' corners, in order
    enum
    {
        FRONT_LEFT,
        REAR_LEFT,
        REAR_RIGHT,
        FRONT_RIGHT,
    };

private:
    static void ComputeEntityBoundingBoxCentreUncachedAll(float fHeight, CEntity& entity, CVector& vCentre);
    static void ComputeEntityBoundingBoxCentreUncached(const float fHeight, const CVector* corners, CVector& vCentre);
    static bool ComputeEntityBoundingBoxCornersUncached(const float fHeight, CEntity& entity, CVector* corners);
    static void ComputeEntityBoundingBoxPlanesUncachedAll(const float fHeight, CEntity& entity, CVector* out_normals, float* out_ds);
    static void ComputeEntityBoundingBoxPlanesUncached(const float fHeight, const CVector* in_corners, CVector* out_normals, float* out_ds);
    static void ComputeEntityBoundingBoxSegmentPlanesUncachedAll(const float fHeight, CEntity& entity, CVector* normals, float* ds);
    static void ComputeEntityBoundingBoxSegmentPlanesUncached(const CVector* in_corners, CVector& in_center, CVector* normals, float* ds);
};
