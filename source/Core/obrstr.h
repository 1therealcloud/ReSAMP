#pragma once

#include "dma.h"

// defined in obrstr.cpp; which header declares them isn't in the DWARF (this one, unconfirmed)
extern char obrstr[128];
extern char obrstr2[128];
void IntToStr(int32 InNum, char* pString);
void ObrInt(int32 Num);
void ObrInt2(int32 Num1, int32 Num2);
void ObrInt3(int32 Num1, int32 Num2, int32 Num3);
void ObrInt4(int32 Num1, int32 Num2, int32 Num3, int32 Num4);
void ObrInt5(int32 Num1, int32 Num2, int32 Num3, int32 Num4, int32 Num5);
void ObrInt6(int32 Num1, int32 Num2, int32 Num3, int32 Num4, int32 Num5, int32 Num6);
