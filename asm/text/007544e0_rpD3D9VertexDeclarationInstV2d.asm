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
public __rpD3D9VertexDeclarationInstV2d
public loc_7544f8
public loc_754510
public loc_754528
public loc_75454e
public loc_754562
public loc_754580
public loc_75459b
public loc_7545c0
public loc_7545e0
public loc_754608
public loc_754625
public loc_754676
public loc_754696
public loc_7546db
public loc_7546f3
public loc_754735
public loc_754755
public loc_7547a1
public loc_7547be
public loc_75480f
public loc_754827
public loc_754875
public loc_754895
public loc_7548ed
public loc_754905
public loc_754953
public loc_754973
public loc_7549cb
public loc_7549e3
public loc_754a2f
public loc_754a43
public loc_754a8f
public loc_754a9c
.text segment byte public use32 'CODE'
__rpD3D9VertexDeclarationInstV2d:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
cmp ebp, 0Eh
push edi
db 0Fh,087h,09Eh,05h,00h,00h ; ja 0x754a8f
db 0FFh,024h,0ADh ; jmp dword ptr [ebp*4 + 0x754a9c]
dd offset loc_754a9c
loc_7544f8:
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 018h]
test edx, edx
jle near ptr loc_754a8f
mov esi, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 01Ch]
loc_754510:
mov edi, dword ptr [eax]
add eax, 8
mov dword ptr [ecx], edi
add ecx, esi
dec edx
jne short loc_754510
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
ret
loc_754528:
mov esi, dword ptr [esp + 024h]
cmp esi, 8
jne short loc_75454e
mov eax, dword ptr [esp + 020h]
mov esi, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 018h]
lea ecx, [eax + eax*1]
rep movsd
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
ret
loc_75454e:
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 018h]
test edx, edx
jle near ptr loc_754a8f
mov ecx, dword ptr [esp + 01Ch]
loc_754562:
mov edi, dword ptr [ecx]
add ecx, 8
mov dword ptr [eax], edi
mov edi, dword ptr [ecx - 4]
mov dword ptr [eax + 4], edi
add eax, esi
dec edx
jne short loc_754562
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
ret
loc_754580:
mov edx, dword ptr [esp + 020h]
test edx, edx
jle near ptr loc_754a8f
mov ecx, dword ptr [esp + 018h]
mov esi, dword ptr [esp + 024h]
lea eax, [ecx + 8]
mov ecx, dword ptr [esp + 01Ch]
loc_75459b:
mov edi, dword ptr [ecx]
add ecx, 8
mov dword ptr [eax - 8], edi
mov edi, dword ptr [ecx - 4]
mov dword ptr [eax - 4], edi
mov dword ptr [eax], 0
add eax, esi
dec edx
jne short loc_75459b
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7545c0:
mov edx, dword ptr [esp + 020h]
test edx, edx
jle near ptr loc_754a8f
mov eax, dword ptr [esp + 018h]
mov esi, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 01Ch]
add eax, 8
mov edi, 03F800000h
loc_7545e0:
mov ebx, dword ptr [ecx]
add ecx, 8
mov dword ptr [eax - 8], ebx
mov ebx, dword ptr [ecx - 4]
mov dword ptr [eax - 4], ebx
mov dword ptr [eax], 0
mov dword ptr [eax + 4], edi
add eax, esi
dec edx
jne short loc_7545e0
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
ret
loc_754608:
mov esi, dword ptr [esp + 020h]
test esi, esi
jle near ptr loc_754a8f
mov ecx, dword ptr [esp + 018h]
mov edi, dword ptr [esp + 024h]
mov dl, 0FFh
lea eax, [ecx + 1]
mov ecx, dword ptr [esp + 01Ch]
loc_754625:
fld dword ptr [ecx]
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 018h]
fistp dword ptr [esp + 020h]
mov bl, byte ptr [esp + 020h]
mov byte ptr [eax + 1], bl
fld dword ptr [ecx + 4]
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 018h]
fistp dword ptr [esp + 01Ch]
mov bl, byte ptr [esp + 01Ch]
mov byte ptr [eax - 1], 0
mov byte ptr [eax], bl
mov byte ptr [eax + 2], dl
add ecx, 8
add eax, edi
dec esi
jne short loc_754625
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
ret
loc_754676:
mov esi, dword ptr [esp + 020h]
test esi, esi
jle near ptr loc_754a8f
mov edx, dword ptr [esp + 018h]
mov edi, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 01Ch]
mov ebx, 1
lea eax, [edx + 2]
loc_754696:
mov edx, dword ptr [ecx]
mov dword ptr [esp + 018h], edx
fld dword ptr [esp + 018h]
fistp dword ptr [esp + 020h]
mov dl, byte ptr [esp + 020h]
mov byte ptr [eax - 2], dl
mov edx, dword ptr [ecx + 4]
mov dword ptr [esp + 01Ch], edx
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 024h]
mov dl, byte ptr [esp + 024h]
mov byte ptr [eax], 0
mov byte ptr [eax - 1], dl
mov byte ptr [eax + 1], bl
add ecx, 8
add eax, edi
dec esi
jne short loc_754696
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7546db:
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 018h]
test edx, edx
jle near ptr loc_754a8f
mov esi, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 01Ch]
loc_7546f3:
mov edi, dword ptr [eax]
mov dword ptr [esp + 018h], edi
fld dword ptr [esp + 018h]
fistp dword ptr [esp + 020h]
mov di, word ptr [esp + 020h]
mov word ptr [ecx], di
mov edi, dword ptr [eax + 4]
mov dword ptr [esp + 01Ch], edi
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 024h]
mov di, word ptr [esp + 024h]
add eax, 8
mov word ptr [ecx + 2], di
add ecx, esi
dec edx
jne short loc_7546f3
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
ret
loc_754735:
mov edx, dword ptr [esp + 020h]
test edx, edx
jle near ptr loc_754a8f
mov eax, dword ptr [esp + 018h]
mov esi, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 01Ch]
add eax, 4
mov ebx, 1
loc_754755:
mov edi, dword ptr [ecx]
mov dword ptr [esp + 018h], edi
fld dword ptr [esp + 018h]
fistp dword ptr [esp + 020h]
mov di, word ptr [esp + 020h]
mov word ptr [eax - 4], di
mov edi, dword ptr [ecx + 4]
mov dword ptr [esp + 01Ch], edi
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 024h]
mov di, word ptr [esp + 024h]
mov word ptr [eax], 0
mov word ptr [eax - 2], di
mov word ptr [eax + 2], bx
add ecx, 8
add eax, esi
dec edx
jne short loc_754755
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7547a1:
mov esi, dword ptr [esp + 020h]
test esi, esi
jle near ptr loc_754a8f
mov ecx, dword ptr [esp + 018h]
mov edi, dword ptr [esp + 024h]
mov dl, 0FFh
lea eax, [ecx + 2]
mov ecx, dword ptr [esp + 01Ch]
loc_7547be:
fld dword ptr [ecx]
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 018h]
fistp dword ptr [esp + 020h]
mov bl, byte ptr [esp + 020h]
mov byte ptr [eax - 2], bl
fld dword ptr [ecx + 4]
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 018h]
fistp dword ptr [esp + 01Ch]
mov bl, byte ptr [esp + 01Ch]
mov byte ptr [eax], 0
mov byte ptr [eax - 1], bl
mov byte ptr [eax + 1], dl
add ecx, 8
add eax, edi
dec esi
jne short loc_7547be
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
ret
loc_75480f:
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 018h]
test edx, edx
jle near ptr loc_754a8f
mov esi, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 01Ch]
loc_754827:
fld dword ptr [eax]
fmul dword ptr ds:[unk_86b2c0]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 018h]
fistp dword ptr [esp + 020h]
mov di, word ptr [esp + 020h]
mov word ptr [ecx], di
fld dword ptr [eax + 4]
fmul dword ptr ds:[unk_86b2c0]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 018h]
fistp dword ptr [esp + 01Ch]
mov di, word ptr [esp + 01Ch]
add eax, 8
mov word ptr [ecx + 2], di
add ecx, esi
dec edx
jne short loc_754827
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
ret
loc_754875:
mov edx, dword ptr [esp + 020h]
test edx, edx
jle near ptr loc_754a8f
mov eax, dword ptr [esp + 018h]
mov esi, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 01Ch]
add eax, 4
mov edi, 07FFFh
loc_754895:
fld dword ptr [ecx]
fmul dword ptr ds:[unk_86b2c0]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 018h]
fistp dword ptr [esp + 020h]
mov bx, word ptr [esp + 020h]
mov word ptr [eax - 4], bx
fld dword ptr [ecx + 4]
fmul dword ptr ds:[unk_86b2c0]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 018h]
fistp dword ptr [esp + 01Ch]
mov bx, word ptr [esp + 01Ch]
mov word ptr [eax], 0
mov word ptr [eax - 2], bx
mov word ptr [eax + 2], di
add ecx, 8
add eax, esi
dec edx
jne short loc_754895
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7548ed:
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 018h]
test edx, edx
jle near ptr loc_754a8f
mov esi, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 01Ch]
loc_754905:
fld dword ptr [eax]
fmul dword ptr ds:[unk_8729e8]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 018h]
fistp dword ptr [esp + 020h]
mov di, word ptr [esp + 020h]
mov word ptr [ecx], di
fld dword ptr [eax + 4]
fmul dword ptr ds:[unk_8729e8]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 018h]
fistp dword ptr [esp + 01Ch]
mov di, word ptr [esp + 01Ch]
add eax, 8
mov word ptr [ecx + 2], di
add ecx, esi
dec edx
jne short loc_754905
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
ret
loc_754953:
mov edx, dword ptr [esp + 020h]
test edx, edx
jle near ptr loc_754a8f
mov ecx, dword ptr [esp + 018h]
mov esi, dword ptr [esp + 024h]
mov edi, 0FFFFh
lea eax, [ecx + 4]
mov ecx, dword ptr [esp + 01Ch]
loc_754973:
fld dword ptr [ecx]
fmul dword ptr ds:[unk_8729e8]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 018h]
fistp dword ptr [esp + 020h]
mov bx, word ptr [esp + 020h]
mov word ptr [eax - 4], bx
fld dword ptr [ecx + 4]
fmul dword ptr ds:[unk_8729e8]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 018h]
fistp dword ptr [esp + 01Ch]
mov bx, word ptr [esp + 01Ch]
mov word ptr [eax], 0
mov word ptr [eax - 2], bx
mov word ptr [eax + 2], di
add ecx, 8
add eax, esi
dec edx
jne short loc_754973
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7549cb:
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 018h]
test edx, edx
jle near ptr loc_754a8f
mov esi, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 01Ch]
loc_7549e3:
mov edi, dword ptr [eax]
mov dword ptr [esp + 018h], edi
fld dword ptr [esp + 018h]
fistp dword ptr [esp + 024h]
mov edi, dword ptr [eax + 4]
mov dword ptr [esp + 020h], edi
fld dword ptr [esp + 020h]
fistp dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 01Ch]
mov ebx, dword ptr [esp + 024h]
and edi, 03FFh
and ebx, 03FFh
shl edi, 0Ah
or edi, ebx
add eax, 8
mov dword ptr [ecx], edi
add ecx, esi
dec edx
jne short loc_7549e3
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
ret
loc_754a2f:
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 018h]
test edx, edx
jle short loc_754a8f
mov esi, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 01Ch]
loc_754a43:
fld dword ptr [eax]
fmul dword ptr ds:[unk_874f3c]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 018h]
fistp dword ptr [esp + 01Ch]
fld dword ptr [eax + 4]
fmul dword ptr ds:[unk_874f3c]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 018h]
fistp dword ptr [esp + 020h]
mov edi, dword ptr [esp + 020h]
mov ebx, dword ptr [esp + 01Ch]
and edi, 03FFh
and ebx, 03FFh
shl edi, 0Ah
or edi, ebx
add eax, 8
mov dword ptr [ecx], edi
add ecx, esi
dec edx
jne short loc_754a43
loc_754a8f:
mov eax, dword ptr [ebp*4 + _D3D9VertexTypeSize]
pop edi
pop esi
pop ebp
pop ebx
ret
nop
loc_754a9c:
dd offset loc_7544f8
dd offset loc_754528
dd offset loc_754580
dd offset loc_7545c0
dd offset loc_754608
dd offset loc_754676
dd offset loc_7546db
dd offset loc_754735
dd offset loc_7547a1
dd offset loc_75480f
dd offset loc_754875
dd offset loc_7548ed
dd offset loc_754953
dd offset loc_7549cb
dd offset loc_754a2f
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
