.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_550E20
public loc_550e30
public loc_550e37
public loc_550e3c
.text segment byte public use32 'CODE'
_sub_550E20:
push esi
mov esi, dword ptr [ecx + 8]
xor eax, eax
xor edx, edx
test esi, esi
jle short loc_550e3c
mov ecx, dword ptr [ecx + 4]
nop
loc_550e30:
cmp byte ptr [ecx + edx*1], 0
js short loc_550e37
inc eax
loc_550e37:
inc edx
cmp edx, esi
jl short loc_550e30
loc_550e3c:
pop esi
ret
db 090h,090h
.text ends
end
