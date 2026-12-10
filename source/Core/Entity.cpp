// CustomBuildingDNPipeline.h (nvc, nvcClump) and the two inlines that call them come first: the original's layout
// places them. Their copies (5327c0, 5327d0) are the original's first two, ahead of Entity.h's (Placeable.h's
// HasFullTransform)
#include "../Pipes/MBR/CustomBuildingDNPipeline.h"

// PC-only, with no name anywhere: this file's first two copies (5327c0, 5327d0) are bare jumps to nvc and nvcClump,
// so the original called those through inlines taking the same arguments
// The inlines are written from their copies; their real names, owner, header and which calls went through them
// aren't known (was FAKEMATCH #2870; accepted as class ST under the naming rule and ruling 1, maintainer 2026-11-20 on
// #3296)
// real name unknown: named from what it does: an invented inline that calls nvc (was sub_5327C0)
inline void UpdateAtomicDNColours(rw::Atomic* pAtomic, rw::bool32 bForce)
{
    nvc(pAtomic, bForce);
}

// real name unknown: named from what it does: an invented inline that calls nvcClump (was sub_5327D0)
inline void UpdateClumpDNColours(rw::Clump* pClump, rw::bool32 bForce)
{
    nvcClump(pClump, bForce);
}

// Placeable.h and Rect.h ahead of Entity.h: the original's layout places them. Its copy run has Placeable.h's
// HasFullTransform (5327e0), then CRect::Add (5327f0), then ColModel.h's GetBoundOffset (532850), which Entity.h brings
#include "../Animation/AnimBlendAssociation.h"
#include "../Animation/RpAnimBlend.h"
#include "../Buildings/Building.h"
#include "../Collision/ColModel.h"
#include "../Control/entryexits.h"
#include "../Control/pickups.h"
#include "../Control/trafficlights.h"
#include "../Effects/fx.h"
#include "../Maths/Rect.h"
#include "../ModelInfo/AtomicModelInfo.h"
#include "../ModelInfo/ClumpModelInfo.h"
#include "../ModelInfo/ModelInfo.h"
#include "../Objects/Object.h"
#include "../Peds/Ped.h"
#include "../Pipes/CustomBuildingRenderer.h"
#include "../Renderer/2DEffect.h"
#include "../Renderer/Coronas.h"
#include "../Renderer/CustomRoadsignMgr.h"
#include "../Renderer/RtShadows.h"
#include "../Renderer/Shadows.h"
#include "../Renderer/Streaming.h"
#include "../Renderer/fluff.h"
#include "../Renderer/glass.h"
#include "../Renderer/pointlights.h"
#include "../Renderer/specialfx.h"
#include "../Renderer/weather.h"
#include "../Renderer/windmodifiers.h"
#include "../RwStuff/handy.h"
#include "../Vehicles/Vehicle.h"
#include "../Vehicles/WaterLevel.h"
#include "Camera.h"
#include "Clock.h"
#include "Dummy.h"
#include "Entity.h"
#include "General.h"
#include "ModelIds.h"
#include "ModelIndices.h"
#include "Physical.h"
#include "Placeable.h"
#include "PtrList.h"
#include "TimeCycle.h"
#include "Timer.h"
#include "World.h"
#include <float.h>

// RenderWare's UV animation and MatFX plugins

uint32 CEntity::ms_nBoundsGeneration = 1;

CEntity::CEntity()
{
    m_nBoundCacheGen = 0;
    SetType(ENTITY_TYPE_NOTHING);
    m_info.nStatus = STATUS_ABANDONED;
    m_nFlags.bUsesCollision = false;
    m_nFlags.bCollisionProcessed = false;
    m_nFlags.bIsStatic = false;
    m_nFlags.bHasContacted = false;
    m_nFlags.bIsStuck = false;
    m_nFlags.bIsInSafePosition = false;
    m_nFlags.bWasPostponed = false;
    m_nFlags.bIsVisible = true;
    m_nFlags.bIsBIGBuilding = false;
    m_nFlags.bRenderDamaged = false;
    m_nFlags.bStreamingDontDelete = false;
    m_nFlags.bRemoveFromWorld = false;
    m_nFlags.bHasHitWall = false;
    m_nFlags.bImBeingRendered = false;
    m_nFlags.bDrawLast = false;
    m_nFlags.bDistanceFade = false;
    m_nFlags.bDontCastShadowsOn = false;
    m_nFlags.bOffscreen = false;
    m_nFlags.bIsStaticWaitingForCollision = false;
    m_nFlags.bDontStream = false;
    m_nFlags.bUnderwater = false;
    m_nFlags.bHasPreRenderEffects = false;
    m_nFlags.bIsTempBuilding = false;
    m_nFlags.bDontUpdateHierarchy = false;
    m_nFlags.bHasRoadsignText = false;
    m_nFlags.bDisplayedSuperLowLOD = false;
    m_nFlags.bIsProcObject = false;
    m_nFlags.bBackfaceCulled = true;
    m_nFlags.bLightObject = false;
    m_nFlags.bUnimportantStream = false;
    m_nFlags.bTunnel = false;
    m_nFlags.bTunnelTransition = false;

    m_nScanCode = 0;
    m_nModelIndex = -1;
    m_pRwObject = NULL;
    m_areaCode = 0;
    m_iplIndex = 0;
    RandomSeed = CGeneral::GetRandomNumber();
    pReferences = NULL;
    m_pLastRenderedLink = NULL;
    numLodChildren = 0;
    numLodChildrenRendered = 0;
    m_pLod = NULL;
}

CEntity::~CEntity()
{
    if (m_pLod)
        m_pLod->RemoveLodChild();
    DeleteRwObject();
    ResolveReferences();
}

void CEntity::SetModelIndex(uint32 index)
{
    SetModelIndexNoCreate(index);
    CreateRwObject();
}

void CEntity::SetModelIndexNoCreate(uint32 index)
{
    CBaseModelInfo* pModelInfo = CModelInfo::GetModelInfo(index);

    m_nModelIndex = index;

    m_nFlags.bHasPreRenderEffects = HasPreRenderEffects();

    if (pModelInfo->GetDrawLast())
        m_nFlags.bDrawLast = true;

    if (!pModelInfo->GetIsBackFaceCulled())
        m_nFlags.bBackfaceCulled = false;
}

float WindTabel[16] = {1.0f, 0.5f, 0.2f, 0.7f, 0.4f, 1.0f, 0.5f, 0.3f, 0.2f, 0.1f, 0.7f, 0.6f, 0.3f, 1.0f, 0.5f, 0.2f};

float BannerWindTabel[32] = {0.0f,  0.3f,  0.6f,  0.85f, 0.99f, 0.97f, 0.65f, 0.15f, -0.1f, 0.0f,  0.35f, 0.57f, 0.55f, 0.35f, 0.45f,  0.67f,
                             0.73f, 0.45f, 0.25f, 0.35f, 0.35f, 0.11f, 0.13f, 0.21f, 0.28f, 0.28f, 0.22f, 0.1f,  0.0f,  -0.1f, -0.17f, -0.12f};

// in the reverse of the original's .bss order, as the precompiled header lays out the last defined first
int32 numBBfailed;
int32 gBuildings;

