.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7a3e14
public loc_7a3e2e
public loc_7a3e36
public loc_7a3e45
public loc_7a3e54
public loc_7a3e58
public loc_7a3e5d
.text segment byte public use32 'CODE'
sub_7a3e14:
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [edx + 050h]
movzx edx, byte ptr [edx + 051h]
and eax, 0FFh
cmp eax, 1
jne short loc_7a3e36
cmp edx, dword ptr [ecx + 06Ch]
jae short loc_7a3e58
loc_7a3e2e:
mov eax, dword ptr [esp + 8]
mov dword ptr [eax], edx
jmp short loc_7a3e54
loc_7a3e36:
cmp eax, 3
jne short loc_7a3e45
cmp edx, dword ptr [ecx + 07Ch]
jae short loc_7a3e58
add edx, 2
jmp short loc_7a3e2e
loc_7a3e45:
cmp eax, 5
jne short loc_7a3e58
mov eax, dword ptr [esp + 8]
mov dword ptr [eax], 0Ch
loc_7a3e54:
xor eax, eax
jmp short loc_7a3e5d
loc_7a3e58:
mov eax, 080004005h
loc_7a3e5d:
ret 8
.text ends
end
