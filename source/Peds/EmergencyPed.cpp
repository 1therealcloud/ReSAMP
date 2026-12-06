#include "EmergencyPed.h"

#include "../Vehicles/Vehicle.h"
#include "PedType.h"

CEmergencyPed::CEmergencyPed(uint32 pedType, uint32 pedModelId) : CPed(pedType)
{
    SetModelIndex(pedModelId);
    m_PedSpeechAudioEntity.Initialise(this);
}

// Android's place (EmergencyPed.cpp:11), right after the constructor: its calls of MedicAI and FiremanAI, defined
// later, hold it to the second pass, after CEmergencyPed's scalar deleting destructor, as the original's 5de3e0 and
// 5de400 (#3750, std)
void CEmergencyPed::ProcessControl()
{
    CPed::ProcessControl();
    if (GetWasPostponed())
        return;
    if (GetPedState() == PED_DEAD)
        return;
    GetWeapon()->Update(NULL);
    if (GetPedState() == PED_DIE)
        return;
    GetWeapon()->Update(NULL);
    // PC keeps a switch on the ped type that Android doesn't have: a medic does nothing, and a fireman calls
    // IsPedInControl and drops the result
    switch (m_nPedType)
    {
        case PEDTYPE_MEDIC:
            MedicAI();
            break;
        case PEDTYPE_FIRE:
            if (IsPedInControl())
                FiremanAI();
            break;
    }
}

CEmergencyPed::~CEmergencyPed() {}

// empty here, as on Android
void CEmergencyPed::MedicAI() {}

// empty here, as on Android
void CEmergencyPed::FiremanAI() {}
