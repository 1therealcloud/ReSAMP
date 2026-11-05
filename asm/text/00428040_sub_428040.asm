.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _ZN8CGeneral11GetATanOfXYEff:near
extern _minusPi:byte
extern _twoPi:byte
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern sub_4226f0:near
extern sub_44db00:near
extern unk_858628:byte
extern unk_858b1c:byte
extern unk_858b34:byte
extern unk_858c48:byte
extern unk_858c50:byte
extern unk_858c58:byte
extern unk_858cc4:byte
extern unk_858cc8:byte
extern unk_858f10:byte
extern unk_858fb8:byte
extern unk_858fbc:byte
extern unk_96f854:byte
extern unk_96f974:byte
public sub_428040
public loc_428053
public loc_42808d
public loc_4280a5
public loc_428148
public loc_428159
public loc_42822c
public loc_428234
public loc_42823c
public loc_428240
public loc_4282d4
public loc_4282d8
public loc_4283c0
public loc_4283d7
public loc_4283f0
public loc_428407
public loc_428418
public loc_428423
public loc_428425
public loc_42842f
public loc_42846c
public loc_428477
public loc_4285a6
public loc_4285be
public loc_428609
public loc_42860b
public loc_42872e
public loc_42873a
public loc_428751
public loc_428775
public loc_42879a
public loc_4287ce
public loc_4287fd
public loc_428818
public loc_428827
public loc_42884a
public loc_428865
public loc_428880
public loc_42888f
public loc_4288c5
public loc_4288dc
public loc_428905
public loc_428933
public loc_428938
public loc_42894c
public loc_42897e
.text segment byte public use32 'CODE'
sub_428040:
mov eax, dword ptr [esp + 8]
sub esp, 040h
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
jne short loc_428053
xor al, al
add esp, 040h
ret
loc_428053:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 058h]
db 066h,081h,0FEh,0FFh,0FFh ; cmp si, 0xffff
push edi
je near ptr loc_428425
mov ebx, dword ptr [esp + 054h]
cmp dword ptr [ebx + 0594h], 0Ah
jne short loc_42808d
mov dword ptr [esp + 04Ch], 03EB2B8C3h
mov dword ptr [esp + 048h], 03F32B8C3h
mov dword ptr [esp + 040h], 042480000h
jmp short loc_4280a5
loc_42808d:
mov dword ptr [esp + 04Ch], 03F060A92h
mov dword ptr [esp + 048h], 03F860A92h
mov dword ptr [esp + 040h], 042200000h
loc_4280a5:
mov ecx, dword ptr [esp + 080h]
mov dword ptr [ecx], 03F800000h
movzx ecx, ax
mov edx, ecx
shr edx, 0Ah
shl edx, 2
mov eax, dword ptr [edx + unk_96f854]
test eax, eax
je near ptr loc_428425
movzx eax, si
mov esi, eax
shr esi, 0Ah
shl esi, 2
mov edi, dword ptr [esi + unk_96f854]
test edi, edi
je near ptr loc_428425
mov edi, dword ptr [edx + unk_96f974]
mov edx, dword ptr [esi + unk_96f974]
and ecx, 03FFh
and eax, 03FFh
imul ecx, ecx, 0Eh
imul eax, eax, 0Eh
add ecx, edi
add eax, edx
mov edi, ecx
movsx edx, word ptr [edi]
mov dword ptr [esp + 058h], edx
mov esi, eax
fild dword ptr [esp + 058h]
movsx eax, word ptr [edi + 2]
fmul dword ptr ds:[unk_858c48]
mov dword ptr [esp + 058h], eax
mov eax, dword ptr [ebx + 014h]
test eax, eax
lea ebp, [eax + 030h]
fstp dword ptr [esp + 010h]
fild dword ptr [esp + 058h]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 058h]
jne near ptr loc_42822c
lea ebp, [ebx + 4]
lea edx, [ebx + 4]
loc_428148:
test eax, eax
lea ecx, [eax + 030h]
jne near ptr loc_428234
lea ecx, [ebx + 4]
lea eax, [ebx + 4]
loc_428159:
fld dword ptr [esp + 058h]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 058h]
fsub dword ptr [ecx + 4]
mov ecx, dword ptr [esp + 088h]
fmulp st(1), st(0)
fld dword ptr [esp + 010h]
fsub dword ptr [edx]
fld dword ptr [esp + 010h]
fsub dword ptr [ebp]
fmulp st(1), st(0)
faddp st(1), st(0)
fsqrt
fld st(0)
fstp dword ptr [ecx]
fcomp dword ptr ds:[unk_858b34]
fnstsw ax
test ah, 041h
je near ptr loc_428425
mov eax, dword ptr [esp + 060h]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je near ptr loc_4282d4
movzx eax, ax
mov edx, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr edx, 0Ah
add eax, dword ptr [edx*4 + unk_96f974]
mov ecx, eax
movsx eax, word ptr [esi + 2]
movsx edx, word ptr [ecx + 2]
mov dword ptr [esp + 044h], eax
movsx eax, word ptr [esi]
fild dword ptr [esp + 044h]
mov dword ptr [esp + 044h], edx
movsx edx, word ptr [ecx]
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 044h]
mov dword ptr [esp + 044h], eax
fmul dword ptr ds:[unk_858c48]
fsubp st(1), st(0)
fild dword ptr [esp + 044h]
mov dword ptr [esp + 044h], edx
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 044h]
fmul dword ptr ds:[unk_858c48]
fsubp st(1), st(0)
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858628]
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_42823c
mov dl, byte ptr [esp + 070h]
mov esi, ecx
jmp short loc_428240
loc_42822c:
lea edx, [eax + 030h]
jmp near ptr loc_428148
loc_428234:
add eax, 030h
jmp near ptr loc_428159
loc_42823c:
mov dl, byte ptr [esp + 06Ch]
loc_428240:
mov eax, dword ptr [esp + 064h]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je near ptr loc_4282d8
movzx eax, ax
mov ecx, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr ecx, 0Ah
add eax, dword ptr [ecx*4 + unk_96f974]
mov ecx, eax
movsx eax, word ptr [esi + 2]
mov dword ptr [esp + 044h], eax
movsx eax, word ptr [ecx + 2]
fild dword ptr [esp + 044h]
mov dword ptr [esp + 044h], eax
movsx eax, word ptr [esi]
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 044h]
mov dword ptr [esp + 044h], eax
movsx eax, word ptr [ecx]
fmul dword ptr ds:[unk_858c48]
fsubp st(1), st(0)
fild dword ptr [esp + 044h]
mov dword ptr [esp + 044h], eax
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 044h]
fmul dword ptr ds:[unk_858c48]
fsubp st(1), st(0)
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858628]
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_4282d8
mov dl, byte ptr [esp + 074h]
mov esi, ecx
jmp short loc_4282d8
loc_4282d4:
mov dl, byte ptr [esp + 06Ch]
loc_4282d8:
movsx ecx, word ptr [esi]
movsx eax, word ptr [esi + 2]
mov dword ptr [esp + 044h], ecx
movsx ecx, byte ptr [esp + 068h]
fild dword ptr [esp + 044h]
mov dword ptr [esp + 044h], eax
movsx eax, byte ptr [edi + 8]
fmul dword ptr ds:[unk_858c48]
movsx edx, dl
fstp dword ptr [esp + 028h]
fild dword ptr [esp + 044h]
mov dword ptr [esp + 044h], ecx
movsx ecx, byte ptr [edi + 9]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 02Ch]
fild dword ptr [esp + 044h]
mov dword ptr [esp + 044h], eax
fild dword ptr [esp + 044h]
movsx eax, byte ptr [esi + 8]
mov dword ptr [esp + 044h], ecx
movsx ecx, byte ptr [esi + 9]
fmul dword ptr ds:[unk_858c58]
fmul st(0), st(1)
fstp dword ptr [esp + 03Ch]
fild dword ptr [esp + 044h]
mov dword ptr [esp + 044h], edx
mov edx, dword ptr [esp + 054h]
fmul dword ptr ds:[unk_858c58]
fmul st(0), st(1)
fstp dword ptr [esp + 038h]
fstp st(0)
fild dword ptr [esp + 044h]
mov dword ptr [esp + 044h], eax
fild dword ptr [esp + 044h]
mov eax, dword ptr [edx + 014h]
mov edx, dword ptr [eax + 010h]
mov dword ptr [esp + 044h], ecx
fmul dword ptr ds:[unk_858c58]
mov ecx, dword ptr [eax + 014h]
push ecx
push edx
fmul st(0), st(1)
fstp dword ptr [esp + 038h]
fild dword ptr [esp + 04Ch]
fmul dword ptr ds:[unk_858c58]
fmul st(0), st(1)
fstp dword ptr [esp + 03Ch]
fstp st(0)
call near ptr _ZN8CGeneral11GetATanOfXYEff
mov ebx, dword ptr [esp + 03Ch]
fstp dword ptr [esp + 04Ch]
mov ebp, dword ptr [esp + 038h]
push ebx
push ebp
call near ptr _ZN8CGeneral11GetATanOfXYEff
fsubr dword ptr [esp + 054h]
add esp, 010h
fcom dword ptr ds:[_Pi]
fst dword ptr [esp + 044h]
fnstsw ax
test ah, 041h
jne short loc_4283d7
mov edi, edi
loc_4283c0:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_4283c0
fst dword ptr [esp + 044h]
loc_4283d7:
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_428407
jmp short loc_4283f0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4283f0:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_4283f0
fst dword ptr [esp + 044h]
loc_428407:
fcom dword ptr ds:[fZero]
fld st(0)
fnstsw ax
test ah, 5
jp short loc_428418
fchs
loc_428418:
fcomp dword ptr [esp + 04Ch]
fnstsw ax
test ah, 5
jp short loc_42842f
loc_428423:
fstp st(0)
loc_428425:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 040h
ret
loc_42842f:
movzx eax, byte ptr [esi + 0Bh]
mov ecx, eax
shr ecx, 3
and ecx, 7
and eax, 7
add ecx, eax
cmp ecx, 4
jl short loc_428477
movzx eax, byte ptr [edi + 0Bh]
mov edx, eax
shr edx, 3
and edx, 7
and eax, 7
add edx, eax
cmp edx, 4
jl short loc_428477
fcom dword ptr ds:[fZero]
fld st(0)
fnstsw ax
test ah, 5
jp short loc_42846c
fchs
loc_42846c:
fcomp dword ptr [esp + 048h]
fnstsw ax
test ah, 5
jnp short loc_428423
loc_428477:
mov eax, dword ptr [esp + 084h]
mov ecx, edi
fstp dword ptr [eax]
call near ptr sub_44db00
mov cl, byte ptr [edi + 0Bh]
and cl, 7
movzx edx, cl
mov dword ptr [esp + 04Ch], edx
mov ecx, edi
fild dword ptr [esp + 04Ch]
fsub dword ptr ds:[fOne]
faddp st(1), st(0)
fmul dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858c50]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 014h]
call near ptr sub_44db00
mov al, byte ptr [edi + 0Bh]
and al, 7
movzx ecx, al
mov dword ptr [esp + 04Ch], ecx
mov ecx, edi
fild dword ptr [esp + 04Ch]
fsub dword ptr ds:[fOne]
faddp st(1), st(0)
fmul dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858c50]
fsubr dword ptr [esp + 058h]
fstp dword ptr [esp + 018h]
call near ptr sub_44db00
mov dl, byte ptr [edi + 0Bh]
shr dl, 3
and dl, 7
movzx eax, dl
mov dword ptr [esp + 04Ch], eax
mov ecx, edi
fild dword ptr [esp + 04Ch]
fsub dword ptr ds:[fOne]
faddp st(1), st(0)
fmul dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858c50]
fsubr dword ptr [esp + 010h]
fstp dword ptr [esp + 01Ch]
call near ptr sub_44db00
mov cl, byte ptr [edi + 0Bh]
shr cl, 3
and cl, 7
movzx edx, cl
mov dword ptr [esp + 04Ch], edx
fild dword ptr [esp + 04Ch]
fsub dword ptr ds:[fOne]
faddp st(1), st(0)
fmul dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858c50]
fadd dword ptr [esp + 058h]
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 02Ch]
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 028h]
fld st(2)
fsub dword ptr [esp + 02Ch]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 028h]
fld st(2)
fmul st(0), st(3)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcompp
fstp st(0)
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_4285a6
mov ecx, dword ptr [esp + 018h]
fstp dword ptr [esp + 048h]
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 014h]
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 04Ch], edx
jmp short loc_4285be
loc_4285a6:
mov ecx, dword ptr [esp + 014h]
fstp dword ptr [esp + 020h]
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 04Ch], ecx
mov dword ptr [esp + 048h], edx
loc_4285be:
fld dword ptr [esp + 04Ch]
mov dword ptr [esp + 024h], eax
fsub dword ptr [esp + 024h]
fld dword ptr [esp + 048h]
fsub dword ptr [esp + 020h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fcom dword ptr ds:[unk_858fbc]
fnstsw ax
test ah, 041h
jne short loc_428609
fdivr dword ptr ds:[unk_858fbc]
fld st(0)
fmul st(0), st(3)
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 04Ch]
fmul st(0), st(1)
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 048h]
jmp short loc_42860b
loc_428609:
fstp st(0)
loc_42860b:
fstp st(0)
mov ecx, esi
fstp st(0)
call near ptr sub_44db00
mov al, byte ptr [esi + 0Bh]
and al, 7
movzx ecx, al
mov dword ptr [esp + 01Ch], ecx
mov ecx, esi
fild dword ptr [esp + 01Ch]
fsub dword ptr ds:[fOne]
faddp st(1), st(0)
fmul dword ptr [esp + 034h]
fmul dword ptr ds:[unk_858c50]
fadd dword ptr [esp + 028h]
fstp dword ptr [esp + 014h]
call near ptr sub_44db00
mov dl, byte ptr [esi + 0Bh]
and dl, 7
movzx eax, dl
mov dword ptr [esp + 01Ch], eax
mov ecx, esi
fild dword ptr [esp + 01Ch]
fsub dword ptr ds:[fOne]
faddp st(1), st(0)
fmul dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858c50]
fsubr dword ptr [esp + 02Ch]
fstp dword ptr [esp + 018h]
call near ptr sub_44db00
mov cl, byte ptr [esi + 0Bh]
shr cl, 3
and cl, 7
movzx edx, cl
mov dword ptr [esp + 01Ch], edx
mov ecx, esi
fild dword ptr [esp + 01Ch]
fsub dword ptr ds:[fOne]
faddp st(1), st(0)
fmul dword ptr [esp + 034h]
fmul dword ptr ds:[unk_858c50]
fsubr dword ptr [esp + 028h]
fstp dword ptr [esp + 01Ch]
call near ptr sub_44db00
mov al, byte ptr [esi + 0Bh]
shr al, 3
and al, 7
movzx ecx, al
mov dword ptr [esp + 028h], ecx
fild dword ptr [esp + 028h]
fsub dword ptr ds:[fOne]
faddp st(1), st(0)
fmul dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858c50]
fadd dword ptr [esp + 02Ch]
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 058h]
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 010h]
fld st(2)
fsub dword ptr [esp + 058h]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 010h]
fld st(2)
fmul st(0), st(3)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcompp
fstp st(0)
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_42872e
mov edx, dword ptr [esp + 014h]
fstp st(0)
mov eax, dword ptr [esp + 018h]
mov dword ptr [esp + 02Ch], edx
mov dword ptr [esp + 058h], eax
jmp short loc_42873a
loc_42872e:
mov ecx, dword ptr [esp + 01Ch]
fstp dword ptr [esp + 058h]
mov dword ptr [esp + 02Ch], ecx
loc_42873a:
fld dword ptr [esp + 03Ch]
fsub dword ptr [esp + 030h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_428751
fchs
loc_428751:
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 5
jp short loc_42879a
fld dword ptr [esp + 038h]
fsub dword ptr [esp + 034h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_428775
fchs
loc_428775:
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_42879a
mov edx, dword ptr [esp + 08Ch]
fld dword ptr [esp + 024h]
mov eax, dword ptr [esp + 020h]
fstp dword ptr [edx]
lea esi, [edx + 4]
mov dword ptr [esi], eax
jmp short loc_4287ce
loc_42879a:
mov edx, dword ptr [esp + 08Ch]
mov ecx, dword ptr [esp + 058h]
mov eax, dword ptr [esp + 02Ch]
lea esi, [edx + 4]
push esi
push edx
push ebx
push ebp
push ecx
mov ecx, dword ptr [esp + 04Ch]
push eax
mov eax, dword ptr [esp + 054h]
push ecx
mov ecx, dword ptr [esp + 03Ch]
push eax
mov eax, dword ptr [esp + 044h]
push ecx
push eax
call near ptr sub_4226f0
add esp, 028h
loc_4287ce:
mov ecx, dword ptr [esp + 088h]
fld dword ptr [ecx]
fcomp dword ptr [esp + 040h]
fnstsw ax
test ah, 5
jp short loc_42884a
fld dword ptr [esp + 044h]
fmul dword ptr ds:[unk_858fb8]
fcom dword ptr ds:[fZero]
fld st(0)
fnstsw ax
test ah, 5
jp short loc_4287fd
fchs
loc_4287fd:
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_428818
fstp st(0)
fld dword ptr ds:[fOne]
jmp short loc_428827
loc_428818:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_428827
fchs
loc_428827:
fld dword ptr [esp + 040h]
mov eax, dword ptr [esp + 080h]
fsub dword ptr [ecx]
fdiv dword ptr [esp + 040h]
fmul st(0), st(1)
fmul dword ptr ds:[unk_858cc8]
fsubr dword ptr ds:[fOne]
fstp dword ptr [eax]
fstp st(0)
loc_42884a:
fld dword ptr [esp + 044h]
fmul dword ptr ds:[unk_858fb8]
fcom dword ptr ds:[fZero]
fld st(0)
fnstsw ax
test ah, 5
jp short loc_428865
fchs
loc_428865:
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_428880
fstp st(0)
fld dword ptr ds:[fOne]
jmp short loc_42888f
loc_428880:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_42888f
fchs
loc_42888f:
fld dword ptr [esp + 078h]
fmul dword ptr ds:[unk_858f10]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_4288c5
fld st(0)
fld dword ptr ds:[unk_858cc4]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_4288c5
fstp st(0)
fld dword ptr ds:[unk_858cc4]
jmp short loc_4288dc
loc_4288c5:
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4288dc
fstp st(0)
fld dword ptr ds:[fOne]
loc_4288dc:
fmul st(0), st(1)
fmul dword ptr ds:[g_blendDist_]
fld dword ptr [ecx]
fcompp
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_428938
mov edi, dword ptr [esp + 054h]
mov eax, dword ptr [edi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_428933
lea ecx, [edi + 4]
lea eax, [edi + 4]
loc_428905:
fld dword ptr [esi]
sub esp, 8
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 4]
fld dword ptr [edx]
fsub dword ptr [eax]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
mov ecx, dword ptr [esp + 084h]
add esp, 8
fstp dword ptr [ecx]
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 040h
ret
loc_428933:
add eax, 030h
jmp short loc_428905
loc_428938:
mov ecx, dword ptr [esp + 054h]
mov eax, dword ptr [ecx + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_42897e
lea edx, [ecx + 4]
lea eax, [ecx + 4]
loc_42894c:
fld dword ptr [esp + 048h]
sub esp, 8
fsub dword ptr [edx + 4]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 054h]
fsub dword ptr [eax]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
mov edx, dword ptr [esp + 084h]
add esp, 8
fstp dword ptr [edx]
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 040h
ret
loc_42897e:
add eax, 030h
jmp short loc_42894c
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
