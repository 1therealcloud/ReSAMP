.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskComplexCarDriveC2EP8CVehiclefii:near
extern _ZTV26CTaskComplexCarDriveWander:byte
public _ZN26CTaskComplexCarDriveWanderC2EP8CVehicleif
.text segment byte public use32 'CODE'
_ZN26CTaskComplexCarDriveWanderC2EP8CVehicleif:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 4]
push esi
push eax
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
push -1
push ecx
push edx
mov ecx, esi
call near ptr _ZN20CTaskComplexCarDriveC2EP8CVehiclefii
mov dword ptr [esi], offset _ZTV26CTaskComplexCarDriveWander
mov eax, esi
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
