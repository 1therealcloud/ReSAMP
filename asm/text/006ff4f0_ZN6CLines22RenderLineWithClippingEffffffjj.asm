.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TempVertexBuffer:byte
extern _Z10LittleTestv:near
extern _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj:near
extern _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti:near
extern _Z9RwIm3DEndv:near
extern __ftol2:near
extern fOne:byte
extern unk_858ee8:byte
extern unk_858f48:byte
extern unk_8d503c:byte
public _ZN6CLines22RenderLineWithClippingEffffffjj
public loc_6ff546
public loc_6ff630
public loc_6ff74b
public loc_6ff786
.text segment byte public use32 'CODE'
_ZN6CLines22RenderLineWithClippingEffffffjj:
fld dword ptr [esp + 4]
sub esp, 010h
fsub dword ptr [esp + 020h]
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 024h]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 028h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fmul dword ptr ds:[unk_858ee8]
fadd dword ptr ds:[fOne]
fld dword ptr ds:[unk_858f48]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6ff546
fstp st(0)
fld dword ptr ds:[unk_858f48]
loc_6ff546:
push ebp
push esi
push edi
call near ptr __ftol2
movzx ecx, byte ptr [esp + 03Ah]
movzx esi, byte ptr [esp + 03Eh]
mov ebp, eax
mov eax, dword ptr [esp + 038h]
mov dword ptr [esp + 0Ch], ecx
movzx ecx, ah
mov edx, eax
and eax, 0FFh
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [esp + 03Ch]
mov dword ptr [esp + 038h], eax
mov eax, ecx
shr edx, 018h
movzx edi, ch
shr eax, 018h
and ecx, 0FFh
test bp, bp
mov dword ptr [esp + 018h], edx
jle near ptr loc_6ff74b
push ebx
movsx ebx, bp
mov dword ptr [esp + 040h], ebx
sub ecx, dword ptr [esp + 03Ch]
fild dword ptr [esp + 040h]
mov dword ptr [esp + 040h], ecx
mov ecx, dword ptr [esp + 010h]
sub eax, edx
fild dword ptr [esp + 040h]
sub esi, ecx
fild dword ptr [esp + 03Ch]
mov dword ptr [esp + 03Ch], eax
mov eax, dword ptr [esp + 014h]
mov dword ptr [esp + 040h], esi
fild dword ptr [esp + 03Ch]
sub edi, eax
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], edi
xor eax, eax
mov esi, offset TempVertexBuffer
fstp dword ptr [esp + 03Ch]
movzx edi, bp
fild dword ptr [esp + 040h]
fstp dword ptr [esp + 040h]
fild dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], eax
fstp dword ptr [esp + 018h]
fild dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 030h]
fsub dword ptr [esp + 024h]
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 034h]
fsub dword ptr [esp + 028h]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 038h]
fsub dword ptr [esp + 02Ch]
fstp dword ptr [esp + 038h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6ff630:
fild dword ptr [esp + 01Ch]
inc eax
mov dword ptr [esp + 01Ch], eax
fdiv st(0), st(4)
fild dword ptr [esp + 01Ch]
fdiv st(0), st(5)
fld st(4)
fmul st(0), st(2)
fadd st(0), st(4)
call near ptr __ftol2
fld st(2)
fmul st(0), st(2)
xor ebx, ebx
mov bh, al
fadd dword ptr [esp + 03Ch]
call near ptr __ftol2
fld dword ptr [esp + 040h]
mov bl, al
fmul st(0), st(2)
fadd dword ptr [esp + 010h]
shl ebx, 8
call near ptr __ftol2
fld dword ptr [esp + 018h]
movzx edx, al
fmul st(0), st(2)
or ebx, edx
shl ebx, 8
fadd dword ptr [esp + 014h]
call near ptr __ftol2
fld dword ptr [esp + 030h]
fmul st(0), st(2)
movzx eax, al
or ebx, eax
mov dword ptr [esi + 018h], ebx
fadd dword ptr [esp + 024h]
fstp dword ptr [esi]
fld dword ptr [esp + 034h]
fmul st(0), st(2)
fadd dword ptr [esp + 028h]
fstp dword ptr [esi + 4]
fld dword ptr [esp + 038h]
fmul st(0), st(2)
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esi + 8]
fld st(4)
fmul st(0), st(1)
fadd st(0), st(4)
call near ptr __ftol2
fld st(2)
fmul st(0), st(1)
xor ebx, ebx
mov bh, al
fadd dword ptr [esp + 03Ch]
call near ptr __ftol2
fld dword ptr [esp + 040h]
mov bl, al
fmul st(0), st(1)
fadd dword ptr [esp + 010h]
shl ebx, 8
call near ptr __ftol2
fld dword ptr [esp + 018h]
movzx ecx, al
fmul st(0), st(1)
or ebx, ecx
shl ebx, 8
fadd dword ptr [esp + 014h]
call near ptr __ftol2
fld dword ptr [esp + 030h]
fmul st(0), st(1)
movzx edx, al
or ebx, edx
mov dword ptr [esi + 03Ch], ebx
fadd dword ptr [esp + 024h]
fstp dword ptr [esi + 024h]
fld dword ptr [esp + 034h]
fmul st(0), st(1)
mov eax, dword ptr [esp + 01Ch]
add esi, 048h
dec edi
fadd dword ptr [esp + 028h]
mov dword ptr [esp + 01Ch], eax
fstp dword ptr [esi - 020h]
fld dword ptr [esp + 038h]
fmul st(0), st(1)
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esi - 01Ch]
fstp st(0)
fstp st(0)
jne near ptr loc_6ff630
fstp st(0)
pop ebx
fstp st(0)
fstp st(0)
fstp st(0)
loc_6ff74b:
call near ptr _Z10LittleTestv
movsx esi, bp
push 0
push 0
shl esi, 1
push esi
push offset TempVertexBuffer
call near ptr _Z15RwIm3DTransformP18RxObjSpace3DVertexjP11RwMatrixTagj
add esp, 010h
test eax, eax
je short loc_6ff786
push esi
push offset unk_8d503c
push 1
call near ptr _Z28RwIm3DRenderIndexedPrimitive15RwPrimitiveTypePti
add esp, 0Ch
pop edi
pop esi
pop ebp
add esp, 010h
jmp near ptr _Z9RwIm3DEndv
loc_6ff786:
pop edi
pop esi
pop ebp
add esp, 010h
ret
db 090h,090h,090h
.text ends
end
