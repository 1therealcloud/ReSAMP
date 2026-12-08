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

void CDebug::DebugDisplayTextBuffer() {}

uint32* GetReturnAddress()
{
    return NULL;
}

uint32* GetStackPointer()
{
    return NULL;
}
