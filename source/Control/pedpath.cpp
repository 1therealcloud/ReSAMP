#include "pedpath.h"

#include "../Collision/ColModel.h"
#include "../Core/Entity.h"
#include "../Core/PtrList.h"
#include "../Core/Sector.h"
#include "../Core/World.h"
#include "../Maths/Maths.h"
#include "../Maths/Vector.h"
#include "../ModelInfo/ModelInfo.h"
// the original's file works out Camera.h and handlingMgr.h's constants at startup (84a0a0-84a140, #383)
#include "../Vehicles/handlingMgr.h"

// Android has these three as inlines after CalcPedRoute. PC has an out-of-line copy of each at the front of the file
// (452fa0, 452fc0, 453000), RemoveNodeFromList and AddNodeToList with no callers, and CalcPedRoute calls
// PossiblyAddThisNode, so they're plain functions here, in PC's order.
void CPedPath::RemoveNodeFromList(CPedPathNode* pNode)
{
    pNode->pPrevious->pNext = pNode->pNext;
    if (pNode->pNext)
        pNode->pNext->pPrevious = pNode->pPrevious;
}

void CPedPath::AddNodeToList(CPedPathNode* pNode, Int16 Dist, CPedPathNode* pDistList)
{
    pNode->pNext = pDistList[Dist].pNext;
    pNode->pPrevious = &pDistList[Dist];
    if (pDistList[Dist].pNext)
        pDistList[Dist].pNext->pPrevious = pNode;
    pDistList[Dist].pNext = pNode;
    pNode->DistanceToTarget = Dist;
}

// Move an unblocked node into the bucket for Distance if that's shorter than what it has (LARGESTPOSSIBLEDISTANCE: not
// reached yet)
void CPedPath::PossiblyAddThisNode(CPedPathNode* pNode, Int16 Distance, CPedPathNode* pDistList)
{
    if (!pNode->BlockedState && Distance < pNode->DistanceToTarget)
    {
        if (pNode->DistanceToTarget != CPedPathNode::LARGESTPOSSIBLEDISTANCE)
            RemoveNodeFromList(pNode);
        AddNodeToList(pNode, Distance, pDistList);
    }
}

void CPedPath::AddBlockade(CEntity* pEntity, CPedPathNode (*aNodes)[PEDPATH_GRID_SIZE], CVector* pTopLeftPoint)
{
    CVector Forward, Side;
    float DeltaX, DeltaY, DeltaThingX, DeltaThingY;
    float LengthFront, LengthBack, HalfWidth;
    float DotProductFront, DotProductSide;
    Int16 CountX, CountY;

    LengthFront = pEntity->GetColModel().GetBoundBoxMax().y + PEDPATH_BLOCKADE_MARGIN;
    LengthBack = pEntity->GetColModel().GetBoundBoxMin().y - PEDPATH_BLOCKADE_MARGIN;
    HalfWidth = pEntity->GetColModel().GetBoundBoxMax().x + PEDPATH_BLOCKADE_MARGIN;

    Forward.x = pEntity->GetMatrix().xy;
    Forward.y = pEntity->GetMatrix().yy;
    Side.x = pEntity->GetMatrix().GetRight().x;
    Side.y = pEntity->GetMatrix().GetRight().y;

    DeltaThingX = pTopLeftPoint->x - pEntity->GetMatrix().GetTranslate().x;
    DeltaThingY = pTopLeftPoint->y - pEntity->GetMatrix().GetTranslate().y;

    if (pEntity->GetBoundCentre().x + pEntity->GetBoundRadius() < pTopLeftPoint->x || pEntity->GetBoundCentre().y + pEntity->GetBoundRadius() < pTopLeftPoint->y ||
        pEntity->GetBoundCentre().x - pEntity->GetBoundRadius() > pTopLeftPoint->x + PEDPATH_GRID_WIDTH ||
        pEntity->GetBoundCentre().y - pEntity->GetBoundRadius() > pTopLeftPoint->y + PEDPATH_GRID_WIDTH)
        return;

    for (CountX = 0; CountX < PEDPATH_GRID_SIZE; CountX++)
    {
        for (CountY = 0; CountY < PEDPATH_GRID_SIZE; CountY++)
        {
            if (!aNodes[CountX][CountY].BlockedState)
            {
                DeltaX = DeltaThingX + CountX * PEDPATH_CELL_SIZE;
                DeltaY = DeltaThingY + CountY * PEDPATH_CELL_SIZE;

                DotProductSide = Side.x * DeltaX + Side.y * DeltaY;
                if (ABS(DotProductSide) < HalfWidth)
                {
                    DotProductFront = DeltaX * Forward.x + DeltaY * Forward.y;
                    // |= rather than Android's =: the original reads the byte once and stores it back with
                    // `or dl, 1`, and cl only emits that read-modify-write for an |; `= true` is `mov byte ptr [ecx], 1`
                    if (DotProductFront < LengthFront && DotProductFront > LengthBack)
                        aNodes[CountX][CountY].BlockedState |= true;
                }
            }
        }
    }
}

