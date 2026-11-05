.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN17CVehicleModelInfo15GetWheelUpgradeEii:near
extern _ZN17CVehicleModelInfo19GetNumWheelUpgradesEi:near
public _Z20IsValidModForVehiclejP8CVehicle
public loc_49b062
public loc_49b07e
public loc_49b080
public loc_49b084
public loc_49b089
public loc_49b0bc
public loc_49b0c4
public loc_49b0da
.text segment byte public use32 'CODE'
_Z20IsValidModForVehiclejP8CVehicle:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 010h]
movsx eax, word ptr [esi + 022h]
mov edx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ebx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
xor ecx, ecx
mov cx, word ptr [eax + 012h]
push edi
mov eax, ecx
and eax, 0100h
test ax, ax
je short loc_49b089
mov edi, ecx
and edi, 07C00h
cmp edi, 0800h
jne short loc_49b084
movsx edi, byte ptr [edx + 04Fh]
push edi
xor esi, esi
call near ptr _ZN17CVehicleModelInfo15GetWheelUpgradeEii
add esp, 4
test eax, eax
jle short loc_49b07e
loc_49b062:
push esi
push edi
call near ptr _ZN17CVehicleModelInfo19GetNumWheelUpgradesEi
add esp, 8
cmp eax, ebx
je short loc_49b0da
push edi
inc esi
call near ptr _ZN17CVehicleModelInfo15GetWheelUpgradeEii
add esp, 4
cmp esi, eax
jl short loc_49b062
loc_49b07e:
xor al, al
loc_49b080:
pop edi
pop esi
pop ebx
ret
loc_49b084:
test ax, ax
jne short loc_49b0bc
loc_49b089:
and ecx, 07C00h
cmp ecx, 04400h
jne short loc_49b0bc
mov al, byte ptr [esi + 01D3h]
test al, al
jne short loc_49b07e
mov cl, byte ptr [esi + 01BEh]
mov al, 1
cmp cl, al
jne short loc_49b080
test byte ptr [esi + 042Eh], 010h
jne short loc_49b080
pop edi
pop esi
xor al, al
pop ebx
ret
loc_49b0bc:
xor eax, eax
lea ecx, [edx + 02D6h]
loc_49b0c4:
movsx edx, word ptr [ecx]
cmp edx, ebx
je short loc_49b0da
inc eax
add ecx, 2
cmp eax, 012h
jl short loc_49b0c4
pop edi
pop esi
xor al, al
pop ebx
ret
loc_49b0da:
pop edi
pop esi
mov al, 1
pop ebx
ret
.text ends
end
