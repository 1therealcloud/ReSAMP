#pragma once

#include <windows.h>

// InitGame's per-model vehicle counts (400..611)
void SetRequiredVehicleModels(const uint8 byteCounts[212]);

// sa-mp scales the streaming memory budget by physical memory
unsigned int GetStreamingBudget();
