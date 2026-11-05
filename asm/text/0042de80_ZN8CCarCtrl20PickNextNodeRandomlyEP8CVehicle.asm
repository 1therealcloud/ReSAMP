.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CCarCtrl12InitSequenceEi:near
extern _ZN8CCarCtrl23IsThisAnAppropriateNodeEP8CVehicle12CNodeAddressS2_S2_bb:near
extern __ftol2:near
extern _rand:near
extern _srand:near
extern sub_41b980:near
extern sub_421fe0:near
extern sub_422090:near
extern sub_43c710:near
extern sub_44db00:near
extern unk_858c48:byte
extern unk_858c4c:byte
extern unk_858c50:byte
extern unk_858c58:byte
extern unk_858fb4:byte
extern unk_969070:byte
extern unk_969074:byte
extern unk_969078:byte
extern unk_96f854:byte
extern unk_96f974:byte
extern unk_96fa94:byte
extern unk_96fdf4:byte
public _ZN8CCarCtrl20PickNextNodeRandomlyEP8CVehicle
public loc_42dea5
public loc_42df8c
public loc_42dfcc
public loc_42dfd3
public loc_42dfe9
public loc_42dffa
public loc_42e003
public loc_42e00a
public loc_42e034
public loc_42e051
public loc_42e055
public loc_42e070
public loc_42e083
public loc_42e12a
public loc_42e15d
public loc_42e162
public loc_42e16f
public loc_42e172
public loc_42e179
public loc_42e1b9
public loc_42e1d2
public loc_42e1e6
public loc_42e204
public loc_42e21d
public loc_42e2b3
public loc_42e2b7
public loc_42e2bb
public loc_42e2d7
public loc_42e321
public loc_42e336
public loc_42e34a
public loc_42e350
public loc_42e36b
public loc_42e37e
public loc_42e40c
public loc_42e410
public loc_42e414
public loc_42e430
public loc_42e438
public loc_42e44d
public loc_42e463
public loc_42e468
public loc_42e4c3
public loc_42e52d
public loc_42e55f
public loc_42e58f
public loc_42e5a3
public loc_42e605
public loc_42e680
public loc_42e6bb
public loc_42e6f3
public loc_42e6f8
public loc_42e989
public loc_42e98b
public loc_42e991
public loc_42e9a1
public loc_42e9b0
public loc_42e9b2
public loc_42e9b8
public loc_42e9cb
public loc_42e9e2
public loc_42ec79
public loc_42ec7f
public loc_42ec82
.text segment byte public use32 'CODE'
_ZN8CCarCtrl20PickNextNodeRandomlyEP8CVehicle:
sub esp, 044h
push esi
mov esi, dword ptr [esp + 04Ch]
mov ax, word ptr [esi + 045Eh]
test ax, ax
mov byte ptr [esp + 5], 0
je short loc_42dea5
movzx eax, ax
push eax
call near ptr _srand
add esp, 4
loc_42dea5:
mov edx, dword ptr [esi + 0390h]
movzx ecx, dx
mov eax, dword ptr [ecx*4 + unk_96f854]
test eax, eax
je near ptr loc_42ec82
mov eax, dword ptr [esi + 0394h]
push ebx
movzx ecx, ax
push ebp
push edi
mov edi, dword ptr [ecx*4 + unk_96f854]
test edi, edi
je near ptr loc_42ec7f
mov cx, word ptr [esi + 03A6h]
movzx edi, cx
shr edi, 0Ah
mov ebx, dword ptr [edi*4 + unk_96f854]
test ebx, ebx
je near ptr loc_42ec7f
mov ebp, eax
shr ebp, 010h
imul ebp, ebp, 01Ch
mov dword ptr [esp + 018h], edx
mov edx, eax
movzx edi, dx
shl edi, 2
mov eax, dword ptr [edi + unk_96f854]
movzx eax, byte ptr [eax + ebp*1 + 018h]
and eax, 0Fh
mov dword ptr [esp + 020h], eax
movzx eax, cx
mov ebx, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr ebx, 0Ah
mov ebx, dword ptr [ebx*4 + unk_96f974]
cmp word ptr [ebx + eax*1 + 4], dx
lea eax, [ebx + eax*1 + 4]
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 024h], ebp
jne short loc_42df8c
shr edx, 010h
cmp word ptr [eax + 2], dx
jne short loc_42df8c
movzx eax, cx
mov edx, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr edx, 0Ah
mov edx, dword ptr [edx*4 + unk_96f974]
movzx edx, byte ptr [edx + eax*1 + 0Bh]
movzx eax, cx
mov ecx, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr ecx, 0Ah
mov ecx, dword ptr [ecx*4 + unk_96f974]
mov bl, byte ptr [ecx + eax*1 + 0Bh]
and edx, 7
test bl, 038h
jmp short loc_42dfcc
loc_42df8c:
movzx eax, cx
mov edx, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr edx, 0Ah
mov edx, dword ptr [edx*4 + unk_96f974]
movzx edx, byte ptr [edx + eax*1 + 0Bh]
movzx eax, cx
mov ecx, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr ecx, 0Ah
mov ecx, dword ptr [ecx*4 + unk_96f974]
mov bl, byte ptr [ecx + eax*1 + 0Bh]
shr edx, 3
and edx, 7
test bl, 7
loc_42dfcc:
jne short loc_42dfd3
mov byte ptr [esp + 011h], 1
loc_42dfd3:
mov al, byte ptr [esi + 03B8h]
xor cl, cl
test al, al
mov byte ptr [esp + 058h], cl
jne short loc_42dfe9
mov cl, 4
mov byte ptr [esp + 058h], cl
loc_42dfe9:
movsx eax, al
lea ebx, [edx - 1]
cmp eax, ebx
jne short loc_42dffa
or cl, 2
mov byte ptr [esp + 058h], cl
loc_42dffa:
cmp edx, 3
jl short loc_42e003
test cl, cl
jne short loc_42e00a
loc_42e003:
or cl, 1
mov byte ptr [esp + 058h], cl
loc_42e00a:
mov eax, dword ptr [esi + 0390h]
mov ecx, dword ptr [esi + 0394h]
push esi
mov dword ptr [esi + 0398h], eax
mov dword ptr [esi + 0390h], ecx
call near ptr sub_421fe0
add esp, 4
test al, al
je short loc_42e034
mov byte ptr [esp + 058h], 1
loc_42e034:
mov ebx, dword ptr [esp + 020h]
push ebx
call near ptr _ZN8CCarCtrl12InitSequenceEi
xor ecx, ecx
add esp, 4
test ebx, ebx
mov dword ptr [esp + 014h], ecx
jle near ptr loc_42e1d2
jmp short loc_42e055
loc_42e051:
mov ecx, dword ptr [esp + 014h]
loc_42e055:
mov al, byte ptr ds:[unk_969070]
test al, al
je short loc_42e070
mov edx, dword ptr ds:[unk_969074]
lea eax, [edx + ecx*1]
cdq
idiv dword ptr ds:[unk_969078]
jmp short loc_42e083
loc_42e070:
mov ebx, dword ptr ds:[unk_969078]
mov eax, ebx
sub eax, ecx
add eax, dword ptr ds:[unk_969074]
cdq
idiv ebx
loc_42e083:
mov eax, dword ptr [edi + unk_96f854]
mov ecx, dword ptr [esp + 024h]
mov ebp, edx
movsx edx, word ptr [ecx + eax*1 + 010h]
mov eax, dword ptr [edi + unk_96fa94]
add edx, ebp
mov ebx, dword ptr [eax + edx*4]
movzx ecx, bx
mov dword ptr [esi + 0394h], ebx
mov eax, dword ptr [ecx*4 + unk_96f854]
test eax, eax
je near ptr loc_42e1b9
mov eax, dword ptr [esi + 0390h]
mov ecx, dword ptr [esp + 018h]
lea edx, [esp + 012h]
push edx
push ebx
push eax
push ecx
call near ptr sub_422090
mov edx, dword ptr [edi + unk_96f854]
mov byte ptr [esp + 023h], al
mov eax, dword ptr [esp + 034h]
movsx ecx, word ptr [eax + edx*1 + 010h]
mov edx, dword ptr [edi + unk_96fdf4]
add ecx, ebp
mov bp, word ptr [edx + ecx*2]
movzx ecx, bp
mov eax, ecx
shr eax, 0Ah
shl eax, 2
mov edx, dword ptr [eax + unk_96f854]
add esp, 010h
test edx, edx
mov byte ptr [esp + 02Ch], 0
mov byte ptr [esp + 028h], 0
je near ptr loc_42e1b9
mov dl, byte ptr [esi + 036h]
and dl, 0F8h
cmp dl, 010h
jne short loc_42e12a
mov dl, byte ptr [esp + 012h]
test dl, dl
jne near ptr loc_42e1b9
loc_42e12a:
mov eax, dword ptr [eax + unk_96f974]
and ecx, 03FFh
imul ecx, ecx, 0Eh
add ecx, eax
mov eax, dword ptr [esp + 01Ch]
cmp word ptr [ecx + 4], ax
jne short loc_42e162
mov dx, word ptr [esp + 01Eh]
cmp word ptr [ecx + 6], dx
jne short loc_42e162
mov cl, byte ptr [ecx + 0Bh]
test cl, 038h
jne short loc_42e15d
mov byte ptr [esp + 02Ch], 1
loc_42e15d:
test cl, 7
jmp short loc_42e172
loc_42e162:
mov cl, byte ptr [ecx + 0Bh]
test cl, 7
jne short loc_42e16f
mov byte ptr [esp + 02Ch], 1
loc_42e16f:
test cl, 038h
loc_42e172:
jne short loc_42e179
mov byte ptr [esp + 028h], 1
loc_42e179:
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 02Ch]
push ecx
push edx
push ebx
push eax
mov eax, dword ptr [esp + 028h]
push eax
push esi
call near ptr _ZN8CCarCtrl23IsThisAnAppropriateNodeEP8CVehicle12CNodeAddressS2_S2_bb
add esp, 018h
test al, al
je short loc_42e1b9
mov cl, byte ptr [esp + 058h]
test byte ptr [esp + 013h], cl
je short loc_42e1b9
mov al, byte ptr [esp + 011h]
test al, al
je near ptr loc_42e468
mov al, byte ptr [esp + 028h]
test al, al
je near ptr loc_42e468
loc_42e1b9:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 020h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 014h], eax
jl near ptr loc_42e051
mov ebp, dword ptr [esp + 024h]
loc_42e1d2:
mov eax, dword ptr [esp + 020h]
test eax, eax
mov dword ptr [esp + 014h], 0
jle near ptr loc_42e336
loc_42e1e6:
mov al, byte ptr ds:[unk_969070]
test al, al
je short loc_42e204
mov edx, dword ptr ds:[unk_969074]
mov eax, dword ptr [esp + 014h]
add eax, edx
cdq
idiv dword ptr ds:[unk_969078]
jmp short loc_42e21d
loc_42e204:
mov ecx, dword ptr ds:[unk_969078]
mov ebx, dword ptr [esp + 014h]
mov edx, dword ptr ds:[unk_969074]
mov eax, ecx
sub eax, ebx
add eax, edx
cdq
idiv ecx
loc_42e21d:
mov ecx, dword ptr [edi + unk_96f854]
movsx eax, word ptr [ecx + ebp*1 + 010h]
mov ecx, dword ptr [edi + unk_96fa94]
add eax, edx
mov eax, dword ptr [ecx + eax*4]
mov dword ptr [esi + 0394h], eax
mov dword ptr [esp + 02Ch], eax
movzx eax, ax
mov ecx, dword ptr [eax*4 + unk_96f854]
test ecx, ecx
je near ptr loc_42e321
mov ecx, dword ptr [edi + unk_96f854]
movsx eax, word ptr [ecx + ebp*1 + 010h]
mov ecx, dword ptr [edi + unk_96fdf4]
add eax, edx
mov ax, word ptr [ecx + eax*2]
movzx ecx, ax
mov word ptr [esp + 058h], ax
mov eax, ecx
shr eax, 0Ah
shl eax, 2
mov edx, dword ptr [eax + unk_96f854]
xor bl, bl
test edx, edx
je near ptr loc_42e321
mov edx, dword ptr [eax + unk_96f974]
mov ax, word ptr [esp + 01Ch]
and ecx, 03FFh
imul ecx, ecx, 0Eh
add ecx, edx
cmp word ptr [ecx + 4], ax
jne short loc_42e2b3
mov dx, word ptr [esp + 01Eh]
cmp word ptr [ecx + 6], dx
jne short loc_42e2b3
test byte ptr [ecx + 0Bh], 038h
jmp short loc_42e2b7
loc_42e2b3:
test byte ptr [ecx + 0Bh], 7
loc_42e2b7:
jne short loc_42e2bb
mov bl, 1
loc_42e2bb:
mov ax, word ptr [esp + 018h]
cmp ax, word ptr [esi + 0394h]
jne short loc_42e2d7
mov cx, word ptr [esp + 01Ah]
cmp cx, word ptr [esi + 0396h]
je short loc_42e321
loc_42e2d7:
test bl, bl
jne short loc_42e321
mov eax, dword ptr [esp + 02Ch]
movzx edx, ax
mov ecx, dword ptr [edx*4 + unk_96f854]
mov dword ptr [esp + 02Ch], eax
shr eax, 010h
imul eax, eax, 01Ch
test byte ptr [ecx + eax*1 + 018h], 020h
je near ptr loc_42e463
movzx eax, word ptr [esp + 01Ah]
movzx edx, word ptr [esp + 018h]
imul eax, eax, 01Ch
mov ecx, dword ptr [edx*4 + unk_96f854]
test byte ptr [ecx + eax*1 + 018h], 020h
jne near ptr loc_42e463
mov ebp, dword ptr [esp + 024h]
loc_42e321:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 020h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 014h], eax
jl near ptr loc_42e1e6
loc_42e336:
mov eax, dword ptr [esp + 020h]
xor ecx, ecx
test eax, eax
mov dword ptr [esp + 014h], ecx
jle near ptr loc_42e44d
jmp short loc_42e350
loc_42e34a:
mov ecx, dword ptr [esp + 014h]
mov edi, edi
loc_42e350:
mov al, byte ptr ds:[unk_969070]
test al, al
je short loc_42e36b
mov edx, dword ptr ds:[unk_969074]
lea eax, [edx + ecx*1]
cdq
idiv dword ptr ds:[unk_969078]
jmp short loc_42e37e
loc_42e36b:
mov ebx, dword ptr ds:[unk_969078]
mov eax, ebx
sub eax, ecx
add eax, dword ptr ds:[unk_969074]
cdq
idiv ebx
loc_42e37e:
mov eax, dword ptr [edi + unk_96f854]
movsx ecx, word ptr [eax + ebp*1 + 010h]
mov eax, dword ptr [edi + unk_96fa94]
add ecx, edx
mov eax, dword ptr [eax + ecx*4]
movzx ecx, ax
mov dword ptr [esi + 0394h], eax
mov eax, dword ptr [ecx*4 + unk_96f854]
test eax, eax
je near ptr loc_42e438
mov eax, dword ptr [edi + unk_96f854]
movsx ecx, word ptr [eax + ebp*1 + 010h]
add ecx, edx
mov edx, dword ptr [edi + unk_96fdf4]
mov ax, word ptr [edx + ecx*2]
movzx ecx, ax
mov word ptr [esp + 058h], ax
mov eax, ecx
shr eax, 0Ah
shl eax, 2
mov edx, dword ptr [eax + unk_96f854]
xor bl, bl
test edx, edx
je short loc_42e438
mov eax, dword ptr [eax + unk_96f974]
mov dx, word ptr [esp + 01Ch]
and ecx, 03FFh
imul ecx, ecx, 0Eh
add ecx, eax
cmp word ptr [ecx + 4], dx
jne short loc_42e40c
mov ax, word ptr [esp + 01Eh]
cmp word ptr [ecx + 6], ax
jne short loc_42e40c
test byte ptr [ecx + 0Bh], 038h
jmp short loc_42e410
loc_42e40c:
test byte ptr [ecx + 0Bh], 7
loc_42e410:
jne short loc_42e414
mov bl, 1
loc_42e414:
mov cx, word ptr [esp + 018h]
cmp cx, word ptr [esi + 0394h]
jne short loc_42e430
mov dx, word ptr [esp + 01Ah]
cmp dx, word ptr [esi + 0396h]
je short loc_42e438
loc_42e430:
test bl, bl
je short loc_42e463
mov ebp, dword ptr [esp + 024h]
loc_42e438:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 020h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 014h], eax
jl near ptr loc_42e34a
loc_42e44d:
mov eax, dword ptr [esp + 018h]
mov cx, word ptr [esi + 03A6h]
mov dword ptr [esi + 0394h], eax
mov word ptr [esp + 058h], cx
loc_42e463:
mov bp, word ptr [esp + 058h]
loc_42e468:
mov dx, word ptr [esp + 018h]
cmp dx, word ptr [esi + 0394h]
jne short loc_42e4c3
mov ax, word ptr [esp + 01Ah]
cmp ax, word ptr [esi + 0396h]
jne short loc_42e4c3
mov al, byte ptr [esi + 036h]
mov cl, al
and cl, 0F8h
cmp cl, 018h
je short loc_42e4c3
and al, 7
or al, 018h
mov byte ptr [esi + 036h], al
mov byte ptr [esi + 03BBh], 0
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, 07D0h
mov dword ptr [esi + 03ACh], edx
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 03B0h], eax
mov byte ptr [esi + 0B8h], 0
loc_42e4c3:
mov eax, dword ptr [esi + 0394h]
mov edx, eax
shr edx, 010h
imul edx, edx, 01Ch
movzx ecx, ax
mov dword ptr [esp + 058h], eax
mov eax, dword ptr [ecx*4 + unk_96f854]
movzx eax, byte ptr [eax + edx*1 + 01Ah]
shr eax, 4
dec eax
je short loc_42e55f
dec eax
je short loc_42e52d
sub eax, 8
jne near ptr loc_42e5a3
mov dl, byte ptr [esi + 036h]
mov byte ptr [esi + 03BBh], 1
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, 02710h
and dl, 0F8h
cmp dl, 010h
mov dword ptr [esi + 03BCh], ecx
jne near ptr loc_42e5a3
push 0
lea ecx, [esi + 0390h]
call near ptr sub_41b980
jmp short loc_42e5a3
loc_42e52d:
mov al, byte ptr [esi + 036h]
and al, 7
or al, 018h
mov byte ptr [esi + 036h], al
mov byte ptr [esi + 03BBh], 0
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, 07D0h
mov dword ptr [esi + 03ACh], ecx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov byte ptr [esi + 03BAh], 02Dh
jmp short loc_42e58f
loc_42e55f:
mov al, byte ptr [esi + 036h]
and al, 7
or al, 018h
mov byte ptr [esi + 036h], al
mov byte ptr [esi + 03BBh], 0
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, 07D0h
mov dword ptr [esi + 03ACh], ecx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov byte ptr [esi + 03BAh], 02Eh
loc_42e58f:
mov dword ptr [esi + 03B0h], edx
mov byte ptr [esi + 0B8h], 0
mov byte ptr [esi + 03B9h], 0
loc_42e5a3:
mov eax, dword ptr [esi + 0390h]
lea ecx, [esi + 0390h]
mov dword ptr [esp + 058h], eax
mov edx, dword ptr [esp + 058h]
shr edx, 010h
imul edx, edx, 01Ch
movzx eax, ax
mov eax, dword ptr [eax*4 + unk_96f854]
mov dl, byte ptr [eax + edx*1 + 01Ah]
and dl, 0F0h
cmp dl, 090h
jne short loc_42e605
cmp byte ptr [esi + 04A4h], 2
je short loc_42e605
mov dl, byte ptr [esi + 036h]
mov byte ptr [esi + 03BBh], 1
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 01194h
and dl, 0F8h
cmp dl, 010h
mov dword ptr [esi + 03BCh], eax
jne short loc_42e605
push 0
call near ptr sub_41b980
loc_42e605:
mov cx, word ptr [esi + 03A4h]
mov eax, dword ptr [esi + 03A0h]
mov dx, word ptr [esi + 03A6h]
mov edi, dword ptr [esi + 039Ch]
add edi, eax
mov al, byte ptr [esi + 03B5h]
mov word ptr [esi + 03A8h], cx
mov cl, byte ptr [esi + 03B6h]
mov word ptr [esi + 03A4h], dx
mov dl, byte ptr [esi + 03B8h]
mov byte ptr [esi + 03B5h], cl
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esi + 039Ch], edi
mov byte ptr [esi + 03B4h], al
mov byte ptr [esi + 03B7h], dl
mov word ptr [esi + 03A6h], bp
mov ax, word ptr [esi + 0394h]
cmp cx, ax
jb short loc_42e680
jne short loc_42e6bb
mov ax, word ptr [esp + 01Eh]
cmp ax, word ptr [esi + 0396h]
jae short loc_42e6bb
loc_42e680:
movzx eax, bp
mov ecx, eax
shr ecx, 0Ah
shl ecx, 2
mov byte ptr [esi + 03B6h], 0FFh
mov edx, dword ptr [ecx + unk_96f854]
test edx, edx
je short loc_42e6f3
mov edi, dword ptr [ecx + unk_96f974]
mov edx, eax
and edx, 03FFh
imul edx, edx, 0Eh
xor ebx, ebx
mov bl, byte ptr [edx + edi*1 + 0Bh]
shr ebx, 3
and ebx, 7
jmp short loc_42e6f8
loc_42e6bb:
movzx eax, bp
mov ecx, eax
shr ecx, 0Ah
shl ecx, 2
mov byte ptr [esi + 03B6h], 1
mov edx, dword ptr [ecx + unk_96f854]
test edx, edx
je short loc_42e6f3
mov edi, dword ptr [ecx + unk_96f974]
mov edx, eax
and edx, 03FFh
imul edx, edx, 0Eh
xor ebx, ebx
mov bl, byte ptr [edx + edi*1 + 0Bh]
and ebx, 7
jmp short loc_42e6f8
loc_42e6f3:
mov ebx, 1
loc_42e6f8:
mov di, word ptr [esi + 03A4h]
movsx ebp, byte ptr [esi + 03B5h]
movzx edx, di
mov dword ptr [esp + 058h], ebp
mov ebp, edx
fild dword ptr [esp + 058h]
and edx, 03FFh
imul edx, edx, 0Eh
shr ebp, 0Ah
mov ebp, dword ptr [ebp*4 + unk_96f974]
movsx edx, byte ptr [edx + ebp*1 + 8]
mov dword ptr [esp + 058h], edx
movzx edx, di
fild dword ptr [esp + 058h]
mov edi, edx
fmul dword ptr ds:[unk_858c58]
mov ecx, dword ptr [ecx + unk_96f974]
and edx, 03FFh
imul edx, edx, 0Eh
shr edi, 0Ah
mov edi, dword ptr [edi*4 + unk_96f974]
movsx edx, byte ptr [edi + edx*1 + 9]
mov dword ptr [esp + 058h], edx
fmul st(0), st(1)
movsx edx, byte ptr [esi + 03B6h]
and eax, 03FFh
fstp dword ptr [esp + 020h]
imul eax, eax, 0Eh
fild dword ptr [esp + 058h]
fmul dword ptr ds:[unk_858c58]
add eax, ecx
test ebx, ebx
fmul st(0), st(1)
movsx ecx, byte ptr [eax + 8]
fstp dword ptr [esp + 01Ch]
mov dword ptr [esp + 058h], edx
movsx edx, byte ptr [eax + 9]
fstp st(0)
fild dword ptr [esp + 058h]
mov dword ptr [esp + 058h], ecx
fild dword ptr [esp + 058h]
mov dword ptr [esp + 058h], edx
fmul dword ptr ds:[unk_858c58]
fmul st(0), st(1)
fstp dword ptr [esp + 028h]
fild dword ptr [esp + 058h]
fmul dword ptr ds:[unk_858c58]
fmul st(0), st(1)
fstp dword ptr [esp + 024h]
fstp st(0)
jl near ptr loc_42e9b8
mov eax, dword ptr [esi + 0394h]
mov edx, eax
shr edx, 010h
imul edx, edx, 01Ch
movzx ecx, ax
mov ecx, dword ptr [ecx*4 + unk_96f854]
movsx edx, word ptr [ecx + edx*1 + 8]
mov ecx, dword ptr [esi + 0390h]
mov edi, ecx
shr edi, 010h
imul edi, edi, 01Ch
mov dword ptr [esp + 058h], eax
mov dword ptr [esp + 058h], edx
movzx edx, cx
fild dword ptr [esp + 058h]
mov edx, dword ptr [edx*4 + unk_96f854]
movsx edx, word ptr [edx + edi*1 + 8]
fmul dword ptr ds:[unk_858c48]
mov edi, eax
shr edi, 010h
imul edi, edi, 01Ch
mov dword ptr [esp + 058h], ecx
mov dword ptr [esp + 058h], edx
movzx edx, ax
fild dword ptr [esp + 058h]
mov edx, dword ptr [edx*4 + unk_96f854]
movsx edx, word ptr [edx + edi*1 + 8]
fmul dword ptr ds:[unk_858c48]
mov edi, ecx
shr edi, 010h
imul edi, edi, 01Ch
mov dword ptr [esp + 058h], eax
mov dword ptr [esp + 058h], edx
movzx edx, cx
fild dword ptr [esp + 058h]
mov edx, dword ptr [edx*4 + unk_96f854]
movsx edx, word ptr [edx + edi*1 + 8]
fmul dword ptr ds:[unk_858c48]
mov edi, eax
shr edi, 010h
imul edi, edi, 01Ch
mov dword ptr [esp + 058h], ecx
mov dword ptr [esp + 058h], edx
movzx edx, ax
fild dword ptr [esp + 058h]
mov edx, dword ptr [edx*4 + unk_96f854]
movsx edx, word ptr [edx + edi*1 + 0Ah]
fmul dword ptr ds:[unk_858c48]
mov edi, ecx
shr edi, 010h
imul edi, edi, 01Ch
mov dword ptr [esp + 058h], eax
mov dword ptr [esp + 058h], edx
movzx edx, cx
fild dword ptr [esp + 058h]
mov edx, dword ptr [edx*4 + unk_96f854]
fmul dword ptr ds:[unk_858c48]
movsx edx, word ptr [edx + edi*1 + 0Ah]
mov dword ptr [esp + 058h], ecx
mov dword ptr [esp + 058h], edx
fild dword ptr [esp + 058h]
mov dword ptr [esp + 058h], eax
mov edx, dword ptr [esp + 058h]
shr edx, 010h
fmul dword ptr ds:[unk_858c48]
imul edx, edx, 01Ch
movzx eax, ax
mov eax, dword ptr [eax*4 + unk_96f854]
movsx edx, word ptr [eax + edx*1 + 0Ah]
fstp dword ptr [esp + 04Ch]
mov dword ptr [esp + 058h], edx
fild dword ptr [esp + 058h]
fmul dword ptr ds:[unk_858c48]
movzx eax, cx
mov edx, dword ptr [eax*4 + unk_96f854]
mov dword ptr [esp + 058h], ecx
shr ecx, 010h
imul ecx, ecx, 01Ch
movsx eax, word ptr [edx + ecx*1 + 0Ah]
mov dword ptr [esp + 058h], eax
fstp dword ptr [esp + 040h]
fild dword ptr [esp + 058h]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 034h]
fxch st(2)
fsub st(0), st(1)
fxch st(4)
fsub st(0), st(3)
fmulp st(4), st(0)
fld dword ptr [esp + 040h]
fsub dword ptr [esp + 034h]
fxch st(2)
fsub dword ptr [esp + 04Ch]
fmulp st(2), st(0)
fxch st(1)
faddp st(3), st(0)
fxch st(2)
fcomp dword ptr ds:[unk_858fb4]
fnstsw ax
fstp st(1)
test ah, 041h
fstp st(0)
jne short loc_42e991
dec byte ptr [esi + 03E0h]
jne short loc_42e991
call near ptr _rand
and al, 3
add al, 4
mov byte ptr [esi + 03E0h], al
call near ptr _rand
cmp eax, 03FFFh
mov al, byte ptr [esi + 03B8h]
jge short loc_42e989
inc al
jmp short loc_42e98b
loc_42e989:
dec al
loc_42e98b:
mov byte ptr [esi + 03B8h], al
loc_42e991:
movsx eax, byte ptr [esi + 03B8h]
lea ecx, [ebx - 1]
cmp eax, ecx
jl short loc_42e9a1
mov eax, ecx
loc_42e9a1:
test al, al
mov byte ptr [esi + 03B8h], al
jle short loc_42e9b0
movsx eax, al
jmp short loc_42e9b2
loc_42e9b0:
xor eax, eax
loc_42e9b2:
mov byte ptr [esi + 03B8h], al
loc_42e9b8:
mov al, byte ptr [esi + 03DBh]
test al, 8
je short loc_42e9cb
mov byte ptr [esi + 03B8h], 0
jmp short loc_42e9e2
loc_42e9cb:
test al, 010h
je short loc_42e9e2
xor eax, eax
lea ecx, [ebx - 1]
test ecx, ecx
setl al
dec eax
and eax, ecx
mov byte ptr [esi + 03B8h], al
loc_42e9e2:
mov cl, byte ptr [esi + 036h]
and cl, 0F8h
cmp cl, 010h
jne near ptr loc_42ec7f
movzx ecx, word ptr [esi + 03A4h]
mov edx, ecx
and ecx, 03FFh
imul ecx, ecx, 0Eh
shr edx, 0Ah
add ecx, dword ptr [edx*4 + unk_96f974]
call near ptr sub_44db00
movzx ecx, word ptr [esi + 03A6h]
movsx eax, byte ptr [esi + 03B7h]
mov edx, ecx
mov dword ptr [esp + 058h], eax
and ecx, 03FFh
fiadd dword ptr [esp + 058h]
imul ecx, ecx, 0Eh
shr edx, 0Ah
fmul dword ptr ds:[unk_858c50]
mov eax, dword ptr [edx*4 + unk_96f974]
add ecx, eax
fstp dword ptr [esp + 058h]
call near ptr sub_44db00
movsx eax, byte ptr [esi + 03B8h]
mov cx, word ptr [esi + 03A6h]
mov dword ptr [esp + 02Ch], eax
movzx eax, cx
fiadd dword ptr [esp + 02Ch]
mov edx, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr edx, 0Ah
mov edx, dword ptr [edx*4 + unk_96f974]
movsx eax, word ptr [edx + eax*1 + 2]
mov dword ptr [esp + 02Ch], eax
mov di, word ptr [esi + 03A4h]
movzx eax, cx
mov edx, eax
and eax, 03FFh
imul eax, eax, 0Eh
shr edx, 0Ah
mov edx, dword ptr [edx*4 + unk_96f974]
movsx eax, word ptr [edx + eax*1]
mov dword ptr [esp + 038h], 0
fmul dword ptr ds:[unk_858c50]
fild dword ptr [esp + 02Ch]
mov dword ptr [esp + 02Ch], eax
movzx eax, di
mov edx, eax
fmul dword ptr ds:[unk_858c48]
and eax, 03FFh
fld st(1)
imul eax, eax, 0Eh
fmul dword ptr [esp + 028h]
fsubp st(1), st(0)
fild dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858c48]
fxch st(2)
fmul dword ptr [esp + 024h]
shr edx, 0Ah
mov edx, dword ptr [edx*4 + unk_96f974]
faddp st(2), st(0)
fxch st(1)
fstp dword ptr [esp + 030h]
fstp dword ptr [esp + 034h]
movsx eax, word ptr [edx + eax*1 + 2]
mov dword ptr [esp + 02Ch], eax
movzx eax, di
fild dword ptr [esp + 02Ch]
mov edx, eax
fmul dword ptr ds:[unk_858c48]
shr edx, 0Ah
fld dword ptr [esp + 058h]
mov edx, dword ptr [edx*4 + unk_96f974]
fmul dword ptr [esp + 020h]
and eax, 03FFh
imul eax, eax, 0Eh
fsubp st(1), st(0)
movsx eax, word ptr [edx + eax*1]
movsx edx, byte ptr [esi + 03B6h]
movsx ebx, byte ptr [esi + 03B5h]
mov dword ptr [esp + 02Ch], eax
movzx eax, cx
fild dword ptr [esp + 02Ch]
movzx ecx, cx
fmul dword ptr ds:[unk_858c48]
fld dword ptr [esp + 058h]
fmul dword ptr [esp + 01Ch]
mov dword ptr [esp + 058h], edx
mov dword ptr [esp + 044h], 0
faddp st(1), st(0)
movzx edx, di
sub esp, 010h
fstp dword ptr [esp + 04Ch]
movzx edi, di
fstp dword ptr [esp + 050h]
fild dword ptr [esp + 068h]
mov dword ptr [esp + 068h], ebx
mov ebx, eax
fild dword ptr [esp + 068h]
and eax, 03FFh
imul eax, eax, 0Eh
shr ebx, 0Ah
mov ebx, dword ptr [ebx*4 + unk_96f974]
movsx eax, byte ptr [ebx + eax*1 + 9]
mov dword ptr [esp + 068h], eax
mov eax, ecx
fild dword ptr [esp + 068h]
and ecx, 03FFh
imul ecx, ecx, 0Eh
fmul dword ptr ds:[unk_858c58]
shr eax, 0Ah
mov eax, dword ptr [eax*4 + unk_96f974]
movsx ecx, byte ptr [eax + ecx*1 + 8]
mov eax, edx
and edx, 03FFh
fmul st(0), st(2)
mov dword ptr [esp + 068h], ecx
imul edx, edx, 0Eh
fstp dword ptr [esp + 0Ch]
fild dword ptr [esp + 068h]
fmul dword ptr ds:[unk_858c58]
shr eax, 0Ah
mov ecx, dword ptr [eax*4 + unk_96f974]
movsx edx, byte ptr [ecx + edx*1 + 9]
mov eax, edi
fmul st(0), st(2)
mov dword ptr [esp + 068h], edx
and edi, 03FFh
imul edi, edi, 0Eh
fstp dword ptr [esp + 8]
fild dword ptr [esp + 068h]
fmul dword ptr ds:[unk_858c58]
shr eax, 0Ah
mov ecx, dword ptr [eax*4 + unk_96f974]
movsx edx, byte ptr [ecx + edi*1 + 8]
mov dword ptr [esp + 068h], edx
fmul st(0), st(1)
lea eax, [esp + 040h]
lea ecx, [esp + 04Ch]
fstp dword ptr [esp + 4]
fild dword ptr [esp + 068h]
fmul dword ptr ds:[unk_858c58]
fmul st(0), st(1)
fstp dword ptr [esp]
push eax
push ecx
fstp st(0)
fstp st(0)
call near ptr sub_43c710
fld dword ptr ds:[unk_858c4c]
add esp, 018h
fdiv dword ptr [esi + 03C8h]
fmulp st(1), st(0)
call near ptr __ftol2
cmp eax, 0Ah
mov dword ptr [esi + 03A0h], eax
jg short loc_42ec79
mov eax, 0Ah
loc_42ec79:
mov dword ptr [esi + 03A0h], eax
loc_42ec7f:
pop edi
pop ebp
pop ebx
loc_42ec82:
pop esi
add esp, 044h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
