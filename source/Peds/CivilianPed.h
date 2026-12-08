#pragma once

#include "../Core/dma.h"
#include "Ped.h"
#include "../ModelInfo/PedModelInfo.h"

class CCivilianPed : public CPed
{
public:
    CCivilianPed(ePedType, uint32);
    virtual ~CCivilianPed();
    virtual void ProcessControl();
};
