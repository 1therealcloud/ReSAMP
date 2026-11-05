.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_6c4760
public loc_6c4770
public loc_6c478b
public loc_6c47a6
public loc_6c47c1
public loc_6c47dc
public loc_6c47f0
.text segment byte public use32 'CODE'
sub_6c4760:
mov eax, dword ptr [esp + 8]
cmp eax, 3
db 077h,073h ; ja 0x6c47dc
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6c47f0]
dd offset loc_6c47f0
loc_6c4770:
mov eax, dword ptr [esp + 4]
mov dword ptr [eax], 03F99999Ah
mov dword ptr [eax + 4], 03F800000h
mov dword ptr [eax + 8], 0BF000000h
ret 8
loc_6c478b:
mov eax, dword ptr [esp + 4]
mov dword ptr [eax], 0BF99999Ah
mov dword ptr [eax + 4], 03F800000h
mov dword ptr [eax + 8], 0BF000000h
ret 8
loc_6c47a6:
mov eax, dword ptr [esp + 4]
mov dword ptr [eax], 03F99999Ah
mov dword ptr [eax + 4], 0BF800000h
mov dword ptr [eax + 8], 0BF000000h
ret 8
loc_6c47c1:
mov eax, dword ptr [esp + 4]
mov dword ptr [eax], 0BF99999Ah
mov dword ptr [eax + 4], 0BF800000h
mov dword ptr [eax + 8], 0BF000000h
ret 8
loc_6c47dc:
mov eax, dword ptr [esp + 4]
xor ecx, ecx
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
ret 8
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6c47f0:
dd offset loc_6c47c1
dd offset loc_6c47a6
dd offset loc_6c478b
dd offset loc_6c4770
.text ends
end
