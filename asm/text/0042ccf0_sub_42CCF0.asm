.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_42CCF0
public loc_42cd00
public loc_42cd07
public loc_42cd0c
.text segment byte public use32 'CODE'
_sub_42CCF0:
push esi
mov esi, dword ptr [ecx + 8]
xor eax, eax
xor edx, edx
test esi, esi
jle short loc_42cd0c
mov ecx, dword ptr [ecx + 4]
nop
loc_42cd00:
cmp byte ptr [ecx + edx*1], 0
js short loc_42cd07
inc eax
loc_42cd07:
inc edx
cmp edx, esi
jl short loc_42cd00
loc_42cd0c:
pop esi
ret
db 090h,090h
.text ends
end
