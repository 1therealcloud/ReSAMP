#include "Debug.h"

#include "../Vehicles/handlingMgr.h"
#include "Camera.h"

#include <stddef.h>

char gString[352];
char gString2[352];

int16 CDebug::ms_nCurrentTextLine;

void SetupExceptionHandler() {}

void CDebug::DebugInitTextBuffer()
{
    ms_nCurrentTextLine = 0;
}

void CDebug::DebugAddText(const char* pText) {}

void CDebug::DebugDisplayTextBuffer() {}

#if defined(_DEBUG)
void CDebug::DebugLine3D(float, float, float, float, float, float, uint32, uint32) {}

void CDebug::DebugLine3D(const CVector&, const CVector&, uint32, uint32) {}
#endif

uint32* GetReturnAddress()
{
    return NULL;
}

uint32* GetStackPointer()
{
    return NULL;
}
