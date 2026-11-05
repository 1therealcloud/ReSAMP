.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5503D0
public loc_5503e0
public loc_5503e7
public loc_5503ec
.text segment byte public use32 'CODE'
_sub_5503D0:
push esi
mov esi, dword ptr [ecx + 8]
xor eax, eax
xor edx, edx
test esi, esi
jle short loc_5503ec
mov ecx, dword ptr [ecx + 4]
nop
loc_5503e0:
cmp byte ptr [ecx + edx*1], 0
js short loc_5503e7
inc eax
loc_5503e7:
inc edx
cmp edx, esi
jl short loc_5503e0
loc_5503ec:
pop esi
ret
db 090h,090h
.text ends
end
