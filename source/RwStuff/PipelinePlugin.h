#pragma once

#include "../Core/dma.h"

#include <rpworld.h>
#include <rwcore.h>

RwBool PipelinePluginAttach();
const uint32 GetPipelineID(RpAtomic* pAtomic);
uint32 SetPipelineID(RpAtomic* pAtomic, uint32 pipelineID);
