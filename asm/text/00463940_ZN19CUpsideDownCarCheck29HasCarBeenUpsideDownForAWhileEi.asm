.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN19CUpsideDownCarCheck29HasCarBeenUpsideDownForAWhileEi
public loc_463947
public loc_46395c
.text segment byte public use32 'CODE'
_ZN19CUpsideDownCarCheck29HasCarBeenUpsideDownForAWhileEi:
mov edx, dword ptr [esp + 4]
push esi
xor eax, eax
loc_463947:
movzx esi, ax
cmp dword ptr [ecx + esi*8], edx
je short loc_46395c
inc eax
cmp ax, 6
jb short loc_463947
xor al, al
pop esi
ret 4
loc_46395c:
movzx eax, ax
cmp dword ptr [ecx + eax*8 + 4], 07D0h
seta al
pop esi
ret 4
db 090h,090h
.text ends
end
