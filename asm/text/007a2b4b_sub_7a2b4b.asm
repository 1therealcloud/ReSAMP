.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7a2a55:near
public sub_7a2b4b
public loc_7a2b7f
public loc_7a2b98
public loc_7a2baa
public loc_7a2bc2
public loc_7a2bd5
public loc_7a2be3
public loc_7a2c30
public loc_7a2c38
public loc_7a2c5c
public loc_7a2c6a
public loc_7a2c7c
public loc_7a2c8d
public loc_7a2c8f
public loc_7a2c96
public loc_7a2ca5
.text segment byte public use32 'CODE'
sub_7a2b4b:
push ebp
mov ebp, esp
push ecx
push ecx
mov eax, dword ptr [ebp + 01Ch]
push ebx
mov ebx, dword ptr [ebp + 010h]
push esi
mov esi, dword ptr [ebx]
and esi, 0FFFFFFh
push edi
push 0
pop edi
mov dword ptr [eax], edi
mov eax, dword ptr [ebp + 018h]
mov dword ptr [eax], edi
mov eax, dword ptr [ebp + 014h]
mov dword ptr [ebp - 4], ecx
mov dword ptr [eax], edi
jne short loc_7a2b7f
mov eax, 080004005h
jmp near ptr loc_7a2c8f
loc_7a2b7f:
mov eax, dword ptr [ebx + 4]
xor edx, edx
div esi
cmp dword ptr [ebp + 024h], edi
mov dword ptr [ebp - 8], eax
jne short loc_7a2bd5
cmp eax, edi
mov dword ptr [ebp + 024h], edi
jbe short loc_7a2bd5
mov dword ptr [ebp + 010h], edi
loc_7a2b98:
xor edx, edx
cmp esi, edi
jbe short loc_7a2bc2
mov eax, dword ptr [ebp - 4]
mov ecx, dword ptr [eax + 014h]
mov eax, dword ptr [ebx + 8]
add eax, dword ptr [ebp + 010h]
loc_7a2baa:
mov edi, dword ptr [eax]
mov edi, dword ptr [ecx + edi*4]
cmp dword ptr [edi + 0Ch], edx
jne near ptr loc_7a2ca5
inc edx
add eax, 4
cmp edx, esi
jb short loc_7a2baa
xor edi, edi
loc_7a2bc2:
inc dword ptr [ebp + 024h]
mov eax, esi
shl eax, 2
add dword ptr [ebp + 010h], eax
mov eax, dword ptr [ebp - 8]
cmp dword ptr [ebp + 024h], eax
jb short loc_7a2b98
loc_7a2bd5:
cmp eax, edi
mov dword ptr [ebp + 024h], edi
mov dword ptr [ebp + 010h], edi
jbe near ptr loc_7a2c8d
loc_7a2be3:
push dword ptr [ebp + 020h]
mov eax, dword ptr [ebx + 8]
mov ecx, dword ptr [ebp - 4]
push esi
lea eax, [eax + edi*4]
push eax
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr sub_7a2a55
test eax, eax
je short loc_7a2c7c
mov ecx, dword ptr [eax]
and ecx, 0FF000000h
cmp dword ptr [ebp + 020h], 0
je short loc_7a2c30
cmp ecx, 040000000h
je short loc_7a2c38
cmp ecx, 044000000h
je short loc_7a2c38
cmp ecx, 048000000h
je short loc_7a2c38
cmp ecx, 04C000000h
je short loc_7a2c38
jmp short loc_7a2c7c
loc_7a2c30:
cmp ecx, 0E1000000h
jne short loc_7a2c7c
loc_7a2c38:
xor ecx, ecx
cmp dword ptr [ebp + 024h], ecx
jne short loc_7a2c96
cmp dword ptr [ebp + 020h], ecx
mov edx, dword ptr [ebp + 01Ch]
mov dword ptr [edx], eax
mov edx, dword ptr [ebp + 018h]
mov dword ptr [ebp + 024h], 1
mov dword ptr [edx], edi
jne short loc_7a2c5c
mov eax, dword ptr [eax + 8]
mov eax, dword ptr [eax]
jmp short loc_7a2c6a
loc_7a2c5c:
mov ecx, dword ptr [eax]
mov eax, dword ptr [eax + 8]
and ecx, 0FFFFFFh
mov eax, dword ptr [eax + ecx*4]
loc_7a2c6a:
mov ecx, dword ptr [ebp - 4]
mov ecx, dword ptr [ecx + 014h]
mov eax, dword ptr [ecx + eax*4]
movzx eax, byte ptr [eax + 051h]
mov ecx, dword ptr [ebp + 014h]
mov dword ptr [ecx], eax
loc_7a2c7c:
inc dword ptr [ebp + 010h]
mov eax, dword ptr [ebp + 010h]
add edi, esi
cmp eax, dword ptr [ebp - 8]
jb near ptr loc_7a2be3
loc_7a2c8d:
xor eax, eax
loc_7a2c8f:
pop edi
pop esi
pop ebx
leave
ret 020h
loc_7a2c96:
mov eax, dword ptr [ebp + 018h]
mov dword ptr [eax], ecx
mov eax, dword ptr [ebp + 014h]
mov dword ptr [eax], ecx
mov eax, dword ptr [ebp + 01Ch]
mov dword ptr [eax], ecx
loc_7a2ca5:
xor eax, eax
inc eax
jmp short loc_7a2c8f
.text ends
end
