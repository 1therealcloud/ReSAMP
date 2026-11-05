.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781efd:near
extern sub_781f36:near
public sub_78229d
public loc_7822d6
public loc_7822d8
.text segment byte public use32 'CODE'
sub_78229d:
mov edx, dword ptr [esp + 4]
push edx
call near ptr sub_781efd
test eax, eax
je short loc_7822d6
mov eax, dword ptr [ecx + 010h]
cmp eax, dword ptr [edx + 010h]
jne short loc_7822d6
mov eax, dword ptr [ecx + 014h]
cmp eax, dword ptr [edx + 014h]
jne short loc_7822d6
mov eax, dword ptr [ecx + 018h]
cmp eax, dword ptr [edx + 018h]
jne short loc_7822d6
push dword ptr [edx + 01Ch]
push dword ptr [ecx + 01Ch]
call near ptr sub_781f36
neg eax
sbb eax, eax
neg eax
jmp short loc_7822d8
loc_7822d6:
xor eax, eax
loc_7822d8:
ret 4
.text ends
end
