.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15RemoveUpgradeCBP8RpAtomicPv:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN17CVehicleModelInfo17ms_linkedUpgradesE:byte
extern _ZN8CVehicle24ClearVehicleUpgradeFlagsEii:near
extern _ZN8CVehicle24RemoveReplacementUpgradeEi:near
extern _ZNK17CVehicleModelInfo18CLinkedUpgradeList16FindOtherUpgradeEs:near
public _ZN8CVehicle20RemoveVehicleUpgradeEi
public loc_6df9b1
public loc_6df9c2
public loc_6df9eb
public loc_6df9fc
public loc_6dfa08
public loc_6dfa14
public loc_6dfa1a
.text segment byte public use32 'CODE'
_ZN8CVehicle20RemoveVehicleUpgradeEi:
push ebp
mov ebp, dword ptr [esp + 8]
push esi
mov esi, dword ptr [ebp*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
xor eax, eax
mov ax, word ptr [esi + 012h]
push edi
mov edi, ecx
shr eax, 0Ah
and eax, 01Fh
push eax
push ebp
call near ptr _ZN8CVehicle24ClearVehicleUpgradeFlagsEii
test al, al
jne near ptr loc_6dfa1a
push ebx
push ebp
mov ecx, offset _ZN17CVehicleModelInfo17ms_linkedUpgradesE
call near ptr _ZNK17CVehicleModelInfo18CLinkedUpgradeList16FindOtherUpgradeEs
movsx ebx, ax
xor eax, eax
mov ax, word ptr [esi + 012h]
mov esi, eax
shr esi, 0Ah
and esi, 01Fh
test ah, 1
push esi
je short loc_6df9b1
mov ecx, edi
call near ptr _ZN8CVehicle24RemoveReplacementUpgradeEi
cmp esi, 2
jne short loc_6df9c2
push 5
mov ecx, edi
mov dword ptr [edi + 0458h], 03F800000h
call near ptr _ZN8CVehicle24RemoveReplacementUpgradeEi
push 4
mov ecx, edi
call near ptr _ZN8CVehicle24RemoveReplacementUpgradeEi
push 7
mov ecx, edi
call near ptr _ZN8CVehicle24RemoveReplacementUpgradeEi
jmp short loc_6df9c2
loc_6df9b1:
mov ecx, dword ptr [edi + 018h]
push offset _Z15RemoveUpgradeCBP8RpAtomicPv
push ecx
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 0Ch
loc_6df9c2:
cmp ebx, -1
je short loc_6df9fc
mov ebx, dword ptr [ebx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
xor ecx, ecx
mov cx, word ptr [ebx + 012h]
mov eax, ecx
shr eax, 0Ah
and eax, 01Fh
test ch, 1
push eax
je short loc_6df9eb
mov ecx, edi
call near ptr _ZN8CVehicle24RemoveReplacementUpgradeEi
jmp short loc_6df9fc
loc_6df9eb:
mov edx, dword ptr [edi + 018h]
push offset _Z15RemoveUpgradeCBP8RpAtomicPv
push edx
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 0Ch
loc_6df9fc:
lea eax, [edi + 043Ah]
mov ecx, 0Fh
pop ebx
loc_6dfa08:
movsx edx, word ptr [eax]
cmp edx, ebp
jne short loc_6dfa14
mov word ptr [eax], 0FFFFh
loc_6dfa14:
add eax, 2
dec ecx
jne short loc_6dfa08
loc_6dfa1a:
pop edi
pop esi
pop ebp
ret 4
.text ends
end
