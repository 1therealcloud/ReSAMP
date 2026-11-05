.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_550300
public loc_550310
public loc_550317
public loc_55031c
.text segment byte public use32 'CODE'
_sub_550300:
push esi
mov esi, dword ptr [ecx + 8]
xor eax, eax
xor edx, edx
test esi, esi
jle short loc_55031c
mov ecx, dword ptr [ecx + 4]
nop
loc_550310:
cmp byte ptr [ecx + edx*1], 0
js short loc_550317
inc eax
loc_550317:
inc edx
cmp edx, esi
jl short loc_550310
loc_55031c:
pop esi
ret
db 090h,090h
.text ends
end
