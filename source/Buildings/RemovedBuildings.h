#pragma once

class CVector;

// RemoveBuildingForPlayer: out of the world until the next gmx or disconnect
void RemoveBuilding(int iModel, const CVector &vecPos, float fRadius);
void RestoreRemovedBuildings();