// Maths.h's RADTODEG: libGTASA's rows 352:79 and 354:51 put both operations of each heading conversion in
// CreateEffects in one column, and its outer brackets are what cl 13 needs: without them it adds the rotations right
// after the fmuls instead of just before each is stored (was `(GetHeading() * 180.0f / PI)`)

void CEntity::CreateEffects()
{
    m_nFlags.bHasRoadsignText = false;

    CBaseModelInfo* pBaseModel = CModelInfo::GetModelInfo(m_nModelIndex);

    const int32 numEffects = pBaseModel->GetNum2dEffects();
    for (int32 C = 0; C < numEffects; C++)
    {
        C2dEffect* pEffect = pBaseModel->Get2dEffect(C);

        switch (pEffect->m_type)
        {
            case ET_PARTICLE:
            {
                g_fx.CreateEntityFx(this, pEffect->attr.p.m_name, &pEffect->m_posn, GetRwMatrix());
                break;
            }
            case ET_ROADSIGN:
            {
                m_nFlags.bHasRoadsignText = true;

                char* textTabPtr = pEffect->attr.rs.textTabPtr;

                char* pText1 = textTabPtr;
                char* pText2 = textTabPtr + 16;
                char* pText3 = textTabPtr + 32;
                char* pText4 = textTabPtr + 48;

                rw::Atomic* rsAtomic = CCustomRoadsignMgr::CreateRoadsignAtomic(
                    pEffect->attr.rs.width, pEffect->attr.rs.height, C2dEffect::Roadsign_GetNumLinesFromFlags(pEffect->attr.rs.rsFlags), pText1, pText2, pText3, pText4,
                    C2dEffect::Roadsign_GetNumLettersFromFlags(pEffect->attr.rs.rsFlags), C2dEffect::Roadsign_GetPaletteIDFromFlags(pEffect->attr.rs.rsFlags));

                rw::Frame* rsFrame = rsAtomic->getFrame();

                rsFrame->matrix.setIdentity();
                rsFrame->updateObjects();

                // RV (#3296): libGTASA's axisX/axisY/axisZ are function-local statics (DW_OP_addr, 313-315), but PC builds
                // them on the stack, and `static const RwV3d` gives other bytes (sta, rvn, 2026-11-21)
                const rw::V3d axisX = {1.0f, 0.0f, 0.0f};
                const rw::V3d axisY = {0.0f, 1.0f, 0.0f};
                const rw::V3d axisZ = {0.0f, 0.0f, 1.0f};

                rsFrame->rotate(&axisZ, pEffect->attr.rs.rotZ, rw::COMBINEREPLACE);
                rsFrame->rotate(&axisX, pEffect->attr.rs.rotX, rw::COMBINEPOSTCONCAT);
                rsFrame->rotate(&axisY, pEffect->attr.rs.rotY, rw::COMBINEPOSTCONCAT);

                rw::V3d trans;
                trans.x = pEffect->m_posn.x;
                trans.y = pEffect->m_posn.y;
                trans.z = pEffect->m_posn.z;
                rsFrame->translate(&trans, rw::COMBINEPOSTCONCAT);

                rsFrame->updateObjects();

                pEffect->attr.rs.m_rsAtomic = rsAtomic;
                break;
            }
            case ET_ENTRYEXIT:
            {
                CEntryExitAttr& ee = pEffect->attr.e;
                CVector posn;
                CVector spawn = CVector(ee.spawnx, ee.spawny, ee.spawnz) + pEffect->m_posn;
                TransformIntoWorldSpace(posn, pEffect->m_posn);
                spawn = TransformIntoWorldSpace(spawn);

                if (ee.extraFlags & (EEFLAG_RANDOMLY_CLOSED >> 8))
                {
                    uint32 day = CClock::GetGameClockDays();
                    if (ee.openTime > ee.shutTime && CClock::GetGameClockHours() < ee.shutTime)
                        day--;
                    CGeneral::SetRandomSeed(day + (s_native)this);
                }

                int32 eeIndex = CEntryExitManager::AddOne(posn.x, posn.y, posn.z, ee.prot + RADTODEG(GetHeading()), ee.wx, ee.wy, 0.0f, spawn.x, spawn.y, spawn.z,
                                                          ee.spawnrot + RADTODEG(GetHeading()), ee.areacode, ee.flags + (ee.extraFlags << 8), ee.extracol, ee.openTime, ee.shutTime,
                                                          0, ee.cTitle);

                if (eeIndex != -1)
                {
                    CEntryExit* pEE = CEntryExitManager::GetEntryExit(eeIndex);
                    if (pEE->pLink && !(pEE->pLink->flags & EEFLAG_ENABLED))
                        pEE->flags &= ~EEFLAG_ENABLED;
                }
                break;
            }
            case ET_ESCALATOR:
            {
                CVector vCrs1, vCrs2, vCrs3, vCrs4;
                TransformIntoWorldSpace(vCrs1, pEffect->m_posn);
                TransformIntoWorldSpace(vCrs2, CVector(pEffect->attr.es.Coors1X, pEffect->attr.es.Coors1Y, pEffect->attr.es.Coors1Z));
                TransformIntoWorldSpace(vCrs3, CVector(pEffect->attr.es.Coors2X, pEffect->attr.es.Coors2Y, pEffect->attr.es.Coors2Z));
                TransformIntoWorldSpace(vCrs4, CVector(pEffect->attr.es.Coors3X, pEffect->attr.es.Coors3Y, pEffect->attr.es.Coors3Z));
                CEscalators::AddOne(vCrs1, vCrs2, vCrs3, vCrs4, !pEffect->attr.es.bGoingUp, this);
                break;
            }
            case ET_LIGHT:
                m_nFlags.bHasPreRenderEffects = true;
                break;
        }
    }
}

void CEntity::DestroyEffects()
{
    CBaseModelInfo* pBaseModel = CModelInfo::GetModelInfo(m_nModelIndex);

    const int32 numEffects = pBaseModel->GetNum2dEffects();
    for (int32 C = 0; C < numEffects; C++)
    {
        C2dEffect* pEffect = pBaseModel->Get2dEffect(C);

        if (pEffect->m_type == ET_PARTICLE)
        {
            g_fx.DestroyEntityFx(this);
        }
        else if (pEffect->m_type == ET_ROADSIGN)
        {
            rw::Atomic* pAtomic = pEffect->attr.rs.m_rsAtomic;
            if (pAtomic)
            {
                DESTROYATOMIC(pAtomic);
                pEffect->attr.rs.m_rsAtomic = NULL;
            }
        }
        else if (pEffect->m_type == ET_ENTRYEXIT)
        {
            CVector posn;
            TransformIntoWorldSpace(posn, pEffect->m_posn);
            int32 eeIndex = CEntryExitManager::FindNearestEntryExit(CVector2D(posn), 1.5f, -1);
            if (eeIndex != -1)
            {
                CEntryExit* pEE = CEntryExitManager::GetEntryExit(eeIndex);
                if (pEE->flags & EEFLAG_IN_USE)
                    pEE->flags |= EEFLAG_DELETE_AFTER_USE;
                else
                    CEntryExitManager::DeleteOne(eeIndex);
            }
        }
    }
}

