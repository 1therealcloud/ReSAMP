#pragma once

#include "platform/common.h"

// #pragma todo("text") | fixme("text")
#define _STR(x) #x
#define STR(x) _STR(x)
// "file(line) : " format, so vs makes it clickable in output
#define FILE_LINE __FILE__ "(" STR(__LINE__) ") : "

// usage: #pragma todo("text")
#define todo(msg) message(FILE_LINE "TODO: " msg)
#define fixme(msg) message(FILE_LINE "FIXME: " msg)

// gcc and clang don't expand an unknown pragma, so they skip these: quietly (gcc before 13 also needs
// -Wno-unknown-pragmas, its preprocessor ignores this)
#if defined(COMPILER_GCC) || defined(COMPILER_CLANG)
#pragma GCC diagnostic ignored "-Wunknown-pragmas"
#endif

// clang-format off
#include <rw.h>
#include "RwStuff/RwHelpers.h"
// clang-format on

#include "Animation/AnimManager.h"
#include "Collision/ColStore.h"
#include "Control/entryexits.h"
#include "Control/shopping.h"
#include "Core/Clock.h"
#include "Core/FileMgr.h"
#include "Core/Timer.h"
#include "FrontEnd/loadingscreen.h"
#include "Maths/Quaternion.h"
#include "Maths/matrix.h"
#include "Pipes/MBR/CustomCarEnvMapPipeline.h"
#include "Pipes/PC_PlantsMgr.h"
#include "Renderer/Draw.h"
#include "Renderer/Renderer.h"
#include "Renderer/Streaming.h"
#include "Renderer/color.h"
#include "Renderer/pointlights.h"
#include "Renderer/specialfx.h"
#include "Renderer/weather.h"
#include "RwStuff/TxdStore.h"
