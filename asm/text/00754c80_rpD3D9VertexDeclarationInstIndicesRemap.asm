.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9VertexTypeSize:byte
public __rpD3D9VertexDeclarationInstIndicesRemap
public loc_754c9f
public loc_754cbb
public loc_754cfa
public loc_754d18
public loc_754d57
public loc_754d6f
public loc_754d9d
public loc_754db7
public loc_754df6
public loc_754e04
.text segment byte public use32 'CODE'
__rpD3D9VertexDeclarationInstIndicesRemap:
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [esp + 0Ch]
push ebx
push ebp
lea ecx, [edx - 4]
push esi
cmp ecx, 3
push edi
db 0Fh,087h,05Eh,01h,00h,00h ; ja 0x754df6
db 0FFh,024h,08Dh,04h,04Eh,075h,00h ; jmp dword ptr [ecx*4 + 0x754e04]
loc_754c9f:
mov edi, dword ptr [esp + 024h]
test edi, edi
jle near ptr loc_754df6
mov ecx, dword ptr [esp + 018h]
mov ebp, dword ptr [esp + 028h]
mov esi, dword ptr [esp + 020h]
add ecx, 2
inc eax
loc_754cbb:
xor ebx, ebx
mov bl, byte ptr [eax + 1]
add eax, 4
mov bl, byte ptr [ebx + esi*1]
mov byte ptr [ecx - 2], bl
xor ebx, ebx
mov bl, byte ptr [eax - 4]
mov bl, byte ptr [ebx + esi*1]
mov byte ptr [ecx - 1], bl
xor ebx, ebx
mov bl, byte ptr [eax - 5]
mov bl, byte ptr [ebx + esi*1]
mov byte ptr [ecx], bl
xor ebx, ebx
mov bl, byte ptr [eax - 2]
mov bl, byte ptr [ebx + esi*1]
mov byte ptr [ecx + 1], bl
add ecx, ebp
dec edi
jne short loc_754cbb
mov eax, dword ptr [edx*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
ret
loc_754cfa:
mov edi, dword ptr [esp + 024h]
test edi, edi
jle near ptr loc_754df6
mov ecx, dword ptr [esp + 018h]
mov ebp, dword ptr [esp + 028h]
mov esi, dword ptr [esp + 020h]
add ecx, 2
add eax, 2
loc_754d18:
xor ebx, ebx
mov bl, byte ptr [eax - 2]
add eax, 4
mov bl, byte ptr [ebx + esi*1]
mov byte ptr [ecx - 2], bl
xor ebx, ebx
mov bl, byte ptr [eax - 5]
mov bl, byte ptr [ebx + esi*1]
mov byte ptr [ecx - 1], bl
xor ebx, ebx
mov bl, byte ptr [eax - 4]
mov bl, byte ptr [ebx + esi*1]
mov byte ptr [ecx], bl
xor ebx, ebx
mov bl, byte ptr [eax - 3]
mov bl, byte ptr [ebx + esi*1]
mov byte ptr [ecx + 1], bl
add ecx, ebp
dec edi
jne short loc_754d18
mov eax, dword ptr [edx*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
ret
loc_754d57:
mov edi, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 018h]
test edi, edi
jle near ptr loc_754df6
mov ebp, dword ptr [esp + 028h]
mov esi, dword ptr [esp + 020h]
loc_754d6f:
xor ebx, ebx
mov bl, byte ptr [eax]
add eax, 4
movzx bx, byte ptr [ebx + esi*1]
mov word ptr [ecx], bx
xor ebx, ebx
mov bl, byte ptr [eax - 3]
movzx bx, byte ptr [ebx + esi*1]
mov word ptr [ecx + 2], bx
add ecx, ebp
dec edi
jne short loc_754d6f
mov eax, dword ptr [edx*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
ret
loc_754d9d:
mov edi, dword ptr [esp + 024h]
test edi, edi
jle short loc_754df6
mov ecx, dword ptr [esp + 018h]
mov ebp, dword ptr [esp + 028h]
mov esi, dword ptr [esp + 020h]
add ecx, 4
add eax, 2
loc_754db7:
xor ebx, ebx
mov bl, byte ptr [eax - 2]
add eax, 4
movzx bx, byte ptr [ebx + esi*1]
mov word ptr [ecx - 4], bx
xor ebx, ebx
mov bl, byte ptr [eax - 5]
movzx bx, byte ptr [ebx + esi*1]
mov word ptr [ecx - 2], bx
xor ebx, ebx
mov bl, byte ptr [eax - 4]
movzx bx, byte ptr [ebx + esi*1]
mov word ptr [ecx], bx
xor ebx, ebx
mov bl, byte ptr [eax - 3]
movzx bx, byte ptr [ebx + esi*1]
mov word ptr [ecx + 2], bx
add ecx, ebp
dec edi
jne short loc_754db7
loc_754df6:
mov eax, dword ptr [edx*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
ret
db 08Bh,0FFh
loc_754e04:
dd offset loc_754c9f
db 0FAh,04Ch,075h,00h,057h,04Dh,075h,00h,09Dh,04Dh,075h,00h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