void CEntity::CreateRwObject()
{
    if (!m_nFlags.bIsVisible)
        return;

    CBaseModelInfo* pModel = CModelInfo::GetModelInfo(m_nModelIndex);

    if (m_nFlags.bRenderDamaged)
    {
        CDamageAtomicModelInfo::SetCreateDamagedVersion(true);
        m_pRwObject = pModel->CreateInstance();
        CDamageAtomicModelInfo::SetCreateDamagedVersion(false);
    }
    else
        m_pRwObject = pModel->CreateInstance();

    if (m_pRwObject)
    {
        if (GetIsTypeBuilding())
            gBuildings++;

        if (HasFullTransform())
            m_pMat->UpdateRwMatrix(&((rw::Frame*)m_pRwObject->parent)->matrix);
        else
            m_transform.UpdateRwMatrix(&((rw::Frame*)m_pRwObject->parent)->matrix);

        if (m_pRwObject->type == rw::Atomic::ID)
        {
            if (m_pRwObject)
                UpdateAtomicDNColours((rw::Atomic*)m_pRwObject, true);
        }
        else if (m_pRwObject->type == rw::Clump::ID)
        {
            if (((CClumpModelInfo*)pModel)->GetIsAnimated())
            {
                if (GetIsTypeObject())
                {
                    if (!((CPhysical*)this)->m_pMovingListNode)
                        ((CPhysical*)this)->AddToMovingList();
                    SetIsStatic(false);
                }
                else
                {
                    CPtrNodeDoubleLink* pMovingListNode = new CPtrNodeDoubleLink(this);
                    pMovingListNode->Add(CWorld::GetMovingEntityPtrList());
                }

                if (m_pLod && m_pLod->m_pRwObject && m_pLod->m_pRwObject->type == rw::Clump::ID)
                {
                    CAnimBlendAssociation* pLodAnim = RpAnimBlendClumpGetFirstAssociation((rw::Clump*)m_pLod->m_pRwObject);
                    if (pLodAnim)
                    {
                        CAnimBlendAssociation* pAnim = RpAnimBlendClumpGetFirstAssociation((rw::Clump*)m_pRwObject);
                        if (pAnim)
                            pAnim->SetCurrentTime(pLodAnim->GetCurrentTime());
                    }
                }
            }
        }

        pModel->AddRef();

        m_pLastRenderedLink = CStreaming::AddEntity(this);

        CreateEffects();

        rw::Atomic* pAtomic;
        if (m_pRwObject->type == rw::Atomic::ID)
            pAtomic = (rw::Atomic*)m_pRwObject;
        else
            pAtomic = GetFirstAtomic((rw::Clump*)m_pRwObject);

        if (!CCustomBuildingRenderer::IsCBPCPipelineAttached(pAtomic))
            m_nFlags.bLightObject = true;
    }
}

void CEntity::AttachToRwObject(rw::Object* pObj, bool bUpdateMatrix)
{
    if (!m_nFlags.bIsVisible)
        return;

    m_pRwObject = pObj;
    if (m_pRwObject)
    {
        if (bUpdateMatrix)
            GetMatrix().UpdateMatrix(&((rw::Frame*)m_pRwObject->parent)->matrix);

        // the original tests for rpATOMIC first (cmp al, 1 / je to the end), with nothing to do for it
        if (m_pRwObject->type == rw::Atomic::ID)
        {
        }
        else if (m_pRwObject->type == rw::Clump::ID)
        {
            CClumpModelInfo* pModel = (CClumpModelInfo*)CModelInfo::GetModelInfo(m_nModelIndex);
            if (pModel->GetIsAnimated())
            {
                if (GetIsTypeObject())
                {
                    if (!((CPhysical*)this)->m_pMovingListNode)
                        ((CPhysical*)this)->AddToMovingList();
                    SetIsStatic(false);
                }
                else
                {
                    CPtrNodeDoubleLink* pMovingListNode = new CPtrNodeDoubleLink(this);
                    pMovingListNode->Add(CWorld::GetMovingEntityPtrList());
                }
            }
        }

        CModelInfo::GetModelInfo(m_nModelIndex)->AddRef();

        m_pLastRenderedLink = CStreaming::AddEntity(this);

        CreateEffects();
    }
}

void CEntity::DetachFromRwObject()
{
    if (m_pRwObject)
    {
        CModelInfo::GetModelInfo(m_nModelIndex)->RemoveRef();

        CStreaming::RemoveEntity(m_pLastRenderedLink);
        m_pLastRenderedLink = NULL;

        CBaseModelInfo* pModel = CModelInfo::GetModelInfo(m_nModelIndex);
        if (pModel->GetModelType() == MI_TYPE_CLUMP && ((CClumpModelInfo*)pModel)->GetIsAnimated() && !GetIsTypeObject())
            CWorld::GetMovingEntityPtrList().Remove(this);

        DestroyEffects();
    }
    m_pRwObject = NULL;
}

void CEntity::DeleteRwObject()
{
    if (m_pRwObject)
    {
        if (m_pRwObject->type == rw::Atomic::ID)
        {
            rw::Atomic* pAtomic = (rw::Atomic*)m_pRwObject;
            rw::Frame* pFrame = pAtomic->getFrame();
            pAtomic->destroy();
            pFrame->destroy();
        }
        else if (m_pRwObject->type == rw::Clump::ID)
        {
            rw::Clump* pClump = (rw::Clump*)m_pRwObject;
            if (IsClumpSkinned(pClump))
                FORLIST(lnk, pClump->atomics) if (!AtomicRemoveAnimFromSkinCB(rw::Atomic::fromClump(lnk), NULL)) break;
            pClump->destroy();
        }

        m_pRwObject = NULL;
        CModelInfo::GetModelInfo(m_nModelIndex)->RemoveRef();

        CStreaming::RemoveEntity(m_pLastRenderedLink);
        m_pLastRenderedLink = NULL;

        if (GetIsTypeBuilding())
            gBuildings--;

        CBaseModelInfo* pModel = CModelInfo::GetModelInfo(m_nModelIndex);
        if (pModel->GetModelType() == MI_TYPE_CLUMP && ((CClumpModelInfo*)pModel)->GetIsAnimated() && !GetIsTypeObject())
            CWorld::GetMovingEntityPtrList().Remove(this);

        DestroyEffects();

        RemoveEscalatorsForEntity();
    }
}

CRect CEntity::GetBoundRect() const
{
    CRect rect;
    CVector boundBoxMin = CModelInfo::GetBoundingBox(m_nModelIndex).GetBoundBoxMin();
    CVector boundBoxMax = CModelInfo::GetBoundingBox(m_nModelIndex).GetBoundBoxMax();
    CVector result;
    float TempBuf;

    TransformIntoWorldSpace(result, boundBoxMin);
    rect.Add(result.x, result.y);
    TransformIntoWorldSpace(result, boundBoxMax);
    rect.Add(result.x, result.y);

    TempBuf = boundBoxMin.x;
    boundBoxMin.x = boundBoxMax.x;
    boundBoxMax.x = TempBuf;

    TransformIntoWorldSpace(result, boundBoxMin);
    rect.Add(result.x, result.y);
    TransformIntoWorldSpace(result, boundBoxMax);
    rect.Add(result.x, result.y);

    return rect;
}

