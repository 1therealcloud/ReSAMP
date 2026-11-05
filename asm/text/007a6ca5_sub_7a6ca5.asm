.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7a6ca5
public loc_7a6cd3
public loc_7a6ce5
public loc_7a6cee
public loc_7a6cf2
public loc_7a6cf7
.text segment byte public use32 'CODE'
sub_7a6ca5:
push ebp
mov ebp, esp
mov ecx, dword ptr [ebp + 8]
mov eax, dword ptr [ecx + 050h]
movzx ecx, byte ptr [ecx + 051h]
mov edx, dword ptr [ebp + 0Ch]
mov dword ptr [edx], ecx
xor edx, edx
and eax, 0FFh
inc edx
cmp eax, edx
jne short loc_7a6cd3
cmp ecx, 4
jae short loc_7a6cf2
mov eax, dword ptr [ebp + 010h]
mov dword ptr [eax], 8
jmp short loc_7a6ce5
loc_7a6cd3:
cmp eax, 2
jne short loc_7a6cf2
test ecx, ecx
jne short loc_7a6cf2
mov eax, dword ptr [ebp + 010h]
mov dword ptr [eax], 9
loc_7a6ce5:
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_7a6cee
mov dword ptr [eax], edx
loc_7a6cee:
xor eax, eax
jmp short loc_7a6cf7
loc_7a6cf2:
mov eax, 080004005h
loc_7a6cf7:
pop ebp
ret 010h
.text ends
end
