#include "ModelUtil.h"

#include "../Renderer/Streaming.h"
#include "ModelInfo.h"

#define MAX_MODEL_IDS 20000

bool LoadModel(int iModel)
{
    if (iModel < 0 || iModel >= MAX_MODEL_IDS || !CModelInfo::GetModelInfo(iModel))
        return false;
    if (!CStreaming::HasModelLoaded(iModel))
    {
        // COMMAND_REQUEST_MODEL + COMMAND_LOAD_ALL_MODELS_NOW, as sa-mp's CGame::RequestModel
        CStreaming::RequestModel(iModel, STRFLAG_MISSION_REQUIRED | STRFLAG_FORCE_LOAD);
        CStreaming::LoadAllRequestedModels(false);
    }
    return CStreaming::HasModelLoaded(iModel);
}

// as sa-mp's AddComponent: 06E9 REQUEST_VEHICLE_MOD + LOAD_ALL_MODELS_NOW, then 06EA (the mod and its linked pair)
bool LoadVehicleUpgrade(int iModel)
{
    if (iModel < 0 || iModel >= MAX_MODEL_IDS || !CModelInfo::GetModelInfo(iModel))
        return false;
    if (!CStreaming::HasVehicleUpgradeLoaded(iModel))
    {
        CStreaming::RequestVehicleUpgrade(iModel, STRFLAG_MISSION_REQUIRED | STRFLAG_FORCE_LOAD);
        CStreaming::LoadAllRequestedModels(false);
    }
    return CStreaming::HasVehicleUpgradeLoaded(iModel);
}

static bool IsModelOfType(int iModel, int iType)
{
    if (iModel < 0 || iModel >= MAX_MODEL_IDS)
        return false;
    CBaseModelInfo* pInfo = CModelInfo::GetModelInfo(iModel);
    return pInfo && pInfo->GetModelType() == iType;
}

bool IsValidPedModel(int iModel)
{
    return IsModelOfType(iModel, MI_TYPE_PED);
}

bool IsValidVehicleModel(int iModel)
{
    return IsModelOfType(iModel, MI_TYPE_VEHICLE);
}

// sa-mp's GameGetWeaponModel: -1 for 0, 19-21 and anything past 46
int GetWeaponModel(int iWeapon)
{
    static const short s_Models[47] = {
        -1,  331, 333, 334, 335, 336, 337, 338, 339, 341, 321, 322, 323, 324, 325, 326, 342, 343, 344, -1,  -1,  -1,  346, 347,
        348, 349, 350, 351, 352, 353, 355, 356, 372, 357, 358, 359, 360, 361, 362, 363, 364, 365, 366, 367, 368, 369, 371,
    };
    if (iWeapon < 0 || iWeapon > 46)
        return -1;
    return s_Models[iWeapon];
}

// upgrade models REMOVE_VEHICLE_MOD can take
bool IsValidUpgradeModel(int iModel)
{
    return iModel >= 1000 && iModel <= 1193 && IsModelOfType(iModel, MI_TYPE_ATOMIC);
}

bool IsTrainVehicleModel(int iModel)
{
    return iModel == 537 || iModel == 538 || iModel == 449;
}

bool IsTrailerVehicleModel(int iModel)
{
    return iModel == 435 || iModel == 450 || iModel == 584 || iModel == 591 || iModel == 606 || iModel == 607 || iModel == 608 || iModel == 610 || iModel == 611;
}

// sa-mp's CVehicle::IsTrainPart, engines and carriages
bool IsTrainPartModel(int iModel)
{
    return IsTrainVehicleModel(iModel) || iModel == 569 || iModel == 570;
}

bool IsRCVehicleModel(int iModel)
{
    return iModel == 441 || iModel == 464 || iModel == 465 || iModel == 501 || iModel == 564 || iModel == 594;
}

// sa-mp's CVehicle::HasTurret
bool HasTurretModel(int iModel)
{
    return iModel == 432 || iModel == 564 || iModel == 407 || iModel == 601;
}