CVector CEntity::GetBoundCentre() const
{
    CVector result;
    TransformIntoWorldSpace(result, CModelInfo::GetBoundingBox(m_nModelIndex).GetBoundOffset());
    return result;
}

void CEntity::GetBoundCentre(CVector& centre) const
{
    TransformIntoWorldSpace(centre, CModelInfo::GetBoundingBox(m_nModelIndex).GetBoundOffset());
}

void CEntity::UpdateRwFrame()
{
    if (m_pRwObject)
        ((rw::Frame*)m_pRwObject->parent)->updateObjects();
}

void CEntity::UpdateRpHAnim()
{
    if (IsClumpSkinned((rw::Clump*)m_pRwObject))
    {
        if (!m_nFlags.bDontUpdateHierarchy)
            GETANIMHIERARCHYFROMSKINCLUMP((rw::Clump*)m_pRwObject)->updateMatrices();
    }
}

void CEntity::UpdateAnim()
{
    m_nFlags.bDontUpdateHierarchy = false;

    if (m_pRwObject)
    {
        if (m_pRwObject->type == rw::Clump::ID)
        {
            if (RpAnimBlendClumpGetFirstAssociation((rw::Clump*)m_pRwObject))
            {
                if (GetIsTypeObject() && ((CObject*)this)->ObjectCreatedBy == CUTSCENE_OBJECT)
                    RpAnimBlendClumpUpdateAnimations((rw::Clump*)m_pRwObject, CTimer::GetTimeStepInSecondsNonClipped(), true);
                else
                {
                    if (!m_nFlags.bOffscreen)
                        m_nFlags.bOffscreen = !GetIsOnScreen();
                    RpAnimBlendClumpUpdateAnimations((rw::Clump*)m_pRwObject, CTimer::GetTimeStepInSeconds(), !m_nFlags.bOffscreen);
                }
            }
        }
    }
}

bool CEntity::HasPreRenderEffects()
{
    if (((CAtomicModelInfo*)CModelInfo::GetModelInfo(m_nModelIndex))->GetIsAnyTree() || ((CAtomicModelInfo*)CModelInfo::GetModelInfo(m_nModelIndex))->GetIsCrane())
        return true;

    if (m_nModelIndex == MI_COLLECTABLE1 || m_nModelIndex == MI_MONEY || m_nModelIndex == MI_CARMINE || m_nModelIndex == MI_NAUTICALMINE || m_nModelIndex == MI_BRIEFCASE ||
        m_nModelIndex == MODEL_MISSILE || m_nModelIndex == MODEL_GRENADE || m_nModelIndex == MODEL_MOLOTOV || m_nModelIndex == MI_BEACHBALL || m_nModelIndex == miMagnocrane5SFS ||
        m_nModelIndex == MI_WRECKING_BALL || m_nModelIndex == MI_CRANE_MAGNET || m_nModelIndex == MI_MINI_MAGNET || m_nModelIndex == MI_CRANE_HARNESS ||
        m_nModelIndex == miBonyrdwindsock || m_nModelIndex == MI_FLARE || CGlass::IsObjectGlass(this) || (GetIsTypeObject() && ((CObject*)this)->m_nObjectFlags.bIsPickUp) ||
        CTrafficLights::IsMITrafficLight(m_nModelIndex) || m_nModelIndex == miLamppost1 || m_nModelIndex == miLamppost2 || m_nModelIndex == miLamppost3 ||
        m_nModelIndex == miDoublestreetlight1)
        return true;

    CBaseModelInfo* pBaseModel = CModelInfo::GetModelInfo(m_nModelIndex);
    for (int32 C = 0; C < pBaseModel->GetNum2dEffects(); C++)
    {
        C2dEffect* pEffect = pBaseModel->Get2dEffect(C);
        if (pEffect->m_type == ET_LIGHT)
            return true;
    }

    return false;
}

bool CEntity::DoesNotCollideWithFlyers()
{
    // libGTASA: two one-line `if (...) return true;` tests (rows 995:7 and 996:7, an `if (`'s column as in
    // HasPreRenderEffects' 945:7); the ret's row is the closing brace (more than one return); r15c gives its code
    if (((CAtomicModelInfo*)CModelInfo::GetModelInfo(m_nModelIndex))->GetIsAnyTree())
        return true;
    if (((CAtomicModelInfo*)CModelInfo::GetModelInfo(m_nModelIndex))->GetDontCollideWithFlyer())
        return true;
    return false;
}

rw::Material* MaterialUpdateUVAnimCB(rw::Material* material, void* data)
{
    if (rw::UVAnim::exists(material))
    {
        rw::UVAnim::addTime(material, CTimer::GetTimeStepInSeconds());
        rw::UVAnim::applyUpdate(material);
    }
    return material;
}

