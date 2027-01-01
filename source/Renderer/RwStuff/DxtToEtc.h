#pragma once

#include "../../base.h"

// the pc txds' dxt textures for the gpus that only read etc2, nearly all phones': unpacked they take 4 to 8 times more.
// dxt is 1, 3 or 5. without alpha a block becomes 8 bytes (etc2 rgb8), with it 16 (etc2 rgba8)

// false if a level of this height can't be turned upside down by blocks
bool CanConvertDxtToEtc(uint32 height);
// the whole level, its last row comes first as librw has them
void ConvertDxtToEtc(uint8* pDst, const uint8* pSrc, int32 dxt, bool bAlpha, uint32 width, uint32 height);
