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
extern unk_874f40:byte
public __rpD3D9VertexDeclarationInstWeights
public loc_75233b
public loc_752353
public loc_752372
public loc_75238a
public loc_7523af
public loc_7523c7
public loc_7523fc
public loc_752417
public loc_752448
public loc_752467
public loc_752485
public loc_7524ea
public loc_752509
public loc_752524
public loc_752595
public loc_7525ad
public loc_7525f6
public loc_752611
public loc_75268a
public loc_7526ab
public loc_7526c9
public loc_75272c
public loc_75274b
public loc_752763
public loc_7527a4
public loc_7527be
public loc_752841
public loc_752859
public loc_75289a
public loc_7528b4
public loc_752937
public loc_75294f
public loc_7529c0
public loc_7529dc
public loc_752a19
public loc_752a6b
public loc_752a81
public loc_752a94
.text segment byte public use32 'CODE'
__rpD3D9VertexDeclarationInstWeights:
mov eax, dword ptr [esp + 4]
sub esp, 010h
cmp eax, 0Eh
push ebx
push ebp
push esi
push edi
db 0Fh,087h,04Dh,07h,00h,00h ; ja 0x752a81
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x752a94]
dd offset loc_752a94
loc_75233b:
mov edx, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 028h]
test edx, edx
jle near ptr loc_752a81
mov esi, dword ptr [esp + 034h]
mov eax, dword ptr [esp + 02Ch]
loc_752353:
mov edi, dword ptr [eax]
add eax, 010h
mov dword ptr [ecx], edi
add ecx, esi
dec edx
jne short loc_752353
mov edx, dword ptr [esp + 024h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [edx*4 + _D3D9VertexTypeSize]
pop ebx
add esp, 010h
ret
loc_752372:
mov edx, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 028h]
test edx, edx
jle near ptr loc_752a81
mov esi, dword ptr [esp + 034h]
mov eax, dword ptr [esp + 02Ch]
loc_75238a:
mov edi, dword ptr [eax]
add eax, 010h
mov dword ptr [ecx], edi
mov edi, dword ptr [eax - 0Ch]
mov dword ptr [ecx + 4], edi
add ecx, esi
dec edx
jne short loc_75238a
mov edx, dword ptr [esp + 024h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [edx*4 + _D3D9VertexTypeSize]
pop ebx
add esp, 010h
ret
loc_7523af:
mov edx, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 028h]
test edx, edx
jle near ptr loc_752a81
mov esi, dword ptr [esp + 034h]
mov eax, dword ptr [esp + 02Ch]
loc_7523c7:
mov edi, eax
mov ebx, ecx
add eax, 010h
add ecx, esi
mov ebp, dword ptr [edi]
dec edx
mov dword ptr [ebx], ebp
mov ebp, dword ptr [edi + 4]
mov dword ptr [ebx + 4], ebp
mov ebp, dword ptr [edi + 8]
mov dword ptr [ebx + 8], ebp
mov edi, dword ptr [edi + 0Ch]
mov dword ptr [ebx + 0Ch], edi
jne short loc_7523c7
mov edx, dword ptr [esp + 024h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [edx*4 + _D3D9VertexTypeSize]
pop ebx
add esp, 010h
ret
loc_7523fc:
mov edx, dword ptr [esp + 030h]
test edx, edx
jle near ptr loc_752a81
mov eax, dword ptr [esp + 028h]
mov esi, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 02Ch]
add eax, 8
loc_752417:
mov edi, dword ptr [ecx]
add ecx, 010h
mov dword ptr [eax - 8], edi
mov edi, dword ptr [ecx - 0Ch]
mov dword ptr [eax - 4], edi
mov edi, dword ptr [ecx - 8]
mov dword ptr [eax], edi
mov edi, dword ptr [ecx - 4]
mov dword ptr [eax + 4], edi
add eax, esi
dec edx
jne short loc_752417
mov edx, dword ptr [esp + 024h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [edx*4 + _D3D9VertexTypeSize]
pop ebx
add esp, 010h
ret
loc_752448:
mov eax, dword ptr [esp + 030h]
xor ebx, ebx
cmp eax, ebx
jle near ptr loc_752a81
mov ecx, dword ptr [esp + 028h]
mov ebp, dword ptr [esp + 034h]
mov esi, dword ptr [esp + 02Ch]
inc ecx
mov edi, eax
mov dl, 0FFh
loc_752467:
fld dword ptr [esi]
fcomp dword ptr ds:[fOne]
fnstsw ax
and eax, 0100h
jne short loc_752485
mov byte ptr [ecx + 1], dl
mov byte ptr [ecx], bl
mov byte ptr [ecx - 1], bl
mov byte ptr [ecx + 2], bl
jmp short loc_7524ea
loc_752485:
fld dword ptr [esi + 4]
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 028h]
fistp dword ptr [esp + 030h]
mov al, byte ptr [esp + 030h]
mov byte ptr [ecx], al
fld dword ptr [esi + 8]
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 028h]
fistp dword ptr [esp + 034h]
mov al, byte ptr [esp + 034h]
mov byte ptr [ecx - 1], al
fld dword ptr [esi + 0Ch]
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 028h]
fistp dword ptr [esp + 02Ch]
mov al, byte ptr [esp + 02Ch]
mov bl, dl
mov byte ptr [ecx + 2], al
sub bl, al
mov al, byte ptr [ecx]
sub bl, al
mov al, byte ptr [ecx - 1]
sub bl, al
mov byte ptr [ecx + 1], bl
xor ebx, ebx
loc_7524ea:
add esi, 010h
add ecx, ebp
dec edi
jne near ptr loc_752467
mov edx, dword ptr [esp + 024h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [edx*4 + _D3D9VertexTypeSize]
pop ebx
add esp, 010h
ret
loc_752509:
mov esi, dword ptr [esp + 030h]
test esi, esi
jle near ptr loc_752a81
mov ecx, dword ptr [esp + 028h]
mov edi, dword ptr [esp + 034h]
lea eax, [ecx + 2]
mov ecx, dword ptr [esp + 02Ch]
loc_752524:
mov edx, dword ptr [ecx]
mov dword ptr [esp + 028h], edx
fld dword ptr [esp + 028h]
fistp dword ptr [esp + 030h]
mov dl, byte ptr [esp + 030h]
mov byte ptr [eax - 2], dl
mov edx, dword ptr [ecx + 4]
mov dword ptr [esp + 034h], edx
fld dword ptr [esp + 034h]
fistp dword ptr [esp + 02Ch]
mov dl, byte ptr [esp + 02Ch]
mov byte ptr [eax - 1], dl
mov edx, dword ptr [ecx + 8]
mov dword ptr [esp + 010h], edx
fld dword ptr [esp + 010h]
fistp dword ptr [esp + 014h]
mov dl, byte ptr [esp + 014h]
mov byte ptr [eax], dl
mov edx, dword ptr [ecx + 0Ch]
mov dword ptr [esp + 018h], edx
fld dword ptr [esp + 018h]
fistp dword ptr [esp + 01Ch]
mov dl, byte ptr [esp + 01Ch]
add ecx, 010h
mov byte ptr [eax + 1], dl
add eax, edi
dec esi
jne short loc_752524
mov edx, dword ptr [esp + 024h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [edx*4 + _D3D9VertexTypeSize]
pop ebx
add esp, 010h
ret
loc_752595:
mov edx, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 028h]
test edx, edx
jle near ptr loc_752a81
mov esi, dword ptr [esp + 034h]
mov eax, dword ptr [esp + 02Ch]
loc_7525ad:
mov edi, dword ptr [eax]
mov dword ptr [esp + 028h], edi
fld dword ptr [esp + 028h]
fistp dword ptr [esp + 030h]
mov di, word ptr [esp + 030h]
mov word ptr [ecx], di
mov edi, dword ptr [eax + 4]
mov dword ptr [esp + 034h], edi
fld dword ptr [esp + 034h]
fistp dword ptr [esp + 02Ch]
mov di, word ptr [esp + 02Ch]
add eax, 010h
mov word ptr [ecx + 2], di
add ecx, esi
dec edx
jne short loc_7525ad
mov edx, dword ptr [esp + 024h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [edx*4 + _D3D9VertexTypeSize]
pop ebx
add esp, 010h
ret
loc_7525f6:
mov edx, dword ptr [esp + 030h]
test edx, edx
jle near ptr loc_752a81
mov eax, dword ptr [esp + 028h]
mov esi, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 02Ch]
add eax, 4
loc_752611:
mov edi, dword ptr [ecx]
mov dword ptr [esp + 028h], edi
fld dword ptr [esp + 028h]
fistp dword ptr [esp + 030h]
mov di, word ptr [esp + 030h]
mov word ptr [eax - 4], di
mov edi, dword ptr [ecx + 4]
mov dword ptr [esp + 034h], edi
fld dword ptr [esp + 034h]
fistp dword ptr [esp + 02Ch]
mov di, word ptr [esp + 02Ch]
mov word ptr [eax - 2], di
mov edi, dword ptr [ecx + 8]
mov dword ptr [esp + 01Ch], edi
fld dword ptr [esp + 01Ch]
fistp dword ptr [esp + 018h]
mov di, word ptr [esp + 018h]
mov word ptr [eax], di
mov edi, dword ptr [ecx + 0Ch]
mov dword ptr [esp + 014h], edi
fld dword ptr [esp + 014h]
fistp dword ptr [esp + 010h]
mov di, word ptr [esp + 010h]
add ecx, 010h
mov word ptr [eax + 2], di
add eax, esi
dec edx
jne short loc_752611
mov edx, dword ptr [esp + 024h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [edx*4 + _D3D9VertexTypeSize]
pop ebx
add esp, 010h
ret
loc_75268a:
mov eax, dword ptr [esp + 030h]
xor ebx, ebx
cmp eax, ebx
jle near ptr loc_752a81
mov ecx, dword ptr [esp + 028h]
mov ebp, dword ptr [esp + 034h]
mov esi, dword ptr [esp + 02Ch]
add ecx, 2
mov edi, eax
mov dl, 0FFh
loc_7526ab:
fld dword ptr [esi]
fcomp dword ptr ds:[fOne]
fnstsw ax
and eax, 0100h
jne short loc_7526c9
mov byte ptr [ecx - 2], dl
mov byte ptr [ecx - 1], bl
mov byte ptr [ecx], bl
mov byte ptr [ecx + 1], bl
jmp short loc_75272c
loc_7526c9:
fld dword ptr [esi + 4]
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 028h]
fistp dword ptr [esp + 030h]
mov al, byte ptr [esp + 030h]
mov byte ptr [ecx - 1], al
fld dword ptr [esi + 8]
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 028h]
fistp dword ptr [esp + 034h]
mov al, byte ptr [esp + 034h]
mov byte ptr [ecx], al
fld dword ptr [esi + 0Ch]
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 028h]
fistp dword ptr [esp + 02Ch]
mov al, byte ptr [esp + 02Ch]
mov bl, dl
sub bl, byte ptr [ecx]
mov byte ptr [ecx + 1], al
sub bl, al
mov al, byte ptr [ecx - 1]
sub bl, al
mov byte ptr [ecx - 2], bl
xor ebx, ebx
loc_75272c:
add esi, 010h
add ecx, ebp
dec edi
jne near ptr loc_7526ab
mov edx, dword ptr [esp + 024h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [edx*4 + _D3D9VertexTypeSize]
pop ebx
add esp, 010h
ret
loc_75274b:
mov esi, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 028h]
test esi, esi
jle near ptr loc_752a81
mov edi, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 02Ch]
loc_752763:
fld dword ptr [edx]
fmul dword ptr ds:[unk_86b2c0]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 028h]
fistp dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 030h]
mov ebx, 07FFFh
sub ebx, ecx
mov word ptr [eax], cx
mov word ptr [eax + 2], bx
add edx, 010h
add eax, edi
dec esi
jne short loc_752763
mov edx, dword ptr [esp + 024h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [edx*4 + _D3D9VertexTypeSize]
pop ebx
add esp, 010h
ret
loc_7527a4:
mov ebx, dword ptr [esp + 030h]
test ebx, ebx
jle near ptr loc_752a81
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 02Ch]
lea eax, [ecx + 4]
lea ecx, [edx + 8]
loc_7527be:
fld dword ptr [ecx - 4]
fmul dword ptr ds:[unk_86b2c0]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 028h]
fistp dword ptr [esp + 030h]
fld dword ptr [ecx]
fmul dword ptr ds:[unk_86b2c0]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 028h]
fistp dword ptr [esp + 02Ch]
fld dword ptr [ecx + 4]
fmul dword ptr ds:[unk_86b2c0]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 028h]
fistp dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 01Ch]
mov esi, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 030h]
mov ebp, 07FFFh
sub ebp, edi
mov word ptr [eax], si
sub ebp, esi
mov esi, dword ptr [esp + 034h]
sub ebp, edx
mov word ptr [eax - 2], dx
mov word ptr [eax + 2], di
mov word ptr [eax - 4], bp
add ecx, 010h
add eax, esi
dec ebx
jne short loc_7527be
mov edx, dword ptr [esp + 024h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [edx*4 + _D3D9VertexTypeSize]
pop ebx
add esp, 010h
ret
loc_752841:
mov esi, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 028h]
test esi, esi
jle near ptr loc_752a81
mov edi, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 02Ch]
loc_752859:
fld dword ptr [edx]
fmul dword ptr ds:[unk_8729e8]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 028h]
fistp dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 030h]
mov ebx, 0FFFFh
sub ebx, ecx
mov word ptr [eax], cx
mov word ptr [eax + 2], bx
add edx, 010h
add eax, edi
dec esi
jne short loc_752859
mov edx, dword ptr [esp + 024h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [edx*4 + _D3D9VertexTypeSize]
pop ebx
add esp, 010h
ret
loc_75289a:
mov ebx, dword ptr [esp + 030h]
test ebx, ebx
jle near ptr loc_752a81
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 02Ch]
add eax, 4
add ecx, 8
loc_7528b4:
fld dword ptr [ecx - 4]
fmul dword ptr ds:[unk_8729e8]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 028h]
fistp dword ptr [esp + 030h]
fld dword ptr [ecx]
fmul dword ptr ds:[unk_8729e8]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 028h]
fistp dword ptr [esp + 02Ch]
fld dword ptr [ecx + 4]
fmul dword ptr ds:[unk_8729e8]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 028h]
fistp dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 01Ch]
mov esi, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 030h]
mov ebp, 0FFFFh
sub ebp, edi
mov word ptr [eax], si
sub ebp, esi
mov esi, dword ptr [esp + 034h]
sub ebp, edx
mov word ptr [eax - 2], dx
mov word ptr [eax + 2], di
mov word ptr [eax - 4], bp
add ecx, 010h
add eax, esi
dec ebx
jne short loc_7528b4
mov edx, dword ptr [esp + 024h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [edx*4 + _D3D9VertexTypeSize]
pop ebx
add esp, 010h
ret
loc_752937:
mov edx, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 028h]
test edx, edx
jle near ptr loc_752a81
mov esi, dword ptr [esp + 034h]
mov eax, dword ptr [esp + 02Ch]
loc_75294f:
mov edi, dword ptr [eax]
mov dword ptr [esp + 028h], edi
fld dword ptr [esp + 028h]
fistp dword ptr [esp + 018h]
mov edi, dword ptr [eax + 4]
mov dword ptr [esp + 030h], edi
fld dword ptr [esp + 030h]
fistp dword ptr [esp + 01Ch]
mov edi, dword ptr [eax + 8]
mov dword ptr [esp + 034h], edi
fld dword ptr [esp + 034h]
fistp dword ptr [esp + 02Ch]
mov edi, dword ptr [esp + 02Ch]
mov ebx, dword ptr [esp + 01Ch]
and edi, 03FFh
and ebx, 03FFh
shl edi, 0Ah
or edi, ebx
mov ebx, dword ptr [esp + 018h]
shl edi, 0Ah
and ebx, 03FFh
add eax, 010h
or edi, ebx
mov dword ptr [ecx], edi
add ecx, esi
dec edx
jne short loc_75294f
mov edx, dword ptr [esp + 024h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [edx*4 + _D3D9VertexTypeSize]
pop ebx
add esp, 010h
ret
loc_7529c0:
mov eax, dword ptr [esp + 030h]
mov esi, dword ptr [esp + 028h]
test eax, eax
jle near ptr loc_752a81
mov edi, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [esp + 028h], eax
loc_7529dc:
fld dword ptr [edx + 8]
fcomp dword ptr ds:[unk_874f40]
fnstsw ax
test ah, 5
jp short loc_752a19
fld dword ptr [edx]
fmul dword ptr ds:[unk_874f3c]
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 030h]
fistp dword ptr [esp + 034h]
mov eax, dword ptr [esp + 034h]
mov ebx, 07FC00h
and eax, 03FFh
mov ecx, eax
shl ecx, 0Ah
sub ebx, ecx
or ebx, eax
jmp short loc_752a6b
loc_752a19:
fld dword ptr [edx + 4]
fmul dword ptr ds:[unk_874f3c]
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 030h]
fistp dword ptr [esp + 02Ch]
fld dword ptr [edx + 8]
fmul dword ptr ds:[unk_874f3c]
mov eax, dword ptr [esp + 02Ch]
and eax, 03FFh
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 030h]
fistp dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 01Ch]
mov ebp, 01FFh
and ecx, 03FFh
mov ebx, ecx
sub ebp, ecx
shl ebx, 0Ah
or ebx, eax
sub ebp, eax
shl ebx, 0Ah
or ebx, ebp
loc_752a6b:
mov eax, dword ptr [esp + 028h]
mov dword ptr [esi], ebx
add edx, 010h
add esi, edi
dec eax
mov dword ptr [esp + 028h], eax
jne near ptr loc_7529dc
loc_752a81:
mov edx, dword ptr [esp + 024h]
pop edi
pop esi
pop ebp
mov eax, dword ptr [edx*4 + _D3D9VertexTypeSize]
pop ebx
add esp, 010h
ret
loc_752a94:
dd offset loc_75233b
dd offset loc_752372
dd offset loc_7523af
dd offset loc_7523fc
dd offset loc_752448
dd offset loc_752509
dd offset loc_752595
dd offset loc_7525f6
dd offset loc_75268a
dd offset loc_75274b
dd offset loc_7527a4
dd offset loc_752841
dd offset loc_75289a
dd offset loc_752937
dd offset loc_7529c0
.text ends
end