// The original's frame and out-of-line calls come from reading the camera's right vector through TheCamera.GetMatrix():
// that raises operator*(CVector, float)'s early inline score from 11 to 14, so it stays a call as in the original (rinl,
// #2053). The missile's branch skips a replay's playback (PC only). The flare's Max takes its arithmetic argument in
// brackets, which schedules the corona's `push 1` after the size's fmul as the original does (tiny7).
void CEntity::PreRender()
{
    CBaseModelInfo* pBaseModel = CModelInfo::GetModelInfo(m_nModelIndex);
    CAtomicModelInfo* pAtomicModel = pBaseModel->AsAtomicModelInfoPtr();

    if (pBaseModel->GetNum2dEffects())
        ProcessLightsForEntity();

    if (!pBaseModel->GetHasBeenPreRendered())
    {
        pBaseModel->SetHasBeenPreRendered(true);

        if (pAtomicModel)
        {
            rw::Atomic* pAtomic = pAtomicModel->GetAtomic();
            if (pAtomic && rw::MatFX::getEffects(pAtomic))
            {
                rw::Geometry* pGeom = pAtomic->geometry;
                if (pGeom)
                    for (rw::int32 i_ = 0; i_ < pGeom->matList.numMaterials; i_++) if (!MaterialUpdateUVAnimCB(pGeom->matList.materials[i_], NULL)) break;
            }
        }

        pBaseModel->IncreaseAlpha();

        if (pAtomicModel)
            UpdateAtomicDNColours(pAtomicModel->GetAtomic(), false);
        else if (pBaseModel->GetModelType() == MI_TYPE_CLUMP)
            UpdateClumpDNColours((rw::Clump*)pBaseModel->GetRwObject(), false);
    }

    if (!m_nFlags.bHasPreRenderEffects)
        return;

    if (pAtomicModel && pAtomicModel->GetIsAnyTree() && !(GetIsTypeObject() && ((CObject*)this)->m_nObjectFlags.bHasExploded))
    {
        float Distance = CMaths::Sqrt((TheCamera.GetPosition().x - GetPosition().x) * (TheCamera.GetPosition().x - GetPosition().x) +
                                      (TheCamera.GetPosition().y - GetPosition().y) * (TheCamera.GetPosition().y - GetPosition().y));
        CObject::fDistToNearestTree = MIN(CObject::fDistToNearestTree, Distance);
        ModifyMatrixForTreeInWind();
    }

    switch (GetType())
    {
        case ENTITY_TYPE_BUILDING:
            if (pAtomicModel && pAtomicModel->GetIsCrane())
                ModifyMatrixForCrane();
            break;

        case ENTITY_TYPE_OBJECT:
            if (m_nModelIndex == MI_COLLECTABLE1)
            {
                CPickups::DoCollectableEffects(this);
                UpdateRwMatrix();
                UpdateRwFrame();
            }
            else if (m_nModelIndex == MI_MONEY)
            {
                CPickups::DoMoneyEffects(this);
                UpdateRwMatrix();
                UpdateRwFrame();
            }
            else if (m_nModelIndex == MI_CARMINE || m_nModelIndex == MI_NAUTICALMINE || m_nModelIndex == MI_BRIEFCASE)
            {
                if (((CObject*)this)->m_nObjectFlags.bIsPickUp)
                {
                    CPickups::DoMineEffects(this);
                    UpdateRwMatrix();
                    UpdateRwFrame();
                }
            }
            else if (m_nModelIndex == MODEL_MISSILE) // the missile
            {
                CVector TempCoors = GetPosition();
                float I = (CGeneral::GetRandomNumber() & 15) * 0.0625f;
                // ray traced lights light the ground themselves
                if (!AreRtLightsEnabled())
                    CShadows::StoreShadowToBeRendered(SHAD_TYPE_ADDITIVE, gpShadowExplosionTex, &TempCoors, 8.0f, 0.0f, 0.0f, -8.0f, 255, I * 200.0f, I * 160.0f, I * 120.0f,
                                                      20.0f, false, 1.0f, NULL, false);
                CPointLights::AddLight(CPointLights::PLTYPE_POINTLIGHT, TempCoors, CVector(0.0f, 0.0f, 0.0f), 8.0f, I, I * 0.8f, I * 0.6f, CPointLights::FOGEFF_OFF, true, NULL);
                CCoronas::RegisterCorona((s_native)this, NULL, I * 255.0f, I * 220.0f, I * 190.0f, 255, TempCoors, I * 6.0f, 300.0f,
                                         gpCoronaTexture[CCoronas::CORONATYPE_SHINYSTAR], CCoronas::FLARETYPE_NONE, CCoronas::CORREFL_SIMPLE, CCoronas::LOSCHECK_OFF, 0, 0.0f,
                                         false, CORONA_DEFAULT_PULL_TOWARDS_CAM, false, CORONA_DEFAULT_FADE_SPEED, false, false);
            }
            // ray traced lights: a molotov's burning rag lights round it as it flies
            else if (m_nModelIndex == MODEL_MOLOTOV && !((CObject*)this)->m_nObjectFlags.bIsPickUp && AreRtLightsEnabled())
            {
                float I = 0.5f + (CGeneral::GetRandomNumber() & 15) * 0.03f;
                CPointLights::AddLight(CPointLights::PLTYPE_POINTLIGHT, GetPosition(), CVector(0.0f, 0.0f, 0.0f), 5.0f, I, I * 0.6f, I * 0.2f, CPointLights::FOGEFF_OFF, true, NULL);
            }
            else if (m_nModelIndex == MI_FLARE)
            {
                CVector TempCoors = GetPosition();
                float I = CMaths::Max(((CGeneral::GetRandomNumber() & 15) * 0.0625f), 0.5f);
                // ray traced lights light the ground themselves
                if (!AreRtLightsEnabled())
                    CShadows::StoreShadowToBeRendered(SHAD_TYPE_ADDITIVE, gpShadowExplosionTex, &TempCoors, 8.0f, 0.0f, 0.0f, -8.0f, 255, I * 200.0f, I * 200.0f, I * 200.0f,
                                                      20.0f, false, 1.0f, NULL, false);
                CPointLights::AddLight(CPointLights::PLTYPE_POINTLIGHT, TempCoors, CVector(0.0f, 0.0f, 0.0f), 32.0f, I, I, I, CPointLights::FOGEFF_OFF, true, NULL);
                CCoronas::RegisterCorona((s_native)this, NULL, I * 255.0f, I * 255.0f, I * 255.0f, 255, TempCoors, I * 6.0f, 300.0f,
                                         gpCoronaTexture[CCoronas::CORONATYPE_SHINYSTAR], CCoronas::FLARETYPE_NONE, CCoronas::CORREFL_SIMPLE, CCoronas::LOSCHECK_OFF, 0, 0.0f,
                                         false, CORONA_DEFAULT_PULL_TOWARDS_CAM, false, CORONA_DEFAULT_FADE_SPEED, false, false);
            }
            else if (CGlass::IsObjectGlass(this))
            {
                PreRenderForGlassWindow();
            }
            else if (((CObject*)this)->m_nObjectFlags.bIsPickUp)
            {
                CPickups::DoPickUpEffects(this);
                UpdateRwMatrix();
                UpdateRwFrame();
            }
            else
            {
                if (m_nModelIndex == MODEL_GRENADE) // the grenade
                {
                    CVector PointLeft, PointRight;
                    PointLeft = GetPosition() - TheCamera.GetMatrix().GetRight() * 0.07f;
                    PointRight = GetPosition() + TheCamera.GetMatrix().GetRight() * 0.07f;
                    if (((CPhysical*)this)->m_vecMoveSpeed.Magnitude2D() > 0.03f)
                        CMotionBlurStreaks::RegisterStreak((s_native)this, 100, 100, 100, 255, PointLeft, PointRight);
                }
                else if (m_nModelIndex == MODEL_MOLOTOV) // the molotov
                {
                    CVector PointLeft, PointRight;
                    PointLeft = GetPosition() - TheCamera.GetMatrix().GetRight() * 0.07f;
                    PointRight = GetPosition() + TheCamera.GetMatrix().GetRight() * 0.07f;
                    if (((CPhysical*)this)->m_vecMoveSpeed.Magnitude2D() > 0.03f)
                    {
                        bool doStreak = true;
                        float waterLevel;
                        if (CWaterLevel::GetWaterLevelNoWaves(GetPosition().x, GetPosition().y, GetPosition().z, &waterLevel, NULL, NULL))
                        {
                            if (GetPosition().z <= waterLevel)
                                doStreak = false;
                        }
                        if (doStreak)
                            CMotionBlurStreaks::RegisterStreak((s_native)this, 255, 160, 100, 255, PointLeft, PointRight);
                    }
                }
                else if (m_nModelIndex == MI_BEACHBALL)
                {
                    if ((TheCamera.GetPosition() - GetPosition()).Magnitude() < 50.0f)
                    {
                        CVector Temp = GetPosition();
                        CShadows::StoreShadowToBeRendered(SHAD_TYPE_DARK, gpShadowPedTex, &Temp, 0.4f, 0.0f, 0.0f, -0.4f, CTimeCycle::GetShadowStrength(),
                                                          CTimeCycle::GetShadowStrength(), CTimeCycle::GetShadowStrength(), CTimeCycle::GetShadowStrength(), 20.0f, false, 1.0f,
                                                          NULL, false);
                    }
                }
                else if (m_nModelIndex == miMagnocrane5SFS || m_nModelIndex == MI_WRECKING_BALL || m_nModelIndex == MI_CRANE_MAGNET || m_nModelIndex == MI_MINI_MAGNET ||
                         m_nModelIndex == MI_CRANE_HARNESS)
                {
                    if ((TheCamera.GetPosition() - GetPosition()).Magnitude() < 110.0f)
                    {
                        CVector Temp = GetPosition();
                        CShadows::StoreShadowToBeRendered(SHAD_TYPE_DARK, gpShadowPedTex, &Temp, 2.0f, 0.0f, 0.0f, -2.0f, 128, 128, 128, 128, 50.0f, false, 1.0f, NULL, false);
                    }
                }
                else if (m_nModelIndex == miBonyrdwindsock)
                {
                    BuildWindSockMatrix();
                }
            }
            // fall through: objects can be traffic lights and street lights too

        case ENTITY_TYPE_DUMMY:
            if (m_nModelIndex == MI_TRAFFICLIGHTS)
            {
                CTrafficLights::DisplayActualLight(this);
                CShadows::StoreShadowForPole(this, 2.957f, 0.147f, 0.0f, 16.0f, 0.4f, 0);
            }
            else if (m_nModelIndex == MI_TRAFFICLIGHTS_VERTICAL)
            {
                CTrafficLights::DisplayActualLight(this);
            }
            else if (m_nModelIndex == MI_TRAFFICLIGHTS_MIAMI)
            {
                CTrafficLights::DisplayActualLight(this);
                CShadows::StoreShadowForPole(this, 4.81f, 0.0f, 0.0f, 16.0f, 0.4f, 0);
            }
            else if (m_nModelIndex == MI_TRAFFICLIGHTS_TWOVERTICAL)
            {
                CTrafficLights::DisplayActualLight(this);
                CShadows::StoreShadowForPole(this, 7.503f, 0.0f, 0.0f, 16.0f, 0.4f, 0);
            }
            else if (m_nModelIndex == MI_TRAFFICLIGHTS_3)
            {
                CTrafficLights::DisplayActualLight(this);
            }
            else if (m_nModelIndex == MI_TRAFFICLIGHTS_4 || m_nModelIndex == MI_TRAFFICLIGHTS_GAY)
            {
                CTrafficLights::DisplayActualLight(this);
            }
            else if (m_nModelIndex == MI_TRAFFICLIGHTS_5)
            {
                CTrafficLights::DisplayActualLight(this);
            }
            else if (m_nModelIndex == miLamppost1)
            {
                CShadows::StoreShadowForPole(this, 0.744f, 0.0f, 0.0f, 16.0f, 0.4f, 0);
            }
            else if (m_nModelIndex == miLamppost2)
            {
                CShadows::StoreShadowForPole(this, 0.043f, 0.0f, 0.0f, 16.0f, 0.4f, 0);
            }
            else if (m_nModelIndex == miLamppost3)
            {
                CShadows::StoreShadowForPole(this, 1.143f, 0.145f, 0.0f, 16.0f, 0.4f, 0);
            }
            else if (m_nModelIndex == miDoublestreetlight1)
            {
                CShadows::StoreShadowForPole(this, 0.0f, -0.048f, 0.0f, 16.0f, 0.4f, 0);
            }
            else if (m_nModelIndex == MI_TRAFFICLIGHTS_VEGAS)
            {
                CTrafficLights::DisplayActualLight(this);
                CShadows::StoreShadowForPole(this, 7.5f, 0.2f, 0.0f, 16.0f, 0.4f, 0);
            }
            break;
    }
}

