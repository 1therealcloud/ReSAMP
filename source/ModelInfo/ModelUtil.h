#pragma once

// sa-mp's model id checks and the synchronous model load

// streams a model in synchronously, false for invalid ids
bool LoadModel(int iModel);
bool LoadVehicleUpgrade(int iModel);
bool IsValidPedModel(int iModel);
bool IsValidVehicleModel(int iModel);
// upgrade models REMOVE_VEHICLE_MOD can take
bool IsValidUpgradeModel(int iModel);

// sa-mp's GameGetWeaponModel
int GetWeaponModel(int iWeapon);

// sa-mp's model checks
bool IsTrainVehicleModel(int iModel);
bool IsTrailerVehicleModel(int iModel);
// sa-mp's CVehicle::IsTrainPart, engines and carriages
bool IsTrainPartModel(int iModel);
bool IsRCVehicleModel(int iModel);
// sa-mp's CVehicle::HasTurret
bool HasTurretModel(int iModel);
