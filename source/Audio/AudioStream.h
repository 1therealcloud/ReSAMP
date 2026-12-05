#pragma once

// sa-mp's internet audio streams (PlayAudioStreamForPlayer), played through bass

#include "../Maths/Vector.h"

void AudioStreamPlay(const char* szURL, const CVector& vecPos, float fRadius, bool bUsePos);
// also called on disconnect and gmx, which wait for the worker; StopAudioStream doesn't
void AudioStreamStop(bool bWait = true);
// per frame, feeds the worker the radio volume and distance
void AudioStreamProcess();