void CEntity::BuildWindSockMatrix()
{
    CVector Forward = CWeather::WindDir;
    Forward.x += 0.01f;
    Forward.y += 0.01f;
    Forward.z = -0.1f;
    Forward = -Forward;

    Forward.Normalise();

    CVector Side;
    Side = CrossProduct(CVector(0.0f, 0.0f, 1.0f), Forward);
    Side.Normalise();
    CVector Up;
    Up = CrossProduct(Forward, Side);

    GetMatrix().xx = Side.x;
    GetMatrix().yx = Side.y;
    GetMatrix().zx = Side.z;
    GetMatrix().xy = Forward.x;
    GetMatrix().yy = Forward.y;
    GetMatrix().zy = Forward.z;
    GetMatrix().xz = Up.x;
    GetMatrix().yz = Up.y;
    GetMatrix().zz = Up.z;

    UpdateRwMatrix();
    UpdateRwFrame();
}

void CEntity::RenderEffects()
{
    if (m_nFlags.bHasRoadsignText)
    {
        CBaseModelInfo* pBaseModel = CModelInfo::GetModelInfo(m_nModelIndex);
        const int32 numEffects = pBaseModel->GetNum2dEffects();
        if (numEffects > 0)
        {
            for (int32 i = 0; i < numEffects; i++)
            {
                C2dEffect* pEffect = pBaseModel->Get2dEffect(i);
                if (pEffect->m_type == ET_ROADSIGN)
                    CCustomRoadsignMgr::RenderRoadsignAtomic(pEffect->attr.rs.m_rsAtomic, TheCamera.GetPosition());
            }
        }
    }
}

void CEntity::Render()
{
    if (!m_pRwObject)
        return;

    uint32 currAlphaRef = 0;
    if (GetModelIndex() == MI_JELLYFISH || GetModelIndex() == MI_JELLYFISH01)
    {
        currAlphaRef = rw::GetRenderState(rw::ALPHATESTREF);
        rw::SetRenderState(rw::ALPHATESTREF, 0);
    }

    m_nFlags.bImBeingRendered = true;
    if (m_pRwObject->type == rw::Atomic::ID)
        ((rw::Atomic*)m_pRwObject)->render();
    else
        ((rw::Clump*)m_pRwObject)->render();

    CStreaming::RenderEntity(m_pLastRenderedLink);

    RenderEffects();

    if (GetModelIndex() == MI_JELLYFISH || GetModelIndex() == MI_JELLYFISH01)
        rw::SetRenderState(rw::ALPHATESTREF, currAlphaRef);

    m_nFlags.bImBeingRendered = false;
}

bool CEntity::GetIsTouching(CEntity* pEntity) const
{
    CVector vecCentreA;
    GetBoundCentre(vecCentreA);
    CVector vecCentreB;
    pEntity->GetBoundCentre(vecCentreB);
    float radius = GetBoundRadius() + pEntity->GetBoundRadius();
    return (vecCentreA - vecCentreB).MagnitudeSqr() < radius * radius;
}

