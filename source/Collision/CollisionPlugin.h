#pragma once

#include "ColModel.h"

#include <optional>

class CCollisionPlugin
{
public:
    static bool PluginAttach();
    // where the collision in the clumps this thread reads goes, null to leave it
    static void ReadInto(std::optional<CColModel>* pCollision);
};
