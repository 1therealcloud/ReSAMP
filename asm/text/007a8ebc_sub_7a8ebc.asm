.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7a8ebc
public loc_7a8ee1
public loc_7a8efb
public loc_7a8f14
public loc_7a8f1c
public loc_7a8f33
public loc_7a8f48
public loc_7a8f5b
public loc_7a8f65
public loc_7a8f69
public loc_7a8f6e
.text segment byte public use32 'CODE'
sub_7a8ebc:
push ebp
mov ebp, esp
mov ecx, dword ptr [ebp + 8]
movzx edx, word ptr [ecx + 052h]
mov eax, dword ptr [ecx + 050h]
mov ecx, dword ptr [ebp + 0Ch]
push esi
mov esi, 0FFFFh
mov dword ptr [ecx], edx
mov edx, dword ptr [ebp + 014h]
and eax, esi
test edx, edx
push edi
je short loc_7a8ee1
and dword ptr [edx], 0
loc_7a8ee1:
xor edi, edi
inc edi
cmp eax, edi
jne short loc_7a8efb
cmp dword ptr [ecx], 0
jne short loc_7a8f69
mov eax, dword ptr [ebp + 010h]
mov dword ptr [eax], 4
and dword ptr [ecx], 0
jmp short loc_7a8f65
loc_7a8efb:
cmp eax, 5
jne short loc_7a8f1c
cmp dword ptr [ecx], 0
jne short loc_7a8f69
mov eax, dword ptr [ebp + 010h]
mov dword ptr [eax], 4
mov dword ptr [ecx], 2
loc_7a8f14:
test edx, edx
je short loc_7a8f65
mov dword ptr [edx], edi
jmp short loc_7a8f65
loc_7a8f1c:
cmp eax, 0Ch
jne short loc_7a8f33
cmp dword ptr [ecx], 0
jne short loc_7a8f69
mov eax, dword ptr [ebp + 010h]
mov dword ptr [eax], 4
mov dword ptr [ecx], edi
jmp short loc_7a8f14
loc_7a8f33:
cmp eax, 0Bh
jne short loc_7a8f48
cmp dword ptr [ecx], 2
jae short loc_7a8f69
mov eax, dword ptr [ebp + 010h]
mov dword ptr [eax], 5
jmp short loc_7a8f65
loc_7a8f48:
push 6
pop edx
cmp eax, edx
jne short loc_7a8f5b
cmp dword ptr [ecx], 8
jae short loc_7a8f69
mov eax, dword ptr [ebp + 010h]
mov dword ptr [eax], edx
jmp short loc_7a8f65
loc_7a8f5b:
cmp eax, esi
jne short loc_7a8f69
mov eax, dword ptr [ebp + 010h]
and dword ptr [eax], 0
loc_7a8f65:
xor eax, eax
jmp short loc_7a8f6e
loc_7a8f69:
mov eax, 080004005h
loc_7a8f6e:
pop edi
pop esi
pop ebp
ret 010h
.text ends
end