void CEntity::UpdateBoundCache() const
{
    if (m_nBoundCacheGen == ms_nBoundsGeneration && m_nBoundCacheModel == m_nModelIndex)
        return;

    m_nBoundCacheGen = ms_nBoundsGeneration;
    m_nBoundCacheModel = m_nModelIndex;
    GetBoundCentre(m_vecBoundCentreCache);
    m_fBoundRadiusCache = GetBoundRadius();

    const CBoundingBox& bounds = CModelInfo::GetBoundingBox(m_nModelIndex);
    const CVector& vecMin = bounds.GetBoundBoxMin();
    const CVector& vecMax = bounds.GetBoundBoxMax();
    CVector vecWorldMin(FLT_MAX, FLT_MAX, FLT_MAX);
    CVector vecWorldMax(-FLT_MAX, -FLT_MAX, -FLT_MAX);
    for (int32 i = 0; i < 8; i++)
    {
        CVector corner(i & 1 ? vecMax.x : vecMin.x, i & 2 ? vecMax.y : vecMin.y, i & 4 ? vecMax.z : vecMin.z);
        CVector world;
        TransformIntoWorldSpace(world, corner);
        vecWorldMin.x = CMaths::Min(vecWorldMin.x, world.x);
        vecWorldMin.y = CMaths::Min(vecWorldMin.y, world.y);
        vecWorldMin.z = CMaths::Min(vecWorldMin.z, world.z);
        vecWorldMax.x = CMaths::Max(vecWorldMax.x, world.x);
        vecWorldMax.y = CMaths::Max(vecWorldMax.y, world.y);
        vecWorldMax.z = CMaths::Max(vecWorldMax.z, world.z);
    }
    // the exact test runs in model space, pad for rounding
    const CVector vecPad(0.05f, 0.05f, 0.05f);
    m_boundBoxCache.Set(vecWorldMin - vecPad, vecWorldMax + vecPad);
}

bool CEntity::GetIsTouching(const CVector& centre, float radius) const
{
    CVector vecCentreB;
    if (GetIsPhysical())
    {
        // optimisation: the model's bound offset and radius, cached by model, moved by the matrix
        if (m_nBoundCacheGen != ms_nBoundsGeneration || m_nBoundCacheModel != m_nModelIndex)
        {
            m_nBoundCacheGen = ms_nBoundsGeneration;
            m_nBoundCacheModel = m_nModelIndex;
            m_vecBoundCentreCache = CModelInfo::GetBoundingBox(m_nModelIndex).GetBoundOffset();
            m_fBoundRadiusCache = GetBoundRadius();
        }
        TransformIntoWorldSpace(vecCentreB, m_vecBoundCentreCache);
        radius += m_fBoundRadiusCache;
    }
    else
    {
        UpdateBoundCache();
        vecCentreB = m_vecBoundCentreCache;
        radius += m_fBoundRadiusCache;
    }
    vecCentreB -= centre;
    return vecCentreB.MagnitudeSqr() < radius * radius;
}

bool CEntity::IsVisible()
{
    if (m_pRwObject && m_nFlags.bIsVisible)
        return GetIsOnScreen();
    return false;
}

bool CEntity::GetIsOnScreen()
{
    CVector centre;
    GetBoundCentre(centre);
    return TheCamera.IsSphereVisible(centre, GetBoundRadius());
}

void CEntity::Add()
{
    CRect rect = GetBoundRect();
    Add(rect);
}

void CEntity::Add(const CRect& unclippedRect)
{
    m_nBoundCacheGen = 0;
    CRect clippedRect = unclippedRect;

    if (clippedRect.left < -WORLD_HALF_SIZE)
        clippedRect.left = -WORLD_HALF_SIZE;
    if (clippedRect.right >= WORLD_HALF_SIZE)
        clippedRect.right = WORLD_HALF_SIZE - 1.0f;
    if (clippedRect.bottom < -WORLD_HALF_SIZE)
        clippedRect.bottom = -WORLD_HALF_SIZE;
    if (clippedRect.top > WORLD_HALF_SIZE)
        clippedRect.top = WORLD_HALF_SIZE - 1.0f;

    if (m_nFlags.bIsBIGBuilding)
    {
        int32 nLeft = WORLD_TO_LOD_SECTOR(clippedRect.left);
        int32 nBottom = WORLD_TO_LOD_SECTOR(clippedRect.bottom);
        int32 nRight = WORLD_TO_LOD_SECTOR(clippedRect.right);
        int32 nTop = WORLD_TO_LOD_SECTOR(clippedRect.top);

        for (int32 y = nBottom; y <= nTop; y++)
        {
            for (int32 x = nLeft; x <= nRight; x++)
            {
                CPtrListSingleLink& list = CWorld::GetLodPtrList(x, y);
                list.Add(this);
            }
        }
    }
    else
    {
        int32 nLeft = SECTOR_FROM_COORD(clippedRect.left);
        int32 nBottom = SECTOR_FROM_COORD(clippedRect.bottom);
        int32 nRight = SECTOR_FROM_COORD(clippedRect.right);
        int32 nTop = SECTOR_FROM_COORD(clippedRect.top);

        for (int32 y = nBottom; y <= nTop; y++)
        {
            for (int32 x = nLeft; x <= nRight; x++)
            {
                CPtrListDoubleLink* pList;
                CPtrListSingleLink* pList2; // libGTASA's DWARF has the building list in a local of its own

                switch (m_info.nType)
                {
                    case ENTITY_TYPE_BUILDING:
                        pList2 = &CWorld::GetSector(x, y).GetOverlapBuildingPtrList();
                        pList2->Add(this);
                        continue;
                    case ENTITY_TYPE_VEHICLE:
                        pList = &CWorld::GetRepeatSector(x, y).GetOverlapVehiclePtrList();
                        break;
                    case ENTITY_TYPE_PED:
                        pList = &CWorld::GetRepeatSector(x, y).GetOverlapPedPtrList();
                        break;
                    case ENTITY_TYPE_OBJECT:
                        pList = &CWorld::GetRepeatSector(x, y).GetOverlapObjectPtrList();
                        break;
                    case ENTITY_TYPE_DUMMY:
                        pList = &CWorld::GetSector(x, y).GetOverlapDummyPtrList();
                        break;
                }

                pList->Add(this);
            }
        }
    }
}

void CEntity::Remove()
{
    m_nBoundCacheGen = 0;
    CRect unclippedRect = GetBoundRect();
    CRect clippedRect = unclippedRect;

    if (clippedRect.left < -WORLD_HALF_SIZE)
        clippedRect.left = -WORLD_HALF_SIZE;
    if (clippedRect.right >= WORLD_HALF_SIZE)
        clippedRect.right = WORLD_HALF_SIZE - 1.0f;
    if (clippedRect.bottom < -WORLD_HALF_SIZE)
        clippedRect.bottom = -WORLD_HALF_SIZE;
    if (clippedRect.top > WORLD_HALF_SIZE)
        clippedRect.top = WORLD_HALF_SIZE - 1.0f;

    if (m_nFlags.bIsBIGBuilding)
    {
        int32 nLeft = WORLD_TO_LOD_SECTOR(clippedRect.left);
        int32 nBottom = WORLD_TO_LOD_SECTOR(clippedRect.bottom);
        int32 nRight = WORLD_TO_LOD_SECTOR(clippedRect.right);
        int32 nTop = WORLD_TO_LOD_SECTOR(clippedRect.top);

        for (int32 y = nBottom; y <= nTop; y++)
        {
            for (int32 x = nLeft; x <= nRight; x++)
            {
                CPtrListSingleLink& list = CWorld::GetLodPtrList(x, y);
                list.Remove(this);
            }
        }
    }
    else
    {
        int32 nLeft = SECTOR_FROM_COORD(clippedRect.left);
        int32 nBottom = SECTOR_FROM_COORD(clippedRect.bottom);
        int32 nRight = SECTOR_FROM_COORD(clippedRect.right);
        int32 nTop = SECTOR_FROM_COORD(clippedRect.top);

        for (int32 y = nBottom; y <= nTop; y++)
        {
            for (int32 x = nLeft; x <= nRight; x++)
            {
                CPtrListDoubleLink* pList;
                CPtrListSingleLink* pList2; // libGTASA's DWARF has the building list in a local of its own

                switch (m_info.nType)
                {
                    case ENTITY_TYPE_BUILDING:
                        pList2 = &CWorld::GetSector(x, y).GetOverlapBuildingPtrList();
                        pList2->Remove(this);
                        continue;
                    case ENTITY_TYPE_VEHICLE:
                        pList = &CWorld::GetRepeatSector(x, y).GetOverlapVehiclePtrList();
                        break;
                    case ENTITY_TYPE_PED:
                        pList = &CWorld::GetRepeatSector(x, y).GetOverlapPedPtrList();
                        break;
                    case ENTITY_TYPE_OBJECT:
                        pList = &CWorld::GetRepeatSector(x, y).GetOverlapObjectPtrList();
                        break;
                    case ENTITY_TYPE_DUMMY:
                        pList = &CWorld::GetSector(x, y).GetOverlapDummyPtrList();
                        break;
                }

                pList->Remove(this);
            }
        }
    }
}

