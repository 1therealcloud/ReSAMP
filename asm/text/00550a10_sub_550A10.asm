.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_550A10
public loc_550a20
public loc_550a27
public loc_550a2c
.text segment byte public use32 'CODE'
_sub_550A10:
push esi
mov esi, dword ptr [ecx + 8]
xor eax, eax
xor edx, edx
test esi, esi
jle short loc_550a2c
mov ecx, dword ptr [ecx + 4]
nop
loc_550a20:
cmp byte ptr [ecx + edx*1], 0
js short loc_550a27
inc eax
loc_550a27:
inc edx
cmp edx, esi
jl short loc_550a20
loc_550a2c:
pop esi
ret
db 090h,090h
.text ends
end
