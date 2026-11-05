.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleAnimGroup8GetGroupEi:near
extern _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE:byte
public dummy_648E90
public loc_648ea9
public loc_648eb3
.text segment byte public use32 'CODE'
dummy_648E90:
mov eax, dword ptr [ecx + 014h]
cmp eax, 0Ah
je short loc_648ea9
cmp eax, 0Bh
je short loc_648ea9
mov eax, dword ptr [esp + 8]
mov dword ptr [eax], 0184h
jmp short loc_648eb3
loc_648ea9:
mov eax, dword ptr [esp + 8]
mov dword ptr [eax], 0183h
loc_648eb3:
mov ecx, dword ptr [ecx + 010h]
mov edx, dword ptr [ecx + 0384h]
movzx ecx, byte ptr [edx + 0DEh]
mov eax, dword ptr [eax]
imul ecx, ecx, 094h
push eax
add ecx, offset _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE
call near ptr _ZN17CVehicleAnimGroup8GetGroupEi
mov ecx, dword ptr [esp + 4]
mov dword ptr [ecx], eax
ret 8
.text ends
end
