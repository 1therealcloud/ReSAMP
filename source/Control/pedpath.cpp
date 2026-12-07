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

void CPedPath::AddNodeToList(CPedPathNode* pNode, int16 Dist, CPedPathNode* pDistList)
{
    pNode->pNext = pDistList[Dist].pNext;
    pNode->pPrevious = &pDistList[Dist];
    if (pDistList[Dist].pNext)
        pDistList[Dist].pNext->pPrevious = pNode;
    pDistList[Dist].pNext = pNode;
    pNode->DistanceToTarget = Dist;
}
