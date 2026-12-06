#pragma once

// sa-mp's packed animation ids (1-based index into its anim name table), the CPed methods are declared in
// Ped.h

#include <windows.h>

class CPed;

#define NUM_SAMP_ANIMATIONS 1812

// 1-based id of "LIB:NAME", 0xffff when unknown
uint16 FindAnimation(const char* szLibrary, const char* szName);
// "LIB:NAME" for a 1-based id, null when out of range
const char* GetAnimationName(short sIndex);
