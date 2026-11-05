.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9VertexTypeSize:byte
public __rpD3D9VertexDeclarationInstIndices
public loc_754b5e
public loc_754b76
public loc_754ba0
public loc_754bba
public loc_754be4
public loc_754bf4
public loc_754c17
public loc_754c2d
public loc_754c57
public loc_754c64
.text segment byte public use32 'CODE'
__rpD3D9VertexDeclarationInstIndices:
mov eax, dword ptr [esp + 0Ch]
push ebp
mov ebp, dword ptr [esp + 8]
push esi
push edi
lea ecx, [ebp - 4]
cmp ecx, 3
db 0Fh,087h,00h,01h,00h,00h ; ja 0x754c57
db 0FFh,024h,08Dh,064h,04Ch,075h,00h ; jmp dword ptr [ecx*4 + 0x754c64]
loc_754b5e:
mov esi, dword ptr [esp + 01Ch]
test esi, esi
jle near ptr loc_754c57
mov ecx, dword ptr [esp + 014h]
mov edi, dword ptr [esp + 020h]
add ecx, 2
inc eax
loc_754b76:
mov dl, byte ptr [eax + 1]
add eax, 4
mov byte ptr [ecx - 2], dl
mov dl, byte ptr [eax - 4]
mov byte ptr [ecx - 1], dl
mov dl, byte ptr [eax - 5]
mov byte ptr [ecx], dl
mov dl, byte ptr [eax - 2]
mov byte ptr [ecx + 1], dl
add ecx, edi
dec esi
jne short loc_754b76
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
ret
loc_754ba0:
mov esi, dword ptr [esp + 01Ch]
test esi, esi
jle near ptr loc_754c57
mov ecx, dword ptr [esp + 014h]
mov edi, dword ptr [esp + 020h]
add ecx, 2
add eax, 2
loc_754bba:
mov dl, byte ptr [eax - 2]
add eax, 4
mov byte ptr [ecx - 2], dl
mov dl, byte ptr [eax - 5]
mov byte ptr [ecx - 1], dl
mov dl, byte ptr [eax - 4]
mov byte ptr [ecx], dl
mov dl, byte ptr [eax - 3]
mov byte ptr [ecx + 1], dl
add ecx, edi
dec esi
jne short loc_754bba
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
ret
loc_754be4:
mov edx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 014h]
test edx, edx
jle short loc_754c57
mov esi, dword ptr [esp + 020h]
loc_754bf4:
movzx di, byte ptr [eax]
mov word ptr [ecx], di
movzx di, byte ptr [eax + 1]
mov word ptr [ecx + 2], di
add eax, 4
add ecx, esi
dec edx
jne short loc_754bf4
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
ret
loc_754c17:
mov edx, dword ptr [esp + 01Ch]
test edx, edx
jle short loc_754c57
mov ecx, dword ptr [esp + 014h]
mov esi, dword ptr [esp + 020h]
add ecx, 4
add eax, 2
loc_754c2d:
movzx di, byte ptr [eax - 2]
mov word ptr [ecx - 4], di
movzx di, byte ptr [eax - 1]
mov word ptr [ecx - 2], di
movzx di, byte ptr [eax]
mov word ptr [ecx], di
movzx di, byte ptr [eax + 1]
mov word ptr [ecx + 2], di
add eax, 4
add ecx, esi
dec edx
jne short loc_754c2d
loc_754c57:
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
ret
db 08Bh,0FFh
loc_754c64:
dd offset loc_754b5e
db 0A0h,04Bh,075h,00h,0E4h,04Bh,075h,00h,017h,04Ch,075h,00h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
