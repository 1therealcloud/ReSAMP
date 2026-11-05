.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_820cbc
public loc_820cc4
public loc_820cc8
.text segment byte public use32 'CODE'
sub_820cbc:
mov ecx, dword ptr [esp + 4]
xor eax, eax
jmp short loc_820cc8
loc_820cc4:
add ecx, 4
inc eax
loc_820cc8:
cmp dword ptr [ecx], 0
jne short loc_820cc4
ret
.text ends
end
