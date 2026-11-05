.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedIntelligence__TestForStealthKill:near
extern _pow:near
extern sub_7da080:near
extern unk_859060:byte
extern unk_859068:byte
extern unk_85a310:byte
extern unk_883248:byte
extern unk_883250:byte
public sub_7d61a0
public loc_7d61f6
public loc_7d6204
public loc_7d6211
public loc_7d621c
public loc_7d6233
public loc_7d624a
public loc_7d627e
public loc_7d6285
public loc_7d633f
public loc_7d635f
public loc_7d6387
public loc_7d63af
public loc_7d63b9
public loc_7d63c9
public loc_7d6401
public loc_7d6525
public loc_7d664d
public loc_7d6666
public loc_7d66a5
public loc_7d67a3
public loc_7d67d4
public loc_7d67e4
public loc_7d67e8
public loc_7d6842
public loc_7d6844
public loc_7d684d
public loc_7d6851
public loc_7d685a
public loc_7d685e
public loc_7d686b
public loc_7d68a0
public loc_7d68a7
public loc_7d6922
public loc_7d694a
public loc_7d6964
public loc_7d6bd0
public loc_7d6ca5
public loc_7d6cc8
public loc_7d6d06
public loc_7d6d55
public loc_7d6d7a
public loc_7d6e35
public loc_7d6e39
public loc_7d6e4c
public loc_7d6e60
.text segment byte public use32 'CODE'
sub_7d61a0:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 044h
push ebx
push esi
mov esi, dword ptr [ebp + 8]
xor ebx, ebx
push edi
mov ecx, dword ptr [esi + 070h]
mov bl, byte ptr [esi + 0126h]
test ch, 1
mov dword ptr [esp + 024h], ebx
db 0Fh,084h,0BEh,00h,00h,00h ; je 0x7d6285
test ch, 010h
db 0Fh,084h,0B5h,00h,00h,00h ; je 0x7d6285
test bl, 2
db 075h,075h ; jne 0x7d624a
xor eax, eax
mov al, byte ptr [esi + 0127h]
dec eax
cmp eax, 0Fh
db 0Fh,087h,09Eh,00h,00h,00h ; ja 0x7d6285
xor edx, edx
db 08Ah,090h ; mov dl, byte ptr [eax + 0x7d6e60]
dd offset loc_7d6e60
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x7d6e4c]
dd offset loc_7d6e4c
loc_7d61f6:
mov ax, word ptr [esi + 0140h]
imul ax, ax, 0FFh
jmp short loc_7d621c
loc_7d6204:
mov ax, word ptr [esi + 0140h]
imul ax, ax, 055h
jmp short loc_7d621c
loc_7d6211:
mov ax, word ptr [esi + 0140h]
imul ax, ax, 011h
loc_7d621c:
mov word ptr [esi + 0140h], ax
mov word ptr [esi + 013Ch], ax
mov word ptr [esi + 013Ah], ax
jmp short loc_7d627e
loc_7d6233:
mov ax, word ptr [esi + 0140h]
mov word ptr [esi + 013Ch], ax
mov word ptr [esi + 013Ah], ax
jmp short loc_7d627e
loc_7d624a:
cmp ebx, 3
jne short loc_7d6285
mov edx, dword ptr [esi + 0114h]
xor eax, eax
mov al, byte ptr [esi + 0138h]
lea eax, [eax + eax*2]
add eax, edx
movzx dx, byte ptr [eax]
mov word ptr [esi + 013Ah], dx
movzx dx, byte ptr [eax + 1]
mov word ptr [esi + 013Ch], dx
movzx ax, byte ptr [eax + 2]
loc_7d627e:
mov word ptr [esi + 013Eh], ax
loc_7d6285:
lea edx, [esi + 0138h]
lea eax, [esi + 0142h]
test ecx, offset CPedIntelligence__TestForStealthKill+512
mov edi, dword ptr [edx]
mov dword ptr [eax], edi
mov edi, dword ptr [edx + 4]
mov dword ptr [eax + 4], edi
mov dx, word ptr [edx + 8]
mov word ptr [eax + 8], dx
je near ptr loc_7d6d06
push esi
call near ptr sub_7da080
mov al, byte ptr [esi + 070h]
add esp, 4
test al, al
jns near ptr loc_7d6ca5
cmp ebx, 3
jne near ptr loc_7d68a7
mov eax, dword ptr [esi + 0114h]
mov dword ptr [esp + 040h], eax
xor eax, eax
mov ax, word ptr [esi + 0118h]
mov dword ptr [esp + 028h], eax
mov al, byte ptr [esi + 0130h]
cmp al, 2
jne short loc_7d633f
mov edx, dword ptr [esi + 0164h]
xor eax, eax
mov ax, word ptr [esi + 013Ah]
mov cl, byte ptr [edx + eax*1]
mov byte ptr [esp + 014h], cl
xor ecx, ecx
mov cx, word ptr [esi + 013Ch]
xor edi, edi
mov di, word ptr [esi + 013Eh]
mov bl, byte ptr [ecx + edx*1]
mov dl, byte ptr [edi + edx*1]
mov byte ptr [esp + 015h], bl
mov byte ptr [esp + 016h], dl
mov edx, dword ptr [esi + 016Ch]
mov al, byte ptr [edx + eax*1]
mov cl, byte ptr [edx + ecx*1]
mov dl, byte ptr [edx + edi*1]
mov byte ptr [esp + 018h], al
mov byte ptr [esp + 019h], cl
jmp near ptr loc_7d664d
loc_7d633f:
and eax, 0FFh
dec eax
je short loc_7d63af
dec eax
je short loc_7d6387
dec eax
je short loc_7d635f
mov dword ptr [esp + 048h], 0
mov dword ptr [esp + 04Ch], 03FF00000h
jmp short loc_7d63b9
loc_7d635f:
fld dword ptr [esi + 0134h]
fdivr qword ptr ds:[unk_85a310]
fstp qword ptr [esp + 048h]
fld dword ptr [esi + 0160h]
fmul dword ptr [esi + 0134h]
fdivr qword ptr ds:[unk_85a310]
fstp qword ptr [esp + 038h]
jmp short loc_7d63c9
loc_7d6387:
fld dword ptr [esi + 015Ch]
fdivr qword ptr ds:[unk_85a310]
fstp qword ptr [esp + 048h]
fld dword ptr [esi + 0160h]
fmul dword ptr [esi + 015Ch]
fdivr qword ptr ds:[unk_85a310]
fstp qword ptr [esp + 038h]
jmp short loc_7d63c9
loc_7d63af:
fld dword ptr [esi + 0160h]
fstp qword ptr [esp + 048h]
loc_7d63b9:
mov dword ptr [esp + 038h], 0
mov dword ptr [esp + 03Ch], 03FF00000h
loc_7d63c9:
fld qword ptr [esp + 038h]
fsub qword ptr ds:[unk_85a310]
fabs
fcomp qword ptr ds:[unk_859068]
fnstsw ax
test ah, 5
jp short loc_7d6401
mov al, byte ptr [esi + 013Ah]
mov cl, byte ptr [esi + 013Ch]
mov dl, byte ptr [esi + 013Eh]
mov byte ptr [esp + 014h], al
mov byte ptr [esp + 015h], cl
jmp near ptr loc_7d6525
loc_7d6401:
mov edi, dword ptr [esp + 03Ch]
mov ebx, dword ptr [esp + 038h]
xor eax, eax
push edi
mov ax, word ptr [esi + 013Ah]
push ebx
mov dword ptr [esp + 020h], eax
sub esp, 8
fild dword ptr [esp + 028h]
fmul qword ptr ds:[unk_883250]
fstp qword ptr [esp]
call near ptr _pow
fmul qword ptr ds:[unk_883248]
add esp, 010h
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 018h]
fnstcw word ptr [esp + 012h]
fld dword ptr [esp + 018h]
mov ax, word ptr [esp + 012h]
or ah, 0Ch
mov word ptr [esp + 010h], ax
fldcw word ptr [esp + 010h]
fistp dword ptr [esp + 014h]
fldcw word ptr [esp + 012h]
xor edx, edx
mov cl, byte ptr [esp + 014h]
mov dx, word ptr [esi + 013Ch]
push edi
mov dword ptr [esp + 01Ch], edx
push ebx
fild dword ptr [esp + 020h]
sub esp, 8
mov byte ptr [esp + 024h], cl
fmul qword ptr ds:[unk_883250]
fstp qword ptr [esp]
call near ptr _pow
fmul qword ptr ds:[unk_883248]
add esp, 010h
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 018h]
fnstcw word ptr [esp + 010h]
fld dword ptr [esp + 018h]
mov ax, word ptr [esp + 010h]
or ah, 0Ch
mov word ptr [esp + 012h], ax
fldcw word ptr [esp + 012h]
fistp dword ptr [esp + 030h]
fldcw word ptr [esp + 010h]
mov al, byte ptr [esp + 030h]
xor ecx, ecx
mov cx, word ptr [esi + 013Eh]
push edi
mov dword ptr [esp + 034h], ecx
push ebx
fild dword ptr [esp + 038h]
sub esp, 8
mov byte ptr [esp + 025h], al
fmul qword ptr ds:[unk_883250]
fstp qword ptr [esp]
call near ptr _pow
fmul qword ptr ds:[unk_883248]
add esp, 010h
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 030h]
fnstcw word ptr [esp + 010h]
fld dword ptr [esp + 030h]
mov ax, word ptr [esp + 010h]
or ah, 0Ch
mov word ptr [esp + 012h], ax
fldcw word ptr [esp + 012h]
fistp dword ptr [esp + 018h]
fldcw word ptr [esp + 010h]
mov dl, byte ptr [esp + 018h]
loc_7d6525:
mov edi, dword ptr [esp + 04Ch]
mov ebx, dword ptr [esp + 048h]
xor eax, eax
push edi
mov ax, word ptr [esi + 013Ah]
push ebx
mov dword ptr [esp + 038h], eax
sub esp, 8
fild dword ptr [esp + 040h]
mov byte ptr [esp + 026h], dl
fmul qword ptr ds:[unk_883250]
fstp qword ptr [esp]
call near ptr _pow
fmul qword ptr ds:[unk_883248]
add esp, 010h
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 030h]
fnstcw word ptr [esp + 010h]
fld dword ptr [esp + 030h]
mov ax, word ptr [esp + 010h]
or ah, 0Ch
mov word ptr [esp + 012h], ax
fldcw word ptr [esp + 012h]
fistp dword ptr [esp + 018h]
fldcw word ptr [esp + 010h]
xor edx, edx
mov cl, byte ptr [esp + 018h]
mov dx, word ptr [esi + 013Ch]
push edi
mov dword ptr [esp + 034h], edx
push ebx
fild dword ptr [esp + 038h]
sub esp, 8
mov byte ptr [esp + 028h], cl
fmul qword ptr ds:[unk_883250]
fstp qword ptr [esp]
call near ptr _pow
fmul qword ptr ds:[unk_883248]
add esp, 010h
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 030h]
fnstcw word ptr [esp + 010h]
fld dword ptr [esp + 030h]
mov ax, word ptr [esp + 010h]
or ah, 0Ch
mov word ptr [esp + 012h], ax
fldcw word ptr [esp + 012h]
fistp dword ptr [esp + 038h]
fldcw word ptr [esp + 010h]
mov al, byte ptr [esp + 038h]
xor ecx, ecx
mov cx, word ptr [esi + 013Eh]
push edi
mov dword ptr [esp + 03Ch], ecx
push ebx
fild dword ptr [esp + 040h]
sub esp, 8
mov byte ptr [esp + 029h], al
fmul qword ptr ds:[unk_883250]
fstp qword ptr [esp]
call near ptr _pow
fmul qword ptr ds:[unk_883248]
add esp, 010h
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 038h]
fnstcw word ptr [esp + 010h]
fld dword ptr [esp + 038h]
mov ax, word ptr [esp + 010h]
or ah, 0Ch
mov word ptr [esp + 012h], ax
fldcw word ptr [esp + 012h]
fistp dword ptr [esp + 030h]
fldcw word ptr [esp + 010h]
mov dl, byte ptr [esp + 030h]
loc_7d664d:
mov eax, dword ptr [esp + 028h]
xor edi, edi
test eax, eax
mov byte ptr [esp + 01Ah], dl
jle near ptr loc_7d67e4
mov eax, dword ptr [esp + 040h]
add eax, 2
loc_7d6666:
xor ecx, ecx
mov cx, word ptr [esi + 011Ah]
cmp edi, ecx
jge near ptr loc_7d67a3
mov edx, dword ptr [esi + 0188h]
mov cl, byte ptr [edi + edx*1]
cmp cl, 0FFh
je near ptr loc_7d67a3
test cl, cl
jne short loc_7d66a5
mov dx, word ptr [esp + 014h]
lea ecx, [eax - 2]
mov word ptr [eax - 2], dx
mov dl, byte ptr [esp + 016h]
mov byte ptr [ecx + 2], dl
jmp near ptr loc_7d67d4
loc_7d66a5:
mov ebx, dword ptr [esi + 016Ch]
xor edx, edx
mov dl, byte ptr [eax - 2]
movzx cx, cl
movzx dx, byte ptr [edx + ebx*1]
mov ebx, 0FFh
imul edx, ecx
sub ebx, ecx
movzx cx, byte ptr [esp + 018h]
imul ebx, ecx
lea ecx, [edx + ebx*1 + 080h]
and ecx, 0FFFFh
mov edx, ecx
shr edx, 8
add edx, ecx
mov ecx, dword ptr [esi + 0168h]
sar edx, 8
and edx, 0FFh
mov dl, byte ptr [edx + ecx*1]
mov byte ptr [eax - 2], dl
mov ecx, dword ptr [esi + 0188h]
mov ebx, dword ptr [esi + 016Ch]
xor edx, edx
mov dl, byte ptr [eax - 1]
movzx cx, byte ptr [ecx + edi*1]
movzx dx, byte ptr [edx + ebx*1]
mov ebx, 0FFh
imul edx, ecx
sub ebx, ecx
movzx cx, byte ptr [esp + 019h]
imul ebx, ecx
lea ecx, [edx + ebx*1 + 080h]
and ecx, 0FFFFh
mov edx, ecx
shr edx, 8
add edx, ecx
mov ecx, dword ptr [esi + 0168h]
sar edx, 8
and edx, 0FFh
mov dl, byte ptr [edx + ecx*1]
mov byte ptr [eax - 1], dl
mov ecx, dword ptr [esi + 0188h]
mov ebx, dword ptr [esi + 016Ch]
xor edx, edx
mov dl, byte ptr [eax]
movzx cx, byte ptr [ecx + edi*1]
movzx dx, byte ptr [edx + ebx*1]
mov ebx, 0FFh
imul edx, ecx
sub ebx, ecx
movzx cx, byte ptr [esp + 01Ah]
imul ebx, ecx
lea ecx, [edx + ebx*1 + 080h]
and ecx, 0FFFFh
mov edx, ecx
shr edx, 8
add edx, ecx
mov ecx, dword ptr [esi + 0168h]
sar edx, 8
and edx, 0FFh
mov dl, byte ptr [edx + ecx*1]
mov byte ptr [eax], dl
jmp short loc_7d67d4
loc_7d67a3:
mov edx, dword ptr [esi + 0164h]
xor ecx, ecx
mov cl, byte ptr [eax - 2]
mov cl, byte ptr [ecx + edx*1]
xor edx, edx
mov dl, byte ptr [eax - 1]
mov byte ptr [eax - 2], cl
mov ecx, dword ptr [esi + 0164h]
mov dl, byte ptr [edx + ecx*1]
xor ecx, ecx
mov cl, byte ptr [eax]
mov byte ptr [eax - 1], dl
mov edx, dword ptr [esi + 0164h]
mov cl, byte ptr [ecx + edx*1]
mov byte ptr [eax], cl
loc_7d67d4:
mov ecx, dword ptr [esp + 028h]
inc edi
add eax, 3
cmp edi, ecx
jl near ptr loc_7d6666
loc_7d67e4:
mov ebx, dword ptr [esp + 024h]
loc_7d67e8:
mov cl, byte ptr [esi + 070h]
mov eax, 8
db 084h,0C8h ; test al, cl
je near ptr loc_7d68a0
cmp ebx, 3
jne near ptr loc_7d68a0
xor ecx, ecx
mov ebx, eax
mov cl, byte ptr [esi + 017Ch]
xor edx, edx
mov dl, byte ptr [esi + 017Dh]
sub ebx, ecx
xor ecx, ecx
mov di, word ptr [esi + 0118h]
mov cl, byte ptr [esi + 017Eh]
sub eax, edx
mov edx, ecx
mov ecx, 8
sub ecx, edx
xor edx, edx
cmp ebx, edx
mov dword ptr [esp + 028h], eax
mov dword ptr [esp + 024h], ecx
jl short loc_7d6842
cmp ebx, 8
jle short loc_7d6844
loc_7d6842:
xor ebx, ebx
loc_7d6844:
cmp eax, edx
jl short loc_7d684d
cmp eax, 8
jle short loc_7d6851
loc_7d684d:
mov dword ptr [esp + 028h], edx
loc_7d6851:
cmp ecx, edx
jl short loc_7d685a
cmp ecx, 8
jle short loc_7d685e
loc_7d685a:
mov dword ptr [esp + 024h], edx
loc_7d685e:
cmp di, dx
jbe short loc_7d68a0
xor eax, eax
and edi, 0FFFFh
loc_7d686b:
mov ecx, dword ptr [esi + 0114h]
lea edx, [ecx + eax*1]
mov cl, bl
shr byte ptr [edx], cl
mov edx, dword ptr [esi + 0114h]
mov cl, byte ptr [esp + 028h]
shr byte ptr [edx + eax*1 + 1], cl
mov ecx, dword ptr [esi + 0114h]
lea edx, [edx + eax*1 + 1]
lea edx, [ecx + eax*1 + 2]
mov cl, byte ptr [esp + 024h]
add eax, 3
shr byte ptr [edx], cl
dec edi
jne short loc_7d686b
loc_7d68a0:
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_7d68a7:
mov cl, byte ptr [esi + 0127h]
mov edx, 1
shl edx, cl
mov dword ptr [esp + 04Ch], 0
xor eax, eax
mov al, byte ptr [esi + 0130h]
mov dword ptr [esp + 040h], 0
mov dword ptr [esp + 044h], 03FF00000h
mov dword ptr [esp + 030h], 0
dec edx
dec eax
mov dword ptr [esp + 048h], edx
mov dword ptr [esp + 034h], 03FF00000h
fild qword ptr [esp + 048h]
fst qword ptr [esp + 018h]
je short loc_7d694a
dec eax
je short loc_7d6922
dec eax
jne short loc_7d6964
fld dword ptr [esi + 0134h]
fdivr qword ptr ds:[unk_85a310]
fstp qword ptr [esp + 040h]
fld dword ptr [esi + 0160h]
fmul dword ptr [esi + 0134h]
fdivr qword ptr ds:[unk_85a310]
fstp qword ptr [esp + 030h]
jmp short loc_7d6964
loc_7d6922:
fld dword ptr [esi + 015Ch]
fdivr qword ptr ds:[unk_85a310]
fstp qword ptr [esp + 040h]
fld dword ptr [esi + 0160h]
fmul dword ptr [esi + 015Ch]
fdivr qword ptr ds:[unk_85a310]
fstp qword ptr [esp + 030h]
jmp short loc_7d6964
loc_7d694a:
fld dword ptr [esi + 0160h]
fstp qword ptr [esp + 040h]
mov dword ptr [esp + 030h], 0
mov dword ptr [esp + 034h], 03FF00000h
loc_7d6964:
fld qword ptr ds:[unk_85a310]
fdiv st(0), st(1)
test bl, 2
fstp qword ptr [esp + 028h]
fstp st(0)
je near ptr loc_7d6bd0
mov ebx, dword ptr [esp + 040h]
mov edi, dword ptr [esp + 044h]
xor eax, eax
push edi
mov ax, word ptr [esi + 013Ah]
push ebx
mov dword ptr [esp + 048h], eax
sub esp, 8
fild dword ptr [esp + 050h]
fmul qword ptr [esp + 038h]
fstp qword ptr [esp]
call near ptr _pow
fmul qword ptr [esp + 028h]
add esp, 010h
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 040h]
fnstcw word ptr [esp + 010h]
fld dword ptr [esp + 040h]
mov ax, word ptr [esp + 010h]
or ah, 0Ch
mov word ptr [esp + 012h], ax
fldcw word ptr [esp + 012h]
fistp dword ptr [esp + 038h]
fldcw word ptr [esp + 010h]
xor edx, edx
mov cx, word ptr [esp + 038h]
mov dx, word ptr [esi + 013Ch]
push edi
mov dword ptr [esp + 044h], edx
push ebx
fild dword ptr [esp + 048h]
sub esp, 8
mov word ptr [esi + 0144h], cx
fmul qword ptr [esp + 038h]
fstp qword ptr [esp]
call near ptr _pow
fmul qword ptr [esp + 028h]
add esp, 010h
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 040h]
fnstcw word ptr [esp + 010h]
fld dword ptr [esp + 040h]
mov ax, word ptr [esp + 010h]
or ah, 0Ch
mov word ptr [esp + 012h], ax
fldcw word ptr [esp + 012h]
fistp dword ptr [esp + 038h]
fldcw word ptr [esp + 010h]
xor ecx, ecx
mov ax, word ptr [esp + 038h]
mov cx, word ptr [esi + 013Eh]
push edi
mov dword ptr [esp + 044h], ecx
push ebx
fild dword ptr [esp + 048h]
sub esp, 8
mov word ptr [esi + 0146h], ax
fmul qword ptr [esp + 038h]
fstp qword ptr [esp]
call near ptr _pow
fmul qword ptr [esp + 028h]
add esp, 010h
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 040h]
fnstcw word ptr [esp + 010h]
fld dword ptr [esp + 040h]
mov ax, word ptr [esp + 010h]
or ah, 0Ch
mov word ptr [esp + 012h], ax
fldcw word ptr [esp + 012h]
fistp dword ptr [esp + 038h]
fldcw word ptr [esp + 010h]
mov edi, dword ptr [esp + 034h]
mov ebx, dword ptr [esp + 030h]
xor eax, eax
mov dx, word ptr [esp + 038h]
mov ax, word ptr [esi + 013Ah]
push edi
mov dword ptr [esp + 044h], eax
push ebx
fild dword ptr [esp + 048h]
sub esp, 8
mov word ptr [esi + 0148h], dx
fmul qword ptr [esp + 038h]
fstp qword ptr [esp]
call near ptr _pow
fmul qword ptr [esp + 028h]
add esp, 010h
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 040h]
fnstcw word ptr [esp + 010h]
fld dword ptr [esp + 040h]
mov ax, word ptr [esp + 010h]
or ah, 0Ch
mov word ptr [esp + 012h], ax
fldcw word ptr [esp + 012h]
fistp dword ptr [esp + 038h]
fldcw word ptr [esp + 010h]
mov cx, word ptr [esp + 038h]
xor edx, edx
mov dx, word ptr [esi + 013Ch]
push edi
mov word ptr [esi + 013Ah], cx
push ebx
mov dword ptr [esp + 048h], edx
fild dword ptr [esp + 048h]
sub esp, 8
fmul qword ptr [esp + 038h]
fstp qword ptr [esp]
call near ptr _pow
fmul qword ptr [esp + 028h]
add esp, 010h
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 040h]
fnstcw word ptr [esp + 010h]
fld dword ptr [esp + 040h]
mov ax, word ptr [esp + 010h]
or ah, 0Ch
mov word ptr [esp + 012h], ax
fldcw word ptr [esp + 012h]
fistp dword ptr [esp + 038h]
fldcw word ptr [esp + 010h]
xor ecx, ecx
mov ax, word ptr [esp + 038h]
mov cx, word ptr [esi + 013Eh]
push edi
mov dword ptr [esp + 044h], ecx
push ebx
fild dword ptr [esp + 048h]
sub esp, 8
mov word ptr [esi + 013Ch], ax
fmul qword ptr [esp + 038h]
fstp qword ptr [esp]
call near ptr _pow
fmul qword ptr [esp + 028h]
add esp, 010h
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 040h]
fnstcw word ptr [esp + 010h]
fld dword ptr [esp + 040h]
mov ax, word ptr [esp + 010h]
or ah, 0Ch
mov word ptr [esp + 012h], ax
fldcw word ptr [esp + 012h]
fistp dword ptr [esp + 038h]
fldcw word ptr [esp + 010h]
mov dx, word ptr [esp + 038h]
mov word ptr [esi + 013Eh], dx
jmp near ptr loc_7d67e4
loc_7d6bd0:
mov ecx, dword ptr [esp + 040h]
mov eax, dword ptr [esp + 044h]
xor edx, edx
push eax
mov dx, word ptr [esi + 0140h]
push ecx
mov dword ptr [esp + 048h], edx
sub esp, 8
fild dword ptr [esp + 050h]
fmul qword ptr [esp + 038h]
fstp qword ptr [esp]
call near ptr _pow
fmul qword ptr [esp + 028h]
add esp, 010h
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 040h]
fnstcw word ptr [esp + 010h]
fld dword ptr [esp + 040h]
mov ax, word ptr [esp + 010h]
or ah, 0Ch
mov word ptr [esp + 012h], ax
fldcw word ptr [esp + 012h]
fistp dword ptr [esp + 038h]
fldcw word ptr [esp + 010h]
mov ax, word ptr [esp + 038h]
mov ecx, dword ptr [esp + 034h]
mov word ptr [esi + 014Ah], ax
mov edx, dword ptr [esp + 030h]
xor eax, eax
push ecx
mov ax, word ptr [esi + 0140h]
push edx
mov dword ptr [esp + 048h], eax
sub esp, 8
fild dword ptr [esp + 050h]
fmul qword ptr [esp + 038h]
fstp qword ptr [esp]
call near ptr _pow
fmul qword ptr [esp + 028h]
add esp, 010h
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 040h]
fnstcw word ptr [esp + 010h]
fld dword ptr [esp + 040h]
mov ax, word ptr [esp + 010h]
or ah, 0Ch
mov word ptr [esp + 012h], ax
fldcw word ptr [esp + 012h]
fistp dword ptr [esp + 038h]
fldcw word ptr [esp + 010h]
mov cx, word ptr [esp + 038h]
mov word ptr [esi + 0140h], cx
jmp near ptr loc_7d67e8
loc_7d6ca5:
cmp ebx, 3
jne near ptr loc_7d67e8
mov eax, dword ptr [esi + 0114h]
xor ecx, ecx
mov cx, word ptr [esi + 0118h]
test ecx, ecx
jle near ptr loc_7d67e8
add eax, 2
loc_7d6cc8:
mov edi, dword ptr [esi + 0164h]
xor edx, edx
mov dl, byte ptr [eax - 2]
add eax, 3
mov dl, byte ptr [edx + edi*1]
mov byte ptr [eax - 5], dl
mov edi, dword ptr [esi + 0164h]
xor edx, edx
mov dl, byte ptr [eax - 4]
mov dl, byte ptr [edx + edi*1]
mov byte ptr [eax - 4], dl
mov edi, dword ptr [esi + 0164h]
xor edx, edx
dec ecx
mov dl, byte ptr [eax - 3]
mov dl, byte ptr [edx + edi*1]
mov byte ptr [eax - 3], dl
jne short loc_7d6cc8
jmp near ptr loc_7d67e8
loc_7d6d06:
test cl, cl
jns near ptr loc_7d67e8
cmp ebx, 3
jne near ptr loc_7d67e8
mov cl, byte ptr [esi + 013Ah]
mov eax, dword ptr [esi + 0114h]
mov byte ptr [esp + 018h], cl
mov cl, byte ptr [esi + 013Ch]
xor edx, edx
mov byte ptr [esp + 019h], cl
mov dx, word ptr [esi + 011Ah]
mov cl, byte ptr [esi + 013Eh]
xor edi, edi
mov dword ptr [esp + 040h], edx
test edx, edx
mov byte ptr [esp + 01Ah], cl
jle near ptr loc_7d67e8
add eax, 2
loc_7d6d55:
mov ecx, dword ptr [esi + 0188h]
mov cl, byte ptr [edi + ecx*1]
test cl, cl
jne short loc_7d6d7a
mov bx, word ptr [esp + 018h]
lea ecx, [eax - 2]
mov word ptr [eax - 2], bx
mov bl, byte ptr [esp + 01Ah]
mov byte ptr [ecx + 2], bl
jmp near ptr loc_7d6e35
loc_7d6d7a:
cmp cl, 0FFh
je near ptr loc_7d6e39
movzx bx, byte ptr [esp + 018h]
movzx cx, cl
mov edx, 0FFh
sub edx, ecx
imul edx, ebx
movzx bx, byte ptr [eax - 2]
imul ebx, ecx
lea ecx, [edx + ebx*1 + 080h]
and ecx, 0FFFFh
mov edx, ecx
shr edx, 8
add edx, ecx
sar edx, 8
movzx bx, byte ptr [esp + 019h]
mov byte ptr [eax - 2], dl
mov ecx, dword ptr [esi + 0188h]
mov edx, 0FFh
movzx cx, byte ptr [ecx + edi*1]
sub edx, ecx
imul edx, ebx
movzx bx, byte ptr [eax - 1]
imul ebx, ecx
lea ecx, [edx + ebx*1 + 080h]
and ecx, 0FFFFh
mov edx, ecx
shr edx, 8
add edx, ecx
sar edx, 8
movzx bx, byte ptr [esp + 01Ah]
mov byte ptr [eax - 1], dl
mov ecx, dword ptr [esi + 0188h]
mov edx, 0FFh
movzx cx, byte ptr [ecx + edi*1]
sub edx, ecx
imul edx, ebx
movzx bx, byte ptr [eax]
imul ebx, ecx
lea ecx, [edx + ebx*1 + 080h]
and ecx, 0FFFFh
mov edx, ecx
shr edx, 8
add edx, ecx
sar edx, 8
mov byte ptr [eax], dl
mov edx, dword ptr [esp + 040h]
loc_7d6e35:
mov ebx, dword ptr [esp + 024h]
loc_7d6e39:
inc edi
add eax, 3
cmp edi, edx
jl near ptr loc_7d6d55
jmp near ptr loc_7d67e8
mov edi, edi
loc_7d6e4c:
dd offset loc_7d61f6
dd offset loc_7d6204
dd offset loc_7d6211
dd offset loc_7d6233
dd offset loc_7d6285
loc_7d6e60:
db 00h,01h,04h,02h,04h,04h,04h,03h,04h,04h,04h,04h,04h,04h,04h,03h
.text ends
end
