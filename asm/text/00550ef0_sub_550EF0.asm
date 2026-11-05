.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_550EF0
public loc_550f00
public loc_550f07
public loc_550f0c
.text segment byte public use32 'CODE'
_sub_550EF0:
push esi
mov esi, dword ptr [ecx + 8]
xor eax, eax
xor edx, edx
test esi, esi
jle short loc_550f0c
mov ecx, dword ptr [ecx + 4]
nop
loc_550f00:
cmp byte ptr [ecx + edx*1], 0
js short loc_550f07
inc eax
loc_550f07:
inc edx
cmp edx, esi
jl short loc_550f00
loc_550f0c:
pop esi
ret
db 090h,090h
.text ends
end
