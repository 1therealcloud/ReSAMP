.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern MI_OFFROAD_WHEEL:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN17CVehicleModelInfo17ms_linkedUpgradesE:byte
extern _ZN8CVehicle10AddUpgradeEii:near
extern _ZN8CVehicle10GetUpgradeEi:near
extern _ZN8CVehicle21AddReplacementUpgradeEii:near
extern _ZN8CVehicle21GetReplacementUpgradeEi:near
extern _ZN8CVehicle22SetVehicleUpgradeFlagsEiiRi:near
extern _ZNK17CVehicleModelInfo18CLinkedUpgradeList16FindOtherUpgradeEs:near
public _ZN8CVehicle17AddVehicleUpgradeEi
public loc_6e3361
public loc_6e337f
public loc_6e3391
public loc_6e33bb
public loc_6e33c0
public loc_6e33c1
public loc_6e33d0
public loc_6e33e5
public loc_6e33eb
public loc_6e33f1
.text segment byte public use32 'CODE'
_ZN8CVehicle17AddVehicleUpgradeEi:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov esi, dword ptr [ebx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
push edi
mov edi, ecx
xor ecx, ecx
mov cx, word ptr [esi + 012h]
lea eax, [esp + 010h]
push eax
mov dword ptr [esp + 014h], 0FFFFFFFFh
shr ecx, 0Ah
and ecx, 01Fh
push ecx
push ebx
mov ecx, edi
call near ptr _ZN8CVehicle22SetVehicleUpgradeFlagsEiiRi
test al, al
jne near ptr loc_6e33c1
push ebp
push ebx
mov ecx, offset _ZN17CVehicleModelInfo17ms_linkedUpgradesE
call near ptr _ZNK17CVehicleModelInfo18CLinkedUpgradeList16FindOtherUpgradeEs
movsx ebp, ax
xor eax, eax
mov ax, word ptr [esi + 012h]
mov ecx, edi
mov esi, eax
shr esi, 0Ah
and esi, 01Fh
test ah, 1
push esi
je near ptr loc_6e337f
call near ptr _ZN8CVehicle21GetReplacementUpgradeEi
push esi
push ebx
mov ecx, edi
mov dword ptr [esp + 01Ch], eax
call near ptr _ZN8CVehicle21AddReplacementUpgradeEii
cmp esi, 2
jne near ptr loc_6e3391
movsx edx, word ptr [edi + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [eax + 040h]
push 5
mov dword ptr [edi + 0458h], ecx
push ebx
mov ecx, edi
call near ptr _ZN8CVehicle21AddReplacementUpgradeEii
push 4
push ebx
mov ecx, edi
call near ptr _ZN8CVehicle21AddReplacementUpgradeEii
push 7
push ebx
mov ecx, edi
call near ptr _ZN8CVehicle21AddReplacementUpgradeEii
mov eax, dword ptr [edi + 0594h]
test eax, eax
jne short loc_6e3391
movzx edx, word ptr ds:[MI_OFFROAD_WHEEL]
cmp ebx, edx
jne short loc_6e3361
or dword ptr [edi + 038Ch], 0100000h
jmp short loc_6e3391
loc_6e3361:
mov eax, dword ptr [edi + 0384h]
test dword ptr [eax + 0D0h], 0100000h
jne short loc_6e3391
and dword ptr [edi + 038Ch], 0FFEFFFFFh
jmp short loc_6e3391
loc_6e337f:
call near ptr _ZN8CVehicle10GetUpgradeEi
push esi
push ebx
mov ecx, edi
mov dword ptr [esp + 01Ch], eax
call near ptr _ZN8CVehicle10AddUpgradeEii
loc_6e3391:
cmp ebp, -1
je short loc_6e33c0
mov eax, dword ptr [ebp*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
xor ecx, ecx
mov cx, word ptr [eax + 012h]
mov eax, ecx
shr eax, 0Ah
and eax, 01Fh
push eax
test ch, 1
push ebp
mov ecx, edi
je short loc_6e33bb
call near ptr _ZN8CVehicle21AddReplacementUpgradeEii
jmp short loc_6e33c0
loc_6e33bb:
call near ptr _ZN8CVehicle10AddUpgradeEii
loc_6e33c0:
pop ebp
loc_6e33c1:
lea eax, [edi + 043Ah]
mov edx, 0Fh
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6e33d0:
mov cx, word ptr [eax]
mov esi, dword ptr [esp + 010h]
movsx edi, cx
cmp edi, esi
jne short loc_6e33e5
mov word ptr [eax], 0FFFFh
jmp short loc_6e33eb
loc_6e33e5:
cmp cx, -1
jne short loc_6e33f1
loc_6e33eb:
mov word ptr [eax], bx
or ebx, 0FFFFFFFFh
loc_6e33f1:
add eax, 2
dec edx
jne short loc_6e33d0
pop edi
mov eax, esi
pop esi
pop ebx
ret 4
db 090h
.text ends
end
