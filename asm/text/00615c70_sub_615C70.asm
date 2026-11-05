.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_615C70
public loc_615c80
public loc_615c87
public loc_615c8c
.text segment byte public use32 'CODE'
_sub_615C70:
mov eax, dword ptr [ecx + 8]
push esi
xor esi, esi
xor edx, edx
test eax, eax
jle short loc_615c8c
mov ecx, dword ptr [ecx + 4]
nop
loc_615c80:
cmp byte ptr [ecx + edx*1], 0
js short loc_615c87
inc esi
loc_615c87:
inc edx
cmp edx, eax
jl short loc_615c80
loc_615c8c:
sub eax, esi
pop esi
ret
.text ends
end
