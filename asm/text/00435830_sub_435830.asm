.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern EmptyNodeAddress:byte
extern ThePaths:byte
extern _Pi:byte
extern _ZN8CCarCtrl24StopCarIfNodesAreInvalidEP8CVehicle:near
extern _ZN8CGeneral11GetATanOfXYEff:near
extern _ZN9CPathFind12DoPathSearchEh7CVector12CNodeAddressS0_PS1_PsiPffS2_fbS1_bb:near
extern _minusPi:byte
extern _twoPi:byte
extern dummy_41C050:near
extern dummy_4241A0:near
extern dummy_4241B0:near
extern fOne:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern sub_41b950:near
extern sub_420920:near
extern sub_420980:near
extern sub_422620:near
extern sub_422760:near
extern sub_428040:near
extern sub_4325c0:near
extern sub_433280:near
extern sub_451350:near
extern sub_49d420:near
extern unk_858b10:byte
extern unk_858b34:byte
extern unk_858b3c:byte
extern unk_858b8c:byte
extern unk_858c20:byte
extern unk_858c48:byte
extern unk_858c84:byte
extern unk_858ca0:byte
extern unk_858cb0:byte
extern unk_858cc4:byte
extern unk_858ccc:byte
extern unk_858f48:byte
extern unk_859000:byte
extern unk_85901c:byte
extern unk_85903c:byte
extern unk_859040:byte
extern unk_96f854:byte
extern unk_96f974:byte
extern unk_96fa94:byte
extern unk_96fdf4:byte
extern vector_constructor_403D60:near
public sub_435830
public loc_4358b3
public loc_4358bd
public loc_4359b7
public loc_4359c7
public loc_435a41
public loc_435a63
public loc_435a81
public loc_435b36
public loc_435b84
public loc_435c20
public loc_435c43
public loc_435c46
public loc_435c8e
public loc_435d10
public loc_435d63
public loc_435d6c
public loc_435d90
public loc_435db2
public loc_435e21
public loc_435e26
public loc_435e60
public loc_435ee3
public loc_436058
public loc_4360eb
public loc_4361d4
public loc_436230
public loc_436247
public loc_436260
public loc_436277
public loc_4362ad
public loc_4362b1
public loc_4362d5
public loc_4362ed
public loc_436313
public loc_436337
public loc_43633b
public loc_43634c
public loc_4363a8
public loc_4363e8
public loc_43641a
public loc_436425
public loc_436442
public loc_43644b
public loc_436488
public loc_4364c1
public loc_4364de
public loc_4364e0
public loc_4364ff
public loc_436530
.text segment byte public use32 'CODE'
sub_435830:
sub esp, 068h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 078h]
push edi
push esi
mov byte ptr [esp + 017h], 0
call near ptr _ZN8CCarCtrl24StopCarIfNodesAreInvalidEP8CVehicle
add esp, 4
test al, al
jne near ptr loc_436530
mov ecx, dword ptr [esi + 014h]
fld dword ptr [esi + 04Ch]
fmul dword ptr [ecx + 018h]
mov eax, dword ptr [ecx + 014h]
fld dword ptr [esi + 048h]
mov dword ptr [esp + 018h], eax
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fmul dword ptr ds:[unk_858b34]
fstp dword ptr [esp + 01Ch]
fld dword ptr [ecx + 010h]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fsqrt
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_4358b3
fdivr dword ptr ds:[fOne]
fld st(0)
fmul st(0), st(2)
fstp dword ptr [esp + 028h]
fmul dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
jmp short loc_4358bd
loc_4358b3:
fstp st(0)
mov dword ptr [esp + 028h], 03F800000h
loc_4358bd:
mov di, word ptr [esi + 03A4h]
fstp st(0)
movzx edx, di
shr edx, 0Ah
mov eax, dword ptr [edx*4 + unk_96f854]
test eax, eax
je near ptr loc_4364ff
mov dx, word ptr [esi + 03A6h]
movzx eax, dx
shr eax, 0Ah
mov ebx, dword ptr [eax*4 + unk_96f854]
test ebx, ebx
je near ptr loc_4364ff
movzx eax, di
mov ebx, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr ebx, 0Ah
mov ebx, dword ptr [ebx*4 + unk_96f974]
movsx eax, word ptr [ebx + eax*1]
mov dword ptr [esp + 024h], eax
movzx eax, di
fild dword ptr [esp + 024h]
mov ebx, eax
and eax, 03FFh
fmul dword ptr ds:[unk_858c48]
imul eax, eax, 0Eh
shr ebx, 0Ah
mov ebx, dword ptr [ebx*4 + unk_96f974]
movsx eax, word ptr [ebx + eax*1 + 2]
mov dword ptr [esp + 020h], eax
movzx eax, dx
mov ebx, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr ebx, 0Ah
mov ebx, dword ptr [ebx*4 + unk_96f974]
movsx eax, word ptr [ebx + eax*1]
mov dword ptr [esp + 014h], eax
movzx eax, dx
mov ebx, eax
and eax, 03FFh
fstp dword ptr [esp + 024h]
imul eax, eax, 0Eh
fild dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858c48]
shr ebx, 0Ah
test ecx, ecx
fstp dword ptr [esp + 020h]
fild dword ptr [esp + 014h]
mov ebx, dword ptr [ebx*4 + unk_96f974]
movsx eax, word ptr [ebx + eax*1 + 2]
fmul dword ptr ds:[unk_858c48]
mov dword ptr [esp + 014h], eax
lea eax, [ecx + 030h]
fstp dword ptr [esp + 02Ch]
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 030h]
jne short loc_4359b7
lea eax, [esi + 4]
loc_4359b7:
test ecx, ecx
fld dword ptr [eax]
fsub dword ptr [esp + 024h]
lea eax, [ecx + 030h]
jne short loc_4359c7
lea eax, [esi + 4]
loc_4359c7:
fld dword ptr [eax + 4]
fsub dword ptr [esp + 020h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 02Ch]
fsub dword ptr [esp + 024h]
fld dword ptr [esp + 030h]
fsub dword ptr [esp + 020h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 030h]
fmul st(0), st(2)
fxch st(1)
fmul st(0), st(3)
faddp st(1), st(0)
fstp dword ptr [esp + 024h]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_859000]
fnstsw ax
test ah, 5
jnp short loc_435a63
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_435a41
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_858ccc]
fnstsw ax
test ah, 5
jnp short loc_435a63
loc_435a41:
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 014h]
fdivr dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_858cb0]
fnstsw ax
test ah, 041h
je short loc_435a63
cmp dx, di
jne near ptr loc_435c8e
loc_435a63:
cmp word ptr [esi + 0418h], 4
lea edi, [esi + 0418h]
jge near ptr loc_435b84
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_435a81
lea eax, [esi + 4]
loc_435a81:
cmp word ptr [esi + 022h], 021Bh
mov edx, dword ptr ds:[EmptyNodeAddress]
push 0
sete cl
lea ebx, [esi + 03F8h]
lea ebp, [esi + 03ECh]
push ecx
xor ecx, ecx
mov cl, byte ptr [esi + 03DBh]
push edx
shr cl, 6
and ecx, 0FFFFFF01h
push ecx
mov ecx, dword ptr [ebp]
push 0497423FEh
push 0
push 0497423FEh
push 0
push 8
push edi
push ebx
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [ebp + 4]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [ebp + 8]
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [esi + 0394h]
lea ebp, [esi + 0394h]
push edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
push 0
mov ecx, offset ThePaths
call near ptr _ZN9CPathFind12DoPathSearchEh7CVector12CNodeAddressS0_PS1_PsiPffS2_fbS1_bb
cmp word ptr [edi], 0
jle short loc_435b36
lea ecx, [esi + 0390h]
call near ptr sub_41b950
cmp word ptr [edi], 0
jle short loc_435b36
push ebx
mov ecx, ebp
call near ptr sub_420920
test al, al
je short loc_435b36
lea ecx, [esi + 0390h]
call near ptr sub_41b950
loc_435b36:
cmp word ptr [edi], 1
jge short loc_435b84
mov ecx, dword ptr [esp + 08Ch]
mov edx, dword ptr [esp + 088h]
mov eax, dword ptr [esp + 084h]
push ecx
mov ecx, dword ptr [esp + 084h]
push edx
mov edx, dword ptr [esi + 03F0h]
push eax
mov eax, dword ptr [esi + 03ECh]
push ecx
push edx
push eax
push 0
push esi
mov byte ptr [esi + 03BAh], 9
call near ptr sub_433280
add esp, 020h
pop edi
pop esi
pop ebp
pop ebx
add esp, 068h
ret
loc_435b84:
mov ecx, dword ptr [esi + 0390h]
mov edx, dword ptr [esi + 0394h]
mov eax, dword ptr [esi + 03F8h]
lea edi, [esi + 0390h]
lea ebp, [esi + 0394h]
mov dword ptr [esi + 0398h], ecx
mov ecx, edi
mov dword ptr [edi], edx
mov dword ptr [ebp], eax
call near ptr sub_41b950
mov cx, word ptr [esi + 03A4h]
mov dx, word ptr [esi + 03A6h]
mov al, byte ptr [esi + 03B5h]
mov word ptr [esi + 03A4h], dx
mov dl, byte ptr [esi + 03B8h]
mov byte ptr [esi + 03B4h], al
mov eax, dword ptr [edi]
mov dword ptr [esp + 030h], eax
mov byte ptr [esi + 03B7h], dl
mov edx, dword ptr [esp + 030h]
shr edx, 010h
imul edx, edx, 01Ch
mov word ptr [esi + 03A8h], cx
mov cl, byte ptr [esi + 03B6h]
movzx eax, ax
mov byte ptr [esi + 03B5h], cl
mov eax, dword ptr [eax*4 + unk_96f854]
movsx edx, word ptr [eax + edx*1 + 010h]
movzx eax, word ptr [edi]
xor ecx, ecx
mov dword ptr [esp + 030h], edx
shl eax, 2
nop
loc_435c20:
mov edx, dword ptr [esp + 030h]
lea ebx, [edx + ecx*1]
mov edx, dword ptr [eax + unk_96fa94]
lea ebx, [edx + ebx*4]
mov dx, word ptr [ebp]
cmp word ptr [ebx], dx
jne short loc_435c43
mov dx, word ptr [ebx + 2]
cmp dx, word ptr [ebp + 2]
je short loc_435c46
loc_435c43:
inc ecx
jmp short loc_435c20
loc_435c46:
mov edx, dword ptr [edi]
mov eax, dword ptr [eax + unk_96fdf4]
mov dword ptr [esp + 030h], edx
mov ebx, dword ptr [esp + 030h]
shr ebx, 010h
imul ebx, ebx, 01Ch
movzx edx, dx
mov edx, dword ptr [edx*4 + unk_96f854]
movsx edx, word ptr [edx + ebx*1 + 010h]
add edx, ecx
mov cx, word ptr [eax + edx*2]
mov word ptr [esi + 03A6h], cx
push ebp
mov ecx, edi
call near ptr sub_420980
neg al
sbb al, al
and al, 0FEh
inc al
mov byte ptr [esi + 03B6h], al
loc_435c8e:
push offset dummy_4241B0
push 8
push 2
lea edx, [esp + 054h]
push edx
call near ptr vector_constructor_403D60
push offset dummy_4241A0
push 8
push 4
lea eax, [esp + 064h]
push eax
call near ptr vector_constructor_403D60
mov cx, word ptr [esi + 03A4h]
mov dl, byte ptr [esi + 03B5h]
mov eax, dword ptr [esi + 0390h]
mov word ptr [esp + 048h], cx
mov cx, word ptr [esi + 03A6h]
mov word ptr [esp + 04Ah], cx
lea ecx, [esi + 03F8h]
mov byte ptr [esp + 034h], dl
mov dl, byte ptr [esi + 03B6h]
mov dword ptr [esp + 058h], eax
mov eax, dword ptr [esi + 0394h]
mov dword ptr [esp + 020h], ecx
mov byte ptr [esp + 035h], dl
mov dword ptr [esp + 05Ch], eax
xor edi, edi
lea ebp, [esp + 060h]
mov ecx, 0FFFFh
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_435d10:
movsx edx, word ptr [esi + 0418h]
cmp edi, edx
jge short loc_435d63
mov eax, dword ptr [esp + 020h]
mov eax, dword ptr [eax]
cmp ax, cx
je short loc_435d63
mov ecx, dword ptr [ebp - 4]
lea ebx, [ebp - 4]
push eax
push ecx
lea edx, [esp + 01Ch]
push edx
mov ecx, offset ThePaths
mov dword ptr [ebp], eax
call near ptr sub_451350
mov ax, word ptr [eax]
push ebp
mov ecx, ebx
mov word ptr [esp + edi*2 + 050h], ax
call near ptr sub_420980
neg al
sbb al, al
and al, 0FEh
inc al
mov byte ptr [esp + edi*1 + 036h], al
mov ecx, 0FFFFh
jmp short loc_435d6c
loc_435d63:
mov word ptr [esp + edi*2 + 04Ch], cx
mov word ptr [ebp], cx
loc_435d6c:
mov ebx, dword ptr [esp + 020h]
inc edi
add ebx, 4
add ebp, 4
cmp edi, 4
mov dword ptr [esp + 020h], ebx
jl short loc_435d10
mov eax, 6
mov dword ptr [esp + 054h], 0FFFFFFFFh
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_435d90:
mov word ptr [esp + eax*4 + 058h], cx
inc eax
cmp eax, 8
jl short loc_435d90
mov ebx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 024h], 03F800000h
mov word ptr [esp + 030h], cx
xor edi, edi
lea ebp, [esp + 04Ch]
loc_435db2:
lea ecx, [esp + 03Ch]
push ecx
lea edx, [esp + 030h]
push edx
lea eax, [esp + 028h]
push eax
xor eax, eax
mov al, byte ptr [esp + edi*1 + 043h]
lea ecx, [esp + 030h]
push ecx
xor ecx, ecx
mov cl, byte ptr [esp + edi*1 + 046h]
lea edx, [esp + 024h]
push edx
push ebx
push eax
xor edx, edx
mov dl, byte ptr [esp + edi*1 + 051h]
push ecx
xor eax, eax
mov al, byte ptr [esp + edi*1 + 054h]
xor ecx, ecx
mov cx, word ptr [ebp + 2]
push edx
xor edx, edx
mov dx, word ptr [ebp]
push eax
xor eax, eax
mov ax, word ptr [ebp - 2]
push ecx
xor ecx, ecx
mov cx, word ptr [ebp - 4]
push edx
push eax
push ecx
push esi
call near ptr sub_428040
add esp, 03Ch
test al, al
jne short loc_435e21
inc edi
add ebp, 2
cmp edi, 4
jl short loc_435db2
mov di, word ptr [esp + 030h]
jmp short loc_435e26
loc_435e21:
mov di, word ptr [esp + edi*2 + 048h]
loc_435e26:
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 028h]
push edx
push eax
call near ptr _ZN8CGeneral11GetATanOfXYEff
fstp dword ptr [esp + 028h]
add esp, 8
db 066h,081h,0FFh,0FFh,0FFh ; cmp di, 0xffff
jne near ptr loc_436058
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esp + 014h], ecx
mov ebp, 5
lea edi, [esp + 052h]
jmp short loc_435e60
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_435e60:
mov cx, word ptr [edi]
db 066h,081h,0F9h,0FFh,0FFh ; cmp cx, 0xffff
je short loc_435ee3
movzx eax, cx
mov edx, eax
and eax, 03FFh
imul eax, eax, 0Eh
movzx ecx, cx
shr edx, 0Ah
mov edx, dword ptr [edx*4 + unk_96f974]
movsx eax, word ptr [edx + eax*1 + 2]
mov edx, ecx
and ecx, 03FFh
imul ecx, ecx, 0Eh
mov dword ptr [esp + 030h], eax
shr edx, 0Ah
fild dword ptr [esp + 030h]
mov eax, dword ptr [edx*4 + unk_96f974]
movsx ecx, word ptr [eax + ecx*1]
fmul dword ptr ds:[unk_858c48]
sub esp, 8
mov dword ptr [esp + 038h], ecx
xor eax, eax
mov al, byte ptr [esp + ebp*1 + 03Ch]
fstp dword ptr [esp + 4]
fild dword ptr [esp + 038h]
xor ecx, ecx
mov cx, word ptr [edi]
lea edx, [esp + 01Ch]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp]
push edx
push eax
push ecx
push esi
call near ptr sub_422760
add esp, 018h
loc_435ee3:
dec ebp
sub edi, 2
cmp ebp, 2
jge near ptr loc_435e60
mov cx, word ptr [esi + 03A6h]
movzx eax, cx
mov edx, eax
and eax, 03FFh
imul eax, eax, 0Eh
movzx ecx, cx
shr edx, 0Ah
mov edx, dword ptr [edx*4 + unk_96f974]
movsx eax, word ptr [edx + eax*1 + 2]
mov edx, ecx
and ecx, 03FFh
imul ecx, ecx, 0Eh
mov dword ptr [esp + 030h], eax
shr edx, 0Ah
fild dword ptr [esp + 030h]
mov eax, dword ptr [edx*4 + unk_96f974]
movsx ecx, word ptr [eax + ecx*1]
fmul dword ptr ds:[unk_858c48]
sub esp, 8
mov dword ptr [esp + 038h], ecx
xor eax, eax
mov al, byte ptr [esi + 03B6h]
fstp dword ptr [esp + 4]
fild dword ptr [esp + 038h]
xor ecx, ecx
mov cx, word ptr [esi + 03A6h]
lea edx, [esp + 01Ch]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp]
push edx
push eax
push ecx
push esi
call near ptr sub_422760
xor edx, edx
mov dx, word ptr [esi + 03A4h]
push edx
push esi
call near ptr sub_422620
fld dword ptr ds:[fOne]
mov di, word ptr [esi + 03A4h]
fsub st(0), st(1)
mov dx, word ptr [esi + 03A6h]
movzx ecx, di
mov ebx, ecx
and ecx, 03FFh
imul ecx, ecx, 0Eh
shr ebx, 0Ah
mov ebx, dword ptr [ebx*4 + unk_96f974]
movsx ecx, word ptr [ebx + ecx*1 + 2]
mov dword ptr [esp + 050h], ecx
movzx eax, dx
fild dword ptr [esp + 050h]
mov ecx, eax
fmul dword ptr ds:[unk_858c48]
and eax, 03FFh
imul eax, eax, 0Eh
shr ecx, 0Ah
mov ecx, dword ptr [ecx*4 + unk_96f974]
movsx eax, word ptr [ecx + eax*1 + 2]
movzx edi, di
mov dword ptr [esp + 050h], eax
mov ecx, edi
shr ecx, 0Ah
mov eax, dword ptr [ecx*4 + unk_96f974]
fmul st(0), st(2)
fild dword ptr [esp + 050h]
add esp, 018h
and edi, 03FFh
imul edi, edi, 0Eh
fmul dword ptr ds:[unk_858c48]
movsx ecx, word ptr [eax + edi*1]
movzx edx, dx
fmul st(0), st(2)
mov dword ptr [esp + 038h], ecx
faddp st(1), st(0)
fstp dword ptr [esp + 4]
fild dword ptr [esp + 038h]
mov eax, edx
and edx, 03FFh
shr eax, 0Ah
imul edx, edx, 0Eh
fmul dword ptr ds:[unk_858c48]
mov ecx, dword ptr [eax*4 + unk_96f974]
movsx edx, word ptr [ecx + edx*1]
mov dword ptr [esp + 038h], edx
fmul st(0), st(2)
fild dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858c48]
fmul st(0), st(2)
jmp near ptr loc_4361d4
loc_436058:
cmp word ptr [esi + 03A4h], di
je near ptr loc_4360eb
mov cx, word ptr [esi + 03A6h]
movzx eax, cx
mov edx, eax
and eax, 03FFh
imul eax, eax, 0Eh
movzx ecx, cx
shr edx, 0Ah
mov edx, dword ptr [edx*4 + unk_96f974]
movsx eax, word ptr [edx + eax*1 + 2]
mov edx, ecx
and ecx, 03FFh
imul ecx, ecx, 0Eh
mov dword ptr [esp + 030h], eax
shr edx, 0Ah
fild dword ptr [esp + 030h]
mov eax, dword ptr [edx*4 + unk_96f974]
movsx ecx, word ptr [eax + ecx*1]
fmul dword ptr ds:[unk_858c48]
sub esp, 8
mov dword ptr [esp + 038h], ecx
xor eax, eax
mov al, byte ptr [esi + 03B6h]
fstp dword ptr [esp + 4]
fild dword ptr [esp + 038h]
xor ecx, ecx
mov cx, word ptr [esi + 03A6h]
lea edx, [esp + 01Ch]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp]
push edx
push eax
push ecx
push esi
call near ptr sub_422760
add esp, 018h
loc_4360eb:
xor edx, edx
mov dx, word ptr [esi + 03A4h]
push edx
push esi
call near ptr sub_422620
mov dx, word ptr [esi + 03A6h]
mov di, word ptr [esi + 03A4h]
movzx eax, dx
mov ebx, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr ebx, 0Ah
mov ebx, dword ptr [ebx*4 + unk_96f974]
movsx eax, word ptr [ebx + eax*1 + 2]
mov dword ptr [esp + 038h], eax
movzx ecx, di
mov eax, ecx
and ecx, 03FFh
imul ecx, ecx, 0Eh
fadd dword ptr ds:[unk_858ca0]
shr eax, 0Ah
fmul dword ptr ds:[unk_859040]
mov eax, dword ptr [eax*4 + unk_96f974]
fld dword ptr ds:[fOne]
movsx ecx, word ptr [eax + ecx*1 + 2]
fsub st(0), st(1)
movzx edx, dx
fild dword ptr [esp + 038h]
mov eax, edx
fmul dword ptr ds:[unk_858c48]
mov dword ptr [esp + 038h], ecx
and edx, 03FFh
imul edx, edx, 0Eh
fmul st(0), st(1)
fild dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858c48]
movzx edi, di
shr eax, 0Ah
mov ecx, dword ptr [eax*4 + unk_96f974]
movsx edx, word ptr [ecx + edx*1]
mov eax, edi
shr eax, 0Ah
mov ecx, dword ptr [eax*4 + unk_96f974]
fmul st(0), st(3)
and edi, 03FFh
imul edi, edi, 0Eh
faddp st(1), st(0)
fstp dword ptr [esp + 4]
mov dword ptr [esp + 038h], edx
movsx edx, word ptr [ecx + edi*1]
fild dword ptr [esp + 038h]
mov dword ptr [esp + 038h], edx
fmul dword ptr ds:[unk_858c48]
fmul st(0), st(1)
fild dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858c48]
fmul st(0), st(3)
loc_4361d4:
xor ecx, ecx
faddp st(1), st(0)
mov cl, byte ptr [esi + 03B5h]
xor edx, edx
mov dx, word ptr [esi + 03A4h]
fstp dword ptr [esp]
lea eax, [esp + 01Ch]
push eax
fstp st(0)
fstp st(0)
push ecx
push edx
push esi
call near ptr sub_422760
mov eax, dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 02Ch]
add esp, 018h
push 040000000h
push eax
push ecx
push 0
push esi
call near ptr sub_4325c0
fsub dword ptr [esp + 034h]
add esp, 014h
fcom dword ptr ds:[_minusPi]
fst dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp short loc_436247
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_436230:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_436230
fst dword ptr [esp + 018h]
loc_436247:
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_436277
jmp short loc_436260
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_436260:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_436260
fst dword ptr [esp + 018h]
loc_436277:
fld dword ptr [esi + 04Ch]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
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
fcom dword ptr ds:[unk_858cb0]
fnstsw ax
test ah, 041h
jne short loc_436313
fstp st(0)
fld dword ptr ds:[unk_858cc4]
loc_4362ad:
fstp dword ptr [esp + 014h]
loc_4362b1:
fld dword ptr [esp + 014h]
fchs
fstp dword ptr [esp + 028h]
fcom dword ptr [esp + 028h]
fnstsw ax
test ah, 5
jp short loc_4362d5
fstp st(0)
mov byte ptr [esp + 013h], 1
fld dword ptr [esp + 028h]
fst dword ptr [esp + 018h]
loc_4362d5:
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_4362ed
mov edx, dword ptr [esp + 014h]
mov dword ptr [esp + 018h], edx
mov byte ptr [esp + 013h], 1
loc_4362ed:
push esi
mov dword ptr [esp + 034h], 03F800000h
call near ptr sub_49d420
add esp, 4
test al, al
je short loc_436337
push esi
call near ptr dummy_41C050
fld dword ptr ds:[fZero]
add esp, 4
jmp short loc_43633b
loc_436313:
fsubr dword ptr ds:[unk_858c20]
fld dword ptr ds:[unk_858cb0]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4362ad
fstp st(0)
mov dword ptr [esp + 014h], 03F333333h
jmp near ptr loc_4362b1
loc_436337:
fld dword ptr [esp + 030h]
loc_43633b:
fcom dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jnp short loc_43634c
fstp st(0)
fld dword ptr [esp + 024h]
loc_43634c:
movzx eax, byte ptr [esi + 03D0h]
mov ecx, dword ptr [esp + 088h]
mov dword ptr [esp + 030h], eax
mov dword ptr [ecx], 0
fimul dword ptr [esp + 030h]
fld dword ptr [esp + 01Ch]
fsubr st(0), st(1)
fstp dword ptr [esp + 014h]
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 5
jp short loc_4363a8
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_858b10]
fnstsw ax
test ah, 5
jp short loc_4363a8
mov dword ptr [ecx], 03F800000h
mov ecx, dword ptr [esp + 084h]
mov dword ptr [ecx], 0
jmp near ptr loc_4364e0
loc_4363a8:
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_436488
mov al, byte ptr [esp + 013h]
test al, al
je short loc_4363e8
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[unk_858f48]
fnstsw ax
test ah, 041h
jne short loc_4363e8
mov edx, dword ptr [esp + 084h]
mov dword ptr [edx], 0
jmp near ptr loc_4364e0
loc_4363e8:
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[unk_858ca0]
fld dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_436425
fmul dword ptr ds:[unk_858c84]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_43641a
fstp st(0)
fld dword ptr ds:[fOne]
loc_43641a:
mov eax, dword ptr [esp + 084h]
fstp dword ptr [eax]
jmp short loc_43644b
loc_436425:
fmul dword ptr ds:[unk_858c48]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_436442
fstp st(0)
fld dword ptr ds:[fOne]
loc_436442:
mov ecx, dword ptr [esp + 084h]
fstp dword ptr [ecx]
loc_43644b:
cmp dword ptr [esi + 0594h], 0Ah
jne near ptr loc_4364e0
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_858b3c]
fnstsw ax
test ah, 041h
jne short loc_4364e0
fld dword ptr [esi + 0818h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_4364e0
mov dword ptr [esi + 0818h], 041700000h
jmp short loc_4364e0
loc_436488:
mov edx, dword ptr [esp + 084h]
fld dword ptr [esp + 014h]
mov dword ptr [edx], 0
cmp dword ptr [esi + 0594h], 0Ah
jne short loc_4364c1
fmul dword ptr ds:[unk_85903c]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4364de
fstp st(0)
fld dword ptr ds:[fOne]
jmp short loc_4364de
loc_4364c1:
fmul dword ptr ds:[unk_85901c]
fld dword ptr ds:[unk_858b8c]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4364de
fstp st(0)
fld dword ptr ds:[unk_858b8c]
loc_4364de:
fstp dword ptr [ecx]
loc_4364e0:
fld dword ptr [esp + 018h]
mov eax, dword ptr [esp + 080h]
mov ecx, dword ptr [esp + 08Ch]
fstp dword ptr [eax]
mov byte ptr [ecx], 0
pop edi
pop esi
pop ebp
pop ebx
add esp, 068h
ret
loc_4364ff:
mov edx, dword ptr [esp + 088h]
mov eax, dword ptr [esp + 084h]
mov ecx, dword ptr [esp + 080h]
mov dword ptr [edx], 03F800000h
mov edx, dword ptr [esp + 08Ch]
mov dword ptr [eax], 0
mov dword ptr [ecx], 0
mov byte ptr [edx], 0
loc_436530:
pop edi
pop esi
pop ebp
pop ebx
add esp, 068h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
