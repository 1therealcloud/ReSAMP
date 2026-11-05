.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_87ea88:byte
extern unk_87ea8c:byte
public sub_792cd0
public loc_792d14
public loc_792d28
public loc_792d45
public loc_792d64
public loc_792d6e
public loc_792d7c
public loc_792d8a
public loc_792d98
public loc_792db7
public loc_792dc5
public loc_792dd3
public loc_792de1
public loc_792def
public loc_792e15
public loc_792e20
public loc_792e2b
public loc_792e36
public loc_792e3c
public loc_792e46
public loc_792e59
public loc_792e5d
public loc_792e69
public loc_792e6b
public loc_792e71
public loc_792e76
public loc_792e7c
public loc_792e81
.text segment byte public use32 'CODE'
sub_792cd0:
push ebp
mov ebp, esp
mov ecx, dword ptr [ebp + 8]
test ecx, ecx
push esi
push edi
je near ptr loc_792e71
push 8
pop edi
cmp dword ptr [ecx + 4], edi
jne near ptr loc_792e71
mov eax, dword ptr [ebp + 0Ch]
test eax, eax
je near ptr loc_792e71
cmp dword ptr [eax + 4], edi
jne near ptr loc_792e71
mov edx, dword ptr [ecx + 014h]
mov esi, dword ptr [eax + 014h]
cmp edx, esi
jne short loc_792d14
mov eax, dword ptr [ebp + 010h]
mov dword ptr [eax], edx
jmp near ptr loc_792e81
loc_792d14:
mov eax, dword ptr [edx*8 + unk_87ea88]
mov ecx, dword ptr [esi*8 + unk_87ea88]
cmp eax, ecx
jbe short loc_792d28
mov ecx, eax
loc_792d28:
mov eax, dword ptr [edx*8 + unk_87ea8c]
and eax, dword ptr [esi*8 + unk_87ea8c]
test al, 1
je short loc_792d45
mov eax, dword ptr [ebp + 010h]
and dword ptr [eax], 0
jmp near ptr loc_792e81
loc_792d45:
test al, 4
je short loc_792d98
test ecx, ecx
je short loc_792d8a
cmp ecx, edi
je short loc_792d7c
cmp ecx, 010h
je short loc_792d6e
cmp ecx, 020h
je short loc_792d64
cmp ecx, 040h
jne near ptr loc_792e81
loc_792d64:
mov eax, dword ptr [ebp + 010h]
mov dword ptr [eax], edi
jmp near ptr loc_792e81
loc_792d6e:
mov eax, dword ptr [ebp + 010h]
mov dword ptr [eax], 7
jmp near ptr loc_792e81
loc_792d7c:
mov eax, dword ptr [ebp + 010h]
mov dword ptr [eax], 6
jmp near ptr loc_792e81
loc_792d8a:
mov eax, dword ptr [ebp + 010h]
mov dword ptr [eax], 5
jmp near ptr loc_792e81
loc_792d98:
test al, 2
je short loc_792def
test ecx, ecx
je short loc_792de1
cmp ecx, edi
je short loc_792dd3
cmp ecx, 010h
je short loc_792dc5
cmp ecx, 020h
je short loc_792db7
cmp ecx, 040h
jne near ptr loc_792e81
loc_792db7:
mov eax, dword ptr [ebp + 010h]
mov dword ptr [eax], 4
jmp near ptr loc_792e81
loc_792dc5:
mov eax, dword ptr [ebp + 010h]
mov dword ptr [eax], 3
jmp near ptr loc_792e81
loc_792dd3:
mov eax, dword ptr [ebp + 010h]
mov dword ptr [eax], 2
jmp near ptr loc_792e81
loc_792de1:
mov eax, dword ptr [ebp + 010h]
mov dword ptr [eax], 1
jmp near ptr loc_792e81
loc_792def:
test al, 8
je short loc_792e36
test ecx, ecx
je short loc_792e2b
cmp ecx, edi
je short loc_792e20
cmp ecx, 010h
je short loc_792e20
cmp ecx, 020h
je short loc_792e15
cmp ecx, 040h
jne short loc_792e81
mov eax, dword ptr [ebp + 010h]
mov dword ptr [eax], 0Ch
jmp short loc_792e81
loc_792e15:
mov eax, dword ptr [ebp + 010h]
mov dword ptr [eax], 0Bh
jmp short loc_792e81
loc_792e20:
mov eax, dword ptr [ebp + 010h]
mov dword ptr [eax], 0Ah
jmp short loc_792e81
loc_792e2b:
mov eax, dword ptr [ebp + 010h]
mov dword ptr [eax], 9
jmp short loc_792e81
loc_792e36:
test al, 010h
je short loc_792e71
xor edi, edi
loc_792e3c:
test edi, edi
mov ecx, edx
jne short loc_792e59
mov ecx, esi
mov eax, edx
loc_792e46:
cmp ecx, 0Dh
je short loc_792e7c
cmp ecx, 0Fh
jne short loc_792e5d
cmp eax, ecx
jl short loc_792e6b
cmp eax, 013h
jmp short loc_792e69
loc_792e59:
mov eax, esi
jmp short loc_792e46
loc_792e5d:
cmp ecx, 014h
jne short loc_792e6b
cmp eax, ecx
jl short loc_792e6b
cmp eax, 018h
loc_792e69:
jle short loc_792e7c
loc_792e6b:
inc edi
cmp edi, 2
jb short loc_792e3c
loc_792e71:
mov eax, 080004005h
loc_792e76:
pop edi
pop esi
pop ebp
ret 0Ch
loc_792e7c:
mov ecx, dword ptr [ebp + 010h]
mov dword ptr [ecx], eax
loc_792e81:
xor eax, eax
jmp short loc_792e76
.text ends
end
