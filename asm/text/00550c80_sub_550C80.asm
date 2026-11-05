.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_550C80
public loc_550c90
public loc_550c97
public loc_550c9c
.text segment byte public use32 'CODE'
_sub_550C80:
push esi
mov esi, dword ptr [ecx + 8]
xor eax, eax
xor edx, edx
test esi, esi
jle short loc_550c9c
mov ecx, dword ptr [ecx + 4]
nop
loc_550c90:
cmp byte ptr [ecx + edx*1], 0
js short loc_550c97
inc eax
loc_550c97:
inc edx
cmp edx, esi
jl short loc_550c90
loc_550c9c:
pop esi
ret
db 090h,090h
.text ends
end
