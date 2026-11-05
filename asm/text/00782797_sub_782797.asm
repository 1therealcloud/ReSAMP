.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781efd:near
extern sub_781f36:near
public sub_782797
public loc_7827a5
public loc_7827a9
public loc_7827c2
.text segment byte public use32 'CODE'
sub_782797:
mov edx, dword ptr [esp + 4]
push edx
call near ptr sub_781efd
test eax, eax
jne short loc_7827a9
loc_7827a5:
xor eax, eax
jmp short loc_7827c2
loc_7827a9:
mov eax, dword ptr [ecx + 014h]
cmp eax, dword ptr [edx + 014h]
jne short loc_7827a5
push dword ptr [edx + 010h]
push dword ptr [ecx + 010h]
call near ptr sub_781f36
neg eax
sbb eax, eax
neg eax
loc_7827c2:
ret 4
.text ends
end
