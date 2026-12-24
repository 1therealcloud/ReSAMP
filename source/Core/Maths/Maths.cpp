#include "Maths.h"

float CMaths::ms_SinTable[SIN_TABLE_SIZE];

void CMaths::InitMathsTables()
{
    for (int32 i = 0; i < SIN_TABLE_SIZE; i++)
        ms_SinTable[i] = Sin(i * (TWOPI / SIN_TABLE_SIZE));
}

float CMaths::NormalizeAngle(float fAngle)
{
    double dAngle = fAngle;
    if (dAngle > 180.0)
        dAngle -= 360.0;
    if (dAngle < -180.0)
        dAngle += 360.0;
    return (float)dAngle;
}

float CMaths::GetAngleDifference(float fFrom, float fTo)
{
    fTo = NormalizeAngle(fTo);
    fTo -= fFrom;
    return NormalizeAngle(fTo);
}
