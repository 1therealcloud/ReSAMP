.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9VertexTypeSize:byte
extern sniperZoomValue:byte
extern unk_858b88:byte
extern unk_86b2c0:byte
extern unk_8729e8:byte
extern unk_874f3c:byte
public __rpD3D9VertexDeclarationInstV3dComp
public loc_7531cb
public loc_7531e3
public loc_75320d
public loc_753225
public loc_753266
public loc_753281
public loc_7532d5
public loc_7532f5
public loc_75334c
public loc_753369
public loc_753416
public loc_753436
public loc_7534bd
public loc_7534d5
public loc_75354e
public loc_75356e
public loc_7535fc
public loc_753619
public loc_7536c6
public loc_7536de
public loc_753755
public loc_753775
public loc_753829
public loc_753841
public loc_7538b8
public loc_7538d8
public loc_75398c
public loc_7539a4
public loc_753a42
public loc_753a5a
public loc_753b0b
public loc_753b1c
.text segment byte public use32 'CODE'
__rpD3D9VertexDeclarationInstV3dComp:
sub esp, 0Ch
push ebx
push ebp
mov ebp, dword ptr [esp + 018h]
push esi
cmp ebp, 0Eh
push edi
db 0Fh,087h,047h,09h,00h,00h ; ja 0x753b0b
db 0FFh,024h,0ADh ; jmp dword ptr [ebp*4 + 0x753b1c]
dd offset loc_753b1c
loc_7531cb:
mov edx, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 024h]
test edx, edx
jle near ptr loc_753b0b
mov esi, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 028h]
loc_7531e3:
movsx edi, byte ptr [eax]
mov dword ptr [esp + 024h], edi
add eax, 4
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [ecx]
add ecx, esi
dec edx
jne short loc_7531e3
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_75320d:
mov edx, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 024h]
test edx, edx
jle near ptr loc_753b0b
mov esi, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 028h]
loc_753225:
movsx edi, byte ptr [eax]
mov dword ptr [esp + 024h], edi
fild dword ptr [esp + 024h]
movsx edi, byte ptr [eax + 1]
fmul dword ptr ds:[unk_858b88]
mov dword ptr [esp + 024h], edi
add eax, 4
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b88]
fxch st(1)
fstp dword ptr [ecx]
fstp dword ptr [ecx + 4]
add ecx, esi
dec edx
jne short loc_753225
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_753266:
mov edx, dword ptr [esp + 02Ch]
test edx, edx
jle near ptr loc_753b0b
mov eax, dword ptr [esp + 024h]
mov esi, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 028h]
add eax, 8
loc_753281:
movsx edi, byte ptr [ecx]
mov dword ptr [esp + 024h], edi
add ecx, 4
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [eax - 8]
movsx edi, byte ptr [ecx - 3]
mov dword ptr [esp + 024h], edi
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [eax - 4]
movsx edi, byte ptr [ecx - 2]
mov dword ptr [esp + 024h], edi
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [eax]
add eax, esi
dec edx
jne short loc_753281
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_7532d5:
mov edx, dword ptr [esp + 02Ch]
test edx, edx
jle near ptr loc_753b0b
mov ecx, dword ptr [esp + 024h]
mov esi, dword ptr [esp + 030h]
mov edi, 03F800000h
lea eax, [ecx + 8]
mov ecx, dword ptr [esp + 028h]
loc_7532f5:
movsx ebx, byte ptr [ecx]
mov dword ptr [esp + 024h], ebx
add ecx, 4
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [eax - 8]
movsx ebx, byte ptr [ecx - 3]
mov dword ptr [esp + 024h], ebx
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [eax - 4]
movsx ebx, byte ptr [ecx - 2]
mov dword ptr [esp + 024h], ebx
mov dword ptr [eax + 4], edi
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [eax]
add eax, esi
dec edx
jne short loc_7532f5
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_75334c:
mov esi, dword ptr [esp + 02Ch]
test esi, esi
jle near ptr loc_753b0b
mov edx, dword ptr [esp + 024h]
mov edi, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 028h]
lea eax, [edx + 1]
mov dl, 0FFh
loc_753369:
movsx ebx, byte ptr [ecx]
mov dword ptr [esp + 024h], ebx
fild dword ptr [esp + 024h]
movsx ebx, byte ptr [ecx + 1]
fmul dword ptr ds:[unk_858b88]
mov dword ptr [esp + 024h], ebx
fild dword ptr [esp + 024h]
movsx ebx, byte ptr [ecx + 2]
fmul dword ptr ds:[unk_858b88]
mov dword ptr [esp + 024h], ebx
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 018h]
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 024h]
fistp dword ptr [esp + 02Ch]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[sniperZoomValue]
mov bl, byte ptr [esp + 02Ch]
mov byte ptr [eax + 1], bl
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 024h]
fistp dword ptr [esp + 030h]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[sniperZoomValue]
mov bl, byte ptr [esp + 030h]
mov byte ptr [eax], bl
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 024h]
fistp dword ptr [esp + 028h]
mov bl, byte ptr [esp + 028h]
mov byte ptr [eax + 2], dl
mov byte ptr [eax - 1], bl
add ecx, 4
add eax, edi
dec esi
jne near ptr loc_753369
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_753416:
mov esi, dword ptr [esp + 02Ch]
test esi, esi
jle near ptr loc_753b0b
mov eax, dword ptr [esp + 024h]
mov edi, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 028h]
add eax, 2
mov ebx, 1
loc_753436:
movsx edx, byte ptr [ecx]
mov dword ptr [esp + 024h], edx
fild dword ptr [esp + 024h]
movsx edx, byte ptr [ecx + 1]
fmul dword ptr ds:[unk_858b88]
mov dword ptr [esp + 024h], edx
movsx edx, byte ptr [ecx + 2]
fstp dword ptr [esp + 010h]
fild dword ptr [esp + 024h]
mov dword ptr [esp + 024h], edx
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 010h]
fistp dword ptr [esp + 02Ch]
mov dl, byte ptr [esp + 02Ch]
mov byte ptr [eax - 2], dl
fld dword ptr [esp + 014h]
fistp dword ptr [esp + 030h]
mov dl, byte ptr [esp + 030h]
mov byte ptr [eax - 1], dl
fld dword ptr [esp + 018h]
fistp dword ptr [esp + 028h]
mov dl, byte ptr [esp + 028h]
mov byte ptr [eax + 1], bl
mov byte ptr [eax], dl
add ecx, 4
add eax, edi
dec esi
jne short loc_753436
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_7534bd:
mov edx, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 024h]
test edx, edx
jle near ptr loc_753b0b
mov esi, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 028h]
loc_7534d5:
movsx edi, byte ptr [eax]
mov dword ptr [esp + 024h], edi
fild dword ptr [esp + 024h]
movsx edi, byte ptr [eax + 1]
fmul dword ptr ds:[unk_858b88]
mov dword ptr [esp + 024h], edi
movsx edi, byte ptr [eax + 2]
fstp dword ptr [esp + 010h]
fild dword ptr [esp + 024h]
mov dword ptr [esp + 024h], edi
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 010h]
fistp dword ptr [esp + 02Ch]
mov di, word ptr [esp + 02Ch]
mov word ptr [ecx], di
fld dword ptr [esp + 014h]
fistp dword ptr [esp + 030h]
mov di, word ptr [esp + 030h]
add eax, 4
mov word ptr [ecx + 2], di
add ecx, esi
dec edx
jne short loc_7534d5
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_75354e:
mov edx, dword ptr [esp + 02Ch]
test edx, edx
jle near ptr loc_753b0b
mov eax, dword ptr [esp + 024h]
mov esi, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 028h]
add eax, 4
mov ebx, 1
loc_75356e:
movsx edi, byte ptr [ecx]
mov dword ptr [esp + 024h], edi
fild dword ptr [esp + 024h]
movsx edi, byte ptr [ecx + 1]
fmul dword ptr ds:[unk_858b88]
mov dword ptr [esp + 024h], edi
movsx edi, byte ptr [ecx + 2]
fstp dword ptr [esp + 010h]
fild dword ptr [esp + 024h]
mov dword ptr [esp + 024h], edi
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 010h]
fistp dword ptr [esp + 02Ch]
mov di, word ptr [esp + 02Ch]
mov word ptr [eax - 4], di
fld dword ptr [esp + 014h]
fistp dword ptr [esp + 030h]
mov di, word ptr [esp + 030h]
mov word ptr [eax - 2], di
fld dword ptr [esp + 018h]
fistp dword ptr [esp + 028h]
mov di, word ptr [esp + 028h]
mov word ptr [eax + 2], bx
mov word ptr [eax], di
add ecx, 4
add eax, esi
dec edx
jne short loc_75356e
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_7535fc:
mov esi, dword ptr [esp + 02Ch]
test esi, esi
jle near ptr loc_753b0b
mov ecx, dword ptr [esp + 024h]
mov edi, dword ptr [esp + 030h]
mov dl, 0FFh
lea eax, [ecx + 2]
mov ecx, dword ptr [esp + 028h]
loc_753619:
movsx ebx, byte ptr [ecx]
mov dword ptr [esp + 024h], ebx
fild dword ptr [esp + 024h]
movsx ebx, byte ptr [ecx + 1]
fmul dword ptr ds:[unk_858b88]
mov dword ptr [esp + 024h], ebx
fild dword ptr [esp + 024h]
movsx ebx, byte ptr [ecx + 2]
fmul dword ptr ds:[unk_858b88]
mov dword ptr [esp + 024h], ebx
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 018h]
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 024h]
fistp dword ptr [esp + 02Ch]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[sniperZoomValue]
mov bl, byte ptr [esp + 02Ch]
mov byte ptr [eax - 2], bl
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 024h]
fistp dword ptr [esp + 030h]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[sniperZoomValue]
mov bl, byte ptr [esp + 030h]
mov byte ptr [eax - 1], bl
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 024h]
fistp dword ptr [esp + 028h]
mov bl, byte ptr [esp + 028h]
mov byte ptr [eax + 1], dl
mov byte ptr [eax], bl
add ecx, 4
add eax, edi
dec esi
jne near ptr loc_753619
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_7536c6:
mov edx, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 024h]
test edx, edx
jle near ptr loc_753b0b
mov esi, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 028h]
loc_7536de:
movsx edi, byte ptr [eax]
mov dword ptr [esp + 024h], edi
fild dword ptr [esp + 024h]
movsx edi, byte ptr [eax + 1]
fmul dword ptr ds:[unk_858b88]
mov dword ptr [esp + 024h], edi
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 014h]
fmul dword ptr ds:[unk_86b2c0]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 024h]
fistp dword ptr [esp + 02Ch]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_86b2c0]
mov di, word ptr [esp + 02Ch]
mov word ptr [ecx], di
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 024h]
fistp dword ptr [esp + 030h]
mov di, word ptr [esp + 030h]
add eax, 4
mov word ptr [ecx + 2], di
add ecx, esi
dec edx
jne short loc_7536de
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_753755:
mov edx, dword ptr [esp + 02Ch]
test edx, edx
jle near ptr loc_753b0b
mov eax, dword ptr [esp + 024h]
mov esi, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 028h]
add eax, 4
mov edi, 07FFFh
loc_753775:
movsx ebx, byte ptr [ecx]
mov dword ptr [esp + 024h], ebx
fild dword ptr [esp + 024h]
movsx ebx, byte ptr [ecx + 1]
fmul dword ptr ds:[unk_858b88]
mov dword ptr [esp + 024h], ebx
fild dword ptr [esp + 024h]
movsx ebx, byte ptr [ecx + 2]
fmul dword ptr ds:[unk_858b88]
mov dword ptr [esp + 024h], ebx
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 018h]
fmul dword ptr ds:[unk_86b2c0]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 024h]
fistp dword ptr [esp + 02Ch]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_86b2c0]
mov bx, word ptr [esp + 02Ch]
mov word ptr [eax - 4], bx
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 024h]
fistp dword ptr [esp + 030h]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_86b2c0]
mov bx, word ptr [esp + 030h]
mov word ptr [eax - 2], bx
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 024h]
fistp dword ptr [esp + 028h]
mov bx, word ptr [esp + 028h]
mov word ptr [eax + 2], di
mov word ptr [eax], bx
add ecx, 4
add eax, esi
dec edx
jne near ptr loc_753775
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_753829:
mov edx, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 024h]
test edx, edx
jle near ptr loc_753b0b
mov esi, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 028h]
loc_753841:
movsx edi, byte ptr [eax]
mov dword ptr [esp + 024h], edi
fild dword ptr [esp + 024h]
movsx edi, byte ptr [eax + 1]
fmul dword ptr ds:[unk_858b88]
mov dword ptr [esp + 024h], edi
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 014h]
fmul dword ptr ds:[unk_8729e8]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 024h]
fistp dword ptr [esp + 02Ch]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_8729e8]
mov di, word ptr [esp + 02Ch]
mov word ptr [ecx], di
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 024h]
fistp dword ptr [esp + 030h]
mov di, word ptr [esp + 030h]
add eax, 4
mov word ptr [ecx + 2], di
add ecx, esi
dec edx
jne short loc_753841
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_7538b8:
mov edx, dword ptr [esp + 02Ch]
test edx, edx
jle near ptr loc_753b0b
mov ecx, dword ptr [esp + 024h]
mov esi, dword ptr [esp + 030h]
mov edi, 0FFFFh
lea eax, [ecx + 4]
mov ecx, dword ptr [esp + 028h]
loc_7538d8:
movsx ebx, byte ptr [ecx]
mov dword ptr [esp + 024h], ebx
fild dword ptr [esp + 024h]
movsx ebx, byte ptr [ecx + 1]
fmul dword ptr ds:[unk_858b88]
mov dword ptr [esp + 024h], ebx
fild dword ptr [esp + 024h]
movsx ebx, byte ptr [ecx + 2]
fmul dword ptr ds:[unk_858b88]
mov dword ptr [esp + 024h], ebx
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 018h]
fmul dword ptr ds:[unk_8729e8]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 024h]
fistp dword ptr [esp + 02Ch]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_8729e8]
mov bx, word ptr [esp + 02Ch]
mov word ptr [eax - 4], bx
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 024h]
fistp dword ptr [esp + 030h]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_8729e8]
mov bx, word ptr [esp + 030h]
mov word ptr [eax - 2], bx
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 024h]
fistp dword ptr [esp + 028h]
mov bx, word ptr [esp + 028h]
mov word ptr [eax + 2], di
mov word ptr [eax], bx
add ecx, 4
add eax, esi
dec edx
jne near ptr loc_7538d8
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_75398c:
mov edx, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 024h]
test edx, edx
jle near ptr loc_753b0b
mov esi, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 028h]
loc_7539a4:
movsx edi, byte ptr [eax]
mov dword ptr [esp + 024h], edi
fild dword ptr [esp + 024h]
movsx edi, byte ptr [eax + 1]
fmul dword ptr ds:[unk_858b88]
mov dword ptr [esp + 024h], edi
movsx edi, byte ptr [eax + 2]
fstp dword ptr [esp + 010h]
fild dword ptr [esp + 024h]
mov dword ptr [esp + 024h], edi
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 010h]
fistp dword ptr [esp + 028h]
fld dword ptr [esp + 014h]
fistp dword ptr [esp + 030h]
fld dword ptr [esp + 018h]
fistp dword ptr [esp + 02Ch]
mov edi, dword ptr [esp + 02Ch]
mov ebx, dword ptr [esp + 030h]
and edi, 03FFh
and ebx, 03FFh
shl edi, 0Ah
or edi, ebx
mov ebx, dword ptr [esp + 028h]
shl edi, 0Ah
and ebx, 03FFh
add eax, 4
or edi, ebx
mov dword ptr [ecx], edi
add ecx, esi
dec edx
jne near ptr loc_7539a4
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_753a42:
mov edx, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 024h]
test edx, edx
jle near ptr loc_753b0b
mov esi, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 028h]
loc_753a5a:
movsx edi, byte ptr [eax]
mov dword ptr [esp + 024h], edi
fild dword ptr [esp + 024h]
movsx edi, byte ptr [eax + 1]
fmul dword ptr ds:[unk_858b88]
mov dword ptr [esp + 024h], edi
fild dword ptr [esp + 024h]
movsx edi, byte ptr [eax + 2]
fmul dword ptr ds:[unk_858b88]
mov dword ptr [esp + 024h], edi
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 018h]
fmul dword ptr ds:[unk_874f3c]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 024h]
fistp dword ptr [esp + 028h]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_874f3c]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 024h]
fistp dword ptr [esp + 030h]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_874f3c]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 024h]
fistp dword ptr [esp + 02Ch]
mov edi, dword ptr [esp + 02Ch]
mov ebx, dword ptr [esp + 030h]
and edi, 03FFh
and ebx, 03FFh
shl edi, 0Ah
or edi, ebx
mov ebx, dword ptr [esp + 028h]
shl edi, 0Ah
and ebx, 03FFh
add eax, 4
or edi, ebx
mov dword ptr [ecx], edi
add ecx, esi
dec edx
jne near ptr loc_753a5a
loc_753b0b:
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
mov edi, edi
loc_753b1c:
dd offset loc_7531cb
dd offset loc_75320d
dd offset loc_753266
dd offset loc_7532d5
dd offset loc_75334c
dd offset loc_753416
dd offset loc_7534bd
dd offset loc_75354e
dd offset loc_7535fc
dd offset loc_7536c6
dd offset loc_753755
dd offset loc_753829
dd offset loc_7538b8
dd offset loc_75398c
dd offset loc_753a42
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
