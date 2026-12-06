#include "localisation.h"

#include "../FrontEnd/Frontend.h"

bool CLocalisation::frenchGame;
bool CLocalisation::germanGame;
bool CLocalisation::nastyGame;

void CLocalisation::Initialise()
{
    nastyGame = true;
    germanGame = false;
    frenchGame = false;
}

void CLocalisation::SetNormalGame()
{
    nastyGame = true;
    frenchGame = false;
    germanGame = false;
}

void CLocalisation::SetFrenchGame()
{
    frenchGame = true;
    germanGame = false;
    nastyGame = true;
}

// The getters return their flags as 0 or 1 (the bool is compared with 0)
bool CLocalisation::GermanGame()
{
    if (germanGame)
        return true;
    return false;
}

bool CLocalisation::Metric()
{
    if (FrontEndMenuManager.m_PrefsLanguage == LANGUAGE_ENGLISH)
        return false;
    return true;
}

bool CLocalisation::Blood()
{
    return true;
}

// unlike the rest, this one's true here whatever nastyGame is
bool CLocalisation::KickingWhenDown()
{
    return true;
}

bool CLocalisation::ShootLimbs()
{
    if (!nastyGame)
        return false;
    return true;
}

bool CLocalisation::KnockDownPeds()
{
    if (!nastyGame)
        return false;
    return true;
}

bool CLocalisation::KillFrenzy()
{
    if (!nastyGame)
        return false;
    return true;
}

bool CLocalisation::StealFromDeadPed()
{
    if (!nastyGame)
        return false;
    return true;
}

bool CLocalisation::KillPeds()
{
    if (!nastyGame)
        return false;
    return true;
}

bool CLocalisation::PedsOnFire()
{
    if (!nastyGame)
        return false;
    return true;
}
