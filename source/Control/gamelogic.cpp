#include "gamelogic.h"
#include "../Audio/AudioEngine.h"
#include "../Audio/PC/GlobalSpeechContexts.h"
#include "../Audio/audiozones.h"
#include "../Collision/Collision.h"
#include "../Core/Camera.h"
#include "../Core/Clock.h"
#include "../Core/Fire.h"
#include "../Core/Game.h"
#include "../Core/General.h"
#include "../Core/Pad.h"
#include "../Core/Stats.h"
#include "../Core/TimeCycle.h"
#include "../Core/Timer.h"
#include "../Core/World.h"
#include "../Core/player.h"
#include "../Core/references.h"
#include "../FrontEnd/hud.h"
#include "../Maths/Maths.h"
#include "../ModelInfo/VehicleModelInfo.h"
#include "../Renderer/mblur.h"
#include "../Task/TaskTypes.h"
#include "../Text/messages.h"
#include "../Text/text.h"
#include "../Vehicles/Automobile.h"
#include "../Vehicles/Bike.h"
#include "../Vehicles/WaterLevel.h"
#include "../Weapons/WeaponEffects.h"
#include "garages.h"
#include "pickups.h"
#include "restart.h"
#include "shopping.h"
#include "../Clothes/clothes.h"
#include "../Peds/Ped.h"
#include "../Peds/PedIntelligence.h"
#include "../Renderer/PostEffects.h"
#include "../Weapons/Weapon.h"
#include "../Core/Renderer.h"
#include "../Peds/PlayerPed.h"
#include "../Renderer/Streaming.h"
#include "../Vehicles/Vehicle.h"
#include "../Weapons/WeaponInfo.h"
#include "entryexits.h"

uint8 CGameLogic::GameState;
uint32 CGameLogic::TimeOfLastEvent;

void CGameLogic::InitAtStartOfGame()
{
    GameState = GAMESTATE_PLAYING;
    TimeOfLastEvent = 0;
}

void CGameLogic::Update()
{
    CPlayerInfo* pPlayerInfo;
    uint32 TimeSinceEvent, OldTimeSinceEvent;
    float NewHeading;
    CVector vCurrentPos;

    // sa-mp: the local player only, no second player
    pPlayerInfo = &CWorld::Players[0];
    if (pPlayerInfo->pPed && pPlayerInfo->PlayerState == CPlayerInfo::PLAYERSTATE_PLAYING)
    {
        if (pPlayerInfo->pPed->GetPedState() == PED_DEAD || (pPlayerInfo->pPed->GetPedState() == PED_DIE && pPlayerInfo->pPed->m_nPedFlags.bIsDyingStuck))
        {
            pPlayerInfo->pPed->ClearAdrenaline();
            pPlayerInfo->KillPlayer();
            GameState = GAMESTATE_DEATH;
            TimeOfLastEvent = CTimer::GetTimeInMilliseconds();
        }
    }

    switch (GameState)
    {
        case GAMESTATE_PLAYING:
            break;
        case GAMESTATE_DEATH:
        {
            CWeaponEffects::ClearCrossHairs();

            OldTimeSinceEvent = CTimer::GetPreviousTimeInMilliseconds() - TimeOfLastEvent;
            TimeSinceEvent = CTimer::GetTimeInMilliseconds() - TimeOfLastEvent;

            if (TimeSinceEvent > RESTART_WAIT_BEFORE_FADE && OldTimeSinceEvent <= RESTART_WAIT_BEFORE_FADE)
            {
                TheCamera.SetFadeColour(0, 0, 0);
                TheCamera.Fade(RESTART_FADE_OUT_TIME, CCamera::FADE_OUT);
            }

            if (TimeSinceEvent > RESTART_WAIT_BEFORE_FADE && !TheCamera.m_bFading)
            {
                CVector Temp;

                if (pPlayerInfo->Score > 0)
                {
                    pPlayerInfo->Score = MAX(0, pPlayerInfo->Score - DEATH_HOSPITAL_FEE);
                }
                pPlayerInfo->pPed->ClearWeapons();

                pPlayerInfo->PlayerState = CPlayerInfo::PLAYERSTATE_PLAYING;
                GameState = GAMESTATE_PLAYING;

                if (pPlayerInfo->pPed->m_nPedFlags.bInVehicle && pPlayerInfo->pPed->m_pMyVehicle)
                {
                    if (pPlayerInfo->pPed->m_pMyVehicle->pDriver == pPlayerInfo->pPed)
                    {
                        CLEAR_REFERENCE(pPlayerInfo->pPed->m_pMyVehicle->pDriver);
                        pPlayerInfo->pPed->m_pMyVehicle->pDriver = NULL;

                        if (pPlayerInfo->pPed->m_pMyVehicle->GetStatus() != STATUS_WRECKED)
                        {
                            pPlayerInfo->pPed->m_pMyVehicle->SetStatus(STATUS_ABANDONED);
                        }
                    }
                    else
                    {
                        pPlayerInfo->pPed->m_pMyVehicle->RemovePassenger(pPlayerInfo->pPed);
                    }
                }

                CMessages::ClearMessages(false);
                CGarages::CloseHideOutGaragesBeforeSave();
                CWorld::ClearExcitingStuffFromArea(pPlayerInfo->GetPos(), RESTART_CLEAR_AREA_RANGE, true);

                vCurrentPos = pPlayerInfo->pPed->GetPosition();
                if (pPlayerInfo->pPed->m_pLastEntryExit)
                {
                    pPlayerInfo->pPed->m_pLastEntryExit->GetPositionRelativeToOutsideWorld(vCurrentPos);
                }

                CRestart::FindClosestHospitalRestartPoint(vCurrentPos, &Temp, &NewHeading);

                RestorePlayerStuffDuringResurrection(pPlayerInfo->pPed, Temp, NewHeading);

                SortOutStreamingAndMemory(pPlayerInfo->pPed->GetPosition(), pPlayerInfo->pPed->GetHeading());
                TheCamera.ResetCamShakeForce();
                TheCamera.SetMotionBlur(0, 0, 0, 0, 0);
                CPad::GetPad(0)->StopShaking(0);

                CReferences::RemoveReferencesToPlayer();

                CPad::GetPad(CWorld::PlayerInFocus)->DisablePlayerControls = 0;

                TheCamera.SetFadeColour(0, 0, 0);
                TheCamera.Fade(RESTART_FADE_IN_TIME, CCamera::FADE_IN);
            }
            break;
        }
    }
}

