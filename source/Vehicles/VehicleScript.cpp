#include "../Control/carctrl.h"
#include "../Core/World.h"
#include "../ModelInfo/ModelUtil.h"
#include "../ModelInfo/VehicleModelInfo.h"
#include "../Peds/Ped.h"
#include "../Peds/PedIntelligence.h"
#include "../Peds/Population.h"
#include "../Renderer/CustomCarPlateMgr.h"
#include "../Renderer/HierarchyIds.h"
#include "Automobile.h"
#include "Bike.h"
#include "Vehicle.h"
#include "train.h"

#include <string.h>

#define VEHICLE_CREATE_LIFT 0.25f

// sa-mp's CVehicle ctor: COMMAND_CREATE_CAR and the script setup that follows it
CVehicle* CVehicle::CreateScriptVehicle(int iModel, const CVector& vecPos, float fRotation)
{
    CVector pos = vecPos;
    CVehicle* pVehicle = CCarCtrl::CreateCarForScript(iModel, pos, false);
    if (pVehicle)
    {
        // set_car_heading
        pVehicle->SetHeading(fRotation * 3.14159265f / 180.0f);
        pVehicle->UpdateRwMatrix();
        pVehicle->m_eDoorLockState = CARLOCK_UNLOCKED;
        pVehicle->nBodyDirtLevel = 0.0f;
        // set_petrol_tank_weakpoint 0, set_car_hydraulics 0, set_can_burst_car_tyres 0
        pVehicle->m_nVehicleFlags.bPetrolTankIsWeakPoint = false;
        pVehicle->hFlagsLocal &= ~HF_HYDRAULICS_INSTALLED;
        pVehicle->m_nVehicleFlags.bTyresDontBurst = true;
        // lifted a little, except bikes and boats
        if (pVehicle->GetBaseVehicleType() != VEHICLE_TYPE_BIKE && pVehicle->GetBaseVehicleType() != VEHICLE_TYPE_BOAT)
        {
            CVector vecPlace = vecPos;
            vecPlace.z += VEHICLE_CREATE_LIFT;
            pVehicle->SetPosition(vecPlace);
        }
    }
    return pVehicle;
}

// sa-mp's CVehicle ctor for trains: an engine with its carriages, or the next carriage of the last engine
CVehicle* CVehicle::CreateScriptTrain(int iModel, const CVector& vecPos, float fRotation, CVehicle* pLastTrain)
{
    CVehicle* pVehicle = nullptr;
    if (iModel == 569 || iModel == 570)
    {
        // carriages come out of the last engine's chain
        if (pLastTrain)
            pVehicle = ((CTrain*)pLastTrain)->pLinkedToBackward;
    }
    else
    {
        LoadModel(538);
        LoadModel(570);
        LoadModel(537);
        LoadModel(569);
        LoadModel(449);
        UInt32 config = iModel == 538 ? 5 : (iModel == 537 ? 3 : 9);
        CTrain* pEngine = nullptr;
        CTrain::CreateMissionTrain(vecPos, fRotation > 180.0f, config, &pEngine, nullptr, -1, -1, true);
        pVehicle = pEngine;
    }
    if (pVehicle)
    {
        if (pVehicle->pDriver)
        {
            CPed* pDriver = pVehicle->pDriver;
            pVehicle->RemoveDriver(false);
            CPopulation::RemovePed(pDriver);
        }
    }
    return pVehicle;
}

// sa-mp's CVehicle dtor: occupants out, tow link broken, then deleted (trains through the mission train list)
// COMMAND_WARP_CHAR_FROM_CAR_TO_COORD: tasks flushed, placed with its base on the coords
static void WarpPedFromCar(CPed* pPed, CVector vecPos)
{
    // deviation: the ped is set out of the car first, where the opcode only flushes and teleports
    pPed->RemoveFromVehicle();
    pPed->GetPedIntelligence()->FlushImmediately(true);
    vecPos.z += pPed->GetDistanceFromCentreOfMassToBaseOfModel();
    pPed->Teleport(vecPos, false);
}

void CVehicle::DestroyScriptVehicle(CVehicle* pVehicle)
{
    // sa-mp's RemovePassengers: each occupant warped out 2 above the car
    CVector vecOut = pVehicle->GetPosition();
    vecOut.z += 2.0f;
    if (pVehicle->pDriver)
        WarpPedFromCar(pVehicle->pDriver, vecOut);
    for (int i = 0; i < pVehicle->m_nMaxPassengers; i++)
        if (pVehicle->pPassengers[i])
            WarpPedFromCar(pVehicle->pPassengers[i], vecOut);
    // anything the set out left behind
    for (int i = 0; i < pVehicle->m_nMaxPassengers; i++)
        if (pVehicle->pPassengers[i])
            pVehicle->RemovePassenger(pVehicle->pPassengers[i]);
    if (pVehicle->pDriver)
        pVehicle->RemoveDriver(false);
    if (pVehicle->m_pVehicleBeingTowed || pVehicle->m_pTowingVehicle)
        pVehicle->BreakTowLink();

    int iModel = pVehicle->GetModelIndex();
    if (iModel == 537 || iModel == 538)
    {
        CTrain::RemoveOneMissionTrain((CTrain*)pVehicle);
    }
    else if (iModel != 569 && iModel != 570)
    {
        // delete_car
        CWorld::Remove(pVehicle);
        CWorld::RemoveReferencesToDeletedObject(pVehicle);
        delete pVehicle;
    }
    // carriages go with their engine
}

