.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7a3e60
public loc_7a3e83
public loc_7a3e8d
public loc_7a3e99
public loc_7a3e9e
.text segment byte public use32 'CODE'
sub_7a3e60:
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [edx + 050h]
movzx edx, byte ptr [edx + 051h]
push esi
mov esi, dword ptr [esp + 0Ch]
mov dword ptr [esi], edx
xor esi, esi
and eax, 0FFh
inc esi
cmp eax, esi
jne short loc_7a3e83
cmp edx, dword ptr [ecx + 06Ch]
jmp short loc_7a3e8d
loc_7a3e83:
push 3
pop esi
cmp eax, esi
jne short loc_7a3e99
cmp edx, dword ptr [ecx + 07Ch]
loc_7a3e8d:
jae short loc_7a3e99
mov eax, dword ptr [esp + 010h]
mov dword ptr [eax], esi
xor eax, eax
jmp short loc_7a3e9e
loc_7a3e99:
mov eax, 080004005h
loc_7a3e9e:
pop esi
ret 0Ch
.text ends
end
