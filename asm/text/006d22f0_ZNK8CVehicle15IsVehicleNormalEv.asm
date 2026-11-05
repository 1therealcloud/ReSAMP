.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
public _ZNK8CVehicle15IsVehicleNormalEv
public loc_6d2324
.text segment byte public use32 'CODE'
_ZNK8CVehicle15IsVehicleNormalEv:
mov edx, dword ptr [ecx + 0460h]
xor al, al
test edx, edx
je short loc_6d2324
mov dl, byte ptr [ecx + 0484h]
test dl, dl
jne short loc_6d2324
mov dl, byte ptr [ecx + 036h]
and dl, 0F8h
cmp dl, 028h
je short loc_6d2324
movsx ecx, word ptr [ecx + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
cmp byte ptr [edx + 04Dh], 0FFh
je short loc_6d2324
mov al, 1
loc_6d2324:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