void CPedPath::AddBlockadeSectorList(CPtrList& list, CPedPathNode (*aNodes)[PEDPATH_GRID_SIZE], CVector* pTopLeftPoint)
{
    CPtrNode* pNode = list.GetHeadPtr();

    while (pNode)
    {
        CEntity* pEntity = (CEntity*)pNode->GetPtr();
        pNode = pNode->GetNextPtr();

        if (pEntity->GetScanCode() != CWorld::GetCurrentScanCode() && pEntity->GetUsesCollision())
        {
            pEntity->SetScanCode(CWorld::GetCurrentScanCode());
            AddBlockade(pEntity, aNodes, pTopLeftPoint);
        }
    }
}

void CPedPath::AddBuildingBlockade(CEntity* pEntity, CPedPathNode (*aNodes)[PEDPATH_GRID_SIZE], CVector* pTopLeftPoint)
{
    CVector Forward, Side;
    float DeltaX, DeltaY, DeltaThingX, DeltaThingY;
    float LengthFront, LengthBack, HalfWidth;
    float DotProductFront, DotProductSide;
    Int16 CountX, CountY;

    if (!pEntity->GetIsTypeBuilding())
        return;

    LengthFront = pEntity->GetColModel().GetBoundBoxMax().y + PEDPATH_BLOCKADE_MARGIN;
    LengthBack = pEntity->GetColModel().GetBoundBoxMin().y - PEDPATH_BLOCKADE_MARGIN;
    HalfWidth = pEntity->GetColModel().GetBoundBoxMax().x + PEDPATH_BLOCKADE_MARGIN;

    Forward.x = pEntity->GetMatrix().xy;
    Forward.y = pEntity->GetMatrix().yy;
    Side.x = pEntity->GetMatrix().GetRight().x;
    Side.y = pEntity->GetMatrix().GetRight().y;

    DeltaThingX = pTopLeftPoint->x - pEntity->GetMatrix().GetTranslate().x;
    DeltaThingY = pTopLeftPoint->y - pEntity->GetMatrix().GetTranslate().y;

    if (pEntity->GetBoundCentre().x + pEntity->GetBoundRadius() < pTopLeftPoint->x || pEntity->GetBoundCentre().y + pEntity->GetBoundRadius() < pTopLeftPoint->y ||
        pEntity->GetBoundCentre().x - pEntity->GetBoundRadius() > pTopLeftPoint->x + PEDPATH_GRID_WIDTH ||
        pEntity->GetBoundCentre().y - pEntity->GetBoundRadius() > pTopLeftPoint->y + PEDPATH_GRID_WIDTH)
        return;

    for (CountX = 0; CountX < PEDPATH_GRID_SIZE; CountX++)
    {
        for (CountY = 0; CountY < PEDPATH_GRID_SIZE; CountY++)
        {
            if (!aNodes[CountX][CountY].BlockedState)
            {
                DeltaX = DeltaThingX + CountX * PEDPATH_CELL_SIZE;
                DeltaY = DeltaThingY + CountY * PEDPATH_CELL_SIZE;

                DotProductSide = Side.x * DeltaX + Side.y * DeltaY;
                if (ABS(DotProductSide) < HalfWidth)
                {
                    DotProductFront = DeltaX * Forward.x + DeltaY * Forward.y;
                    // |= rather than Android's =: the original reads the byte once and stores it back with
                    // `or dl, 1`, and cl only emits that read-modify-write for an |; `= true` is `mov byte ptr [ecx], 1`
                    if (DotProductFront < LengthFront && DotProductFront > LengthBack)
                        aNodes[CountX][CountY].BlockedState |= true;
                }
            }
        }
    }
}
