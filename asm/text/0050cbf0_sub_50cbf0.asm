.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_50cb60:near
public sub_50cbf0
public loc_50cc00
public loc_50cc0d
public loc_50cc1a
public loc_50cc27
public loc_50cc34
public loc_50cc38
.text segment byte public use32 'CODE'
sub_50cbf0:
mov eax, dword ptr [esp + 4]
cmp eax, 3
db 077h,03Bh ; ja 0x50cc34
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x50cc38]
dd offset loc_50cc38
loc_50cc00:
mov dword ptr [esp + 4], 0
jmp near ptr sub_50cb60
loc_50cc0d:
mov dword ptr [esp + 4], 1
jmp near ptr sub_50cb60
loc_50cc1a:
mov dword ptr [esp + 4], 2
jmp near ptr sub_50cb60
loc_50cc27:
mov dword ptr [esp + 4], 3
jmp near ptr sub_50cb60
loc_50cc34:
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_50cc38:
dd offset loc_50cc00
dd offset loc_50cc0d
dd offset loc_50cc1a
dd offset loc_50cc27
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
