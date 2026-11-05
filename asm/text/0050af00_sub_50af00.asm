.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_50af00
public loc_50af11
public loc_50af20
public loc_50af2f
public loc_50af3e
public loc_50af4d
public loc_50af5c
public loc_50af64
.text segment byte public use32 'CODE'
sub_50af00:
mov eax, dword ptr [esp + 4]
dec eax
cmp eax, 4
db 077h,052h ; ja 0x50af5c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x50af64]
dd offset loc_50af64
loc_50af11:
mov eax, dword ptr [esp + 8]
mov dword ptr [eax], 0
mov al, 1
ret 8
loc_50af20:
mov ecx, dword ptr [esp + 8]
mov dword ptr [ecx], 1
mov al, 1
ret 8
loc_50af2f:
mov edx, dword ptr [esp + 8]
mov dword ptr [edx], 2
mov al, 1
ret 8
loc_50af3e:
mov eax, dword ptr [esp + 8]
mov dword ptr [eax], 3
mov al, 1
ret 8
loc_50af4d:
mov ecx, dword ptr [esp + 8]
mov dword ptr [ecx], 4
mov al, 1
ret 8
loc_50af5c:
xor al, al
ret 8
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_50af64:
dd offset loc_50af11
dd offset loc_50af20
dd offset loc_50af2f
dd offset loc_50af4d
dd offset loc_50af3e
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
