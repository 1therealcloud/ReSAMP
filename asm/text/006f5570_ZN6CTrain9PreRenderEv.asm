.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CVehicle15DoVehicleLightsER7CMatrixj:near
extern _ZN8CVehicle9PreRenderEv:near
public _ZN6CTrain9PreRenderEv
public loc_6f5599
public loc_6f55a8
public loc_6f55b9
.text segment byte public use32 'CODE'
_ZN6CTrain9PreRenderEv:
push esi
mov esi, ecx
call near ptr _ZN8CVehicle9PreRenderEv
mov al, byte ptr [esi + 05B8h]
test al, 8
je short loc_6f55a8
cmp word ptr [esi + 022h], 01C1h
jne short loc_6f5599
mov eax, dword ptr [esi + 014h]
push 5
push eax
mov ecx, esi
call near ptr _ZN8CVehicle15DoVehicleLightsER7CMatrixj
pop esi
ret
loc_6f5599:
mov ecx, dword ptr [esi + 014h]
push 025h
push ecx
mov ecx, esi
call near ptr _ZN8CVehicle15DoVehicleLightsER7CMatrixj
pop esi
ret
loc_6f55a8:
test al, 010h
je short loc_6f55b9
mov edx, dword ptr [esi + 014h]
push 015h
push edx
mov ecx, esi
call near ptr _ZN8CVehicle15DoVehicleLightsER7CMatrixj
loc_6f55b9:
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
