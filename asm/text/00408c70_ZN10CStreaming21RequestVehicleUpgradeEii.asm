.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN17CVehicleModelInfo17ms_linkedUpgradesE:byte
extern _ZNK17CVehicleModelInfo18CLinkedUpgradeList16FindOtherUpgradeEs:near
public _ZN10CStreaming21RequestVehicleUpgradeEii
public loc_408ca1
.text segment byte public use32 'CODE'
_ZN10CStreaming21RequestVehicleUpgradeEii:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esp + 010h]
push edi
push esi
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
push esi
mov ecx, offset _ZN17CVehicleModelInfo17ms_linkedUpgradesE
call near ptr _ZNK17CVehicleModelInfo18CLinkedUpgradeList16FindOtherUpgradeEs
movsx eax, ax
cmp eax, -1
je short loc_408ca1
push edi
push eax
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_408ca1:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
