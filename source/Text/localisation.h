#pragma once

#include "../Core/dma.h"

class CLocalisation
{
public:
    static bool frenchGame;
    static bool germanGame;
    static bool nastyGame;
    static void Initialise();
    static void SetNormalGame();
    static void SetFrenchGame();
    static bool GermanGame();
    static bool Metric();
    static bool Blood();
    static bool KickingWhenDown();
    static bool ShootLimbs();
    static bool KnockDownPeds();
    static bool KillFrenzy();
    static bool PedsOnFire();
    static bool KillPeds();
};
