// config/functions.csv files these seven under localisation.cpp, as placeholders after its last function. They are
// Android's obrstr.cpp, in its order (#176)
#include "obrstr.h"

#include "Debug.h"

#include <string.h>

char obrstr[128];
char obrstr2[128];

void IntToStr(int32 InNum, char* pString)
{
    int16 Index = 0;
    int16 Digits;
    int16 Digit;
    int16 Num;
    int16 Test;

    if (InNum < 0)
    {
        pString[Index++] = '-';
        InNum = -InNum;
    }

    Digits = 1;
    Test = InNum;
    // `cmp cx, 0Ah; jl` in the original: `>= 10`, where Android has `> 9`, which clang gives the same code
    while (Test >= 10)
    {
        Digits++;
        Test /= 10;
    }

    for (Digit = 0; Digit < Digits; Digit++)
    {
        Num = InNum % 10;
        InNum /= 10;
        pString[Index + Digits - 1 - Digit] = '0' + Num;
    }

    pString[Index + Digits] = '\0';
}

void ObrInt(int32 Num)
{
    IntToStr(Num, obrstr);
    CDebug::DebugAddText(obrstr);
}

void ObrInt2(int32 Num1, int32 Num2)
{
    IntToStr(Num1, obrstr);
    strcat(obrstr, "  ");
    IntToStr(Num2, obrstr2);
    strcat(obrstr, obrstr2);
    CDebug::DebugAddText(obrstr);
}

void ObrInt3(int32 Num1, int32 Num2, int32 Num3)
{
    IntToStr(Num1, obrstr);
    strcat(obrstr, "  ");
    IntToStr(Num2, obrstr2);
    strcat(obrstr, obrstr2);
    strcat(obrstr, "  ");
    IntToStr(Num3, obrstr2);
    strcat(obrstr, obrstr2);
    CDebug::DebugAddText(obrstr);
}

void ObrInt4(int32 Num1, int32 Num2, int32 Num3, int32 Num4)
{
    IntToStr(Num1, obrstr);
    strcat(obrstr, "  ");
    IntToStr(Num2, obrstr2);
    strcat(obrstr, obrstr2);
    strcat(obrstr, "  ");
    IntToStr(Num3, obrstr2);
    strcat(obrstr, obrstr2);
    strcat(obrstr, "  ");
    IntToStr(Num4, obrstr2);
    strcat(obrstr, obrstr2);
    CDebug::DebugAddText(obrstr);
}

void ObrInt5(int32 Num1, int32 Num2, int32 Num3, int32 Num4, int32 Num5)
{
    IntToStr(Num1, obrstr);
    strcat(obrstr, "  ");
    IntToStr(Num2, obrstr2);
    strcat(obrstr, obrstr2);
    strcat(obrstr, "  ");
    IntToStr(Num3, obrstr2);
    strcat(obrstr, obrstr2);
    strcat(obrstr, "  ");
    IntToStr(Num4, obrstr2);
    strcat(obrstr, obrstr2);
    strcat(obrstr, "  ");
    IntToStr(Num5, obrstr2);
    strcat(obrstr, obrstr2);
    CDebug::DebugAddText(obrstr);
}

void ObrInt6(int32 Num1, int32 Num2, int32 Num3, int32 Num4, int32 Num5, int32 Num6)
{
    IntToStr(Num1, obrstr);
    strcat(obrstr, "  ");
    IntToStr(Num2, obrstr2);
    strcat(obrstr, obrstr2);
    strcat(obrstr, "  ");
    IntToStr(Num3, obrstr2);
    strcat(obrstr, obrstr2);
    strcat(obrstr, "  ");
    IntToStr(Num4, obrstr2);
    strcat(obrstr, obrstr2);
    strcat(obrstr, "  ");
    IntToStr(Num5, obrstr2);
    strcat(obrstr, obrstr2);
    strcat(obrstr, "  ");
    IntToStr(Num6, obrstr2);
    strcat(obrstr, obrstr2);
    CDebug::DebugAddText(obrstr);
}
