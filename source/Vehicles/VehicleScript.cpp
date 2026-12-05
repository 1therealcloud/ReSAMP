#include "Vehicle.h"
#include "Automobile.h"
#include "Bike.h"
#include "train.h"
#include "../Control/carctrl.h"
#include "../ModelInfo/ModelUtil.h"
#include "../ModelInfo/VehicleModelInfo.h"
#include "../Peds/Population.h"
#include "../Core/World.h"

#define VEHICLE_CREATE_LIFT 0.25f

// sa-mp's CVehicle ctor: COMMAND_CREATE_CAR and the script setup that follows it
CVehicle *CVehicle::CreateScriptVehicle(int iModel, const CVector &vecPos, float fRotation)
{
    CVector pos = vecPos;
    CVehicle *pVehicle = CCarCtrl::CreateCarForScript(iModel, pos, false);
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
CVehicle *CVehicle::CreateScriptTrain(int iModel, const CVector &vecPos, float fRotation, CVehicle *pLastTrain)
{
    CVehicle *pVehicle = nullptr;
    if (iModel == 569 || iModel == 570)
    {
        // carriages come out of the last engine's chain
        if (pLastTrain)
            pVehicle = ((CTrain *)pLastTrain)->pLinkedToBackward;
    }
    else
    {
        LoadModel(538);
        LoadModel(570);
        LoadModel(537);
        LoadModel(569);
        LoadModel(449);
        UInt32 config = iModel == 537 ? 5 : (iModel == 538 ? 3 : 9);
        CTrain *pEngine = nullptr;
        CTrain::CreateMissionTrain(vecPos, fRotation > 180.0f, config, &pEngine, nullptr, true);
        pVehicle = pEngine;
    }
    if (pVehicle)
    {
        if (pVehicle->pDriver)
        {
            CPed *pDriver = pVehicle->pDriver;
            pVehicle->RemoveDriver(false);
            CPopulation::RemovePed(pDriver);
        }
    }
    return pVehicle;
}

// sa-mp's CVehicle dtor: occupants out, tow link broken, then deleted (trains through the mission train list)
void CVehicle::DestroyScriptVehicle(CVehicle *pVehicle)
{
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
        CTrain::RemoveOneMissionTrain((CTrain *)pVehicle);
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
        CAutomobile *pCar = (CAutomobile *)this;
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
            else if (pCar->Damage.m_Panels || pCar->Damage.m_Lights || pCar->Damage.m_Door[0] || pCar->Damage.m_Door[1] ||
                     pCar->Damage.m_Door[2] || pCar->Damage.m_Door[3])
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
        CAutomobile *pCar = (CAutomobile *)this;
        // sa-mp tyre bits are rear right first
        pCar->Damage.m_Wheel[3] = byteTires & 1;
        pCar->Damage.m_Wheel[2] = (byteTires >> 1) & 1;
        pCar->Damage.m_Wheel[1] = (byteTires >> 2) & 1;
        pCar->Damage.m_Wheel[0] = (byteTires >> 3) & 1;
    }
    else if (GetBaseVehicleType() == VEHICLE_TYPE_BIKE)
    {
        CBike *pBike = (CBike *)this;
        pBike->m_nWheelStatus[1] = byteTires & 1;
        pBike->m_nWheelStatus[0] = (byteTires >> 1) & 1;
    }
}
