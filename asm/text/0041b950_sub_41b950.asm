.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_41b950
public loc_41b966
public loc_41b97c
.text segment byte public use32 'CODE'
sub_41b950:
dec word ptr [ecx + 088h]
mov dx, word ptr [ecx + 088h]
xor eax, eax
test dx, dx
jle short loc_41b97c
push esi
loc_41b966:
movsx edx, ax
mov esi, dword ptr [ecx + edx*4 + 06Ch]
inc eax
mov dword ptr [ecx + edx*4 + 068h], esi
cmp ax, word ptr [ecx + 088h]
jl short loc_41b966
pop esi
loc_41b97c:
ret
db 090h,090h,090h
.text ends
end