void CGameLogic::SortOutStreamingAndMemory(const CVector& posn, float heading)
{
    CTimer::Stop();
    float farClip = CTimeCycle::FindFarClipForCoors(posn);
    ((rw::Camera*)TheCamera)->setFarPlane(farClip);
    CStreaming::FlushRequestList();
    // sa-mp: no DeleteRwObjectsAfterDeath, it would drop the server's objects
    CStreaming::RemoveUnusedModelsInLoadedList();
    CGame::DrasticTidyUpMemory(true);
    CStreaming::LoadSceneCollision(posn);
    CRenderer::RequestObjectsInDirection(posn, heading, STRFLAG_LOADSCENE);
    CStreaming::LoadScene(posn);
    CTimer::Update();
}

void CGameLogic::RestorePlayerStuffDuringResurrection(CPlayerPed* pPlayerPed, CVector NewCoors, float NewHeading)
{
    CPlayerInfo* pPlayer;

    pPlayer = pPlayerPed->GetPlayerInfoForThisPlayerPed();
    pPlayerPed->m_nHealth = pPlayer->MaxHealth;
    pPlayerPed->m_nArmour = 0.0f;
    pPlayerPed->m_nFlags.bIsVisible = true;
    pPlayerPed->m_nTimeOfDeath = 0;
    pPlayerPed->m_nPedFlags.bDoBloodyFootprints = false;
    pPlayerPed->m_nPhysicalFlags.bRenderScorched = false;

    pPlayerPed->GetPlayerData()->m_nDrunkenness = 0;
    pPlayerPed->GetPlayerData()->m_bFadeDrunkenness = false;
    CMBlur::ClearDrunkBlur();

    pPlayerPed->ClearAdrenaline();
    pPlayerPed->ResetSprintEnergy();

    if (pPlayerPed->m_pFire)
    {
        pPlayerPed->m_pFire->m_bCreatedByScript = false;
        pPlayerPed->m_pFire->Extinguish();
        pPlayerPed->m_pFire = NULL;
    }

    pPlayerPed->m_PedAudioEntity.TurnOffJetPack();

    pPlayerPed->m_nPedFlags.bInVehicle = false;
    CLEAR_REFERENCE(pPlayerPed->m_pMyVehicle);
    pPlayerPed->m_pMyVehicle = NULL;

    pPlayerPed->RestartNonPartialAnims();

    pPlayer->MakePlayerSafe(false, PLAYER_SAFE_EXTINGUISH_RANGE);

    pPlayerPed->m_nFlags.bRemoveFromWorld = false;
    pPlayerPed->ClearWeaponTarget();
    pPlayerPed->SetInitialState();


    pPlayerPed->Teleport(NewCoors + CVector(0.0f, 0.0f, 1.0f), false);
    pPlayerPed->SetMoveSpeed(0.0f, 0.0f, 0.0f);

    pPlayerPed->m_fCurrentHeading = DEGTORAD(NewHeading);
    pPlayerPed->m_fDesiredHeading = pPlayerPed->m_fCurrentHeading;
    pPlayerPed->SetHeading(DEGTORAD(NewHeading));

    CWorld::ClearSpaceForMissionEntity(NewCoors, pPlayerPed);
    CWorld::ClearExcitingStuffFromArea(NewCoors, RESTART_CLEAR_AREA_RANGE, true);
    pPlayerPed->RestoreHeadingRate();

    pPlayerPed->SetAreaCode(AREA_MAIN_MAP);
    pPlayerPed->m_pLastEntryExit = NULL;
    CEntryExitManager::ClearEntryExitStack();

    CGame::currArea = AREA_MAIN_MAP;
    CStreaming::RemoveBuildingsNotInArea(AREA_MAIN_MAP);

    TheCamera.SetCameraDirectlyBehindForFollowPed_CamOnAString();
    TheCamera.RestoreWithJumpCut();

    CReferences::RemoveReferencesToPlayer();
    CGarages::PlayerArrestedOrDied();
    CStats::SetStatValue(KILLS_SINCE_LAST_CHECKPOINT, 0.0f);

    CShopping::RemoveLoadedShop();

    CWorld::Remove(pPlayerPed);
    CWorld::Add(pPlayerPed);

    CHud::ResetWastedText();

    CPostEffects::m_waterEnable = false;

    CTimeCycle::StopExtraColour(false);
    CPostEffects::EffectsOff();

    CAudioZones::Update(true, NewCoors);
    CWaterLevel::FindNearestWaterAndItsFlow();
    TheCamera.DistanceToWater = 99999.9f;
}

