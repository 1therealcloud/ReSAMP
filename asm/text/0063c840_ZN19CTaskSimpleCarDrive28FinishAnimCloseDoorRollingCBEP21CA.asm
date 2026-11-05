.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleAnimGroup8GetGroupEi:near
extern _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE:byte
extern _ZN8CVehicle20ClearGettingOutFlagsEh:near
public _ZN19CTaskSimpleCarDrive28FinishAnimCloseDoorRollingCBEP21CAnimBlendAssociationPv
public loc_63c8aa
.text segment byte public use32 'CODE'
_ZN19CTaskSimpleCarDrive28FinishAnimCloseDoorRollingCBEP21CAnimBlendAssociationPv:
push esi
mov esi, dword ptr [esp + 0Ch]
and byte ptr [esi + 05Ch], 0DFh
mov ecx, dword ptr [esi + 8]
test ecx, ecx
mov dword ptr [esi + 0Ch], 0
je short loc_63c8aa
push 1
call near ptr _ZN8CVehicle20ClearGettingOutFlagsEh
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax + 0460h]
test ecx, ecx
je short loc_63c8aa
mov eax, dword ptr [eax + 0384h]
movzx ecx, byte ptr [eax + 0DEh]
imul ecx, ecx, 094h
push 0182h
add ecx, offset _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE
call near ptr _ZN17CVehicleAnimGroup8GetGroupEi
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push 03F800000h
push 0182h
push eax
mov eax, dword ptr [ecx + 0460h]
push 0Ah
push eax
call dword ptr [edx + 070h]
loc_63c8aa:
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
