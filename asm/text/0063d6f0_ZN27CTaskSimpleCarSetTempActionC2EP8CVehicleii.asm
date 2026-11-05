.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb:near
extern _ZTV27CTaskSimpleCarSetTempAction:byte
public _ZN27CTaskSimpleCarSetTempActionC2EP8CVehicleii
.text segment byte public use32 'CODE'
_ZN27CTaskSimpleCarSetTempActionC2EP8CVehicleii:
mov eax, dword ptr [esp + 4]
push esi
push 0
push 0
push eax
mov esi, ecx
call near ptr _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
mov dword ptr [esi], offset _ZTV27CTaskSimpleCarSetTempAction
mov dword ptr [esi + 060h], ecx
mov dword ptr [esi + 064h], edx
mov eax, esi
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h
.text ends
end