static CVector AreaSanFran[NUM_AREA_SANFRAN_POINTS] = {
    CVector(28.0f, -3000.0f, 0.0f),  CVector(-30.0f, -1280.0f, 0.0f),  CVector(-148.0f, -911.0f, 0.0f),  CVector(-487.0f, -372.0f, 0.0f),   CVector(-1028.0f, -424.0f, 0.0f),
    CVector(-1145.0f, 479.0f, 0.0f), CVector(-1461.0f, 1488.0f, 0.0f), CVector(-3000.0f, 1668.0f, 0.0f), CVector(-3000.0f, -3000.0f, 0.0f),
};

static CVector AreaLasVegas[NUM_AREA_LASVEGAS_POINTS] = {
    CVector(3000.0f, 535.0f, 0.0f),   CVector(1759.0f, 576.0f, 0.0f),   CVector(989.0f, 693.0f, 0.0f),    CVector(-128.0f, 490.0f, 0.0f),   CVector(-845.0f, 707.0f, 0.0f),
    CVector(-1477.0f, 1677.0f, 0.0f), CVector(-2154.0f, 2497.0f, 0.0f), CVector(-2971.0f, 2180.0f, 0.0f), CVector(-3000.0f, 3000.0f, 0.0f), CVector(3000.0f, 3000.0f, 0.0f),
};

float CGameLogic::CalcDistanceToForbiddenTrainCrossing(CVector Point, CVector Forward, bool bIgnoreSpeed, CVector* pVecToBarrier)
{
    float MinDistance = 100000.0f, Dist;
    CVector Bridge;

    if (CStats::GetStatValue(CITIES_PASSED) == 0.0f)
    {
        Bridge = CVector(82.0f, -1021.0f, 0.0f);
        if (DotProduct(Bridge - Point, Forward) > 0.0f || bIgnoreSpeed)
        {
            Dist = (Point - Bridge).Magnitude2D();
            if (Dist < MinDistance)
            {
                MinDistance = Dist;
                *pVecToBarrier = Bridge - Point;
            }
        }
    }

    if (CStats::GetStatValue(CITIES_PASSED) == 1.0f)
    {
        Bridge = CVector(-1568.0f, 537.0f, 0.0f);
        if (DotProduct(Bridge - Point, Forward) > 0.0f || bIgnoreSpeed)
        {
            Dist = (Point - Bridge).Magnitude2D();
            if (Dist < MinDistance)
            {
                MinDistance = Dist;
                *pVecToBarrier = Bridge - Point;
            }
        }
    }

    if (CStats::GetStatValue(CITIES_PASSED) <= 1.0f)
    {
        Bridge = CVector(2770.0f, 277.0f, 0.0f);
        if (DotProduct(Bridge - Point, Forward) > 0.0f || bIgnoreSpeed)
        {
            Dist = (Point - Bridge).Magnitude2D();
            if (Dist < MinDistance)
            {
                MinDistance = Dist;
                *pVecToBarrier = Bridge - Point;
            }
        }
    }

    return MinDistance;
}
