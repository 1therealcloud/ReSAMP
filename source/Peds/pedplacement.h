// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"

class CEntity;
class CPed;
class CVector;

class CPedPlacement
{
public:
    static CEntity* IsPositionClearOfCars(const CVector* pCoors);
    static CEntity* IsPositionClearOfCars(const CPed* pPed);
    static bool FindZCoorForPed(CVector* pCoors);
};
