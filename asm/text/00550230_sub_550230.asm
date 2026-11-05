.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_550230
public loc_550240
public loc_550247
public loc_55024c
.text segment byte public use32 'CODE'
_sub_550230:
push esi
mov esi, dword ptr [ecx + 8]
xor eax, eax
xor edx, edx
test esi, esi
jle short loc_55024c
mov ecx, dword ptr [ecx + 4]
nop
loc_550240:
cmp byte ptr [ecx + edx*1], 0
js short loc_550247
inc eax
loc_550247:
inc edx
cmp edx, esi
jl short loc_550240
loc_55024c:
pop esi
ret
db 090h,090h
.text ends
end
