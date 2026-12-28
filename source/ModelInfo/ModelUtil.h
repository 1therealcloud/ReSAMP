#pragma once

bool LoadModel(int iModel);            // streams a model in synchronously, false for invalid ids
bool LoadVehicleUpgrade(int iModel);
bool IsValidPedModel(int iModel);
bool IsValidVehicleModel(int iModel);
bool IsValidUpgradeModel(int iModel);            // upgrade models REMOVE_VEHICLE_MOD can take

int GetWeaponModel(int iWeapon);            // sa-mp's GameGetWeaponModel

bool IsTrainVehicleModel(int iModel);
bool IsTrailerVehicleModel(int iModel);
bool IsTrainPartModel(int iModel);            // sa-mp's CVehicle::IsTrainPart, engines and carriages
bool IsRCVehicleModel(int iModel);
bool HasTurretModel(int iModel);            // sa-mp's CVehicle::HasTurret
