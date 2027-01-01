#pragma once

#include "../../base.h"

// the textures ConvertDxtToEtc made, in cache\textures.bin: one is converted once and read from there afterwards.
// key is the hash of what it was made of, size is of all its levels

bool ReadEtcCache(uint64 key, uint8* pDst, uint32 size);
void AddToEtcCache(uint64 key, const uint8* pSrc, uint32 size);
