.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_8266f0:near
public sub_820d1e
public loc_820d26
public loc_820d2f
.text segment byte public use32 'CODE'
sub_820d1e:
xor edx, edx
cmp dword ptr [eax], edx
mov ecx, eax
je short loc_820d2f
loc_820d26:
add ecx, 4
inc edx
cmp dword ptr [ecx], 0
jne short loc_820d26
loc_820d2f:
mov ecx, edx
shl ecx, 2
push ecx
push dword ptr [esp + 8]
push eax
call near ptr sub_8266f0
add esp, 0Ch
ret 4
.text ends
end
