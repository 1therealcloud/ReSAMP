.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CCarCtrl14UpdateCarCountEP8CVehicleh:near
public _ZN8CVehicle19SetVehicleCreatedByEi
public loc_6d5d9c
.text segment byte public use32 'CODE'
_ZN8CVehicle19SetVehicleCreatedByEi:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov esi, ecx
movzx eax, byte ptr [esi + 04A4h]
cmp eax, ebx
je short loc_6d5d9c
push 1
push esi
call near ptr _ZN8CCarCtrl14UpdateCarCountEP8CVehicleh
push 0
push esi
mov byte ptr [esi + 04A4h], bl
call near ptr _ZN8CCarCtrl14UpdateCarCountEP8CVehicleh
add esp, 010h
loc_6d5d9c:
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
