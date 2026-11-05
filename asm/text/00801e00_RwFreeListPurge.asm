.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _RwFreeListPurge
public loc_801e1e
public loc_801e37
public loc_801e48
public loc_801e62
public loc_801e73
public loc_801e7f
.text segment byte public use32 'CODE'
_RwFreeListPurge:
push ecx
mov ecx, dword ptr [esp + 8]
push ebp
push edi
mov dword ptr [esp + 8], 0
mov eax, dword ptr [ecx + 010h]
mov edi, dword ptr [ecx + 8]
lea ebp, [ecx + 010h]
cmp eax, ebp
je short loc_801e7f
push ebx
push esi
loc_801e1e:
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr [eax]
xor esi, esi
mov dword ptr [ecx], edx
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov ebx, dword ptr [eax]
xor ecx, ecx
test edi, edi
jbe short loc_801e48
loc_801e37:
xor edx, edx
mov dl, byte ptr [ecx + eax*1 + 8]
add esi, edx
inc ecx
cmp ecx, edi
jb short loc_801e37
test esi, esi
jne short loc_801e62
loc_801e48:
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
mov eax, dword ptr [esp + 014h]
add esp, 4
inc eax
mov dword ptr [esp + 010h], eax
jmp short loc_801e73
loc_801e62:
mov ecx, dword ptr [ebp]
mov dword ptr [eax + 4], ebp
mov dword ptr [eax], ecx
mov edx, dword ptr [ebp]
mov dword ptr [edx + 4], eax
mov dword ptr [ebp], eax
loc_801e73:
cmp ebx, ebp
mov eax, ebx
jne short loc_801e1e
mov ecx, dword ptr [esp + 018h]
pop esi
pop ebx
loc_801e7f:
mov eax, dword ptr [ecx]
pop edi
imul eax, dword ptr [esp + 4]
pop ebp
pop ecx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
