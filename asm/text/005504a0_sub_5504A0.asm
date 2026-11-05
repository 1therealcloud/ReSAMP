.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5504A0
public loc_5504b0
public loc_5504b7
public loc_5504bc
.text segment byte public use32 'CODE'
_sub_5504A0:
push esi
mov esi, dword ptr [ecx + 8]
xor eax, eax
xor edx, edx
test esi, esi
jle short loc_5504bc
mov ecx, dword ptr [ecx + 4]
nop
loc_5504b0:
cmp byte ptr [ecx + edx*1], 0
js short loc_5504b7
inc eax
loc_5504b7:
inc edx
cmp edx, esi
jl short loc_5504b0
loc_5504bc:
pop esi
ret
db 090h,090h
.text ends
end
