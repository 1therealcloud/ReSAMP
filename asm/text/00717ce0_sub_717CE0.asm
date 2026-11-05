.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_717CE0
public loc_717cf0
public loc_717cf7
public loc_717cfc
.text segment byte public use32 'CODE'
_sub_717CE0:
mov eax, dword ptr [ecx + 8]
push esi
xor esi, esi
xor edx, edx
test eax, eax
jle short loc_717cfc
mov ecx, dword ptr [ecx + 4]
nop
loc_717cf0:
cmp byte ptr [ecx + edx*1], 0
js short loc_717cf7
inc esi
loc_717cf7:
inc edx
cmp edx, eax
jl short loc_717cf0
loc_717cfc:
sub eax, esi
pop esi
ret
.text ends
end
