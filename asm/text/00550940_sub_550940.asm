.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_550940
public loc_550950
public loc_550957
public loc_55095c
.text segment byte public use32 'CODE'
_sub_550940:
push esi
mov esi, dword ptr [ecx + 8]
xor eax, eax
xor edx, edx
test esi, esi
jle short loc_55095c
mov ecx, dword ptr [ecx + 4]
nop
loc_550950:
cmp byte ptr [ecx + edx*1], 0
js short loc_550957
inc eax
loc_550957:
inc edx
cmp edx, esi
jl short loc_550950
loc_55095c:
pop esi
ret
db 090h,090h
.text ends
end