void CVehicle::ApplyDamageStatus(DWORD dwPanels, DWORD dwDoors, BYTE byteLights, BYTE byteTires)
{
    int type = GetVehicleType();
    if (GetBaseVehicleType() == VEHICLE_TYPE_CAR)
    {
        CAutomobile* pCar = (CAutomobile*)this;
        if (type == VEHICLE_TYPE_CAR || type == VEHICLE_TYPE_PLANE || type == VEHICLE_TYPE_MONSTERTRUCK || type == VEHICLE_TYPE_QUADBIKE)
        {
            if (dwPanels || dwDoors || byteLights)
            {
                pCar->Damage.m_Panels = dwPanels;
                pCar->Damage.m_Door[0] = (uint8)(dwDoors);
                pCar->Damage.m_Door[1] = (uint8)(dwDoors >> 8);
                pCar->Damage.m_Door[2] = (uint8)(dwDoors >> 16);
                pCar->Damage.m_Door[3] = (uint8)(dwDoors >> 24);
                pCar->Damage.m_Lights = byteLights;
                pCar->SetupDamageAfterLoad();
            }
            else if (pCar->Damage.m_Panels || pCar->Damage.m_Lights || pCar->Damage.m_Door[0] || pCar->Damage.m_Door[1] || pCar->Damage.m_Door[2] || pCar->Damage.m_Door[3])
            {
                pCar->Fix();
            }
        }
    }
    ApplyTireStatus(byteTires);
}

void CVehicle::ApplyTireStatus(BYTE byteTires)
{
    if (GetBaseVehicleType() == VEHICLE_TYPE_CAR)
    {
        CAutomobile* pCar = (CAutomobile*)this;
        // sa-mp tyre bits are rear right first
        pCar->Damage.m_Wheel[3] = byteTires & 1;
        pCar->Damage.m_Wheel[2] = (byteTires >> 1) & 1;
        pCar->Damage.m_Wheel[1] = (byteTires >> 2) & 1;
        pCar->Damage.m_Wheel[0] = (byteTires >> 3) & 1;
    }
    else if (GetBaseVehicleType() == VEHICLE_TYPE_BIKE)
    {
        CBike* pBike = (CBike*)this;
        pBike->m_nWheelStatus[1] = byteTires & 1;
        pBike->m_nWheelStatus[0] = (byteTires >> 1) & 1;
    }
}

void CVehicle::SetDoorsLocked(bool bLocked)
{
    m_eDoorLockState = bLocked ? CARLOCK_LOCKED : CARLOCK_UNLOCKED;
}

// SetVehicleNumberPlate: the plate text on the vehicle's own plate texture
void CVehicle::SetNumberPlateText(const char* szPlate)
{
    CVehicleModelInfo* pModelInfo = (CVehicleModelInfo*)CModelInfo::GetModelInfo(GetModelIndex());
    if (!pModelInfo || !pModelInfo->CustomCarPlatingAvailable())
        return;

    // the charset plate holds 8 characters, centred like the game's own
    char szText[CARPLATE_NUM_CHARS + 1];
    memset(szText, ' ', CARPLATE_NUM_CHARS);
    szText[CARPLATE_NUM_CHARS] = 0;
    size_t len = strlen(szPlate);
    if (len > CARPLATE_NUM_CHARS)
        len = CARPLATE_NUM_CHARS;
    memcpy(szText + (CARPLATE_NUM_CHARS - len) / 2, szPlate, len);

    // as CVehicle::CustomCarPlate_TextureCreate, the vehicle's own plate texture swapped in at render
    RwTexture* pTex = CCustomCarPlateMgr::CreatePlateTexture(szText, pModelInfo->GetCustomCarPlateDesign());
    if (!pTex)
        return;
    CustomCarPlate_TextureDestroy();
    pCustomPlateTexture = pTex;
}

// SetVehicleParamsEx alarm and siren, 0 / 1 set, anything else leaves it
void CVehicle::SetAlarmParams(BYTE alarm, BYTE siren)
{
    if (alarm <= 1)
    {
        m_nVehicleFlags.bSirenOrAlarm = alarm != 0;
        CarAlarmState = alarm ? 20000 : 0;
    }
    if (siren <= 1)
        m_nVehicleFlags.bSirenOrAlarm = siren != 0;
}

// SetVehicleParamsEx bonnet, boot, doors (8-11) and windows (12-15), 0 / 1 set, anything else leaves it
void CVehicle::SetDoorParams(const BYTE params[16])
{
    // door ratios only do anything on automobiles (CVehicle::OpenDoor is empty)
    if (params[4] <= 1)
        OpenDoor(nullptr, CAR_BONNET, BONNET, params[4] ? 1.0f : 0.0f, false);
    if (params[5] <= 1)
        OpenDoor(nullptr, CAR_BOOT, BOOT, params[5] ? 1.0f : 0.0f, false);
    // driver, passenger, rear left, rear right
    static const int32 doorNodes[4] = {CAR_DOOR_LF, CAR_DOOR_RF, CAR_DOOR_LR, CAR_DOOR_RR};
    for (int i = 0; i < 4; i++)
    {
        if (params[8 + i] <= 1)
            OpenDoor(nullptr, doorNodes[i], (eDoors)(FRONT_LEFT_DOOR + i), params[8 + i] ? 1.0f : 0.0f, false);
        // windows are inverted: 0 is open
        if (params[12 + i] == 0)
            SetWindowOpenFlag((uint8)doorNodes[i]);
        else if (params[12 + i] == 1)
            ClearWindowOpenFlag((uint8)doorNodes[i]);
    }
}

bool CVehicle::IsOccupied()
{
    bool bOccupied = pDriver != nullptr;
    for (int p = 0; p < m_nMaxPassengers; p++)
        bOccupied = bOccupied || pPassengers[p];
    return bOccupied;
}
