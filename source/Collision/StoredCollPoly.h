#pragma once

#include "../Maths/Vector.h"

class CStoredCollPoly
{
public:
    CVector V1;
    CVector V2;
    CVector V3;
    bool bValidPolyStored;
    uint32 lighting;
};
