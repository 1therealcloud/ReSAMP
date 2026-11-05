.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5bd3b0
public loc_5bd3c1
public loc_5bd3c7
public loc_5bd3cd
public loc_5bd3d3
public loc_5bd3d9
public loc_5bd3df
public loc_5bd3e5
public loc_5bd3eb
public loc_5bd3f4
.text segment byte public use32 'CODE'
sub_5bd3b0:
mov eax, dword ptr [esp + 4]
dec eax
cmp eax, 7
db 077h,031h ; ja 0x5bd3eb
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x5bd3f4]
dd offset loc_5bd3f4
loc_5bd3c1:
mov eax, 03Dh
ret
loc_5bd3c7:
mov eax, 03Fh
ret
loc_5bd3cd:
mov eax, 040h
ret
loc_5bd3d3:
mov eax, 041h
ret
loc_5bd3d9:
mov eax, 042h
ret
loc_5bd3df:
mov eax, 043h
ret
loc_5bd3e5:
mov eax, 044h
ret
loc_5bd3eb:
mov eax, 03Eh
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5bd3f4:
dd offset loc_5bd3c1
dd offset loc_5bd3eb
dd offset loc_5bd3c7
dd offset loc_5bd3cd
dd offset loc_5bd3d3
dd offset loc_5bd3d9
dd offset loc_5bd3df
dd offset loc_5bd3e5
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
