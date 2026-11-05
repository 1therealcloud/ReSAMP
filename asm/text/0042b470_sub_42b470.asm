.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CCollision10DistToLineEPK7CVectorS2_S2_:near
extern _srand:near
extern unk_858c48:byte
extern unk_96f854:byte
extern unk_96fa94:byte
extern unk_96fdf4:byte
public sub_42b470
public loc_42b490
public loc_42b4c0
public loc_42b4e7
public loc_42b4ee
public loc_42b544
public loc_42b54d
public loc_42b554
public loc_42b598
public loc_42b5c5
public loc_42b614
public loc_42b6d2
public loc_42b6d5
public loc_42b6fb
public loc_42b6fd
public loc_42b731
public loc_42b733
public loc_42b75c
public loc_42b7b6
public loc_42b7c2
.text segment byte public use32 'CODE'
sub_42b470:
sub esp, 01Ch
push esi
mov esi, dword ptr [esp + 024h]
mov ax, word ptr [esi + 045Eh]
test ax, ax
je short loc_42b490
movzx eax, ax
push eax
call near ptr _srand
add esp, 4
loc_42b490:
mov ecx, dword ptr [esi + 0390h]
push ebx
push ebp
push edi
mov edi, ecx
shr edi, 010h
imul edi, edi, 01Ch
mov eax, ecx
mov dword ptr [esp + 030h], eax
movzx eax, ax
mov eax, dword ptr [eax*4 + unk_96f854]
movsx ebx, word ptr [eax + edi*1 + 010h]
movzx eax, cx
xor edx, edx
shl eax, 2
mov edi, edi
loc_42b4c0:
mov edi, dword ptr [eax + unk_96fa94]
movsx ebp, dx
add ebp, ebx
lea edi, [edi + ebp*4]
mov bp, word ptr [esi + 0394h]
cmp word ptr [edi], bp
jne short loc_42b4e7
mov di, word ptr [edi + 2]
cmp di, word ptr [esi + 0396h]
je short loc_42b4ee
loc_42b4e7:
inc edx
cmp dx, 0Ch
jl short loc_42b4c0
loc_42b4ee:
mov ebx, ecx
shr ebx, 010h
imul ebx, ebx, 01Ch
movzx edi, cx
mov edi, dword ptr [edi*4 + unk_96f854]
movsx edi, word ptr [edi + ebx*1 + 010h]
movsx edx, dx
add edi, edx
mov edx, dword ptr [eax + unk_96fdf4]
mov dx, word ptr [edx + edi*2]
mov word ptr [esi + 03A6h], dx
mov dx, word ptr [esi + 0390h]
mov di, word ptr [esi + 0394h]
cmp dx, di
mov dword ptr [esp + 030h], ecx
jb short loc_42b544
jne short loc_42b54d
mov dx, word ptr [esi + 0392h]
cmp dx, word ptr [esi + 0396h]
jae short loc_42b54d
loc_42b544:
mov byte ptr [esi + 03B6h], 0FFh
jmp short loc_42b554
loc_42b54d:
mov byte ptr [esi + 03B6h], 1
loc_42b554:
mov edi, ecx
shr edi, 010h
imul edi, edi, 01Ch
movzx edx, cx
mov edx, dword ptr [edx*4 + unk_96f854]
mov dl, byte ptr [edx + edi*1 + 018h]
and dl, 0Fh
cmp dl, 1
mov dword ptr [esp + 030h], ecx
mov dword ptr [esp + 030h], ecx
jne short loc_42b598
mov edi, ecx
shr edi, 010h
xor ebp, ebp
imul edi, edi, 01Ch
movzx edx, cx
mov edx, dword ptr [edx*4 + unk_96f854]
movsx edx, word ptr [edx + edi*1 + 010h]
jmp near ptr loc_42b75c
loc_42b598:
movzx eax, cx
mov ecx, dword ptr [esp + 030h]
mov edx, dword ptr [eax*4 + unk_96f854]
shr ecx, 010h
imul ecx, ecx, 01Ch
mov al, byte ptr [edx + ecx*1 + 018h]
or ebp, 0FFFFFFFFh
xor edi, edi
test al, 0Fh
mov dword ptr [esp + 010h], 0497423FEh
jbe near ptr loc_42b731
loc_42b5c5:
mov eax, dword ptr [esi + 0390h]
mov edx, eax
shr edx, 010h
imul edx, edx, 01Ch
movzx ecx, ax
mov ecx, dword ptr [ecx*4 + unk_96f854]
movsx edx, word ptr [ecx + edx*1 + 010h]
movzx ecx, ax
mov ecx, dword ptr [ecx*4 + unk_96fa94]
add edx, edi
mov ecx, dword ptr [ecx + edx*4]
cmp cx, word ptr [esi + 0394h]
mov dword ptr [esp + 030h], eax
mov dword ptr [esp + 030h], ecx
mov dx, word ptr [esp + 032h]
jne short loc_42b614
cmp dx, word ptr [esi + 0396h]
je near ptr loc_42b6fd
loc_42b614:
movzx ecx, cx
mov ecx, dword ptr [ecx*4 + unk_96f854]
test ecx, ecx
je near ptr loc_42b6fd
mov dword ptr [esp + 030h], eax
movzx ebx, ax
shr eax, 010h
imul eax, eax, 01Ch
add eax, dword ptr [ebx*4 + unk_96f854]
movsx ebx, word ptr [eax + 0Ch]
mov dword ptr [esp + 030h], ebx
movsx ebx, word ptr [eax + 0Ah]
fild dword ptr [esp + 030h]
movsx eax, word ptr [eax + 8]
fmul dword ptr ds:[unk_858c48]
mov dword ptr [esp + 030h], ebx
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], eax
movzx eax, dx
fmul dword ptr ds:[unk_858c48]
imul eax, eax, 01Ch
fild dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858c48]
add eax, ecx
fstp dword ptr [esp + 020h]
fstp dword ptr [esp + 024h]
fstp dword ptr [esp + 028h]
movsx ecx, word ptr [eax + 0Ch]
movsx edx, word ptr [eax + 0Ah]
movsx eax, word ptr [eax + 8]
mov dword ptr [esp + 030h], ecx
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], edx
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [esi + 014h]
test eax, eax
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 014h]
fstp dword ptr [esp + 018h]
fstp dword ptr [esp + 01Ch]
je short loc_42b6d2
add eax, 030h
jmp short loc_42b6d5
loc_42b6d2:
lea eax, [esi + 4]
loc_42b6d5:
push eax
lea ecx, [esp + 018h]
push ecx
lea edx, [esp + 028h]
push edx
call near ptr _ZN10CCollision10DistToLineEPK7CVectorS2_S2_
fcom dword ptr [esp + 01Ch]
add esp, 0Ch
fnstsw ax
test ah, 5
jp short loc_42b6fb
fstp dword ptr [esp + 010h]
mov ebp, edi
jmp short loc_42b6fd
loc_42b6fb:
fstp st(0)
loc_42b6fd:
mov eax, dword ptr [esi + 0390h]
mov dword ptr [esp + 030h], eax
mov ecx, dword ptr [esp + 030h]
shr ecx, 010h
imul ecx, ecx, 01Ch
movzx eax, ax
mov edx, dword ptr [eax*4 + unk_96f854]
xor eax, eax
mov al, byte ptr [edx + ecx*1 + 018h]
inc edi
and eax, 0Fh
cmp edi, eax
jl near ptr loc_42b5c5
test ebp, ebp
jge short loc_42b733
loc_42b731:
xor ebp, ebp
loc_42b733:
mov ecx, dword ptr [esi + 0390h]
mov edi, ecx
shr edi, 010h
imul edi, edi, 01Ch
movzx edx, cx
mov edx, dword ptr [edx*4 + unk_96f854]
movsx edx, word ptr [edx + edi*1 + 010h]
movzx eax, cx
shl eax, 2
mov dword ptr [esp + 030h], ecx
add edx, ebp
loc_42b75c:
mov edi, dword ptr [eax + unk_96fdf4]
mov dx, word ptr [edi + edx*2]
mov word ptr [esi + 03A4h], dx
mov eax, dword ptr [eax + unk_96fa94]
mov dword ptr [esp + 030h], ecx
mov edx, dword ptr [esp + 030h]
shr edx, 010h
imul edx, edx, 01Ch
movzx ecx, cx
mov ecx, dword ptr [ecx*4 + unk_96f854]
movsx edx, word ptr [ecx + edx*1 + 010h]
mov cx, word ptr [esi + 0390h]
add edx, ebp
lea edx, [eax + edx*4]
mov ax, word ptr [edx]
cmp ax, cx
pop edi
pop ebp
pop ebx
jb short loc_42b7b6
jne short loc_42b7c2
mov cx, word ptr [edx + 2]
cmp cx, word ptr [esi + 0392h]
jae short loc_42b7c2
loc_42b7b6:
mov byte ptr [esi + 03B5h], 0FFh
pop esi
add esp, 01Ch
ret
loc_42b7c2:
mov byte ptr [esi + 03B5h], 1
pop esi
add esp, 01Ch
ret
db 090h,090h
.text ends
end
