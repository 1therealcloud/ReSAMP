.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_550620
public loc_550630
public loc_550637
public loc_55063c
.text segment byte public use32 'CODE'
_sub_550620:
push esi
mov esi, dword ptr [ecx + 8]
xor eax, eax
xor edx, edx
test esi, esi
jle short loc_55063c
mov ecx, dword ptr [ecx + 4]
nop
loc_550630:
cmp byte ptr [ecx + edx*1], 0
js short loc_550637
inc eax
loc_550637:
inc edx
cmp edx, esi
jl short loc_550630
loc_55063c:
pop esi
ret
db 090h,090h
.text ends
end
