#pragma once

#include "../Core/dma.h"
#include "../Scripts/onsctime.h"

class CVehicle;
class CZone;

class CPlaceName
{
    CZone* pNavZone;
    uint16 Timer;

public:
    CPlaceName();
    void Init();
    GxtChar* GetForMap(float x, float y);
    void Process();
    void Display();
};

class CCurrentVehicle
{
    CVehicle* pCurrentVehicle;

public:
    CCurrentVehicle();
    void Init();
    void Process();
    void Display();
};

class CUserDisplay
{
public:
    static CPlaceName PlaceName;
    static CCurrentVehicle CurrentVehicle;
    static COnscreenTimer OnscnTimer;
    static void Init();
    static void Process();
};
