.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb:near
extern _ZTV24CTaskSimpleCarDriveTimed:byte
public _ZN24CTaskSimpleCarDriveTimedC2EP8CVehiclei
.text segment byte public use32 'CODE'
_ZN24CTaskSimpleCarDriveTimedC2EP8CVehiclei:
mov eax, dword ptr [esp + 4]
push ebx
push esi
xor ebx, ebx
push ebx
push ebx
push eax
mov esi, ecx
call near ptr _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esi], offset _ZTV24CTaskSimpleCarDriveTimed
mov dword ptr [esi + 060h], ecx
mov dword ptr [esi + 064h], ebx
mov dword ptr [esi + 068h], ebx
mov byte ptr [esi + 06Ch], bl
mov byte ptr [esi + 06Dh], bl
mov eax, esi
pop esi
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
