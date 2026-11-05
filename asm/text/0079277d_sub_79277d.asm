.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_79277d
public loc_792785
public loc_792789
public loc_792799
.text segment byte public use32 'CODE'
sub_79277d:
mov eax, dword ptr [esp + 4]
test eax, eax
jne short loc_792789
loc_792785:
xor eax, eax
jmp short loc_792799
loc_792789:
cmp dword ptr [eax + 4], 8
jne short loc_792785
xor ecx, ecx
cmp dword ptr [eax + 010h], ecx
sete cl
mov eax, ecx
loc_792799:
ret 4
.text ends
end
