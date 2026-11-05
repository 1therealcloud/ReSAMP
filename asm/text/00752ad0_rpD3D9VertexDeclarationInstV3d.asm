.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9VertexTypeSize:byte
extern sniperZoomValue:byte
extern unk_86b2c0:byte
extern unk_8729e8:byte
extern unk_874f3c:byte
public __rpD3D9VertexDeclarationInstV3d
public loc_752ae9
public loc_752b01
public loc_752b1a
public loc_752b32
public loc_752b51
public loc_752b87
public loc_752b9b
public loc_752bc8
public loc_752be8
public loc_752c10
public loc_752c2d
public loc_752c97
public loc_752cb7
public loc_752d0f
public loc_752d27
public loc_752d6a
public loc_752d8a
public loc_752de9
public loc_752e06
public loc_752e70
public loc_752e88
public loc_752ed7
public loc_752ef7
public loc_752f68
public loc_752f80
public loc_752fcf
public loc_752fef
public loc_753060
public loc_753078
public loc_7530e3
public loc_7530f7
public loc_753167
public loc_753174
.text segment byte public use32 'CODE'
__rpD3D9VertexDeclarationInstV3d:
push ecx
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
cmp ebp, 0Eh
push edi
db 0Fh,087h,085h,06h,00h,00h ; ja 0x753167
db 0FFh,024h,0ADh ; jmp dword ptr [ebp*4 + 0x753174]
dd offset loc_753174
loc_752ae9:
mov edx, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 01Ch]
test edx, edx
jle near ptr loc_753167
mov esi, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 020h]
loc_752b01:
mov edi, dword ptr [eax]
add eax, 0Ch
mov dword ptr [ecx], edi
add ecx, esi
dec edx
jne short loc_752b01
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_752b1a:
mov edx, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 01Ch]
test edx, edx
jle near ptr loc_753167
mov esi, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 020h]
loc_752b32:
mov edi, dword ptr [eax]
add eax, 0Ch
mov dword ptr [ecx], edi
mov edi, dword ptr [eax - 8]
mov dword ptr [ecx + 4], edi
add ecx, esi
dec edx
jne short loc_752b32
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_752b51:
mov esi, dword ptr [esp + 028h]
cmp esi, 0Ch
jne short loc_752b87
mov eax, dword ptr [esp + 024h]
mov esi, dword ptr [esp + 020h]
mov edi, dword ptr [esp + 01Ch]
lea ecx, [eax + eax*2]
shl ecx, 2
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_752b87:
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 01Ch]
test edx, edx
jle near ptr loc_753167
mov ecx, dword ptr [esp + 020h]
loc_752b9b:
mov edi, ecx
mov ebx, eax
add ecx, 0Ch
add eax, esi
mov ebp, dword ptr [edi]
dec edx
mov dword ptr [ebx], ebp
mov ebp, dword ptr [edi + 4]
mov dword ptr [ebx + 4], ebp
mov edi, dword ptr [edi + 8]
mov dword ptr [ebx + 8], edi
jne short loc_752b9b
mov ebp, dword ptr [esp + 018h]
pop edi
pop esi
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop ebp
pop ebx
pop ecx
ret
loc_752bc8:
mov edx, dword ptr [esp + 024h]
test edx, edx
jle near ptr loc_753167
mov ecx, dword ptr [esp + 01Ch]
mov esi, dword ptr [esp + 028h]
mov edi, 03F800000h
lea eax, [ecx + 8]
mov ecx, dword ptr [esp + 020h]
loc_752be8:
mov ebx, dword ptr [ecx]
add ecx, 0Ch
mov dword ptr [eax - 8], ebx
mov ebx, dword ptr [ecx - 8]
mov dword ptr [eax - 4], ebx
mov ebx, dword ptr [ecx - 4]
mov dword ptr [eax], ebx
mov dword ptr [eax + 4], edi
add eax, esi
dec edx
jne short loc_752be8
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_752c10:
mov esi, dword ptr [esp + 024h]
test esi, esi
jle near ptr loc_753167
mov edx, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 020h]
lea eax, [edx + 1]
mov dl, 0FFh
loc_752c2d:
fld dword ptr [ecx]
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 024h]
mov bl, byte ptr [esp + 024h]
mov byte ptr [eax + 1], bl
fld dword ptr [ecx + 4]
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 020h]
mov bl, byte ptr [esp + 020h]
mov byte ptr [eax], bl
fld dword ptr [ecx + 8]
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 028h]
mov bl, byte ptr [esp + 028h]
mov byte ptr [eax + 2], dl
mov byte ptr [eax - 1], bl
add ecx, 0Ch
add eax, edi
dec esi
jne short loc_752c2d
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_752c97:
mov esi, dword ptr [esp + 024h]
test esi, esi
jle near ptr loc_753167
mov eax, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 020h]
add eax, 2
mov ebx, 1
loc_752cb7:
mov edx, dword ptr [ecx]
mov dword ptr [esp + 01Ch], edx
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 024h]
mov dl, byte ptr [esp + 024h]
mov byte ptr [eax - 2], dl
mov edx, dword ptr [ecx + 4]
mov dword ptr [esp + 020h], edx
fld dword ptr [esp + 020h]
fistp dword ptr [esp + 028h]
mov dl, byte ptr [esp + 028h]
mov byte ptr [eax - 1], dl
mov edx, dword ptr [ecx + 8]
mov dword ptr [esp + 018h], edx
fld dword ptr [esp + 018h]
fistp dword ptr [esp + 010h]
mov dl, byte ptr [esp + 010h]
mov byte ptr [eax + 1], bl
mov byte ptr [eax], dl
add ecx, 0Ch
add eax, edi
dec esi
jne short loc_752cb7
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_752d0f:
mov edx, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 01Ch]
test edx, edx
jle near ptr loc_753167
mov esi, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 020h]
loc_752d27:
mov edi, dword ptr [eax]
mov dword ptr [esp + 01Ch], edi
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 024h]
mov di, word ptr [esp + 024h]
mov word ptr [ecx], di
mov edi, dword ptr [eax + 4]
mov dword ptr [esp + 020h], edi
fld dword ptr [esp + 020h]
fistp dword ptr [esp + 028h]
mov di, word ptr [esp + 028h]
add eax, 0Ch
mov word ptr [ecx + 2], di
add ecx, esi
dec edx
jne short loc_752d27
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_752d6a:
mov edx, dword ptr [esp + 024h]
test edx, edx
jle near ptr loc_753167
mov eax, dword ptr [esp + 01Ch]
mov esi, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 020h]
add eax, 4
mov ebx, 1
loc_752d8a:
mov edi, dword ptr [ecx]
mov dword ptr [esp + 01Ch], edi
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 024h]
mov di, word ptr [esp + 024h]
mov word ptr [eax - 4], di
mov edi, dword ptr [ecx + 4]
mov dword ptr [esp + 020h], edi
fld dword ptr [esp + 020h]
fistp dword ptr [esp + 028h]
mov di, word ptr [esp + 028h]
mov word ptr [eax - 2], di
mov edi, dword ptr [ecx + 8]
mov dword ptr [esp + 018h], edi
fld dword ptr [esp + 018h]
fistp dword ptr [esp + 010h]
mov di, word ptr [esp + 010h]
mov word ptr [eax + 2], bx
mov word ptr [eax], di
add ecx, 0Ch
add eax, esi
dec edx
jne short loc_752d8a
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_752de9:
mov esi, dword ptr [esp + 024h]
test esi, esi
jle near ptr loc_753167
mov ecx, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 028h]
mov dl, 0FFh
lea eax, [ecx + 2]
mov ecx, dword ptr [esp + 020h]
loc_752e06:
fld dword ptr [ecx]
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 024h]
mov bl, byte ptr [esp + 024h]
mov byte ptr [eax - 2], bl
fld dword ptr [ecx + 4]
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 020h]
mov bl, byte ptr [esp + 020h]
mov byte ptr [eax - 1], bl
fld dword ptr [ecx + 8]
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 028h]
mov bl, byte ptr [esp + 028h]
mov byte ptr [eax + 1], dl
mov byte ptr [eax], bl
add ecx, 0Ch
add eax, edi
dec esi
jne short loc_752e06
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_752e70:
mov edx, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 01Ch]
test edx, edx
jle near ptr loc_753167
mov esi, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 020h]
loc_752e88:
fld dword ptr [eax]
fmul dword ptr ds:[unk_86b2c0]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 024h]
mov di, word ptr [esp + 024h]
mov word ptr [ecx], di
fld dword ptr [eax + 4]
fmul dword ptr ds:[unk_86b2c0]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 020h]
mov di, word ptr [esp + 020h]
add eax, 0Ch
mov word ptr [ecx + 2], di
add ecx, esi
dec edx
jne short loc_752e88
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_752ed7:
mov edx, dword ptr [esp + 024h]
test edx, edx
jle near ptr loc_753167
mov eax, dword ptr [esp + 01Ch]
mov esi, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 020h]
add eax, 4
mov edi, 07FFFh
loc_752ef7:
fld dword ptr [ecx]
fmul dword ptr ds:[unk_86b2c0]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 024h]
mov bx, word ptr [esp + 024h]
mov word ptr [eax - 4], bx
fld dword ptr [ecx + 4]
fmul dword ptr ds:[unk_86b2c0]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 020h]
mov bx, word ptr [esp + 020h]
mov word ptr [eax - 2], bx
fld dword ptr [ecx + 8]
fmul dword ptr ds:[unk_86b2c0]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 028h]
mov bx, word ptr [esp + 028h]
mov word ptr [eax + 2], di
mov word ptr [eax], bx
add ecx, 0Ch
add eax, esi
dec edx
jne short loc_752ef7
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_752f68:
mov edx, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 01Ch]
test edx, edx
jle near ptr loc_753167
mov esi, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 020h]
loc_752f80:
fld dword ptr [eax]
fmul dword ptr ds:[unk_8729e8]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 024h]
mov di, word ptr [esp + 024h]
mov word ptr [ecx], di
fld dword ptr [eax + 4]
fmul dword ptr ds:[unk_8729e8]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 020h]
mov di, word ptr [esp + 020h]
add eax, 0Ch
mov word ptr [ecx + 2], di
add ecx, esi
dec edx
jne short loc_752f80
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_752fcf:
mov edx, dword ptr [esp + 024h]
test edx, edx
jle near ptr loc_753167
mov ecx, dword ptr [esp + 01Ch]
mov esi, dword ptr [esp + 028h]
mov edi, 0FFFFh
lea eax, [ecx + 4]
mov ecx, dword ptr [esp + 020h]
loc_752fef:
fld dword ptr [ecx]
fmul dword ptr ds:[unk_8729e8]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 024h]
mov bx, word ptr [esp + 024h]
mov word ptr [eax - 4], bx
fld dword ptr [ecx + 4]
fmul dword ptr ds:[unk_8729e8]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 020h]
mov bx, word ptr [esp + 020h]
mov word ptr [eax - 2], bx
fld dword ptr [ecx + 8]
fmul dword ptr ds:[unk_8729e8]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 028h]
mov bx, word ptr [esp + 028h]
mov word ptr [eax + 2], di
mov word ptr [eax], bx
add ecx, 0Ch
add eax, esi
dec edx
jne short loc_752fef
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_753060:
mov edx, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 01Ch]
test edx, edx
jle near ptr loc_753167
mov esi, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 020h]
loc_753078:
mov edi, dword ptr [eax]
mov dword ptr [esp + 01Ch], edi
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 010h]
mov edi, dword ptr [eax + 4]
mov dword ptr [esp + 024h], edi
fld dword ptr [esp + 024h]
fistp dword ptr [esp + 018h]
mov edi, dword ptr [eax + 8]
mov dword ptr [esp + 020h], edi
fld dword ptr [esp + 020h]
fistp dword ptr [esp + 028h]
mov edi, dword ptr [esp + 028h]
mov ebx, dword ptr [esp + 018h]
and edi, 03FFh
and ebx, 03FFh
shl edi, 0Ah
or edi, ebx
mov ebx, dword ptr [esp + 010h]
shl edi, 0Ah
and ebx, 03FFh
add eax, 0Ch
or edi, ebx
mov dword ptr [ecx], edi
add ecx, esi
dec edx
jne short loc_753078
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_7530e3:
mov edx, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 01Ch]
test edx, edx
jle short loc_753167
mov esi, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 020h]
loc_7530f7:
fld dword ptr [eax]
fmul dword ptr ds:[unk_874f3c]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 028h]
fld dword ptr [eax + 4]
fmul dword ptr ds:[unk_874f3c]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 020h]
fld dword ptr [eax + 8]
fmul dword ptr ds:[unk_874f3c]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 024h]
mov edi, dword ptr [esp + 024h]
mov ebx, dword ptr [esp + 020h]
and edi, 03FFh
and ebx, 03FFh
shl edi, 0Ah
or edi, ebx
mov ebx, dword ptr [esp + 028h]
shl edi, 0Ah
and ebx, 03FFh
add eax, 0Ch
or edi, ebx
mov dword ptr [ecx], edi
add ecx, esi
dec edx
jne short loc_7530f7
loc_753167:
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_753174:
dd offset loc_752ae9
dd offset loc_752b1a
dd offset loc_752b51
dd offset loc_752bc8
dd offset loc_752c10
dd offset loc_752c97
dd offset loc_752d0f
dd offset loc_752d6a
dd offset loc_752de9
dd offset loc_752e70
dd offset loc_752ed7
dd offset loc_752f68
dd offset loc_752fcf
dd offset loc_753060
dd offset loc_7530e3
.text ends
end
