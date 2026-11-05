.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9DeleteVertexDeclaration:near
extern _RwD3D9DestroyVertexBuffer:near
extern _RwD3D9DynamicVertexBufferDestroy:near
extern __rpD3D9RemoveDynamicGeometry:near
extern sub_730d30:near
public __rwD3D9ResourceEntryInstanceDataDestroy
public loc_4c99b0
public loc_4c99bf
public loc_4c99c7
public loc_4c99d0
public loc_4c99d8
public loc_4c99eb
public loc_4c99fe
public loc_4c9a06
public loc_4c9a2b
public loc_4c9a3d
public loc_4c9a40
.text segment byte public use32 'CODE'
__rwD3D9ResourceEntryInstanceDataDestroy:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 014h]
mov esi, dword ptr [edi + 0Ch]
xor ebx, ebx
cmp esi, ebx
je short loc_4c99d8
mov dl, byte ptr [esi]
cmp dl, 0FFh
je short loc_4c99d8
xor eax, eax
lea ecx, [edi + 036h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4c99b0:
cmp byte ptr [ecx], bl
je short loc_4c99bf
inc eax
add ecx, 010h
cmp eax, 2
jb short loc_4c99b0
jmp short loc_4c99d8
loc_4c99bf:
cmp dl, 8
jne short loc_4c99c7
push esi
jmp short loc_4c99d0
loc_4c99c7:
cmp dl, 1
jne short loc_4c99d8
mov eax, dword ptr [esi + 018h]
push eax
loc_4c99d0:
call near ptr __rpD3D9RemoveDynamicGeometry
add esp, 4
loc_4c99d8:
mov eax, dword ptr [edi + 020h]
cmp eax, ebx
je short loc_4c99eb
push eax
call near ptr sub_730d30
add esp, 4
mov dword ptr [edi + 020h], ebx
loc_4c99eb:
mov eax, dword ptr [edi + 04Ch]
cmp eax, ebx
je short loc_4c99fe
push eax
call near ptr _RwD3D9DeleteVertexDeclaration
add esp, 4
mov dword ptr [edi + 04Ch], ebx
loc_4c99fe:
lea esi, [edi + 02Ch]
mov ebp, 2
loc_4c9a06:
mov ecx, dword ptr [esi - 4]
cmp ecx, ebx
je short loc_4c9a40
cmp byte ptr [esi + 0Ah], bl
je short loc_4c9a2b
mov edx, dword ptr [esi]
mov eax, dword ptr [esi + 4]
push edx
push ecx
mov ecx, dword ptr [edi + 054h]
imul ecx, eax
push ecx
push eax
call near ptr _RwD3D9DestroyVertexBuffer
add esp, 010h
jmp short loc_4c9a3d
loc_4c9a2b:
cmp dword ptr [esi], ebx
jne short loc_4c9a3d
cmp byte ptr [esi + 0Bh], bl
jne short loc_4c9a3d
push ecx
call near ptr _RwD3D9DynamicVertexBufferDestroy
add esp, 4
loc_4c9a3d:
mov dword ptr [esi - 4], ebx
loc_4c9a40:
mov dword ptr [esi], ebx
mov dword ptr [esi + 4], ebx
mov word ptr [esi + 8], bx
mov byte ptr [esi + 0Ah], bl
mov byte ptr [esi + 0Bh], bl
add esi, 010h
dec ebp
jne short loc_4c9a06
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
