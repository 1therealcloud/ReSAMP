.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7a6944
public loc_7a696f
public loc_7a6981
public loc_7a6985
public loc_7a698a
.text segment byte public use32 'CODE'
sub_7a6944:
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
jne short loc_7a696f
cmp edx, dword ptr [ecx + 06Ch]
jae short loc_7a6985
mov eax, dword ptr [esp + 010h]
mov dword ptr [eax], esi
jmp short loc_7a6981
loc_7a696f:
push 3
pop ecx
cmp eax, ecx
jne short loc_7a6985
cmp edx, 8
jae short loc_7a6985
mov eax, dword ptr [esp + 010h]
mov dword ptr [eax], ecx
loc_7a6981:
xor eax, eax
jmp short loc_7a698a
loc_7a6985:
mov eax, 080004005h
loc_7a698a:
pop esi
ret 0Ch
.text ends
end
