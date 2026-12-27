#pragma once

#include "../Scripts/Native/CarMod.h"

// the core calls (join, players, vehicles, chat, spawn...)
void RegisterRPCs();

void NetCarModEvent(eCarModEvent Event, CVehicle* pVehicle, int32 Param1, int32 Param2);
