#pragma once

#include "Core/Macro.h"
#include "Core/Platform/common.h"
#include "Core/_crt_extensions.h"

// clang-format off
#include <rw.h>
#include "Renderer/RwStuff/RwHelpers.h"
// clang-format on

#include "Animation/AnimManager.h"
#include "Collision/ColStore.h"
#include "Core/FileMgr.h"
#include "Core/Maths/Matrix.h"
#include "Core/Maths/Quaternion.h"
#include "Core/Timer.h"
#include "Renderer/Color.h"
#include "Renderer/Draw.h"
#include "Renderer/Pipes/CustomCarEnvMapPipeline.h"
#include "Renderer/RwStuff/TxdStore.h"
#include "Renderer/World/Effects/SpecialFX.h"
#include "Renderer/World/PointLights.h"
#include "Renderer/World/Renderer.h"
#include "World/EntryExits.h"
#include "World/Plants/PC_PlantsMgr.h"
#include "World/Streaming/Streaming.h"
#include "World/Weather/Clock.h"
#include "World/Weather/Weather.h"
