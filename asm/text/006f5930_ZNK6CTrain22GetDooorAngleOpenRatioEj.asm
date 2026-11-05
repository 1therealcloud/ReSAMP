.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public _ZNK6CTrain22GetDooorAngleOpenRatioEj
public loc_6f5950
public loc_6f595f
public loc_6f596e
public loc_6f597d
public loc_6f598c
public nullsub_109
public loc_6f5998
public loc_6f59b0
.text segment byte public use32 'CODE'
_ZNK6CTrain22GetDooorAngleOpenRatioEj:
mov eax, dword ptr [esp + 4]
fld dword ptr ds:[fZero]
add eax, -8
cmp eax, 0Ah
db 077h,052h ; ja 0x6f5994
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x6f59b0]
dd offset loc_6f59b0
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6f5998]
dd offset loc_6f5998
loc_6f5950:
mov edx, dword ptr [ecx]
fstp st(0)
mov dword ptr [esp + 4], 2
jmp dword ptr [edx + 078h]
loc_6f595f:
mov eax, dword ptr [ecx]
fstp st(0)
mov dword ptr [esp + 4], 3
jmp dword ptr [eax + 078h]
loc_6f596e:
mov edx, dword ptr [ecx]
fstp st(0)
mov dword ptr [esp + 4], 4
jmp dword ptr [edx + 078h]
loc_6f597d:
mov eax, dword ptr [ecx]
fstp st(0)
mov dword ptr [esp + 4], 5
jmp dword ptr [eax + 078h]
loc_6f598c:
fstp st(0)
fld dword ptr ds:[fZero]
nullsub_109:
ret 4
nop
loc_6f5998:
dd offset loc_6f595f
dd offset loc_6f597d
dd offset loc_6f5950
dd offset loc_6f596e
dd offset loc_6f598c
dd offset nullsub_109
loc_6f59b0:
db 00h,01h,02h,03h,05h,05h,05h,05h,05h,05h,04h,090h,090h,090h,090h,090h
.text ends
end
