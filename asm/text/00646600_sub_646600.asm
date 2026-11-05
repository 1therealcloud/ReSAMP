.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleAnimGroup8GetGroupEi:near
extern _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE:byte
public sub_646600
public loc_646616
public loc_64661e
public loc_646626
public loc_64662e
public loc_646634
public loc_646664
.text segment byte public use32 'CODE'
sub_646600:
mov eax, dword ptr [ecx + 014h]
mov edx, dword ptr [esp + 8]
add eax, -8
cmp eax, 3
db 077h,025h ; ja 0x646634
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x646664]
dd offset loc_646664
loc_646616:
mov dword ptr [edx], 017Ch
jmp short loc_646634
loc_64661e:
mov dword ptr [edx], 017Eh
jmp short loc_646634
loc_646626:
mov dword ptr [edx], 017Dh
jmp short loc_646634
loc_64662e:
mov dword ptr [edx], 017Fh
loc_646634:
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
loc_646664:
dd offset loc_646626
dd offset loc_64662e
dd offset loc_646616
dd offset loc_64661e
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
