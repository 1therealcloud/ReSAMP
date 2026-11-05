.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7a0acc
public loc_7a0af6
public loc_7a0b2d
public loc_7a0b3e
public loc_7a0b52
public loc_7a0b72
public loc_7a0b84
public loc_7a0b9f
public loc_7a0bb4
public loc_7a0bce
public loc_7a0bd4
public loc_7a0be3
public loc_7a0bf6
public loc_7a0c07
public loc_7a0c14
public loc_7a0c26
.text segment byte public use32 'CODE'
sub_7a0acc:
push ebp
mov ebp, esp
sub esp, 02Ch
mov eax, dword ptr [ebp + 020h]
push edi
xor edi, edi
mov dword ptr [eax], edi
mov eax, dword ptr [ebp + 024h]
mov dword ptr [eax], edi
mov eax, dword ptr [ebp + 0Ch]
cmp eax, dword ptr [ebp + 010h]
mov dword ptr [ebp - 018h], ecx
mov dword ptr [ebp - 010h], edi
mov dword ptr [ebp - 028h], eax
jae near ptr loc_7a0c26
push ebx
push esi
loc_7a0af6:
mov ecx, dword ptr [ebp + 8]
mov esi, dword ptr [ecx + eax*4]
cmp esi, edi
je near ptr loc_7a0c14
mov ecx, dword ptr [esi]
mov eax, dword ptr [esi + 4]
and ecx, 0FFFFFFh
xor edx, edx
div ecx
mov dword ptr [ebp - 014h], edi
mov dword ptr [ebp - 02Ch], eax
mov eax, dword ptr [ebp + 018h]
cmp eax, edi
jbe near ptr loc_7a0c14
mov edx, dword ptr [ebp + 014h]
mov dword ptr [ebp - 0Ch], edx
mov dword ptr [ebp - 024h], eax
loc_7a0b2d:
mov eax, dword ptr [ebp - 02Ch]
cmp eax, edi
jbe near ptr loc_7a0c07
mov dword ptr [ebp - 8], edi
mov dword ptr [ebp - 020h], eax
loc_7a0b3e:
cmp ecx, edi
mov dword ptr [ebp + 0Ch], edi
jbe near ptr loc_7a0be3
mov eax, dword ptr [ebp - 8]
mov dword ptr [ebp - 4], eax
mov dword ptr [ebp - 01Ch], ecx
loc_7a0b52:
mov eax, dword ptr [esi + 8]
mov edx, dword ptr [ebp - 4]
mov edx, dword ptr [edx + eax*1]
mov eax, dword ptr [ebp - 018h]
mov ebx, dword ptr [eax + 014h]
mov eax, dword ptr [ebp - 0Ch]
mov edi, dword ptr [eax]
mov eax, dword ptr [ebx + edx*4]
cmp dword ptr [eax + 024h], edi
je short loc_7a0b72
cmp edx, edi
jne short loc_7a0bd4
loc_7a0b72:
mov eax, dword ptr [ebp - 014h]
inc dword ptr [ebp + 0Ch]
inc eax
cmp eax, dword ptr [ebp - 010h]
mov dword ptr [ebp - 014h], eax
jbe short loc_7a0b84
mov dword ptr [ebp - 010h], eax
loc_7a0b84:
xor edx, edx
inc edx
cmp dword ptr [esi + 0Ch], edx
jne short loc_7a0b9f
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax]
mov eax, dword ptr [ebx + eax*4]
cmp dword ptr [eax + 0Ch], 3
jne short loc_7a0b9f
mov eax, dword ptr [ebp + 020h]
mov dword ptr [eax], edx
loc_7a0b9f:
mov eax, dword ptr [esi]
and eax, 0FF000000h
cmp eax, 030000000h
je short loc_7a0bd4
xor eax, eax
cmp dword ptr [esi + 0Ch], eax
jbe short loc_7a0bd4
loc_7a0bb4:
mov edi, dword ptr [esi + 010h]
mov ebx, dword ptr [ebp - 018h]
mov edi, dword ptr [edi + eax*4]
mov ebx, dword ptr [ebx + 014h]
mov edi, dword ptr [ebx + edi*4]
cmp dword ptr [edi + 0Ch], 3
jne short loc_7a0bce
mov edi, dword ptr [ebp + 020h]
mov dword ptr [edi], edx
loc_7a0bce:
inc eax
cmp eax, dword ptr [esi + 0Ch]
jb short loc_7a0bb4
loc_7a0bd4:
add dword ptr [ebp - 4], 4
dec dword ptr [ebp - 01Ch]
jne near ptr loc_7a0b52
xor edi, edi
loc_7a0be3:
cmp dword ptr [ebp + 0Ch], ecx
je short loc_7a0bf6
cmp dword ptr [ebp + 0Ch], edi
je short loc_7a0bf6
mov eax, dword ptr [ebp + 024h]
mov dword ptr [eax], 1
loc_7a0bf6:
mov eax, ecx
shl eax, 2
add dword ptr [ebp - 8], eax
dec dword ptr [ebp - 020h]
jne near ptr loc_7a0b3e
loc_7a0c07:
add dword ptr [ebp - 0Ch], 4
dec dword ptr [ebp - 024h]
jne near ptr loc_7a0b2d
loc_7a0c14:
mov eax, dword ptr [ebp - 028h]
inc eax
cmp eax, dword ptr [ebp + 010h]
mov dword ptr [ebp - 028h], eax
jb near ptr loc_7a0af6
pop esi
pop ebx
loc_7a0c26:
mov eax, dword ptr [ebp + 01Ch]
mov ecx, dword ptr [ebp - 010h]
mov dword ptr [eax], ecx
xor eax, eax
pop edi
leave
ret 020h
.text ends
end
