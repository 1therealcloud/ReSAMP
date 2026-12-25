// the brightness setting, a curve over the finished frame
#pragma once

#include "../Core/_types.h"

class CGamma
{
public:
    float m_field4;
    float m_field8; // the last gamma set
    CGamma();
    ~CGamma();
    void init();
    void setGamma(float fGamma, bool bApply);
};
extern CGamma GammaTable;
