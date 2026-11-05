.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5507A0
public loc_5507b0
public loc_5507b7
public loc_5507bc
.text segment byte public use32 'CODE'
_sub_5507A0:
push esi
mov esi, dword ptr [ecx + 8]
xor eax, eax
xor edx, edx
test esi, esi
jle short loc_5507bc
mov ecx, dword ptr [ecx + 4]
nop
loc_5507b0:
cmp byte ptr [ecx + edx*1], 0
js short loc_5507b7
inc eax
loc_5507b7:
inc edx
cmp edx, esi
jl short loc_5507b0
loc_5507bc:
pop esi
ret
db 090h,090h
.text ends
end
