.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPopulation13m_LoadedBoatsE:byte
extern _ZN11CPopulation13m_bIsHospitalE:byte
extern _ZN11CPopulation16m_LoadedGangCarsE:byte
extern _ZN11CPopulation23m_AppropriateLoadedCarsE:byte
extern _ZN11CPopulation25m_InAppropriateLoadedCarsE:byte
extern _ZN15CLoadedCarGroup5ClearEv:near
extern _ZN8CCarCtrl13NumParkedCarsE:byte
extern _ZN8CCarCtrl13NumRandomCarsE:byte
extern _ZN8CCarCtrl14NumMissionCarsE:byte
extern _ZN8CCarCtrl18NumLawEnforcerCarsE:byte
extern _ZN8CCarCtrl19NumAmbulancesOnDutyE:byte
extern _ZN8CCarCtrl19NumFireTrucksOnDutyE:byte
extern _ZN8CCarCtrl20CarDensityMultiplierE:byte
extern _ZN8CCarCtrl20NumPermanentVehiclesE:byte
extern _ZN8CCarCtrl22CountDownToCarsAtStartE:byte
extern _ZN8CCarCtrl26LastTimeLawEnforcerCreatedE:byte
extern _ZN8CCarCtrl34bAllowEmergencyServicesToBeCreatedE:byte
extern apCarsToKeep:byte
extern unk_969088:byte
public _ZN8CCarCtrl6ReInitEv
public loc_421402
.text segment byte public use32 'CODE'
_ZN8CCarCtrl6ReInitEv:
xor eax, eax
mov dword ptr ds:[_ZN8CCarCtrl13NumRandomCarsE], eax
mov dword ptr ds:[_ZN8CCarCtrl18NumLawEnforcerCarsE], eax
mov dword ptr ds:[_ZN8CCarCtrl14NumMissionCarsE], eax
mov dword ptr ds:[_ZN8CCarCtrl13NumParkedCarsE], eax
mov dword ptr ds:[_ZN8CCarCtrl20NumPermanentVehiclesE], eax
mov dword ptr ds:[_ZN8CCarCtrl19NumAmbulancesOnDutyE], eax
mov dword ptr ds:[_ZN8CCarCtrl19NumFireTrucksOnDutyE], eax
mov dword ptr ds:[_ZN8CCarCtrl26LastTimeLawEnforcerCreatedE], eax
mov dword ptr ds:[apCarsToKeep], eax
push esi
mov dword ptr ds:[_ZN8CCarCtrl20CarDensityMultiplierE], 03F800000h
mov byte ptr ds:[_ZN8CCarCtrl34bAllowEmergencyServicesToBeCreatedE], 1
mov byte ptr ds:[_ZN8CCarCtrl22CountDownToCarsAtStartE], 2
mov dword ptr ds:[unk_969088], eax
mov esi, offset _ZN11CPopulation16m_LoadedGangCarsE
loc_421402:
mov ecx, esi
call near ptr _ZN15CLoadedCarGroup5ClearEv
add esi, 02Eh
cmp esi, offset _ZN11CPopulation13m_bIsHospitalE
jl short loc_421402
mov ecx, offset _ZN11CPopulation23m_AppropriateLoadedCarsE
call near ptr _ZN15CLoadedCarGroup5ClearEv
mov ecx, offset _ZN11CPopulation25m_InAppropriateLoadedCarsE
call near ptr _ZN15CLoadedCarGroup5ClearEv
mov ecx, offset _ZN11CPopulation13m_LoadedBoatsE
pop esi
jmp near ptr _ZN15CLoadedCarGroup5ClearEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
