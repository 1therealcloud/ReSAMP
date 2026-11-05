.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleAnimGroup8GetGroupEi:near
extern _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE:byte
public sub_648330
public loc_648346
public loc_64834e
public loc_648354
public loc_648384
.text segment byte public use32 'CODE'
sub_648330:
mov eax, dword ptr [ecx + 014h]
mov edx, dword ptr [esp + 8]
add eax, -8
cmp eax, 3
db 077h,015h ; ja 0x648354
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x648384]
dd offset loc_648384
loc_648346:
mov dword ptr [edx], 017Ah
jmp short loc_648354
loc_64834e:
mov dword ptr [edx], 017Bh
loc_648354:
mov ecx, dword ptr [ecx + 010h]
mov eax, dword ptr [edx]
mov edx, dword ptr [ecx + 0384h]
movzx ecx, byte ptr [edx + 0DEh]
imul ecx, ecx, 094h
push eax
add ecx, offset _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE
call near ptr _ZN17CVehicleAnimGroup8GetGroupEi
mov ecx, dword ptr [esp + 4]
mov dword ptr [ecx], eax
ret 8
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_648384:
dd offset loc_64834e
dd offset loc_64834e
dd offset loc_648346
dd offset loc_648346
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
