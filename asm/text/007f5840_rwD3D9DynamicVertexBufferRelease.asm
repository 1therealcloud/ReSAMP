.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c97b8c:byte
extern unk_c97b94:byte
extern unk_c97b98:byte
extern unk_c97ba8:byte
extern unk_c97bb8:byte
extern unk_c9bf1c:byte
public __rwD3D9DynamicVertexBufferRelease
public loc_7f5853
public loc_7f586f
public loc_7f587d
public loc_7f5889
public loc_7f588f
public loc_7f58a7
public loc_7f58c3
public loc_7f58c9
.text segment byte public use32 'CODE'
__rwD3D9DynamicVertexBufferRelease:
push ebx
xor ebx, ebx
push esi
mov esi, dword ptr ds:[unk_c97b8c]
push edi
mov dword ptr ds:[unk_c97b94], ebx
xor ecx, ecx
loc_7f5853:
mov edx, dword ptr [ecx + unk_c97bb8]
mov dword ptr [ecx + unk_c97b98], ebx
cmp edx, ebx
mov dword ptr [ecx + unk_c97ba8], ebx
je short loc_7f588f
cmp esi, ebx
mov eax, esi
je short loc_7f5889
loc_7f586f:
cmp dword ptr [eax + 8], edx
je short loc_7f587d
mov eax, dword ptr [eax + 010h]
cmp eax, ebx
jne short loc_7f586f
jmp short loc_7f5889
loc_7f587d:
mov dword ptr [eax + 4], ebx
mov dword ptr [eax + 0Ch], ebx
mov esi, dword ptr ds:[unk_c97b8c]
loc_7f5889:
mov dword ptr [ecx + unk_c97bb8], ebx
loc_7f588f:
add ecx, 4
cmp ecx, 010h
jb short loc_7f5853
test dword ptr ds:[unk_c9bf1c], 010000h
je short loc_7f58c9
cmp esi, ebx
je short loc_7f58c9
loc_7f58a7:
mov eax, dword ptr [esi + 8]
mov edi, dword ptr [esi + 010h]
cmp eax, ebx
je short loc_7f58c3
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov dword ptr [esi + 8], ebx
mov esi, dword ptr [esi + 0Ch]
cmp esi, ebx
je short loc_7f58c3
mov dword ptr [esi], ebx
loc_7f58c3:
cmp edi, ebx
mov esi, edi
jne short loc_7f58a7
loc_7f58c9:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h
.text ends
end
