#include "user.h"

#include "../Control/entryexits.h"
#include "../Core/Game.h"
#include "../Core/World.h"
#include "../Core/zones.h"
#include "../ModelInfo/ModelInfo.h"
#include "../ModelInfo/VehicleModelInfo.h"
#include "../Peds/PlayerPed.h"
#include "../Peds/player.h"
#include "../Text/text.h"
#include "../Vehicles/Vehicle.h"
#include "hud.h"

#include <tracy/Tracy.hpp>

#include <stddef.h>

CPlaceName CUserDisplay::PlaceName;
CCurrentVehicle CUserDisplay::CurrentVehicle;
COnscreenTimer CUserDisplay::OnscnTimer;

void CPlaceName::Init()
{
    pNavZone = NULL;
    Timer = 0;
}

GxtChar* CPlaceName::GetForMap(float x, float y)
{
    CVector PlayerPos;

    {
        CPed* pPlayerPed = CWorld::Players[CWorld::PlayerInFocus].pPed;

        if (pPlayerPed->m_nPedFlags.bInVehicle)
            PlayerPos = pPlayerPed->m_pMyVehicle->GetPosition();
        else
        {
            PlayerPos = pPlayerPed->GetPosition();
            CEntryExitManager::GetPositionRelativeToOutsideWorld(PlayerPos);
        }
    }

    CVector CursorPos(x, y, PlayerPos.z);
    CZone* CurrNavZone = CTheZones::FindSmallestZoneForPosition(&CursorPos, false);
    return CurrNavZone->GetTranslatedName();
}

void CPlaceName::Display()
{
    GxtChar* DisplayName = NULL;
    if (pNavZone)
        DisplayName = pNavZone->GetTranslatedName();
    CHud::SetZoneName((char*)DisplayName, false);
}

void CCurrentVehicle::Init()
{
    pCurrentVehicle = NULL;
}

void CCurrentVehicle::Display()
{
    const char* AsciiDisplayName;
    GxtChar* DisplayName;

    CBaseModelInfo* pModelInfo;

    if (pCurrentVehicle)
    {
        pModelInfo = CModelInfo::GetModelInfo(pCurrentVehicle->GetModelIndex());
        AsciiDisplayName = ((CVehicleModelInfo*)pModelInfo)->GetGameName();
        DisplayName = (GxtChar*)TheText.Get(AsciiDisplayName);
        CHud::SetVehicleName((char*)DisplayName);
    }
    else
        CHud::SetVehicleName(NULL);
}

void CUserDisplay::Init()
{
    PlaceName.Init();
    CurrentVehicle.Init();
    OnscnTimer.Init();
}

CPlaceName::CPlaceName()
{
    Init();
}

void CPlaceName::Process()
{
    CPed* pPlayerPed;
    CVector PlayerPos;
    CZone* CurrNavZone;

    pPlayerPed = CWorld::Players[CWorld::PlayerInFocus].pPed;
    if (pPlayerPed->m_nPedFlags.bInVehicle)
        PlayerPos = pPlayerPed->m_pMyVehicle->GetPosition();
    else
    {
        PlayerPos = pPlayerPed->GetPosition();
        CEntryExitManager::GetPositionRelativeToOutsideWorld(PlayerPos);
    }

    CurrNavZone = CTheZones::FindSmallestZoneForPosition(&PlayerPos, false);

    if (!CurrNavZone)
        Init();

    if (((CurrNavZone == pNavZone || CGame::currArea != AREA_MAIN_MAP) && pNavZone) || (CurrNavZone && pNavZone && CurrNavZone->TextLabel == pNavZone->TextLabel))
    {
        if (Timer > 0)
            Timer--;
    }
    else
    {
        pNavZone = CurrNavZone;
        Timer = 250;
    }

    Display();
}

CCurrentVehicle::CCurrentVehicle()
{
    Init();
}

void CCurrentVehicle::Process()
{
    CPlayerInfo* pLocalPlayer = &CWorld::Players[CWorld::PlayerInFocus];
    if (pLocalPlayer->pPed->m_nPedFlags.bInVehicle)
        pCurrentVehicle = pLocalPlayer->pPed->m_pMyVehicle;
    else
        pCurrentVehicle = NULL;
    Display();
}

void CUserDisplay::Process()
{
    ZoneScopedN("CUserDisplay::Process");
    PlaceName.Process();
    CurrentVehicle.Process();
    OnscnTimer.Process();
}
