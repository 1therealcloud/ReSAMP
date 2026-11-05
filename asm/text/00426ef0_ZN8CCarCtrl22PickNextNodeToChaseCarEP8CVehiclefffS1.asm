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
extern _ZN8CWeather13WeatherRegionE:byte
extern _ZN9CPathFind12DoPathSearchEh7CVector12CNodeAddressS0_PS1_PsiPffS2_fbS1_bb:near
extern _minusPi:byte
extern _rand:near
extern _srand:near
extern _twoPi:byte
extern fZero:byte
extern sub_44db00:near
extern unk_858b3c:byte
extern unk_858c48:byte
extern unk_858fb4:byte
extern unk_96f854:byte
extern unk_96f974:byte
extern unk_96fa94:byte
extern unk_96fdf4:byte
public _ZN8CCarCtrl22PickNextNodeToChaseCarEP8CVehiclefffS1_
public loc_426f07
public loc_426f36
public loc_426f5b
public loc_426f63
public loc_427070
public loc_427085
public loc_427088
public loc_4270ba
public loc_4270ca
public loc_4270df
public loc_4270f4
public loc_42711b
public loc_42711e
public loc_427136
public loc_427150
public loc_427177
public loc_42717a
public loc_42718e
public loc_4271f0
public loc_427231
public loc_4272d0
public loc_4272e3
public loc_4272f0
public loc_427303
public loc_427312
public loc_42732b
public loc_427333
public loc_427335
public loc_427356
public loc_4273fa
public loc_427404
public loc_427424
public loc_427450
public loc_42747d
public loc_427497
public loc_42767c
public loc_42767e
public loc_427684
public loc_427699
public loc_4276a8
public loc_4276aa
public loc_4276c4
public loc_4276d2
public loc_4276e8
.text segment byte public use32 'CODE'
_ZN8CCarCtrl22PickNextNodeToChaseCarEP8CVehiclefffS1_:
sub esp, 040h
push ebx
push ebp
push esi
push edi
mov word ptr [esp + 014h], 0FFFFh
lea eax, [esp + 030h]
mov ecx, 2
loc_426f07:
mov word ptr [eax], 0FFFFh
add eax, 4
dec ecx
jne short loc_426f07
mov esi, dword ptr [esp + 054h]
mov ax, word ptr [esi + 045Eh]
test ax, ax
mov dword ptr [esp + 018h], 0497423FEh
je short loc_426f36
movzx eax, ax
push eax
call near ptr _srand
add esp, 4
loc_426f36:
mov ax, word ptr ds:[_ZN8CWeather13WeatherRegionE]
test ax, ax
mov ecx, dword ptr [esi + 0390h]
mov ebx, dword ptr [esi + 0394h]
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 054h], ebx
je short loc_426f5b
db 066h,03Dh,04h,00h ; cmp ax, 4
jne short loc_426f63
loc_426f5b:
mov dword ptr [esp + 018h], 042480000h
loc_426f63:
mov ebp, dword ptr [esp + 054h]
mov eax, dword ptr [esp + 05Ch]
mov edx, dword ptr [esp + 058h]
mov ecx, dword ptr [esp + 060h]
shr ebp, 010h
mov dword ptr [esp + 03Ch], eax
imul ebp, ebp, 01Ch
mov dword ptr [esp + 038h], edx
movzx edi, bx
shl edi, 2
mov eax, dword ptr [edi + unk_96f854]
movsx edx, word ptr [eax + ebp*1 + 8]
add eax, ebp
cmp word ptr [esi + 022h], 021Bh
mov dword ptr [esp + 060h], edx
movsx edx, word ptr [eax + 0Ch]
fild dword ptr [esp + 060h]
mov dword ptr [esp + 040h], ecx
movsx ecx, word ptr [eax + 0Ah]
fmul dword ptr ds:[unk_858c48]
push 0
sete al
mov dword ptr [esp + 064h], ecx
mov ecx, dword ptr ds:[EmptyNodeAddress]
mov dword ptr [esp + 024h], ebp
fstp dword ptr [esp + 048h]
fild dword ptr [esp + 064h]
mov dword ptr [esp + 064h], edx
mov edx, dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858c48]
push eax
push ecx
push 0
push 0497423FEh
push 0
push edx
lea eax, [esp + 040h]
push eax
push 2
lea ecx, [esp + 034h]
push ecx
mov ecx, dword ptr [esp + 060h]
lea edx, [esp + 058h]
push edx
mov edx, dword ptr [esp + 068h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 078h]
mov dword ptr [eax + 4], edx
fstp dword ptr [esp + 080h]
fild dword ptr [esp + 098h]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 07Ch]
mov ecx, dword ptr [esp + 080h]
fmul dword ptr ds:[unk_858c48]
push ebx
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
fstp dword ptr [esp + 094h]
mov eax, dword ptr [esp + 094h]
mov dword ptr [edx + 4], ecx
push 0
mov ecx, offset ThePaths
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPathFind12DoPathSearchEh7CVector12CNodeAddressS0_PS1_PsiPffS2_fbS1_bb
mov ax, word ptr ds:[_ZN8CWeather13WeatherRegionE]
test ax, ax
mov cx, word ptr [esp + 010h]
je short loc_427070
db 066h,03Dh,04h,00h ; cmp ax, 4
jne short loc_4270ba
loc_427070:
test cx, cx
je near ptr loc_4273fa
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_427085
add eax, 030h
jmp short loc_427088
loc_427085:
lea eax, [esi + 4]
loc_427088:
fld dword ptr [esp + 058h]
fsub dword ptr [eax]
fld dword ptr [esp + 05Ch]
fsub dword ptr [eax + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fmul dword ptr ds:[unk_858b3c]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jnp near ptr loc_4273fa
loc_4270ba:
cmp cx, 1
je short loc_4270ca
cmp cx, 2
jne near ptr loc_42717a
loc_4270ca:
mov ecx, dword ptr [esp + 030h]
cmp cx, bx
jne short loc_4270df
mov ax, word ptr [esp + 056h]
cmp word ptr [esp + 032h], ax
je short loc_42711e
loc_4270df:
mov edx, dword ptr [edi + unk_96f854]
movsx eax, word ptr [edx + ebp*1 + 010h]
mov dword ptr [esp + 014h], ecx
xor ebx, ebx
mov dword ptr [esp + 05Ch], eax
loc_4270f4:
mov eax, dword ptr [esp + 05Ch]
movsx edx, bx
add edx, eax
mov eax, dword ptr [edi + unk_96fa94]
cmp word ptr [eax + edx*4], cx
lea eax, [eax + edx*4]
jne short loc_42711b
mov dx, word ptr [esp + 032h]
cmp word ptr [eax + 2], dx
je near ptr loc_427356
loc_42711b:
inc ebx
jmp short loc_4270f4
loc_42711e:
cmp word ptr [esp + 010h], 2
jne short loc_42717a
mov ecx, dword ptr [esp + 034h]
cmp cx, bx
jne short loc_427136
cmp word ptr [esp + 036h], ax
je short loc_42717a
loc_427136:
mov eax, dword ptr [edi + unk_96f854]
movsx edx, word ptr [eax + ebp*1 + 010h]
mov dword ptr [esp + 014h], ecx
xor ebx, ebx
mov dword ptr [esp + 05Ch], edx
jmp short loc_427150
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_427150:
mov eax, dword ptr [esp + 05Ch]
movsx edx, bx
add edx, eax
mov eax, dword ptr [edi + unk_96fa94]
cmp word ptr [eax + edx*4], cx
lea eax, [eax + edx*4]
jne short loc_427177
mov dx, word ptr [esp + 036h]
cmp word ptr [eax + 2], dx
je near ptr loc_427356
loc_427177:
inc ebx
jmp short loc_427150
loc_42717a:
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne near ptr loc_42732b
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_42718e:
fld dword ptr [esp + 05Ch]
sub esp, 8
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 060h]
fsub dword ptr [eax]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
mov eax, dword ptr [edi + unk_96f854]
fstp dword ptr [esp + 034h]
mov cl, byte ptr [eax + ebp*1 + 018h]
and cl, 0Fh
movzx ax, cl
xor ebx, ebx
add esp, 8
test ax, ax
mov word ptr [esp + 014h], 0FFFFh
mov dword ptr [esp + 060h], 041200000h
mov dword ptr [esp + 05Ch], ebx
mov dword ptr [esp + 018h], eax
jle near ptr loc_427356
mov dword ptr [esp + 058h], ebx
jmp short loc_4271f0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4271f0:
mov edx, dword ptr [edi + unk_96f854]
mov eax, dword ptr [esp + 020h]
movsx ecx, word ptr [eax + edx*1 + 010h]
add eax, edx
add ecx, dword ptr [esp + 058h]
mov edx, dword ptr [edi + unk_96fa94]
mov ebp, dword ptr [edx + ecx*4]
cmp bp, word ptr [esp + 01Ch]
mov dword ptr [esp + 028h], ebp
mov dx, word ptr [esp + 02Ah]
jne short loc_427231
cmp dx, word ptr [esp + 01Eh]
jne short loc_427231
cmp word ptr [esp + 018h], 1
jg near ptr loc_427335
loc_427231:
movzx ecx, bp
mov ecx, dword ptr [ecx*4 + unk_96f854]
test ecx, ecx
je near ptr loc_427335
movzx edx, dx
imul edx, edx, 01Ch
add ecx, edx
movsx edx, word ptr [ecx + 0Ah]
movsx ecx, word ptr [ecx + 8]
mov dword ptr [esp + 028h], edx
movsx edx, word ptr [eax + 0Ah]
fild dword ptr [esp + 028h]
mov dword ptr [esp + 028h], edx
fmul dword ptr ds:[unk_858c48]
movsx edx, word ptr [eax + 8]
sub esp, 8
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], ecx
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], edx
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 04Ch]
fild dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 040h]
fxch st(1)
fsub st(0), st(1)
fstp dword ptr [esp + 4]
fstp st(0)
fld dword ptr [esp + 04Ch]
fsub dword ptr [esp + 040h]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
fsub dword ptr [esp + 034h]
add esp, 8
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_4272e3
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4272d0:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_4272d0
loc_4272e3:
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_427303
loc_4272f0:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_4272f0
loc_427303:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_427312
fchs
loc_427312:
fcom dword ptr [esp + 060h]
fnstsw ax
test ah, 041h
jp short loc_427333
mov ebx, dword ptr [esp + 05Ch]
fstp dword ptr [esp + 060h]
mov dword ptr [esp + 014h], ebp
jmp short loc_427335
loc_42732b:
add eax, 030h
jmp near ptr loc_42718e
loc_427333:
fstp st(0)
loc_427335:
mov eax, dword ptr [esp + 05Ch]
mov edx, dword ptr [esp + 058h]
inc eax
inc edx
cmp ax, word ptr [esp + 018h]
mov dword ptr [esp + 05Ch], eax
mov dword ptr [esp + 058h], edx
jl near ptr loc_4271f0
mov ebp, dword ptr [esp + 020h]
loc_427356:
mov eax, dword ptr [esi + 0390h]
mov ecx, dword ptr [esi + 0394h]
mov edx, dword ptr [esp + 014h]
mov dword ptr [esi + 0390h], ecx
mov ecx, dword ptr [esi + 039Ch]
mov dword ptr [esi + 0398h], eax
mov eax, dword ptr [esi + 03A0h]
add ecx, eax
mov al, byte ptr [esi + 03B5h]
mov dword ptr [esi + 0394h], edx
mov dx, word ptr [esi + 03A6h]
mov dword ptr [esi + 039Ch], ecx
mov cx, word ptr [esi + 03A4h]
mov word ptr [esi + 03A8h], cx
mov cl, byte ptr [esi + 03B6h]
mov word ptr [esi + 03A4h], dx
mov dl, byte ptr [esi + 03B8h]
mov byte ptr [esi + 03B5h], cl
mov byte ptr [esi + 03B7h], dl
mov byte ptr [esi + 03B4h], al
mov eax, dword ptr [edi + unk_96f854]
movsx ecx, word ptr [eax + ebp*1 + 010h]
mov eax, dword ptr [edi + unk_96fdf4]
movsx edx, bx
add ecx, edx
mov cx, word ptr [eax + ecx*2]
push esi
mov word ptr [esi + 03A6h], cx
call near ptr _ZN8CCarCtrl24StopCarIfNodesAreInvalidEP8CVehicle
add esp, 4
test al, al
je short loc_427404
loc_4273fa:
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 040h
ret
loc_427404:
mov ax, word ptr [esi + 0394h]
mov ecx, dword ptr [esp + 054h]
cmp cx, ax
jb short loc_427424
jne short loc_427450
mov dx, word ptr [esp + 056h]
cmp dx, word ptr [esi + 0396h]
jae short loc_427450
loc_427424:
mov bx, word ptr [esi + 03A6h]
movzx eax, bx
mov ecx, eax
and eax, 03FFh
shr ecx, 0Ah
imul eax, eax, 0Eh
mov byte ptr [esi + 03B6h], 0FFh
mov edx, dword ptr [ecx*4 + unk_96f974]
movzx eax, byte ptr [edx + eax*1 + 0Bh]
jmp short loc_42747d
loc_427450:
mov bx, word ptr [esi + 03A6h]
movzx eax, bx
mov ecx, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr ecx, 0Ah
mov byte ptr [esi + 03B6h], 1
mov edx, dword ptr [ecx*4 + unk_96f974]
movzx eax, byte ptr [edx + eax*1 + 0Bh]
shr al, 3
loc_42747d:
and al, 7
movzx ax, al
test ax, ax
mov dword ptr [esp + 05Ch], eax
jge short loc_427497
mov cl, byte ptr [esi + 03B7h]
jmp near ptr loc_4276aa
loc_427497:
mov bp, word ptr [esi + 03A4h]
movzx ecx, bp
movzx edi, bp
movzx ebp, bp
mov dword ptr [esp + 02Ch], ebp
movzx ebp, word ptr [esi + 03A6h]
mov dword ptr [esp + 054h], ebp
movzx ebp, word ptr [esi + 03A4h]
movzx eax, bx
mov dword ptr [esp + 060h], ebp
mov ebp, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr ebp, 0Ah
mov ebp, dword ptr [ebp*4 + unk_96f974]
movsx eax, word ptr [eax + ebp*1]
mov dword ptr [esp + 058h], eax
mov eax, ecx
and ecx, 03FFh
fild dword ptr [esp + 058h]
imul ecx, ecx, 0Eh
fmul dword ptr ds:[unk_858c48]
shr eax, 0Ah
mov eax, dword ptr [eax*4 + unk_96f974]
movsx ecx, word ptr [eax + ecx*1]
movzx edx, bx
mov eax, edx
shr eax, 0Ah
mov dword ptr [esp + 058h], ecx
mov ecx, dword ptr [eax*4 + unk_96f974]
and edx, 03FFh
fild dword ptr [esp + 058h]
imul edx, edx, 0Eh
fmul dword ptr ds:[unk_858c48]
movsx edx, word ptr [ecx + edx*1]
mov eax, edi
and edi, 03FFh
shr eax, 0Ah
imul edi, edi, 0Eh
mov ecx, dword ptr [eax*4 + unk_96f974]
mov eax, dword ptr [esp + 054h]
mov dword ptr [esp + 058h], edx
movsx edx, word ptr [ecx + edi*1]
mov ecx, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr ecx, 0Ah
fsubp st(1), st(0)
movzx ebx, bx
fild dword ptr [esp + 058h]
mov dword ptr [esp + 058h], edx
mov edx, dword ptr [ecx*4 + unk_96f974]
movsx eax, word ptr [edx + eax*1 + 2]
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 058h]
mov dword ptr [esp + 058h], eax
mov eax, dword ptr [esp + 060h]
fmul dword ptr ds:[unk_858c48]
mov ecx, eax
and eax, 03FFh
shr ecx, 0Ah
imul eax, eax, 0Eh
mov edx, dword ptr [ecx*4 + unk_96f974]
movsx eax, word ptr [edx + eax*1 + 2]
fsubp st(1), st(0)
fmulp st(1), st(0)
fild dword ptr [esp + 058h]
mov dword ptr [esp + 058h], eax
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 058h]
fmul dword ptr ds:[unk_858c48]
fsubp st(1), st(0)
mov ecx, ebx
and ebx, 03FFh
imul ebx, ebx, 0Eh
shr ecx, 0Ah
mov edx, dword ptr [ecx*4 + unk_96f974]
movsx eax, word ptr [edx + ebx*1 + 2]
mov dword ptr [esp + 058h], eax
mov eax, dword ptr [esp + 02Ch]
mov ecx, eax
fild dword ptr [esp + 058h]
and eax, 03FFh
imul eax, eax, 0Eh
fmul dword ptr ds:[unk_858c48]
shr ecx, 0Ah
mov edx, dword ptr [ecx*4 + unk_96f974]
movsx eax, word ptr [edx + eax*1 + 2]
mov dword ptr [esp + 058h], eax
fild dword ptr [esp + 058h]
fmul dword ptr ds:[unk_858c48]
fsubp st(1), st(0)
fmulp st(1), st(0)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858fb4]
fnstsw ax
test ah, 041h
jne short loc_427684
mov al, byte ptr [esi + 03BAh]
cmp al, 2
je short loc_427684
cmp al, 4
je short loc_427684
cmp al, 0Fh
je short loc_427684
cmp al, 034h
je short loc_427684
cmp al, 011h
je short loc_427684
cmp al, 036h
je short loc_427684
cmp al, 02Bh
je short loc_427684
cmp al, 03Dh
je short loc_427684
dec byte ptr [esi + 03E0h]
jne short loc_427684
call near ptr _rand
and al, 3
add al, 4
mov byte ptr [esi + 03E0h], al
call near ptr _rand
cmp eax, 03FFFh
mov al, byte ptr [esi + 03B8h]
jge short loc_42767c
inc al
jmp short loc_42767e
loc_42767c:
dec al
loc_42767e:
mov byte ptr [esi + 03B8h], al
loc_427684:
mov eax, dword ptr [esp + 05Ch]
movsx ecx, byte ptr [esi + 03B8h]
movsx edx, ax
dec edx
cmp ecx, edx
jl short loc_427699
mov ecx, edx
loc_427699:
test cl, cl
mov byte ptr [esi + 03B8h], cl
jle short loc_4276a8
movsx ecx, cl
jmp short loc_4276aa
loc_4276a8:
xor ecx, ecx
loc_4276aa:
mov byte ptr [esi + 03B8h], cl
mov cl, byte ptr [esi + 03DBh]
test cl, 8
je short loc_4276c4
mov byte ptr [esi + 03B8h], 0
jmp short loc_4276e8
loc_4276c4:
test cl, 010h
jne short loc_4276d2
cmp dword ptr [esi + 0594h], 0Ah
jne short loc_4276e8
loc_4276d2:
movsx eax, ax
lea ecx, [eax - 1]
xor eax, eax
test ecx, ecx
setl al
dec eax
and eax, ecx
mov byte ptr [esi + 03B8h], al
loc_4276e8:
movzx ecx, word ptr [esi + 03A4h]
mov edx, ecx
and ecx, 03FFh
imul ecx, ecx, 0Eh
shr edx, 0Ah
add ecx, dword ptr [edx*4 + unk_96f974]
call near ptr sub_44db00
movzx ecx, word ptr [esi + 03A6h]
fstp st(0)
mov eax, ecx
and ecx, 03FFh
imul ecx, ecx, 0Eh
shr eax, 0Ah
add ecx, dword ptr [eax*4 + unk_96f974]
call near ptr sub_44db00
pop edi
pop esi
fstp st(0)
pop ebp
xor al, al
pop ebx
add esp, 040h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
