.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleAnimGroup8GetGroupEi:near
extern _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE:byte
public sub_647690
public loc_6476a6
public loc_6476ae
public loc_6476b4
public loc_6476e4
.text segment byte public use32 'CODE'
sub_647690:
mov eax, dword ptr [ecx + 018h]
mov edx, dword ptr [esp + 8]
add eax, -8
cmp eax, 3
db 077h,015h ; ja 0x6476b4
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6476e4]
dd offset loc_6476e4
loc_6476a6:
mov dword ptr [edx], 0180h
jmp short loc_6476b4
loc_6476ae:
mov dword ptr [edx], 0181h
loc_6476b4:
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
loc_6476e4:
dd offset loc_6476ae
dd offset loc_6476ae
dd offset loc_6476a6
dd offset loc_6476a6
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
