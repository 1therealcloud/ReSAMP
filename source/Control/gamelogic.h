// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Core/dma.h"
#include "../Maths/Vector.h"

// the restart after a death (Update, RestorePlayerStuffDuringResurrection): waits in ms, fades in seconds. Real names
// unknown here and below: Android has the literals
#define RESTART_WAIT_BEFORE_FADE 3000 // from the death to the fade out
#define RESTART_FADE_OUT_TIME 2.0f
#define RESTART_FADE_IN_TIME 3.0f
#define RESTART_CLEAR_AREA_RANGE 4000.0f // ClearExcitingStuffFromArea's range
#define RESTART_PASS_TIME_MINUTES 720    // the 12 game hours a death takes

#define DEATH_HOSPITAL_FEE 100

#define PASS_TIME_PICKUP_MS_PER_MINUTE 1000 // what PassTime hands CPickups::PassTime per minute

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
    // From the DWARF: an anonymous enum in the original's CGameLogic (gamelogic.h line 32), GameState's values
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
    static void PassTime(uint32 GameMinutes);
    static float CalcDistanceToForbiddenTrainCrossing(CVector Point, CVector Forward, bool bIgnoreSpeed, CVector* pVecToBarrier);
};
