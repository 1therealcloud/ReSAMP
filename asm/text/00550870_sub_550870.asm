.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_550870
public loc_550880
public loc_550887
public loc_55088c
.text segment byte public use32 'CODE'
_sub_550870:
push esi
mov esi, dword ptr [ecx + 8]
xor eax, eax
xor edx, edx
test esi, esi
jle short loc_55088c
mov ecx, dword ptr [ecx + 4]
nop
loc_550880:
cmp byte ptr [ecx + edx*1], 0
js short loc_550887
inc eax
loc_550887:
inc edx
cmp edx, esi
jl short loc_550880
loc_55088c:
pop esi
ret
db 090h,090h
.text ends
end
