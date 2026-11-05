.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListDestroy:near
extern unk_c97b7c:byte
extern unk_c97b80:byte
extern unk_c97b84:byte
extern unk_c97b88:byte
extern unk_c97b8c:byte
extern unk_c97b90:byte
extern unk_c97b94:byte
extern unk_c97b98:byte
extern unk_c97ba8:byte
extern unk_c97bb8:byte
public __rwD3D9VertexBufferManagerClose
public loc_7f5d33
public loc_7f5d4f
public loc_7f5d5d
public loc_7f5d69
public loc_7f5d6f
public loc_7f5d7b
public loc_7f5da9
public loc_7f5dcb
public loc_7f5de3
public loc_7f5df1
public loc_7f5dfb
public loc_7f5e2a
public loc_7f5e31
public loc_7f5e46
public loc_7f5e75
public loc_7f5e9c
public loc_7f5eb6
public loc_7f5ece
public loc_7f5ee6
.text segment byte public use32 'CODE'
__rwD3D9VertexBufferManagerClose:
mov ecx, dword ptr ds:[unk_c97b8c]
push edi
xor edi, edi
push ebx
mov dword ptr ds:[unk_c97b94], edi
xor edx, edx
push esi
loc_7f5d33:
mov esi, dword ptr [edx + unk_c97bb8]
mov dword ptr [edx + unk_c97b98], edi
cmp esi, edi
mov dword ptr [edx + unk_c97ba8], edi
je short loc_7f5d6f
cmp ecx, edi
mov eax, ecx
je short loc_7f5d69
loc_7f5d4f:
cmp dword ptr [eax + 8], esi
je short loc_7f5d5d
mov eax, dword ptr [eax + 010h]
cmp eax, edi
jne short loc_7f5d4f
jmp short loc_7f5d69
loc_7f5d5d:
mov dword ptr [eax + 4], edi
mov dword ptr [eax + 0Ch], edi
mov ecx, dword ptr ds:[unk_c97b8c]
loc_7f5d69:
mov dword ptr [edx + unk_c97bb8], edi
loc_7f5d6f:
add edx, 4
cmp edx, 010h
jb short loc_7f5d33
cmp ecx, edi
je short loc_7f5dcb
loc_7f5d7b:
mov eax, dword ptr [ecx + 8]
mov esi, dword ptr [ecx + 010h]
cmp eax, edi
je short loc_7f5da9
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov edx, dword ptr ds:[unk_c97b8c]
mov dword ptr [edx + 8], edi
mov ecx, dword ptr ds:[unk_c97b8c]
mov eax, dword ptr [ecx + 0Ch]
cmp eax, edi
je short loc_7f5da9
mov dword ptr [eax], edi
mov ecx, dword ptr ds:[unk_c97b8c]
loc_7f5da9:
mov eax, dword ptr ds:[unk_c97b90]
push ecx
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0148h]
add esp, 8
mov ecx, esi
cmp esi, edi
mov dword ptr ds:[unk_c97b8c], ecx
jne short loc_7f5d7b
loc_7f5dcb:
mov eax, dword ptr ds:[unk_c97b90]
cmp eax, edi
je short loc_7f5de3
push eax
call near ptr _RwFreeListDestroy
add esp, 4
mov dword ptr ds:[unk_c97b90], edi
loc_7f5de3:
mov ecx, dword ptr ds:[unk_c97b7c]
cmp ecx, edi
je near ptr loc_7f5e9c
loc_7f5df1:
mov eax, dword ptr [ecx + 4]
mov ebx, dword ptr [ecx + 0Ch]
cmp eax, edi
je short loc_7f5e2a
loc_7f5dfb:
mov esi, dword ptr [eax + 0Ch]
mov edx, dword ptr ds:[unk_c97b84]
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
call dword ptr [eax + 0148h]
mov ecx, dword ptr ds:[unk_c97b7c]
add esp, 8
mov dword ptr [ecx + 4], esi
mov ecx, dword ptr ds:[unk_c97b7c]
mov eax, dword ptr [ecx + 4]
cmp eax, edi
jne short loc_7f5dfb
loc_7f5e2a:
mov eax, dword ptr [ecx + 8]
cmp eax, edi
je short loc_7f5e75
loc_7f5e31:
mov esi, dword ptr [eax + 4]
mov eax, dword ptr [eax]
cmp eax, edi
je short loc_7f5e46
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 8]
mov ecx, dword ptr ds:[unk_c97b7c]
loc_7f5e46:
mov eax, dword ptr [ecx + 8]
mov ecx, dword ptr ds:[unk_c97b88]
mov edx, dword ptr ds:[_RwEngineInstance]
push eax
push ecx
call dword ptr [edx + 0148h]
mov eax, dword ptr ds:[unk_c97b7c]
add esp, 8
mov dword ptr [eax + 8], esi
mov ecx, dword ptr ds:[unk_c97b7c]
mov eax, dword ptr [ecx + 8]
cmp eax, edi
jne short loc_7f5e31
loc_7f5e75:
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
mov ecx, dword ptr ds:[unk_c97b80]
push ecx
call dword ptr [edx + 0148h]
add esp, 8
mov ecx, ebx
cmp ebx, edi
mov dword ptr ds:[unk_c97b7c], ecx
jne near ptr loc_7f5df1
loc_7f5e9c:
mov eax, dword ptr ds:[unk_c97b88]
pop esi
cmp eax, edi
pop ebx
je short loc_7f5eb6
push eax
call near ptr _RwFreeListDestroy
add esp, 4
mov dword ptr ds:[unk_c97b88], edi
loc_7f5eb6:
mov eax, dword ptr ds:[unk_c97b84]
cmp eax, edi
je short loc_7f5ece
push eax
call near ptr _RwFreeListDestroy
add esp, 4
mov dword ptr ds:[unk_c97b84], edi
loc_7f5ece:
mov eax, dword ptr ds:[unk_c97b80]
cmp eax, edi
je short loc_7f5ee6
push eax
call near ptr _RwFreeListDestroy
add esp, 4
mov dword ptr ds:[unk_c97b80], edi
loc_7f5ee6:
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
