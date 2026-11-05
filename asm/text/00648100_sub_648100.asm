.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleAnimGroup8GetGroupEi:near
extern _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE:byte
public sub_648100
public loc_64811d
public loc_648125
public loc_64812d
public loc_648133
public loc_648160
public loc_648170
.text segment byte public use32 'CODE'
sub_648100:
mov eax, dword ptr [ecx + 014h]
mov edx, dword ptr [esp + 8]
add eax, -8
cmp eax, 0Ah
db 077h,024h ; ja 0x648133
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x648170]
dd offset loc_648170
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x648160]
dd offset loc_648160
loc_64811d:
mov dword ptr [edx], 016Ch
jmp short loc_648133
loc_648125:
mov dword ptr [edx], 016Dh
jmp short loc_648133
loc_64812d:
mov dword ptr [edx], 016Eh
loc_648133:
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
loc_648160:
dd offset loc_648125
dd offset loc_64811d
dd offset loc_64812d
dd offset loc_648133
loc_648170:
db 00h,00h,01h,01h,03h,03h,03h,03h,03h,03h,02h,090h,090h,090h,090h,090h
.text ends
end
