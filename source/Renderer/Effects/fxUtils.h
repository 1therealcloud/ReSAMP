#pragma once

#include "../../Core/_types.h"

FILE* OpenFile(const char* pFilename, const char* pReadString);
// the effects' loaders' line buffer, ReadLine's maxLen
#define FX_LINE_LENGTH 256

bool ReadLine(FILE* id, char* pLine, int32 maxLen);
int32 CloseFile(FILE* id);

class FxPrtMult_c
{
public:
    float m_red;
    float m_green;
    float m_blue;
    float m_alpha;
    float m_size;
    float m_rot;
    float m_life;
    FxPrtMult_c();
    FxPrtMult_c(float red, float green, float blue, float alpha, float size, float rot, float life);
    void SetUp(float red, float green, float blue, float alpha, float size, float rot, float life);
};
