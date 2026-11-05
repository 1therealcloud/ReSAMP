.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9VertexTypeSize:byte
extern fOne:byte
extern sniperZoomValue:byte
extern unk_86b2c0:byte
extern unk_8729e8:byte
extern unk_874f3c:byte
public __rpD3D9VertexDeclarationInstV3dMorph
public loc_753b79
public loc_753b95
public loc_753bbe
public loc_753bda
public loc_753c13
public loc_753c32
public loc_753c7b
public loc_753c9f
public loc_753ceb
public loc_753d2e
public loc_753db3
public loc_753dd7
public loc_753e52
public loc_753e6e
public loc_753eca
public loc_753eee
public loc_753f70
public loc_753fb3
public loc_754038
public loc_754076
public loc_7540d9
public loc_75411f
public loc_7541ab
public loc_7541e9
public loc_75424c
public loc_754292
public loc_75431e
public loc_75433a
public loc_7543c8
public loc_754406
public loc_754491
public loc_7544a4
.text segment byte public use32 'CODE'
__rpD3D9VertexDeclarationInstV3dMorph:
push ecx
mov eax, dword ptr [esp + 8]
push ebx
push ebp
push esi
cmp eax, 0Eh
push edi
db 0Fh,087h,01Fh,09h,00h,00h ; ja 0x754491
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7544a4]
dd offset loc_7544a4
loc_753b79:
mov esi, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 01Ch]
test esi, esi
jle near ptr loc_754491
mov edi, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 020h]
loc_753b95:
fld dword ptr [ecx]
fsub dword ptr [eax]
add eax, 0Ch
add ecx, 0Ch
fmul dword ptr [esp + 028h]
fadd dword ptr [eax - 0Ch]
fstp dword ptr [edx]
add edx, edi
dec esi
jne short loc_753b95
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [ecx*4 + _D3D9VertexTypeSize]
pop ebx
pop ecx
ret
loc_753bbe:
mov esi, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 01Ch]
test esi, esi
jle near ptr loc_754491
mov edi, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 020h]
loc_753bda:
fld dword ptr [ecx]
fsub dword ptr [eax]
add eax, 0Ch
add ecx, 0Ch
fmul dword ptr [esp + 028h]
fadd dword ptr [eax - 0Ch]
fstp dword ptr [edx]
fld dword ptr [ecx - 8]
fsub dword ptr [eax - 8]
fmul dword ptr [esp + 028h]
fadd dword ptr [eax - 8]
fstp dword ptr [edx + 4]
add edx, edi
dec esi
jne short loc_753bda
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [ecx*4 + _D3D9VertexTypeSize]
pop ebx
pop ecx
ret
loc_753c13:
mov esi, dword ptr [esp + 02Ch]
test esi, esi
jle near ptr loc_754491
mov eax, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 024h]
lea ecx, [eax + 8]
mov eax, dword ptr [esp + 020h]
loc_753c32:
fld dword ptr [edx]
fsub dword ptr [eax]
add eax, 0Ch
add edx, 0Ch
fmul dword ptr [esp + 028h]
fadd dword ptr [eax - 0Ch]
fstp dword ptr [ecx - 8]
fld dword ptr [edx - 8]
fsub dword ptr [eax - 8]
fmul dword ptr [esp + 028h]
fadd dword ptr [eax - 8]
fstp dword ptr [ecx - 4]
fld dword ptr [edx - 4]
fsub dword ptr [eax - 4]
fmul dword ptr [esp + 028h]
fadd dword ptr [eax - 4]
fstp dword ptr [ecx]
add ecx, edi
dec esi
jne short loc_753c32
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [ecx*4 + _D3D9VertexTypeSize]
pop ebx
pop ecx
ret
loc_753c7b:
mov esi, dword ptr [esp + 02Ch]
test esi, esi
jle near ptr loc_754491
mov ecx, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 020h]
add ecx, 8
mov ebx, 03F800000h
loc_753c9f:
fld dword ptr [edx]
fsub dword ptr [eax]
add eax, 0Ch
add edx, 0Ch
fmul dword ptr [esp + 028h]
fadd dword ptr [eax - 0Ch]
fstp dword ptr [ecx - 8]
fld dword ptr [edx - 8]
fsub dword ptr [eax - 8]
fmul dword ptr [esp + 028h]
fadd dword ptr [eax - 8]
fstp dword ptr [ecx - 4]
fld dword ptr [edx - 4]
fsub dword ptr [eax - 4]
fmul dword ptr [esp + 028h]
fadd dword ptr [eax - 4]
mov dword ptr [ecx + 4], ebx
fstp dword ptr [ecx]
add ecx, edi
dec esi
jne short loc_753c9f
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [ecx*4 + _D3D9VertexTypeSize]
pop ebx
pop ecx
ret
loc_753ceb:
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 028h]
mov edi, dword ptr [esp + 02Ch]
test edi, edi
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr [esp + 028h]
jle near ptr loc_754491
mov edx, dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 030h]
mov esi, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 020h]
lea eax, [edx + 1]
mov dl, 0FFh
loc_753d2e:
fld dword ptr [esp + 010h]
fmul dword ptr [ecx]
fld dword ptr [esp + 028h]
fmul dword ptr [esi]
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 02Ch]
mov bl, byte ptr [esp + 02Ch]
fld dword ptr [esp + 010h]
mov byte ptr [eax + 1], bl
fmul dword ptr [ecx + 4]
fld dword ptr [esp + 028h]
fmul dword ptr [esi + 4]
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 030h]
mov bl, byte ptr [esp + 030h]
fld dword ptr [esp + 010h]
mov byte ptr [eax], bl
fmul dword ptr [ecx + 8]
fld dword ptr [esp + 028h]
fmul dword ptr [esi + 8]
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 024h]
mov bl, byte ptr [esp + 024h]
mov byte ptr [eax + 2], dl
mov byte ptr [eax - 1], bl
add ecx, 0Ch
add esi, 0Ch
add eax, ebp
dec edi
jne short loc_753d2e
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [ecx*4 + _D3D9VertexTypeSize]
pop ebx
pop ecx
ret
loc_753db3:
mov edi, dword ptr [esp + 02Ch]
test edi, edi
jle near ptr loc_754491
mov eax, dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 030h]
mov esi, dword ptr [esp + 024h]
mov ebx, 1
lea ecx, [eax + 2]
mov eax, dword ptr [esp + 020h]
loc_753dd7:
fld dword ptr [esi]
fsub dword ptr [eax]
fmul dword ptr [esp + 028h]
fadd dword ptr [eax]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 02Ch]
mov dl, byte ptr [esp + 02Ch]
mov byte ptr [ecx - 2], dl
fld dword ptr [esi + 4]
fsub dword ptr [eax + 4]
fmul dword ptr [esp + 028h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 030h]
mov dl, byte ptr [esp + 030h]
mov byte ptr [ecx - 1], dl
fld dword ptr [esi + 8]
fsub dword ptr [eax + 8]
fmul dword ptr [esp + 028h]
fadd dword ptr [eax + 8]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 024h]
mov dl, byte ptr [esp + 024h]
mov byte ptr [ecx + 1], bl
mov byte ptr [ecx], dl
add eax, 0Ch
add esi, 0Ch
add ecx, ebp
dec edi
jne short loc_753dd7
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [ecx*4 + _D3D9VertexTypeSize]
pop ebx
pop ecx
ret
loc_753e52:
mov esi, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 01Ch]
test esi, esi
jle near ptr loc_754491
mov edi, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 020h]
loc_753e6e:
fld dword ptr [ecx]
fsub dword ptr [eax]
fmul dword ptr [esp + 028h]
fadd dword ptr [eax]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 02Ch]
mov bx, word ptr [esp + 02Ch]
mov word ptr [edx], bx
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
fmul dword ptr [esp + 028h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 030h]
mov bx, word ptr [esp + 030h]
add eax, 0Ch
mov word ptr [edx + 2], bx
add ecx, 0Ch
add edx, edi
dec esi
jne short loc_753e6e
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [ecx*4 + _D3D9VertexTypeSize]
pop ebx
pop ecx
ret
loc_753eca:
mov esi, dword ptr [esp + 02Ch]
test esi, esi
jle near ptr loc_754491
mov eax, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 024h]
mov ebx, 1
lea ecx, [eax + 4]
mov eax, dword ptr [esp + 020h]
loc_753eee:
fld dword ptr [edx]
fsub dword ptr [eax]
fmul dword ptr [esp + 028h]
fadd dword ptr [eax]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 02Ch]
mov bp, word ptr [esp + 02Ch]
mov word ptr [ecx - 4], bp
fld dword ptr [edx + 4]
fsub dword ptr [eax + 4]
fmul dword ptr [esp + 028h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 030h]
mov bp, word ptr [esp + 030h]
mov word ptr [ecx - 2], bp
fld dword ptr [edx + 8]
fsub dword ptr [eax + 8]
fmul dword ptr [esp + 028h]
fadd dword ptr [eax + 8]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 024h]
mov bp, word ptr [esp + 024h]
mov word ptr [ecx + 2], bx
mov word ptr [ecx], bp
add eax, 0Ch
add edx, 0Ch
add ecx, edi
dec esi
jne short loc_753eee
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [ecx*4 + _D3D9VertexTypeSize]
pop ebx
pop ecx
ret
loc_753f70:
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 028h]
mov edi, dword ptr [esp + 02Ch]
test edi, edi
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr [esp + 028h]
jle near ptr loc_754491
mov ecx, dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 030h]
mov esi, dword ptr [esp + 024h]
mov dl, 0FFh
lea eax, [ecx + 2]
mov ecx, dword ptr [esp + 020h]
loc_753fb3:
fld dword ptr [esp + 010h]
fmul dword ptr [ecx]
fld dword ptr [esp + 028h]
fmul dword ptr [esi]
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 02Ch]
mov bl, byte ptr [esp + 02Ch]
fld dword ptr [esp + 010h]
mov byte ptr [eax - 2], bl
fmul dword ptr [ecx + 4]
fld dword ptr [esp + 028h]
fmul dword ptr [esi + 4]
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 030h]
mov bl, byte ptr [esp + 030h]
fld dword ptr [esp + 010h]
mov byte ptr [eax - 1], bl
fmul dword ptr [ecx + 8]
fld dword ptr [esp + 028h]
fmul dword ptr [esi + 8]
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 024h]
mov bl, byte ptr [esp + 024h]
mov byte ptr [eax + 1], dl
mov byte ptr [eax], bl
add ecx, 0Ch
add esi, 0Ch
add eax, ebp
dec edi
jne short loc_753fb3
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [ecx*4 + _D3D9VertexTypeSize]
pop ebx
pop ecx
ret
loc_754038:
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 028h]
mov esi, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 01Ch]
test esi, esi
fmul dword ptr ds:[unk_86b2c0]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_86b2c0]
fstp dword ptr [esp + 028h]
jle near ptr loc_754491
mov edi, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 020h]
loc_754076:
fld dword ptr [esp + 010h]
fmul dword ptr [eax]
fld dword ptr [esp + 028h]
fmul dword ptr [ecx]
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 02Ch]
mov bx, word ptr [esp + 02Ch]
fld dword ptr [esp + 010h]
mov word ptr [edx], bx
fmul dword ptr [eax + 4]
fld dword ptr [esp + 028h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 030h]
mov bx, word ptr [esp + 030h]
add eax, 0Ch
mov word ptr [edx + 2], bx
add ecx, 0Ch
add edx, edi
dec esi
jne short loc_754076
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [ecx*4 + _D3D9VertexTypeSize]
pop ebx
pop ecx
ret
loc_7540d9:
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 028h]
mov esi, dword ptr [esp + 02Ch]
test esi, esi
fmul dword ptr ds:[unk_86b2c0]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_86b2c0]
fstp dword ptr [esp + 028h]
jle near ptr loc_754491
mov edx, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 020h]
mov ebx, 07FFFh
lea eax, [edx + 4]
mov edx, dword ptr [esp + 024h]
loc_75411f:
fld dword ptr [esp + 010h]
fmul dword ptr [ecx]
fld dword ptr [esp + 028h]
fmul dword ptr [edx]
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 02Ch]
mov bp, word ptr [esp + 02Ch]
fld dword ptr [esp + 010h]
mov word ptr [eax - 4], bp
fmul dword ptr [ecx + 4]
fld dword ptr [esp + 028h]
fmul dword ptr [edx + 4]
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 030h]
mov bp, word ptr [esp + 030h]
fld dword ptr [esp + 010h]
mov word ptr [eax - 2], bp
fmul dword ptr [ecx + 8]
fld dword ptr [esp + 028h]
fmul dword ptr [edx + 8]
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 024h]
mov bp, word ptr [esp + 024h]
mov word ptr [eax + 2], bx
mov word ptr [eax], bp
add ecx, 0Ch
add edx, 0Ch
add eax, edi
dec esi
jne short loc_75411f
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [ecx*4 + _D3D9VertexTypeSize]
pop ebx
pop ecx
ret
loc_7541ab:
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 028h]
mov esi, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 01Ch]
test esi, esi
fmul dword ptr ds:[unk_8729e8]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_8729e8]
fstp dword ptr [esp + 028h]
jle near ptr loc_754491
mov edi, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 020h]
loc_7541e9:
fld dword ptr [esp + 028h]
fmul dword ptr [ecx]
fld dword ptr [esp + 010h]
fmul dword ptr [eax]
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 02Ch]
mov bx, word ptr [esp + 02Ch]
fld dword ptr [esp + 010h]
mov word ptr [edx], bx
fmul dword ptr [eax + 4]
fld dword ptr [esp + 028h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 030h]
mov bx, word ptr [esp + 030h]
add eax, 0Ch
mov word ptr [edx + 2], bx
add ecx, 0Ch
add edx, edi
dec esi
jne short loc_7541e9
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [ecx*4 + _D3D9VertexTypeSize]
pop ebx
pop ecx
ret
loc_75424c:
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 028h]
mov esi, dword ptr [esp + 02Ch]
test esi, esi
fmul dword ptr ds:[unk_8729e8]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_8729e8]
fstp dword ptr [esp + 028h]
jle near ptr loc_754491
mov eax, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 020h]
add eax, 4
mov ebx, 0FFFFh
loc_754292:
fld dword ptr [esp + 028h]
fmul dword ptr [edx]
fld dword ptr [esp + 010h]
fmul dword ptr [ecx]
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 02Ch]
mov bp, word ptr [esp + 02Ch]
fld dword ptr [esp + 010h]
mov word ptr [eax - 4], bp
fmul dword ptr [ecx + 4]
fld dword ptr [esp + 028h]
fmul dword ptr [edx + 4]
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 030h]
mov bp, word ptr [esp + 030h]
fld dword ptr [esp + 010h]
mov word ptr [eax - 2], bp
fmul dword ptr [ecx + 8]
fld dword ptr [esp + 028h]
fmul dword ptr [edx + 8]
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 024h]
mov bp, word ptr [esp + 024h]
mov word ptr [eax + 2], bx
mov word ptr [eax], bp
add ecx, 0Ch
add edx, 0Ch
add eax, edi
dec esi
jne short loc_754292
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [ecx*4 + _D3D9VertexTypeSize]
pop ebx
pop ecx
ret
loc_75431e:
mov edi, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 01Ch]
test edi, edi
jle near ptr loc_754491
mov esi, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 020h]
loc_75433a:
fld dword ptr [ecx]
fsub dword ptr [eax]
fmul dword ptr [esp + 028h]
fadd dword ptr [eax]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 024h]
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
fmul dword ptr [esp + 028h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 030h]
fld dword ptr [ecx + 8]
fsub dword ptr [eax + 8]
fmul dword ptr [esp + 028h]
fadd dword ptr [eax + 8]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 02Ch]
mov ebx, dword ptr [esp + 02Ch]
mov ebp, dword ptr [esp + 030h]
and ebx, 03FFh
and ebp, 03FFh
shl ebx, 0Ah
or ebx, ebp
mov ebp, dword ptr [esp + 024h]
shl ebx, 0Ah
and ebp, 03FFh
add eax, 0Ch
or ebx, ebp
add ecx, 0Ch
mov dword ptr [edx], ebx
add edx, esi
dec edi
jne short loc_75433a
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [ecx*4 + _D3D9VertexTypeSize]
pop ebx
pop ecx
ret
loc_7543c8:
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 028h]
mov edi, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 01Ch]
test edi, edi
fmul dword ptr ds:[unk_874f3c]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_874f3c]
fstp dword ptr [esp + 028h]
jle near ptr loc_754491
mov esi, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 020h]
loc_754406:
fld dword ptr [esp + 028h]
fmul dword ptr [ecx]
fld dword ptr [esp + 010h]
fmul dword ptr [eax]
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 024h]
fld dword ptr [esp + 010h]
fmul dword ptr [eax + 4]
fld dword ptr [esp + 028h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 030h]
fld dword ptr [esp + 010h]
fmul dword ptr [eax + 8]
fld dword ptr [esp + 028h]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 02Ch]
mov ebx, dword ptr [esp + 02Ch]
mov ebp, dword ptr [esp + 030h]
and ebx, 03FFh
and ebp, 03FFh
shl ebx, 0Ah
or ebx, ebp
mov ebp, dword ptr [esp + 024h]
shl ebx, 0Ah
and ebp, 03FFh
add eax, 0Ch
or ebx, ebp
add ecx, 0Ch
mov dword ptr [edx], ebx
add edx, esi
dec edi
jne near ptr loc_754406
loc_754491:
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [ecx*4 + _D3D9VertexTypeSize]
pop ebx
pop ecx
ret
mov edi, edi
loc_7544a4:
dd offset loc_753b79
dd offset loc_753bbe
dd offset loc_753c13
dd offset loc_753c7b
dd offset loc_753ceb
dd offset loc_753db3
dd offset loc_753e52
dd offset loc_753eca
dd offset loc_753f70
dd offset loc_754038
dd offset loc_7540d9
dd offset loc_7541ab
dd offset loc_75424c
dd offset loc_75431e
dd offset loc_7543c8
.text ends
end
