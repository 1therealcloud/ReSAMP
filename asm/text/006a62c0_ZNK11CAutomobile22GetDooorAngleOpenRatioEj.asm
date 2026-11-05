.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public _ZNK11CAutomobile22GetDooorAngleOpenRatioEj
public loc_6a62e0
public loc_6a62ef
public loc_6a62fe
public loc_6a630d
public loc_6a631c
public loc_6a6324
public loc_6a6328
public loc_6a6340
.text segment byte public use32 'CODE'
_ZNK11CAutomobile22GetDooorAngleOpenRatioEj:
mov eax, dword ptr [esp + 4]
fld dword ptr ds:[fZero]
add eax, -8
cmp eax, 0Ah
db 077h,052h ; ja 0x6a6324
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x6a6340]
dd offset loc_6a6340
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6a6328]
dd offset loc_6a6328
loc_6a62e0:
mov edx, dword ptr [ecx]
fstp st(0)
mov dword ptr [esp + 4], 2
jmp dword ptr [edx + 078h]
loc_6a62ef:
mov eax, dword ptr [ecx]
fstp st(0)
mov dword ptr [esp + 4], 3
jmp dword ptr [eax + 078h]
loc_6a62fe:
mov edx, dword ptr [ecx]
fstp st(0)
mov dword ptr [esp + 4], 4
jmp dword ptr [edx + 078h]
loc_6a630d:
mov eax, dword ptr [ecx]
fstp st(0)
mov dword ptr [esp + 4], 5
jmp dword ptr [eax + 078h]
loc_6a631c:
fstp st(0)
fld dword ptr ds:[fZero]
loc_6a6324:
ret 4
nop
loc_6a6328:
dd offset loc_6a62ef
dd offset loc_6a630d
dd offset loc_6a62e0
dd offset loc_6a62fe
dd offset loc_6a631c
dd offset loc_6a6324
loc_6a6340:
db 00h,01h,02h,03h,05h,05h,05h,05h,05h,05h,04h,090h,090h,090h,090h,090h
.text ends
end
