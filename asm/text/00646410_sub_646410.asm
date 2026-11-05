.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleAnimGroup8GetGroupEi:near
extern _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE:byte
public sub_646410
public loc_646426
public loc_64642e
public loc_646436
public loc_64643e
public loc_646444
public loc_646474
.text segment byte public use32 'CODE'
sub_646410:
mov eax, dword ptr [ecx + 014h]
mov edx, dword ptr [esp + 8]
add eax, -8
cmp eax, 3
db 077h,025h ; ja 0x646444
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x646474]
dd offset loc_646474
loc_646426:
mov dword ptr [edx], 016Fh
jmp short loc_646444
loc_64642e:
mov dword ptr [edx], 0171h
jmp short loc_646444
loc_646436:
mov dword ptr [edx], 0170h
jmp short loc_646444
loc_64643e:
mov dword ptr [edx], 0172h
loc_646444:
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
loc_646474:
dd offset loc_646436
dd offset loc_64643e
dd offset loc_646426
dd offset loc_64642e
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
