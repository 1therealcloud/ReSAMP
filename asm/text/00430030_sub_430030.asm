.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_430030
public loc_430040
public loc_430047
public loc_43004c
.text segment byte public use32 'CODE'
_sub_430030:
mov eax, dword ptr [ecx + 8]
push esi
xor esi, esi
xor edx, edx
test eax, eax
jle short loc_43004c
mov ecx, dword ptr [ecx + 4]
nop
loc_430040:
cmp byte ptr [ecx + edx*1], 0
js short loc_430047
inc esi
loc_430047:
inc edx
cmp edx, eax
jl short loc_430040
loc_43004c:
sub eax, esi
pop esi
ret
.text ends
end
