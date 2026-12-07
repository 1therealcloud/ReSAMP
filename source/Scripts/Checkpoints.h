#pragma once

#include "../Core/dma.h"
#include "../Maths/Vector.h"

// SetPlayerCheckpoint / SetPlayerRaceCheckpoint state, drawn every frame
void CheckpointsSetNormal(const CVector& vecPos, float fSize);
void CheckpointsDisableNormal();
void CheckpointsSetRace(unsigned char byteType, const CVector& vecPos, const CVector& vecNext, float fSize);
void CheckpointsDisableRace();

void CheckpointsProcess();
void CheckpointsReset();

// the indicator shadow over an area. A CentreZ at or below SCRIPT_FIND_GROUND_Z puts it on the ground
void CheckpointsHighlightArea(u_native AreaID, float X1, float Y1, float X2, float Y2, float CentreZ);
