#pragma once

#include "dma.h"

class CVector;

class CDebug
{
public:
    int32 NumMessagesInReleaseMode;
    static int16 ms_nCurrentTextLine;
    static void DebugInitTextBuffer();
};

void SetupExceptionHandler();
uint32* GetReturnAddress();
uint32* GetStackPointer();

extern char gString[352];
// the stats screen builds its lines in this
extern char gString2[352];
