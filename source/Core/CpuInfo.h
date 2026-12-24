#pragma once

#include "_types.h"

// what the log says about the processor
class CCpuInfo
{
public:
    // "unknown" if it doesn't tell
    static const char* GetName();
    // logical cores
    static int32 GetNumThreads();
    // the simd sets both the processor and the system support, separated by spaces, empty if there are none
    static const char* GetInstructionSets();
    // for picking a loop's version, see Maths/SIMD.h
    static bool HasAVX2();
};