float CEntity::GetDistanceFromCentreOfMassToBaseOfModel()
{
    float LowestZ;

    CColModel& ColMod = GetColModel();
    LowestZ = ColMod.GetBoundBoxMin().z;
    return -LowestZ;
}

void CEntity::SetupBigBuilding()
{
    SetUsesCollision(false);
    m_nFlags.bIsBIGBuilding = true;
    m_nFlags.bDontCastShadowsOn = true;
    CModelInfo::GetModelInfo(m_nModelIndex)->SetIsLod(true);
}

// PC masks the table index with & 15 as well (and ecx, 0Fh), where Android has only the shift
void CEntity::ModifyMatrixForTreeInWind()
{
    if (TIMER_NOT_PAUSED)
    {
        rw::Matrix* pRwMatrix = GetRwMatrix();
        if (!pRwMatrix)
            return;

        if (CWeather::Wind < 0.5f)
        {
            if (CWeather::Wind < 0.2f)
                pRwMatrix->at.x = CMaths::Sin(((CTimer::GetTimeInMilliseconds() + (s_native)this) & 4095) * (6.28f / 4096.0f)) * 0.005f;
            else
                pRwMatrix->at.x = CMaths::Sin(((CTimer::GetTimeInMilliseconds() + (s_native)this) & 4095) * (6.28f / 4096.0f)) * 0.008f;
        }
        else
        {
            uint32 TabelEntry65536 = ((CTimer::GetTimeInMilliseconds() << 3) + RandomSeed) & 0xFFFF;
            uint32 TabelEntry16 = (TabelEntry65536 >> 12) & 15;

            float Inter = (TabelEntry65536 & 4095) / 4096.0f;
            float WindValue = 1.0f + (1.0f - Inter) * WindTabel[TabelEntry16] + Inter * WindTabel[(TabelEntry16 + 1) & 15];

            pRwMatrix->at.x = WindValue * 0.015f * CWeather::Wind;
        }

        if (((CAtomicModelInfo*)CModelInfo::GetModelInfo(GetModelIndex()))->GetIsPalmTree())
            pRwMatrix->at.x += CWeather::Wind * 0.03f;

        pRwMatrix->at.y = pRwMatrix->at.x;

        pRwMatrix->at.x *= CWeather::WindDir.x;
        pRwMatrix->at.y *= CWeather::WindDir.y;

        CWindModifiers::FindWindModifier(GetPosition(), &pRwMatrix->at.x, &pRwMatrix->at.y);

        UpdateRwFrame();
    }
}

void CEntity::ModifyMatrixForCrane()
{
    if (TIMER_NOT_PAUSED)
    {
        rw::Matrix* pRwMatrix = GetRwMatrix();
        if (pRwMatrix)
        {
            CMatrix CraneMat(GetRwMatrix(), false);
            CraneMat.SetRotateZOnly((CTimer::GetTimeInMilliseconds() & 1023) * 0.0061328127f);
            CraneMat.UpdateRW();
            UpdateRwFrame();
        }
    }
}

void CEntity::PreRenderForGlassWindow()
{
    if (!CGlass::GlassObjectKeepsOwnModel(this))
    {
        CGlass::AskForObjectToBeRenderedInGlass(this);
        m_nFlags.bIsVisible = false;
    }
}

static rw::Material* SetCompAlphaCB(rw::Material* pMaterial, void* pData)
{
    pMaterial->color.alpha = (uint8)(s_native)pData;
    return pMaterial;
}

static rw::Atomic* SetAtomicAlpha(rw::Atomic* pAtomic, void* data)
{
    int32 nAlpha = (int32)(s_native)data;
    rw::Geometry* pGeom = pAtomic->geometry;
    uint32 flags = pGeom->flags;
    pGeom->flags = flags | rw::Geometry::MODULATE;
    for (rw::int32 i_ = 0; i_ < pGeom->matList.numMaterials; i_++) if (!SetCompAlphaCB(pGeom->matList.materials[i_], (void*)(intptr_t)nAlpha)) break;
    return pAtomic;
}

bool IsEntityPointerValid(CEntity* pEntity)
{
    if (pEntity == NULL)
        return false;

    switch (pEntity->GetType())
    {
        case ENTITY_TYPE_BUILDING:
            return IsBuildingPointerValid((CBuilding*)pEntity);
        case ENTITY_TYPE_VEHICLE:
            return IsVehiclePointerValid((CVehicle*)pEntity);
        case ENTITY_TYPE_PED:
            return IsPedPointerValid((CPed*)pEntity);
        case ENTITY_TYPE_OBJECT:
            return IsObjectPointerValid((CObject*)pEntity);
        case ENTITY_TYPE_DUMMY:
            return IsDummyPointerValid((CDummy*)pEntity);
        case ENTITY_TYPE_NOTINPOOLS:
            return true;
        // a case of its own, as the original's jump table starts at 0 (Android leaves it to the default)
        case ENTITY_TYPE_NOTHING:
            return false;
        default:
            return false;
    }
}

// libGTASA's rows give two ifs and two returns: the type test on 2200, the special col model's test on 2202, the
// first return on 2207 and the second on 2211, with both epilogues on the closing brace (2212:1, where one return
// puts it at the return's column). An r15c splice of this text into Android's file reproduces that; Android's
// ternary puts everything on one line, and one `&&` test puts both compares on one line
CColModel& CEntity::GetColModel()
{
    if (m_info.nType == ENTITY_TYPE_VEHICLE)
    {
        if (((CVehicle*)this)->m_nSpecialColModel > -1)
        {
            return CVehicle::m_aSpecialColModel[((CVehicle*)this)->m_nSpecialColModel];
        }
    }

    return CModelInfo::GetColModel(m_nModelIndex);
}
