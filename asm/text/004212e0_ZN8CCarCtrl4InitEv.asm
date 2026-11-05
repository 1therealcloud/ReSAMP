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
extern _ZN8CCarCtrl24LastTimeAmbulanceCreatedE:byte
extern _ZN8CCarCtrl24LastTimeFireTruckCreatedE:byte
extern _ZN8CCarCtrl26bCarsGeneratedAroundCameraE:byte
extern _ZN8CCarCtrl29TimeNextMadDriverChaseCreatedE:byte
extern _ZN8CCarCtrl34bAllowEmergencyServicesToBeCreatedE:byte
extern _rand:near
extern apCarsToKeep:byte
extern unk_858c7c:byte
extern unk_858edc:byte
extern unk_969088:byte
public _ZN8CCarCtrl4InitEv
public loc_421370
.text segment byte public use32 'CODE'
_ZN8CCarCtrl4InitEv:
push ecx
push ebx
xor ebx, ebx
push esi
mov dword ptr ds:[_ZN8CCarCtrl20CarDensityMultiplierE], 03F800000h
mov dword ptr ds:[_ZN8CCarCtrl13NumRandomCarsE], ebx
mov dword ptr ds:[_ZN8CCarCtrl18NumLawEnforcerCarsE], ebx
mov dword ptr ds:[_ZN8CCarCtrl14NumMissionCarsE], ebx
mov dword ptr ds:[_ZN8CCarCtrl13NumParkedCarsE], ebx
mov dword ptr ds:[_ZN8CCarCtrl20NumPermanentVehiclesE], ebx
mov dword ptr ds:[_ZN8CCarCtrl19NumAmbulancesOnDutyE], ebx
mov dword ptr ds:[_ZN8CCarCtrl19NumFireTrucksOnDutyE], ebx
mov dword ptr ds:[_ZN8CCarCtrl24LastTimeAmbulanceCreatedE], ebx
mov dword ptr ds:[_ZN8CCarCtrl24LastTimeFireTruckCreatedE], ebx
call near ptr _rand
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
xor eax, eax
mov dword ptr ds:[apCarsToKeep], eax
mov byte ptr ds:[_ZN8CCarCtrl34bAllowEmergencyServicesToBeCreatedE], 1
fmul dword ptr ds:[unk_858c7c]
mov byte ptr ds:[_ZN8CCarCtrl26bCarsGeneratedAroundCameraE], bl
mov byte ptr ds:[_ZN8CCarCtrl22CountDownToCarsAtStartE], 2
mov dword ptr ds:[unk_969088], eax
fmul dword ptr ds:[unk_858edc]
mov esi, offset _ZN11CPopulation16m_LoadedGangCarsE
fadd dword ptr ds:[unk_858edc]
fstp dword ptr ds:[_ZN8CCarCtrl29TimeNextMadDriverChaseCreatedE]
nop
loc_421370:
mov ecx, esi
call near ptr _ZN15CLoadedCarGroup5ClearEv
add esi, 02Eh
cmp esi, offset _ZN11CPopulation13m_bIsHospitalE
jl short loc_421370
mov ecx, offset _ZN11CPopulation23m_AppropriateLoadedCarsE
call near ptr _ZN15CLoadedCarGroup5ClearEv
mov ecx, offset _ZN11CPopulation25m_InAppropriateLoadedCarsE
call near ptr _ZN15CLoadedCarGroup5ClearEv
pop esi
mov ecx, offset _ZN11CPopulation13m_LoadedBoatsE
pop ebx
add esp, 4
jmp near ptr _ZN15CLoadedCarGroup5ClearEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
