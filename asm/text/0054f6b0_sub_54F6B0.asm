.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_54F6B0
public loc_54f6c0
public loc_54f6c7
public loc_54f6cc
.text segment byte public use32 'CODE'
_sub_54F6B0:
push esi
mov esi, dword ptr [ecx + 8]
xor eax, eax
xor edx, edx
test esi, esi
jle short loc_54f6cc
mov ecx, dword ptr [ecx + 4]
nop
loc_54f6c0:
cmp byte ptr [ecx + edx*1], 0
js short loc_54f6c7
inc eax
loc_54f6c7:
inc edx
cmp edx, esi
jl short loc_54f6c0
loc_54f6cc:
pop esi
ret
db 090h,090h
.text ends
end
