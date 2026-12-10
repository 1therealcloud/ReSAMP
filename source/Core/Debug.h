#pragma once

#include "dma.h"

class CVector;

class CDebug
{
public:
    int32 NumMessagesInReleaseMode;
    static int16 ms_nCurrentTextLine;
    static void DebugInitTextBuffer();
    static void DebugDisplayTextBuffer();
    static void DebugMessage(const char*, ...);
    static void DebugString(const char*, int32, int32);
    static void DebugSystemError(const char*, int32);
    static void DebugLine2D(float, float, float, float, int32, int32);
    static void DebugCircle2D(float, float, float, float, int32);
    static void RenderTheDebugLines();
    static void RenderTheDebugSpheres();
    static void RenderDebugSphere3D(float, float, float, float);
    static void RenderDebugSphere3DWithFaceTex(float, float, float, float);
    static void RenderTheDebugPolys();
    static void DebugPoly(float, float, float, float, float, float, float, float, float, uint8, uint8, uint8, bool);
    static void PrintToScreenCoors(char*, int16, int16);
    static void PrintBufferedStringsToScreen();
    static void Open();
    static void Close();
    static void DumpGameInfo();
};

void SetupExceptionHandler();
uint32* GetReturnAddress();
uint32* GetStackPointer();

extern char gString[];
// the stats screen builds its lines in this
extern char gString2[352];
