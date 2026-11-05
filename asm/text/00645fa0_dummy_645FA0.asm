.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleAnimGroup8GetGroupEi:near
extern _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE:byte
public dummy_645FA0
public loc_645fb6
public loc_645fbe
public loc_645fc6
public loc_645fce
public loc_645fd4
public loc_646004
.text segment byte public use32 'CODE'
dummy_645FA0:
mov eax, dword ptr [ecx + 014h]
mov edx, dword ptr [esp + 8]
add eax, -8
cmp eax, 3
db 077h,025h ; ja 0x645fd4
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x646004]
dd offset loc_646004
loc_645fb6:
mov dword ptr [edx], 0163h
jmp short loc_645fd4
loc_645fbe:
mov dword ptr [edx], 0165h
jmp short loc_645fd4
loc_645fc6:
mov dword ptr [edx], 0164h
jmp short loc_645fd4
loc_645fce:
mov dword ptr [edx], 0166h
loc_645fd4:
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
loc_646004:
dd offset loc_645fc6
dd offset loc_645fce
dd offset loc_645fb6
dd offset loc_645fbe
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
