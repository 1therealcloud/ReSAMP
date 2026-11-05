.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_866ba4:byte
extern unk_86b7ec:byte
extern unk_86b7f0:byte
extern unk_86b7f4:byte
public ?jpeg_idct_float@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAFPAPAEI@Z
public loc_5cdac0
public loc_5cdb22
public loc_5cdcd6
.text segment byte public use32 'CODE'
?jpeg_idct_float@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAFPAPAEI@Z:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [edx + 050h]
sub esp, 0124h
push ebx
push ebp
push esi
mov esi, dword ptr [eax + 0120h]
push edi
add esi, 080h
lea eax, [esp + 034h]
mov ebx, 8
mov edi, edi
loc_5cdac0:
mov di, word ptr [ecx + 010h]
test di, di
jne short loc_5cdb22
cmp word ptr [ecx + 020h], di
jne short loc_5cdb22
cmp word ptr [ecx + 030h], di
jne short loc_5cdb22
cmp word ptr [ecx + 040h], di
jne short loc_5cdb22
cmp word ptr [ecx + 050h], di
jne short loc_5cdb22
cmp word ptr [ecx + 060h], di
jne short loc_5cdb22
cmp word ptr [ecx + 070h], di
jne short loc_5cdb22
movsx edi, word ptr [ecx]
mov dword ptr [esp + 02Ch], edi
fild dword ptr [esp + 02Ch]
fmul dword ptr [edx]
fst dword ptr [eax]
fst dword ptr [eax + 020h]
fst dword ptr [eax + 040h]
fst dword ptr [eax + 060h]
fst dword ptr [eax + 080h]
fst dword ptr [eax + 0A0h]
fst dword ptr [eax + 0C0h]
fstp dword ptr [eax + 0E0h]
jmp near ptr loc_5cdcd6
loc_5cdb22:
movsx ebp, word ptr [ecx]
mov dword ptr [esp + 02Ch], ebp
movsx ebp, word ptr [ecx + 020h]
fild dword ptr [esp + 02Ch]
mov dword ptr [esp + 02Ch], ebp
movsx ebp, word ptr [ecx + 040h]
movsx edi, di
fmul dword ptr [edx]
fild dword ptr [esp + 02Ch]
mov dword ptr [esp + 02Ch], ebp
movsx ebp, word ptr [ecx + 060h]
fmul dword ptr [edx + 040h]
mov dword ptr [esp + 030h], edi
fild dword ptr [esp + 02Ch]
mov dword ptr [esp + 02Ch], ebp
movsx edi, word ptr [ecx + 030h]
fmul dword ptr [edx + 080h]
fild dword ptr [esp + 02Ch]
fmul dword ptr [edx + 0C0h]
fstp dword ptr [esp + 024h]
fld st(0)
fadd st(0), st(3)
fstp dword ptr [esp + 020h]
fxch st(2)
fsub st(0), st(2)
fstp dword ptr [esp + 010h]
fstp st(1)
fld dword ptr [esp + 024h]
fadd st(0), st(1)
fstp dword ptr [esp + 01Ch]
fsub dword ptr [esp + 024h]
fmul dword ptr ds:[unk_866ba4]
fsub dword ptr [esp + 01Ch]
fld dword ptr [esp + 01Ch]
fadd dword ptr [esp + 020h]
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 01Ch]
fstp dword ptr [esp + 024h]
fld st(1)
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 010h]
fsub st(0), st(2)
fstp dword ptr [esp + 02Ch]
fld dword ptr [edx + 020h]
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], edi
movsx edi, word ptr [ecx + 050h]
fmulp st(1), st(0)
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], edi
movsx edi, word ptr [ecx + 070h]
fmul dword ptr [edx + 060h]
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], edi
fmul dword ptr [edx + 0A0h]
fild dword ptr [esp + 030h]
fmul dword ptr [edx + 0E0h]
fstp dword ptr [esp + 018h]
fld st(0)
fadd st(0), st(2)
fstp dword ptr [esp + 030h]
fsubrp st(1), st(0)
fld dword ptr [esp + 018h]
fadd st(0), st(2)
fstp dword ptr [esp + 014h]
fxch st(1)
fsub dword ptr [esp + 018h]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 014h]
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 028h]
fadd st(0), st(1)
fmul dword ptr ds:[unk_86b7f4]
fstp dword ptr [esp + 010h]
fmul dword ptr ds:[unk_86b7f0]
fsubr dword ptr [esp + 010h]
fsub dword ptr [esp + 018h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 030h]
fmul dword ptr ds:[unk_866ba4]
fsub dword ptr [esp + 01Ch]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_86b7ec]
fsub dword ptr [esp + 010h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 018h]
fadd st(0), st(1)
fstp dword ptr [eax]
fsub dword ptr [esp + 018h]
fstp dword ptr [eax + 0E0h]
fstp st(0)
fld dword ptr [esp + 01Ch]
fadd dword ptr [esp + 020h]
fstp dword ptr [eax + 020h]
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 01Ch]
fstp dword ptr [eax + 0C0h]
fld dword ptr [esp + 014h]
fadd dword ptr [esp + 02Ch]
fstp dword ptr [eax + 040h]
fld dword ptr [esp + 02Ch]
fsub dword ptr [esp + 014h]
fstp dword ptr [eax + 0A0h]
fld dword ptr [esp + 010h]
fadd dword ptr [esp + 024h]
fstp dword ptr [eax + 080h]
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 010h]
fstp dword ptr [eax + 060h]
loc_5cdcd6:
add edx, 4
add ecx, 2
add eax, 4
dec ebx
jne near ptr loc_5cdac0
fld dword ptr [esp + 034h]
mov ebx, dword ptr [esp + 0144h]
fadd dword ptr [esp + 044h]
mov edi, dword ptr [ebx]
fld dword ptr [esp + 034h]
mov ebp, dword ptr [esp + 0148h]
fsub dword ptr [esp + 044h]
add edi, ebp
fld dword ptr [esp + 03Ch]
fadd dword ptr [esp + 04Ch]
fld dword ptr [esp + 03Ch]
fsub dword ptr [esp + 04Ch]
fmul dword ptr ds:[unk_866ba4]
fsub st(0), st(1)
fstp dword ptr [esp + 010h]
fld st(0)
fadd st(0), st(3)
fstp dword ptr [esp + 01Ch]
fxch st(2)
fsub st(0), st(2)
fstp dword ptr [esp + 024h]
fstp st(1)
fld dword ptr [esp + 010h]
fadd st(0), st(1)
fstp dword ptr [esp + 020h]
fsub dword ptr [esp + 010h]
fld dword ptr [esp + 040h]
fadd dword ptr [esp + 048h]
fld dword ptr [esp + 048h]
fsub dword ptr [esp + 040h]
fld dword ptr [esp + 038h]
fadd dword ptr [esp + 050h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 038h]
fsub dword ptr [esp + 050h]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 014h]
fadd st(0), st(2)
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 028h]
fadd st(0), st(1)
fmul dword ptr ds:[unk_86b7f4]
fstp dword ptr [esp + 010h]
fmul dword ptr ds:[unk_86b7f0]
fsubr dword ptr [esp + 010h]
fsub dword ptr [esp + 018h]
fld dword ptr [esp + 014h]
fsub st(0), st(2)
fmul dword ptr ds:[unk_866ba4]
fsub st(0), st(1)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_86b7ec]
fsub dword ptr [esp + 010h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 01Ch]
call near ptr __ftol2
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 018h]
add eax, 4
sar eax, 3
and eax, 03FFh
mov al, byte ptr [eax + esi*1]
mov byte ptr [edi], al
call near ptr __ftol2
fld dword ptr [esp + 020h]
add eax, 4
fadd st(0), st(1)
sar eax, 3
and eax, 03FFh
mov cl, byte ptr [eax + esi*1]
mov byte ptr [edi + 7], cl
call near ptr __ftol2
fld dword ptr [esp + 020h]
add eax, 4
sar eax, 3
fsub st(0), st(1)
and eax, 03FFh
mov dl, byte ptr [eax + esi*1]
mov byte ptr [edi + 1], dl
call near ptr __ftol2
fstp st(0)
add eax, 4
fstp st(0)
fld dword ptr [esp + 014h]
sar eax, 3
and eax, 03FFh
fadd st(0), st(1)
mov al, byte ptr [eax + esi*1]
mov byte ptr [edi + 6], al
call near ptr __ftol2
fsub dword ptr [esp + 014h]
add eax, 4
sar eax, 3
and eax, 03FFh
mov cl, byte ptr [eax + esi*1]
mov byte ptr [edi + 2], cl
call near ptr __ftol2
fld dword ptr [esp + 010h]
fadd dword ptr [esp + 024h]
add eax, 4
sar eax, 3
and eax, 03FFh
mov dl, byte ptr [eax + esi*1]
mov byte ptr [edi + 5], dl
call near ptr __ftol2
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 010h]
add eax, 4
sar eax, 3
and eax, 03FFh
mov al, byte ptr [eax + esi*1]
mov byte ptr [edi + 4], al
call near ptr __ftol2
fld dword ptr [esp + 054h]
fadd dword ptr [esp + 064h]
add eax, 4
fld dword ptr [esp + 054h]
sar eax, 3
fsub dword ptr [esp + 064h]
and eax, 03FFh
fld dword ptr [esp + 05Ch]
mov cl, byte ptr [eax + esi*1]
fadd dword ptr [esp + 06Ch]
mov byte ptr [edi + 3], cl
fld dword ptr [esp + 05Ch]
mov edi, dword ptr [ebx + 4]
fsub dword ptr [esp + 06Ch]
add edi, ebp
fmul dword ptr ds:[unk_866ba4]
fsub st(0), st(1)
fstp dword ptr [esp + 010h]
fld st(0)
fadd st(0), st(3)
fstp dword ptr [esp + 01Ch]
fxch st(2)
fsub st(0), st(2)
fstp dword ptr [esp + 024h]
fstp st(1)
fld dword ptr [esp + 010h]
fadd st(0), st(1)
fstp dword ptr [esp + 020h]
fsub dword ptr [esp + 010h]
fld dword ptr [esp + 060h]
fadd dword ptr [esp + 068h]
fld dword ptr [esp + 068h]
fsub dword ptr [esp + 060h]
fld dword ptr [esp + 058h]
fadd dword ptr [esp + 070h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 058h]
fsub dword ptr [esp + 070h]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 014h]
fadd st(0), st(2)
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 028h]
fadd st(0), st(1)
fmul dword ptr ds:[unk_86b7f4]
fstp dword ptr [esp + 010h]
fmul dword ptr ds:[unk_86b7f0]
fsubr dword ptr [esp + 010h]
fsub dword ptr [esp + 018h]
fld dword ptr [esp + 014h]
fsub st(0), st(2)
fmul dword ptr ds:[unk_866ba4]
fsub st(0), st(1)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_86b7ec]
fsub dword ptr [esp + 010h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 01Ch]
call near ptr __ftol2
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 018h]
add eax, 4
sar eax, 3
and eax, 03FFh
mov dl, byte ptr [eax + esi*1]
mov byte ptr [edi], dl
call near ptr __ftol2
fld dword ptr [esp + 020h]
add eax, 4
fadd st(0), st(1)
sar eax, 3
and eax, 03FFh
mov al, byte ptr [eax + esi*1]
mov byte ptr [edi + 7], al
call near ptr __ftol2
fld dword ptr [esp + 020h]
add eax, 4
fsub st(0), st(1)
sar eax, 3
and eax, 03FFh
mov cl, byte ptr [eax + esi*1]
mov byte ptr [edi + 1], cl
call near ptr __ftol2
fstp st(0)
add eax, 4
fstp st(0)
fld dword ptr [esp + 014h]
sar eax, 3
and eax, 03FFh
fadd st(0), st(1)
mov dl, byte ptr [eax + esi*1]
mov byte ptr [edi + 6], dl
call near ptr __ftol2
fsub dword ptr [esp + 014h]
add eax, 4
sar eax, 3
and eax, 03FFh
mov al, byte ptr [eax + esi*1]
mov byte ptr [edi + 2], al
call near ptr __ftol2
fld dword ptr [esp + 010h]
fadd dword ptr [esp + 024h]
add eax, 4
sar eax, 3
and eax, 03FFh
mov cl, byte ptr [eax + esi*1]
mov byte ptr [edi + 5], cl
call near ptr __ftol2
add eax, 4
sar eax, 3
and eax, 03FFh
mov dl, byte ptr [eax + esi*1]
fld dword ptr [esp + 024h]
mov byte ptr [edi + 4], dl
fsub dword ptr [esp + 010h]
call near ptr __ftol2
fld dword ptr [esp + 074h]
fadd dword ptr [esp + 084h]
add eax, 4
fld dword ptr [esp + 074h]
sar eax, 3
fsub dword ptr [esp + 084h]
and eax, 03FFh
fld dword ptr [esp + 07Ch]
mov al, byte ptr [eax + esi*1]
fadd dword ptr [esp + 08Ch]
mov byte ptr [edi + 3], al
fld dword ptr [esp + 07Ch]
mov edi, dword ptr [ebx + 8]
fsub dword ptr [esp + 08Ch]
add edi, ebp
fmul dword ptr ds:[unk_866ba4]
fsub st(0), st(1)
fstp dword ptr [esp + 010h]
fld st(0)
fadd st(0), st(3)
fstp dword ptr [esp + 01Ch]
fxch st(2)
fsub st(0), st(2)
fstp dword ptr [esp + 024h]
fstp st(1)
fld dword ptr [esp + 010h]
fadd st(0), st(1)
fstp dword ptr [esp + 020h]
fsub dword ptr [esp + 010h]
fld dword ptr [esp + 080h]
fadd dword ptr [esp + 088h]
fld dword ptr [esp + 088h]
fsub dword ptr [esp + 080h]
fld dword ptr [esp + 078h]
fadd dword ptr [esp + 090h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 078h]
fsub dword ptr [esp + 090h]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 014h]
fadd st(0), st(2)
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 028h]
fadd st(0), st(1)
fmul dword ptr ds:[unk_86b7f4]
fstp dword ptr [esp + 010h]
fmul dword ptr ds:[unk_86b7f0]
fsubr dword ptr [esp + 010h]
fsub dword ptr [esp + 018h]
fld dword ptr [esp + 014h]
fsub st(0), st(2)
fmul dword ptr ds:[unk_866ba4]
fsub st(0), st(1)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_86b7ec]
fsub dword ptr [esp + 010h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 01Ch]
call near ptr __ftol2
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 018h]
add eax, 4
sar eax, 3
and eax, 03FFh
mov cl, byte ptr [eax + esi*1]
mov byte ptr [edi], cl
call near ptr __ftol2
add eax, 4
fld dword ptr [esp + 020h]
sar eax, 3
and eax, 03FFh
fadd st(0), st(1)
mov dl, byte ptr [eax + esi*1]
mov byte ptr [edi + 7], dl
call near ptr __ftol2
fld dword ptr [esp + 020h]
add eax, 4
fsub st(0), st(1)
sar eax, 3
and eax, 03FFh
mov al, byte ptr [eax + esi*1]
mov byte ptr [edi + 1], al
call near ptr __ftol2
fstp st(0)
add eax, 4
fstp st(0)
fld dword ptr [esp + 014h]
sar eax, 3
and eax, 03FFh
fadd st(0), st(1)
mov cl, byte ptr [eax + esi*1]
mov byte ptr [edi + 6], cl
call near ptr __ftol2
fsub dword ptr [esp + 014h]
add eax, 4
sar eax, 3
and eax, 03FFh
mov dl, byte ptr [eax + esi*1]
mov byte ptr [edi + 2], dl
call near ptr __ftol2
fld dword ptr [esp + 010h]
fadd dword ptr [esp + 024h]
add eax, 4
sar eax, 3
and eax, 03FFh
mov al, byte ptr [eax + esi*1]
mov byte ptr [edi + 5], al
call near ptr __ftol2
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 010h]
add eax, 4
sar eax, 3
and eax, 03FFh
mov cl, byte ptr [eax + esi*1]
mov byte ptr [edi + 4], cl
call near ptr __ftol2
fld dword ptr [esp + 094h]
fadd dword ptr [esp + 0A4h]
add eax, 4
fld dword ptr [esp + 094h]
sar eax, 3
fsub dword ptr [esp + 0A4h]
and eax, 03FFh
fld dword ptr [esp + 09Ch]
mov dl, byte ptr [eax + esi*1]
fadd dword ptr [esp + 0ACh]
mov byte ptr [edi + 3], dl
fld dword ptr [esp + 09Ch]
mov edi, dword ptr [ebx + 0Ch]
fsub dword ptr [esp + 0ACh]
add edi, ebp
fmul dword ptr ds:[unk_866ba4]
fsub st(0), st(1)
fstp dword ptr [esp + 010h]
fld st(0)
fadd st(0), st(3)
fstp dword ptr [esp + 01Ch]
fxch st(2)
fsub st(0), st(2)
fstp dword ptr [esp + 024h]
fstp st(1)
fld dword ptr [esp + 010h]
fadd st(0), st(1)
fstp dword ptr [esp + 020h]
fsub dword ptr [esp + 010h]
fld dword ptr [esp + 0A0h]
fadd dword ptr [esp + 0A8h]
fld dword ptr [esp + 0A8h]
fsub dword ptr [esp + 0A0h]
fld dword ptr [esp + 098h]
fadd dword ptr [esp + 0B0h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 098h]
fsub dword ptr [esp + 0B0h]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 014h]
fadd st(0), st(2)
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 028h]
fadd st(0), st(1)
fmul dword ptr ds:[unk_86b7f4]
fstp dword ptr [esp + 010h]
fmul dword ptr ds:[unk_86b7f0]
fsubr dword ptr [esp + 010h]
fsub dword ptr [esp + 018h]
fld dword ptr [esp + 014h]
fsub st(0), st(2)
fmul dword ptr ds:[unk_866ba4]
fsub st(0), st(1)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_86b7ec]
fsub dword ptr [esp + 010h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 01Ch]
call near ptr __ftol2
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 018h]
add eax, 4
sar eax, 3
and eax, 03FFh
mov al, byte ptr [eax + esi*1]
mov byte ptr [edi], al
call near ptr __ftol2
fld dword ptr [esp + 020h]
add eax, 4
fadd st(0), st(1)
sar eax, 3
and eax, 03FFh
mov cl, byte ptr [eax + esi*1]
mov byte ptr [edi + 7], cl
call near ptr __ftol2
fld dword ptr [esp + 020h]
add eax, 4
fsub st(0), st(1)
sar eax, 3
and eax, 03FFh
mov dl, byte ptr [eax + esi*1]
mov byte ptr [edi + 1], dl
call near ptr __ftol2
fstp st(0)
add eax, 4
fstp st(0)
fld dword ptr [esp + 014h]
sar eax, 3
and eax, 03FFh
fadd st(0), st(1)
mov al, byte ptr [eax + esi*1]
mov byte ptr [edi + 6], al
call near ptr __ftol2
fsub dword ptr [esp + 014h]
add eax, 4
sar eax, 3
and eax, 03FFh
mov cl, byte ptr [eax + esi*1]
mov byte ptr [edi + 2], cl
call near ptr __ftol2
add eax, 4
sar eax, 3
and eax, 03FFh
mov dl, byte ptr [eax + esi*1]
mov byte ptr [edi + 5], dl
fld dword ptr [esp + 010h]
fadd dword ptr [esp + 024h]
call near ptr __ftol2
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 010h]
add eax, 4
sar eax, 3
and eax, 03FFh
mov al, byte ptr [eax + esi*1]
mov byte ptr [edi + 4], al
call near ptr __ftol2
fld dword ptr [esp + 0B4h]
fadd dword ptr [esp + 0C4h]
add eax, 4
fld dword ptr [esp + 0B4h]
sar eax, 3
fsub dword ptr [esp + 0C4h]
and eax, 03FFh
fld dword ptr [esp + 0BCh]
mov cl, byte ptr [eax + esi*1]
fadd dword ptr [esp + 0CCh]
mov byte ptr [edi + 3], cl
fld dword ptr [esp + 0BCh]
mov edi, dword ptr [ebx + 010h]
fsub dword ptr [esp + 0CCh]
add edi, ebp
fmul dword ptr ds:[unk_866ba4]
fsub st(0), st(1)
fstp dword ptr [esp + 010h]
fld st(0)
fadd st(0), st(3)
fstp dword ptr [esp + 01Ch]
fxch st(2)
fsub st(0), st(2)
fstp dword ptr [esp + 024h]
fstp st(1)
fld dword ptr [esp + 010h]
fadd st(0), st(1)
fstp dword ptr [esp + 020h]
fsub dword ptr [esp + 010h]
fld dword ptr [esp + 0C0h]
fadd dword ptr [esp + 0C8h]
fld dword ptr [esp + 0C8h]
fsub dword ptr [esp + 0C0h]
fld dword ptr [esp + 0B8h]
fadd dword ptr [esp + 0D0h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 0B8h]
fsub dword ptr [esp + 0D0h]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 014h]
fadd st(0), st(2)
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 028h]
fadd st(0), st(1)
fmul dword ptr ds:[unk_86b7f4]
fstp dword ptr [esp + 010h]
fmul dword ptr ds:[unk_86b7f0]
fsubr dword ptr [esp + 010h]
fsub dword ptr [esp + 018h]
fld dword ptr [esp + 014h]
fsub st(0), st(2)
fmul dword ptr ds:[unk_866ba4]
fsub st(0), st(1)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_86b7ec]
fsub dword ptr [esp + 010h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 01Ch]
call near ptr __ftol2
add eax, 4
sar eax, 3
fld dword ptr [esp + 01Ch]
and eax, 03FFh
mov dl, byte ptr [eax + esi*1]
fsub dword ptr [esp + 018h]
mov byte ptr [edi], dl
call near ptr __ftol2
fld dword ptr [esp + 020h]
add eax, 4
fadd st(0), st(1)
sar eax, 3
and eax, 03FFh
mov al, byte ptr [eax + esi*1]
mov byte ptr [edi + 7], al
call near ptr __ftol2
fld dword ptr [esp + 020h]
add eax, 4
fsub st(0), st(1)
sar eax, 3
and eax, 03FFh
mov cl, byte ptr [eax + esi*1]
mov byte ptr [edi + 1], cl
call near ptr __ftol2
fstp st(0)
add eax, 4
fstp st(0)
fld dword ptr [esp + 014h]
sar eax, 3
and eax, 03FFh
fadd st(0), st(1)
mov dl, byte ptr [eax + esi*1]
mov byte ptr [edi + 6], dl
call near ptr __ftol2
fsub dword ptr [esp + 014h]
add eax, 4
sar eax, 3
and eax, 03FFh
mov al, byte ptr [eax + esi*1]
mov byte ptr [edi + 2], al
call near ptr __ftol2
fld dword ptr [esp + 010h]
fadd dword ptr [esp + 024h]
add eax, 4
sar eax, 3
and eax, 03FFh
mov cl, byte ptr [eax + esi*1]
mov byte ptr [edi + 5], cl
call near ptr __ftol2
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 010h]
add eax, 4
sar eax, 3
and eax, 03FFh
mov dl, byte ptr [eax + esi*1]
mov byte ptr [edi + 4], dl
call near ptr __ftol2
fld dword ptr [esp + 0D4h]
fadd dword ptr [esp + 0E4h]
add eax, 4
fld dword ptr [esp + 0D4h]
sar eax, 3
fsub dword ptr [esp + 0E4h]
and eax, 03FFh
fld dword ptr [esp + 0DCh]
mov al, byte ptr [eax + esi*1]
fadd dword ptr [esp + 0ECh]
mov byte ptr [edi + 3], al
fld dword ptr [esp + 0DCh]
mov edi, dword ptr [ebx + 014h]
fsub dword ptr [esp + 0ECh]
add edi, ebp
fmul dword ptr ds:[unk_866ba4]
fsub st(0), st(1)
fstp dword ptr [esp + 010h]
fld st(0)
fadd st(0), st(3)
fstp dword ptr [esp + 01Ch]
fxch st(2)
fsub st(0), st(2)
fstp dword ptr [esp + 024h]
fstp st(1)
fld dword ptr [esp + 010h]
fadd st(0), st(1)
fstp dword ptr [esp + 020h]
fsub dword ptr [esp + 010h]
fld dword ptr [esp + 0E0h]
fadd dword ptr [esp + 0E8h]
fld dword ptr [esp + 0E8h]
fsub dword ptr [esp + 0E0h]
fld dword ptr [esp + 0D8h]
fadd dword ptr [esp + 0F0h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 0D8h]
fsub dword ptr [esp + 0F0h]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 014h]
fadd st(0), st(2)
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 028h]
fadd st(0), st(1)
fmul dword ptr ds:[unk_86b7f4]
fstp dword ptr [esp + 010h]
fmul dword ptr ds:[unk_86b7f0]
fsubr dword ptr [esp + 010h]
fsub dword ptr [esp + 018h]
fld dword ptr [esp + 014h]
fsub st(0), st(2)
fmul dword ptr ds:[unk_866ba4]
fsub st(0), st(1)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_86b7ec]
fsub dword ptr [esp + 010h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 01Ch]
call near ptr __ftol2
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 018h]
add eax, 4
sar eax, 3
and eax, 03FFh
mov cl, byte ptr [eax + esi*1]
mov byte ptr [edi], cl
call near ptr __ftol2
fld dword ptr [esp + 020h]
add eax, 4
fadd st(0), st(1)
sar eax, 3
and eax, 03FFh
mov dl, byte ptr [eax + esi*1]
mov byte ptr [edi + 7], dl
call near ptr __ftol2
fld dword ptr [esp + 020h]
add eax, 4
fsub st(0), st(1)
sar eax, 3
and eax, 03FFh
mov al, byte ptr [eax + esi*1]
mov byte ptr [edi + 1], al
call near ptr __ftol2
fstp st(0)
add eax, 4
fstp st(0)
fld dword ptr [esp + 014h]
sar eax, 3
and eax, 03FFh
fadd st(0), st(1)
mov cl, byte ptr [eax + esi*1]
mov byte ptr [edi + 6], cl
call near ptr __ftol2
add eax, 4
sar eax, 3
and eax, 03FFh
mov dl, byte ptr [eax + esi*1]
mov byte ptr [edi + 2], dl
fsub dword ptr [esp + 014h]
call near ptr __ftol2
fld dword ptr [esp + 010h]
fadd dword ptr [esp + 024h]
add eax, 4
sar eax, 3
and eax, 03FFh
mov al, byte ptr [eax + esi*1]
mov byte ptr [edi + 5], al
call near ptr __ftol2
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 010h]
add eax, 4
sar eax, 3
and eax, 03FFh
mov cl, byte ptr [eax + esi*1]
mov byte ptr [edi + 4], cl
call near ptr __ftol2
fld dword ptr [esp + 0F4h]
fadd dword ptr [esp + 0104h]
add eax, 4
fld dword ptr [esp + 0F4h]
sar eax, 3
fsub dword ptr [esp + 0104h]
and eax, 03FFh
fld dword ptr [esp + 0FCh]
mov dl, byte ptr [eax + esi*1]
fadd dword ptr [esp + 010Ch]
mov byte ptr [edi + 3], dl
fld dword ptr [esp + 0FCh]
mov edi, dword ptr [ebx + 018h]
fsub dword ptr [esp + 010Ch]
add edi, ebp
fmul dword ptr ds:[unk_866ba4]
fsub st(0), st(1)
fstp dword ptr [esp + 010h]
fld st(0)
fadd st(0), st(3)
fstp dword ptr [esp + 01Ch]
fxch st(2)
fsub st(0), st(2)
fstp dword ptr [esp + 024h]
fstp st(1)
fld dword ptr [esp + 010h]
fadd st(0), st(1)
fstp dword ptr [esp + 020h]
fsub dword ptr [esp + 010h]
fld dword ptr [esp + 0100h]
fadd dword ptr [esp + 0108h]
fld dword ptr [esp + 0108h]
fsub dword ptr [esp + 0100h]
fld dword ptr [esp + 0F8h]
fadd dword ptr [esp + 0110h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 0F8h]
fsub dword ptr [esp + 0110h]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 014h]
fadd st(0), st(2)
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 028h]
fadd st(0), st(1)
fmul dword ptr ds:[unk_86b7f4]
fstp dword ptr [esp + 010h]
fmul dword ptr ds:[unk_86b7f0]
fsubr dword ptr [esp + 010h]
fsub dword ptr [esp + 018h]
fld dword ptr [esp + 014h]
fsub st(0), st(2)
fmul dword ptr ds:[unk_866ba4]
fsub st(0), st(1)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_86b7ec]
fsub dword ptr [esp + 010h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 01Ch]
call near ptr __ftol2
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 018h]
add eax, 4
sar eax, 3
and eax, 03FFh
mov al, byte ptr [eax + esi*1]
mov byte ptr [edi], al
call near ptr __ftol2
fld dword ptr [esp + 020h]
add eax, 4
fadd st(0), st(1)
sar eax, 3
and eax, 03FFh
mov cl, byte ptr [eax + esi*1]
mov byte ptr [edi + 7], cl
call near ptr __ftol2
fld dword ptr [esp + 020h]
add eax, 4
fsub st(0), st(1)
sar eax, 3
and eax, 03FFh
mov dl, byte ptr [eax + esi*1]
mov byte ptr [edi + 1], dl
call near ptr __ftol2
fstp st(0)
add eax, 4
fstp st(0)
fld dword ptr [esp + 014h]
sar eax, 3
and eax, 03FFh
fadd st(0), st(1)
mov al, byte ptr [eax + esi*1]
mov byte ptr [edi + 6], al
call near ptr __ftol2
fsub dword ptr [esp + 014h]
add eax, 4
sar eax, 3
and eax, 03FFh
mov cl, byte ptr [eax + esi*1]
mov byte ptr [edi + 2], cl
call near ptr __ftol2
fld dword ptr [esp + 010h]
fadd dword ptr [esp + 024h]
add eax, 4
sar eax, 3
and eax, 03FFh
mov dl, byte ptr [eax + esi*1]
mov byte ptr [edi + 5], dl
call near ptr __ftol2
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 010h]
add eax, 4
sar eax, 3
and eax, 03FFh
mov al, byte ptr [eax + esi*1]
mov byte ptr [edi + 4], al
call near ptr __ftol2
fld dword ptr [esp + 0114h]
fadd dword ptr [esp + 0124h]
add eax, 4
fld dword ptr [esp + 0114h]
sar eax, 3
fsub dword ptr [esp + 0124h]
and eax, 03FFh
fld dword ptr [esp + 011Ch]
mov cl, byte ptr [eax + esi*1]
fadd dword ptr [esp + 012Ch]
mov byte ptr [edi + 3], cl
fld dword ptr [esp + 011Ch]
mov edi, dword ptr [ebx + 01Ch]
fsub dword ptr [esp + 012Ch]
add edi, ebp
fmul dword ptr ds:[unk_866ba4]
fsub st(0), st(1)
fstp dword ptr [esp + 010h]
fld st(0)
fadd st(0), st(3)
fstp dword ptr [esp + 01Ch]
fxch st(2)
fsub st(0), st(2)
fstp dword ptr [esp + 024h]
fstp st(1)
fld dword ptr [esp + 010h]
fadd st(0), st(1)
fstp dword ptr [esp + 020h]
fsub dword ptr [esp + 010h]
fld dword ptr [esp + 0120h]
fadd dword ptr [esp + 0128h]
fld dword ptr [esp + 0128h]
fsub dword ptr [esp + 0120h]
fld dword ptr [esp + 0118h]
fadd dword ptr [esp + 0130h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 0118h]
fsub dword ptr [esp + 0130h]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 014h]
fadd st(0), st(2)
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 028h]
fadd st(0), st(1)
fmul dword ptr ds:[unk_86b7f4]
fstp dword ptr [esp + 010h]
fmul dword ptr ds:[unk_86b7f0]
fsubr dword ptr [esp + 010h]
fsub dword ptr [esp + 018h]
fld dword ptr [esp + 014h]
fsub st(0), st(2)
fmul dword ptr ds:[unk_866ba4]
fsub st(0), st(1)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_86b7ec]
fsub dword ptr [esp + 010h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 01Ch]
call near ptr __ftol2
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 018h]
add eax, 4
sar eax, 3
and eax, 03FFh
mov dl, byte ptr [eax + esi*1]
mov byte ptr [edi], dl
call near ptr __ftol2
fld dword ptr [esp + 020h]
add eax, 4
fadd st(0), st(1)
sar eax, 3
and eax, 03FFh
mov al, byte ptr [eax + esi*1]
mov byte ptr [edi + 7], al
call near ptr __ftol2
fld dword ptr [esp + 020h]
add eax, 4
fsub st(0), st(1)
sar eax, 3
and eax, 03FFh
mov cl, byte ptr [eax + esi*1]
mov byte ptr [edi + 1], cl
call near ptr __ftol2
fstp st(0)
add eax, 4
fstp st(0)
fld dword ptr [esp + 014h]
sar eax, 3
and eax, 03FFh
mov dl, byte ptr [eax + esi*1]
mov byte ptr [edi + 6], dl
fadd st(0), st(1)
call near ptr __ftol2
fsub dword ptr [esp + 014h]
add eax, 4
sar eax, 3
and eax, 03FFh
mov al, byte ptr [eax + esi*1]
mov byte ptr [edi + 2], al
call near ptr __ftol2
fld dword ptr [esp + 010h]
fadd dword ptr [esp + 024h]
add eax, 4
sar eax, 3
and eax, 03FFh
mov cl, byte ptr [eax + esi*1]
mov byte ptr [edi + 5], cl
call near ptr __ftol2
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 010h]
add eax, 4
sar eax, 3
and eax, 03FFh
mov dl, byte ptr [eax + esi*1]
mov byte ptr [edi + 4], dl
call near ptr __ftol2
add eax, 4
sar eax, 3
and eax, 03FFh
mov al, byte ptr [eax + esi*1]
mov byte ptr [edi + 3], al
pop edi
pop esi
pop ebp
pop ebx
add esp, 0124h
ret
db 090h,090h,090h,090h
.text ends
end
