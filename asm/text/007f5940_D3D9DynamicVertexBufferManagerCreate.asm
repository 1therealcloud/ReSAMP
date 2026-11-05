.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9DynamicVertexBufferCreate:near
extern unk_c97b94:byte
extern unk_c97b98:byte
extern unk_c97b9c:byte
extern unk_c97ba0:byte
extern unk_c97ba4:byte
extern unk_c97ba8:byte
extern unk_c97bac:byte
extern unk_c97bb0:byte
extern unk_c97bb4:byte
extern unk_c97bb8:byte
extern unk_c97bbc:byte
extern unk_c97bc0:byte
extern unk_c97bc4:byte
extern unk_c9bf1c:byte
public _D3D9DynamicVertexBufferManagerCreate
public loc_7f5958
public loc_7f5990
public loc_7f59b6
public loc_7f59bb
.text segment byte public use32 'CODE'
_D3D9DynamicVertexBufferManagerCreate:
mov eax, dword ptr ds:[unk_c9bf1c]
push ebx
xor ebx, ebx
push esi
test eax, 010000h
mov dword ptr ds:[unk_c97b94], ebx
je short loc_7f5990
xor esi, esi
loc_7f5958:
lea eax, [esi + unk_c97bb8]
mov dword ptr [esi + unk_c97b98], ebx
push eax
push 040000h
mov dword ptr [esi + unk_c97ba8], 040000h
call near ptr _RwD3D9DynamicVertexBufferCreate
add esp, 8
test eax, eax
je short loc_7f59b6
add esi, 4
cmp esi, 010h
jb short loc_7f5958
pop esi
mov eax, 1
pop ebx
ret
loc_7f5990:
push offset unk_c97bb8
push 040000h
mov dword ptr ds:[unk_c97b98], ebx
mov dword ptr ds:[unk_c97ba8], 040000h
call near ptr _RwD3D9DynamicVertexBufferCreate
add esp, 8
test eax, eax
jne short loc_7f59bb
loc_7f59b6:
pop esi
xor eax, eax
pop ebx
ret
loc_7f59bb:
xor eax, eax
xor ecx, ecx
xor edx, edx
mov dword ptr ds:[unk_c97b9c], eax
mov dword ptr ds:[unk_c97bbc], ecx
mov dword ptr ds:[unk_c97bac], edx
mov dword ptr ds:[unk_c97ba0], eax
mov dword ptr ds:[unk_c97bc0], ecx
mov dword ptr ds:[unk_c97bb0], edx
mov dword ptr ds:[unk_c97ba4], eax
pop esi
mov dword ptr ds:[unk_c97bc4], ecx
mov dword ptr ds:[unk_c97bb4], edx
mov eax, 1
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
