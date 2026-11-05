.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ImageResampleGetSpan:near
extern fOne:byte
extern sniperZoomValue:byte
extern unk_858b8c:byte
extern unk_859d5c:byte
extern unk_885050:byte
public _RwImageResample
public loc_80c6ac
public loc_80c6fc
public loc_80c704
public loc_80c761
public loc_80c7c0
public loc_80c81e
public loc_80c8a0
public loc_80c9f8
public loc_80ca0b
.text segment byte public use32 'CODE'
_RwImageResample:
sub esp, 070h
mov eax, dword ptr [esp + 078h]
mov ecx, dword ptr [esp + 074h]
push ebx
push ebp
mov edx, dword ptr [ecx + 4]
push esi
mov esi, dword ptr [eax + 4]
mov dword ptr [esp + 038h], edx
mov dword ptr [esp + 040h], esi
mov esi, dword ptr [eax + 8]
fild dword ptr [esp + 040h]
mov eax, dword ptr [eax]
mov ebx, dword ptr [ecx + 8]
push edi
mov edi, dword ptr [ecx]
fidiv dword ptr [esp + 03Ch]
and eax, 2
mov dword ptr [esp + 040h], ebx
or edi, eax
mov dword ptr [esp + 038h], esi
mov dword ptr [ecx], edi
fmul dword ptr ds:[unk_885050]
fstp dword ptr [esp + 044h]
fnstcw word ptr [esp + 012h]
fld dword ptr [esp + 044h]
mov ax, word ptr [esp + 012h]
or ah, 0Ch
mov word ptr [esp + 010h], ax
fldcw word ptr [esp + 010h]
fistp dword ptr [esp + 030h]
fldcw word ptr [esp + 012h]
fild dword ptr [esp + 038h]
fidiv dword ptr [esp + 040h]
fmul dword ptr ds:[unk_885050]
fstp dword ptr [esp + 044h]
fnstcw word ptr [esp + 010h]
fld dword ptr [esp + 044h]
mov ax, word ptr [esp + 010h]
or ah, 0Ch
mov word ptr [esp + 012h], ax
fldcw word ptr [esp + 012h]
fistp dword ptr [esp + 028h]
fldcw word ptr [esp + 010h]
xor ebp, ebp
xor eax, eax
test ebx, ebx
mov dword ptr [esp + 044h], eax
jle near ptr loc_80ca0b
loc_80c6ac:
mov esi, dword ptr [ecx + 010h]
mov edi, dword ptr [ecx + 014h]
imul esi, eax
add esi, edi
xor edi, edi
test edx, edx
jle near ptr loc_80c9f8
mov ecx, dword ptr [esp + 028h]
lea eax, [ecx + ebp*1 - 1]
mov ecx, ebp
mov ebx, eax
sub ebx, ebp
mov dword ptr [esp + 038h], ebx
fild dword ptr [esp + 038h]
sar ecx, 010h
sar eax, 010h
fmul dword ptr ds:[unk_859d5c]
add esi, 2
mov dword ptr [esp + 048h], ecx
mov dword ptr [esp + 024h], eax
mov dword ptr [esp + 034h], esi
mov dword ptr [esp + 038h], edx
fstp dword ptr [esp + 02Ch]
jmp short loc_80c704
loc_80c6fc:
mov ecx, dword ptr [esp + 048h]
mov eax, dword ptr [esp + 024h]
loc_80c704:
mov edx, dword ptr [esp + 030h]
cmp ecx, eax
mov ecx, dword ptr [esp + 088h]
lea eax, [esp + 060h]
lea ebx, [edx + edi*1 - 1]
mov edx, dword ptr [esp + 02Ch]
push eax
push ebp
push ebx
push edi
mov dword ptr [esp + 05Ch], edx
push ecx
jne short loc_80c761
call near ptr _ImageResampleGetSpan
mov edx, dword ptr [esp + 040h]
add esp, 014h
mov dword ptr [esp + 020h], edx
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 060h]
fld dword ptr [esp + 064h]
fmul dword ptr [esp + 020h]
fld dword ptr [esp + 068h]
fmul dword ptr [esp + 020h]
fstp dword ptr [esp + 068h]
fld dword ptr [esp + 06Ch]
fmul dword ptr [esp + 020h]
jmp near ptr loc_80c8a0
loc_80c761:
mov esi, ebp
and esi, 0FFFF0000h
add esi, 010000h
call near ptr _ImageResampleGetSpan
mov edx, esi
mov ecx, dword ptr [esp + 038h]
sub edx, ebp
mov eax, esi
mov dword ptr [esp + 034h], edx
add esp, 014h
fild dword ptr [esp + 020h]
sar eax, 010h
cmp eax, ecx
fmul dword ptr ds:[unk_859d5c]
fld dword ptr [esp + 060h]
fmul st(0), st(1)
fstp dword ptr [esp + 060h]
fld dword ptr [esp + 064h]
fmul st(0), st(1)
fstp dword ptr [esp + 064h]
fld dword ptr [esp + 068h]
fmul st(0), st(1)
fstp dword ptr [esp + 068h]
fld dword ptr [esp + 06Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 06Ch]
fstp st(0)
je short loc_80c81e
loc_80c7c0:
mov edx, dword ptr [esp + 088h]
lea ecx, [esp + 070h]
push ecx
push esi
push ebx
push edi
push edx
call near ptr _ImageResampleGetSpan
fld dword ptr [esp + 084h]
fadd dword ptr [esp + 074h]
mov ecx, dword ptr [esp + 038h]
add esi, 010000h
mov eax, esi
add esp, 014h
fstp dword ptr [esp + 060h]
fld dword ptr [esp + 064h]
fadd dword ptr [esp + 074h]
sar eax, 010h
cmp eax, ecx
fstp dword ptr [esp + 064h]
fld dword ptr [esp + 068h]
fadd dword ptr [esp + 078h]
fstp dword ptr [esp + 068h]
fld dword ptr [esp + 06Ch]
fadd dword ptr [esp + 07Ch]
fstp dword ptr [esp + 06Ch]
jne short loc_80c7c0
loc_80c81e:
mov edx, dword ptr [esp + 088h]
lea ecx, [esp + 070h]
push ecx
push esi
push ebx
push edi
push edx
call near ptr _ImageResampleGetSpan
mov eax, dword ptr [esp + 03Ch]
add esp, 014h
lea eax, [eax + ebp*1 - 1]
sub eax, esi
mov esi, dword ptr [esp + 034h]
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
fmul dword ptr ds:[unk_859d5c]
fld dword ptr [esp + 070h]
fmul st(0), st(1)
fstp dword ptr [esp + 070h]
fld dword ptr [esp + 074h]
fmul st(0), st(1)
fstp dword ptr [esp + 074h]
fld dword ptr [esp + 078h]
fmul st(0), st(1)
fstp dword ptr [esp + 078h]
fld dword ptr [esp + 07Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 07Ch]
fstp st(0)
fld dword ptr [esp + 070h]
fadd dword ptr [esp + 060h]
fld dword ptr [esp + 064h]
fadd dword ptr [esp + 074h]
fld dword ptr [esp + 068h]
fadd dword ptr [esp + 078h]
fstp dword ptr [esp + 068h]
fld dword ptr [esp + 06Ch]
fadd dword ptr [esp + 07Ch]
loc_80c8a0:
fstp dword ptr [esp + 06Ch]
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 04Ch]
fst dword ptr [esp + 020h]
fmul st(0), st(2)
fstp dword ptr [esp + 060h]
fmul dword ptr [esp + 020h]
fstp dword ptr [esp + 064h]
fstp st(0)
fld dword ptr [esp + 068h]
fmul dword ptr [esp + 020h]
fstp dword ptr [esp + 068h]
fld dword ptr [esp + 06Ch]
fmul dword ptr [esp + 020h]
fstp dword ptr [esp + 06Ch]
fld dword ptr [esp + 060h]
fmul dword ptr ds:[sniperZoomValue]
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 034h]
fnstcw word ptr [esp + 010h]
fld dword ptr [esp + 034h]
mov ax, word ptr [esp + 010h]
or ah, 0Ch
mov word ptr [esp + 012h], ax
fldcw word ptr [esp + 012h]
fistp dword ptr [esp + 050h]
fldcw word ptr [esp + 010h]
fld dword ptr [esp + 064h]
fmul dword ptr ds:[sniperZoomValue]
mov cl, byte ptr [esp + 050h]
mov byte ptr [esi - 2], cl
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 034h]
fnstcw word ptr [esp + 016h]
fld dword ptr [esp + 034h]
mov ax, word ptr [esp + 016h]
or ah, 0Ch
mov word ptr [esp + 014h], ax
fldcw word ptr [esp + 014h]
fistp dword ptr [esp + 054h]
fldcw word ptr [esp + 016h]
fld dword ptr [esp + 068h]
fmul dword ptr ds:[sniperZoomValue]
mov dl, byte ptr [esp + 054h]
mov byte ptr [esi - 1], dl
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 034h]
fnstcw word ptr [esp + 01Ah]
fld dword ptr [esp + 034h]
mov ax, word ptr [esp + 01Ah]
or ah, 0Ch
mov word ptr [esp + 018h], ax
fldcw word ptr [esp + 018h]
fistp dword ptr [esp + 058h]
fldcw word ptr [esp + 01Ah]
fld dword ptr [esp + 06Ch]
fmul dword ptr ds:[sniperZoomValue]
mov al, byte ptr [esp + 058h]
mov byte ptr [esi], al
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 034h]
fnstcw word ptr [esp + 01Eh]
fld dword ptr [esp + 034h]
mov ax, word ptr [esp + 01Eh]
or ah, 0Ch
mov word ptr [esp + 01Ch], ax
fldcw word ptr [esp + 01Ch]
fistp dword ptr [esp + 05Ch]
fldcw word ptr [esp + 01Eh]
mov cl, byte ptr [esp + 05Ch]
mov edx, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 038h]
mov byte ptr [esi + 1], cl
add edi, edx
add esi, 4
dec eax
mov dword ptr [esp + 034h], esi
mov dword ptr [esp + 038h], eax
jne near ptr loc_80c6fc
mov ecx, dword ptr [esp + 084h]
mov edx, dword ptr [esp + 03Ch]
mov ebx, dword ptr [esp + 040h]
mov eax, dword ptr [esp + 044h]
loc_80c9f8:
mov esi, dword ptr [esp + 028h]
add ebp, esi
inc eax
cmp eax, ebx
mov dword ptr [esp + 044h], eax
jl near ptr loc_80c6ac
loc_80ca0b:
pop edi
pop esi
pop ebp
mov eax, ecx
pop ebx
add esp, 070h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
