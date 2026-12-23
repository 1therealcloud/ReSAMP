#pragma once

#include "../Core/Maths/Vector.h"
#include "../Core/dma.h"

// the restart after a death (Update, RestorePlayerStuffDuringResurrection): waits in ms, fades in seconds
#define RESTART_WAIT_BEFORE_FADE 3000 // from the death to the fade out
#define RESTART_FADE_OUT_TIME 2.0f
#define RESTART_FADE_IN_TIME 3.0f
#define RESTART_CLEAR_AREA_RANGE 4000.0f // ClearExcitingStuffFromArea's range

#define DEATH_HOSPITAL_FEE 100

// the forbidden territories' point counts
#define NUM_AREA_SANFRAN_POINTS 9
#define NUM_AREA_LASVEGAS_POINTS 10

class CPed;
class CPlayerPed;
class CVehicle;
class CWeapon;

class CGameLogic
{
public:
    // GameState's values
    enum
    {
        GAMESTATE_PLAYING,
        GAMESTATE_DEATH,
    };

    static uint8 GameState;
    static uint32 TimeOfLastEvent;
    static void InitAtStartOfGame();
    static void Update();
    static void SortOutStreamingAndMemory(const CVector& posn, float heading);
    static void RestorePlayerStuffDuringResurrection(CPlayerPed* pPlayerPed, CVector NewCoors, float NewHeading);
    static float CalcDistanceToForbiddenTrainCrossing(CVector Point, CVector Forward, bool bIgnoreSpeed, CVector* pVecToBarrier);
};
