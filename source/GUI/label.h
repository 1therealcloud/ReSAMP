#pragma once

#include <windows.h>

class CVector;

// 3d text label renderer used by the label pool, chat bubbles and debug labels
class CLabel
{
public:
    CLabel();
    ~CLabel();

    bool HasLineOfSight(float x, float y, float z);
    void Begin();
    void End();
    // testLOS hides the label behind walls like samp's 5th argument
    void Draw(const CVector* position, const char* text, uint32 color, bool shadow, bool testLOS);
};

extern CLabel* pLabel;
