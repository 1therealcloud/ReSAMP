.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _pow:near
extern sub_7debd0:near
extern unk_859060:byte
extern unk_859ef8:byte
extern unk_85a310:byte
extern unk_874b00:byte
extern unk_87b0f8:byte
extern unk_883248:byte
extern unk_883250:byte
extern unk_883258:byte
extern unk_883260:byte
extern unk_8dfaa4:byte
public sub_7da080
public loc_7da0e6
public loc_7da0f6
public loc_7da114
public loc_7da1b8
public loc_7da258
public loc_7da25e
public loc_7da26c
public loc_7da2dc
public loc_7da2fb
public loc_7da30b
public loc_7da313
public loc_7da326
public loc_7da32c
public loc_7da343
public loc_7da34d
public loc_7da355
public loc_7da359
public loc_7da3a4
public loc_7da3b4
public loc_7da3e5
public loc_7da409
public loc_7da43a
public loc_7da4ae
public loc_7da4b2
public loc_7da4db
public loc_7da508
public loc_7da50c
public loc_7da537
public loc_7da53f
public loc_7da569
public loc_7da609
public loc_7da60d
public loc_7da651
public loc_7da67b
public loc_7da71d
public loc_7da740
public loc_7da746
public loc_7da773
public loc_7da777
public loc_7da7a3
public loc_7da83f
.text segment byte public use32 'CODE'
sub_7da080:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 044h
push ebx
push esi
mov esi, dword ptr [ebp + 8]
push edi
fld dword ptr [esi + 015Ch]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 044h
jnp near ptr loc_7da83f
mov al, byte ptr [esi + 0127h]
mov ecx, 8
db 03Ah,0C1h ; cmp al, cl
ja near ptr loc_7da2dc
fld dword ptr [esi + 0160h]
fcomp qword ptr ds:[unk_87b0f8]
fnstsw ax
and eax, 04100h
jne short loc_7da0e6
fld dword ptr [esi + 0160h]
fmul dword ptr [esi + 015Ch]
fdivr qword ptr ds:[unk_85a310]
fstp qword ptr [esp + 040h]
jmp short loc_7da0f6
loc_7da0e6:
mov dword ptr [esp + 040h], 0
mov dword ptr [esp + 044h], 03FF00000h
loc_7da0f6:
push 0100h
push esi
call near ptr sub_7debd0
mov ebx, dword ptr [esp + 04Ch]
add esp, 8
xor edi, edi
mov dword ptr [esi + 0164h], eax
mov dword ptr [esp + 018h], edi
loc_7da114:
fild dword ptr [esp + 018h]
mov eax, dword ptr [esp + 040h]
push ebx
push eax
fmul qword ptr ds:[unk_883250]
sub esp, 8
fstp qword ptr [esp]
call near ptr _pow
fmul qword ptr ds:[unk_883248]
add esp, 010h
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 034h]
fnstcw word ptr [esp + 012h]
fld dword ptr [esp + 034h]
mov ax, word ptr [esp + 012h]
or ah, 0Ch
mov word ptr [esp + 010h], ax
fldcw word ptr [esp + 010h]
fistp dword ptr [esp + 028h]
fldcw word ptr [esp + 012h]
mov ecx, dword ptr [esi + 0164h]
mov dl, byte ptr [esp + 028h]
mov byte ptr [edi + ecx*1], dl
inc edi
cmp edi, 0100h
mov dword ptr [esp + 018h], edi
jl short loc_7da114
test dword ptr [esi + 070h], 0600080h
je near ptr loc_7da83f
fld dword ptr [esi + 015Ch]
fdivr qword ptr ds:[unk_85a310]
push 0100h
push esi
fstp qword ptr [esp + 048h]
call near ptr sub_7debd0
mov ebx, dword ptr [esp + 04Ch]
add esp, 8
xor edi, edi
mov dword ptr [esi + 016Ch], eax
mov dword ptr [esp + 018h], edi
loc_7da1b8:
fild dword ptr [esp + 018h]
mov eax, dword ptr [esp + 040h]
push ebx
push eax
fmul qword ptr ds:[unk_883250]
sub esp, 8
fstp qword ptr [esp]
call near ptr _pow
fmul qword ptr ds:[unk_883248]
add esp, 010h
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 034h]
fnstcw word ptr [esp + 010h]
fld dword ptr [esp + 034h]
mov ax, word ptr [esp + 010h]
or ah, 0Ch
mov word ptr [esp + 012h], ax
fldcw word ptr [esp + 012h]
fistp dword ptr [esp + 028h]
fldcw word ptr [esp + 010h]
mov ecx, dword ptr [esi + 016Ch]
mov dl, byte ptr [esp + 028h]
mov byte ptr [edi + ecx*1], dl
inc edi
cmp edi, 0100h
mov dword ptr [esp + 018h], edi
jl short loc_7da1b8
push 0100h
push esi
call near ptr sub_7debd0
fld dword ptr [esi + 0160h]
fcomp qword ptr ds:[unk_87b0f8]
mov dword ptr [esi + 0168h], eax
add esp, 8
fnstsw ax
and eax, 04100h
jne short loc_7da258
fld dword ptr [esi + 0160h]
fdivr qword ptr ds:[unk_85a310]
jmp short loc_7da25e
loc_7da258:
fld dword ptr [esi + 015Ch]
loc_7da25e:
fstp qword ptr [esp + 040h]
mov ebx, dword ptr [esp + 044h]
xor edi, edi
mov dword ptr [esp + 018h], edi
loc_7da26c:
fild dword ptr [esp + 018h]
mov eax, dword ptr [esp + 040h]
push ebx
push eax
fmul qword ptr ds:[unk_883250]
sub esp, 8
fstp qword ptr [esp]
call near ptr _pow
fmul qword ptr ds:[unk_883248]
add esp, 010h
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 034h]
fnstcw word ptr [esp + 010h]
fld dword ptr [esp + 034h]
mov ax, word ptr [esp + 010h]
or ah, 0Ch
mov word ptr [esp + 012h], ax
fldcw word ptr [esp + 012h]
fistp dword ptr [esp + 028h]
fldcw word ptr [esp + 010h]
mov ecx, dword ptr [esi + 0168h]
mov dl, byte ptr [esp + 028h]
mov byte ptr [edi + ecx*1], dl
inc edi
cmp edi, 0100h
mov dword ptr [esp + 018h], edi
jl short loc_7da26c
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_7da2dc:
test byte ptr [esi + 0126h], 2
je short loc_7da30b
xor eax, eax
xor edx, edx
mov al, byte ptr [esi + 017Ch]
mov dl, byte ptr [esi + 017Dh]
cmp edx, eax
jle short loc_7da2fb
mov eax, edx
loc_7da2fb:
xor edx, edx
mov dl, byte ptr [esi + 017Eh]
cmp edx, eax
jle short loc_7da313
mov eax, edx
jmp short loc_7da313
loc_7da30b:
xor eax, eax
mov al, byte ptr [esi + 017Fh]
loc_7da313:
xor edx, edx
cmp eax, edx
jle short loc_7da326
mov ebx, 010h
sub ebx, eax
mov dword ptr [esp + 018h], ebx
jmp short loc_7da32c
loc_7da326:
mov dword ptr [esp + 018h], edx
mov ebx, edx
loc_7da32c:
mov eax, dword ptr [esi + 070h]
test ah, 4
je short loc_7da343
cmp ebx, 5
jge short loc_7da343
mov dword ptr [esp + 018h], 5
jmp short loc_7da355
loc_7da343:
cmp ebx, ecx
jle short loc_7da34d
mov dword ptr [esp + 018h], ecx
jmp short loc_7da355
loc_7da34d:
cmp ebx, edx
jge short loc_7da359
mov dword ptr [esp + 018h], edx
loc_7da355:
mov ebx, dword ptr [esp + 018h]
loc_7da359:
fld dword ptr [esi + 0160h]
fcomp qword ptr ds:[unk_87b0f8]
mov eax, ebx
sub ecx, ebx
and eax, 0FFh
mov edi, 1
mov dword ptr [esi + 0158h], eax
mov dword ptr [esp + 028h], ecx
shl edi, cl
fnstsw ax
and eax, 04100h
mov dword ptr [esp + 01Ch], edi
jne short loc_7da3a4
fld dword ptr [esi + 0160h]
fmul dword ptr [esi + 015Ch]
fdivr qword ptr ds:[unk_85a310]
fstp qword ptr [esp + 040h]
jmp short loc_7da3b4
loc_7da3a4:
mov dword ptr [esp + 040h], 0
mov dword ptr [esp + 044h], 03FF00000h
loc_7da3b4:
lea eax, [edi*4]
push eax
push esi
call near ptr sub_7debd0
mov dword ptr [esi + 0170h], eax
mov eax, dword ptr [esi + 070h]
add esp, 8
mov dword ptr [esp + 014h], 0
test eax, 0480h
je near ptr loc_7da537
test edi, edi
jle short loc_7da409
loc_7da3e5:
push 0200h
push esi
call near ptr sub_7debd0
mov edx, dword ptr [esi + 0170h]
mov ecx, dword ptr [esp + 01Ch]
add esp, 8
mov dword ptr [edx + ecx*4], eax
inc ecx
cmp ecx, edi
mov dword ptr [esp + 014h], ecx
jl short loc_7da3e5
loc_7da409:
fld qword ptr ds:[unk_85a310]
fdiv qword ptr [esp + 040h]
mov eax, dword ptr [esp + 01Ch]
xor edi, edi
xor ecx, ecx
shl eax, 8
mov dword ptr [esp + 038h], eax
mov dword ptr [esp + 03Ch], ecx
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 034h], eax
fstp qword ptr [esp + 040h]
fild qword ptr [esp + 038h]
fstp qword ptr [esp + 048h]
loc_7da43a:
fild dword ptr [esp + 014h]
mov eax, dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 040h]
push eax
push ecx
fadd qword ptr ds:[unk_859060]
sub esp, 8
fmul qword ptr ds:[unk_883260]
fstp qword ptr [esp]
call near ptr _pow
fmul qword ptr [esp + 058h]
fstp dword ptr [esp + 030h]
add esp, 010h
fnstcw word ptr [esp + 010h]
fld dword ptr [esp + 020h]
mov ax, word ptr [esp + 010h]
or ah, 0Ch
mov word ptr [esp + 012h], ax
fldcw word ptr [esp + 012h]
fistp dword ptr [esp + 024h]
fldcw word ptr [esp + 010h]
cmp edi, dword ptr [esp + 024h]
ja short loc_7da4db
mov ecx, dword ptr [esp + 014h]
xor eax, eax
mov ah, cl
or eax, ecx
mov ecx, ebx
mov dword ptr [esp + 038h], eax
mov eax, 0FFh
sar eax, cl
mov dword ptr [esp + 020h], eax
jmp short loc_7da4b2
loc_7da4ae:
mov eax, dword ptr [esp + 020h]
loc_7da4b2:
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [esi + 0170h]
mov ebx, edi
and eax, edi
shr ebx, cl
mov eax, dword ptr [edx + eax*4]
mov cx, word ptr [esp + 038h]
inc edi
mov word ptr [eax + ebx*2], cx
mov eax, dword ptr [esp + 024h]
cmp edi, eax
jbe short loc_7da4ae
mov ebx, dword ptr [esp + 018h]
loc_7da4db:
mov eax, dword ptr [esp + 014h]
inc eax
cmp eax, 0100h
mov dword ptr [esp + 014h], eax
jl near ptr loc_7da43a
cmp edi, dword ptr [esp + 034h]
jae near ptr loc_7da609
mov eax, 0FFh
mov ecx, ebx
sar eax, cl
mov dword ptr [esp + 020h], eax
jmp short loc_7da50c
loc_7da508:
mov eax, dword ptr [esp + 020h]
loc_7da50c:
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [esi + 0170h]
mov ebx, edi
and eax, edi
shr ebx, cl
mov eax, dword ptr [edx + eax*4]
inc edi
mov word ptr [eax + ebx*2], 0FFFFh
mov eax, dword ptr [esp + 034h]
cmp edi, eax
jb short loc_7da508
mov ebx, dword ptr [esp + 018h]
jmp near ptr loc_7da609
loc_7da537:
test edi, edi
jle near ptr loc_7da60d
loc_7da53f:
push 0200h
push esi
call near ptr sub_7debd0
mov edx, dword ptr [esi + 0170h]
mov ecx, dword ptr [esp + 01Ch]
add esp, 8
mov dword ptr [edx + ecx*4], eax
mov ebx, dword ptr [ebx*4 + unk_8dfaa4]
imul ebx, ecx
shr ebx, 4
xor edi, edi
loc_7da569:
mov eax, dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 040h]
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], 0
fild qword ptr [esp + 028h]
push eax
push ecx
sub esp, 8
fmul qword ptr ds:[unk_883258]
fstp qword ptr [esp]
call near ptr _pow
fmul qword ptr ds:[unk_874b00]
add esp, 010h
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 038h]
fnstcw word ptr [esp + 010h]
fld dword ptr [esp + 038h]
mov ax, word ptr [esp + 010h]
or ah, 0Ch
mov word ptr [esp + 012h], ax
fldcw word ptr [esp + 012h]
fistp dword ptr [esp + 034h]
fldcw word ptr [esp + 010h]
mov edx, dword ptr [esi + 0170h]
mov eax, dword ptr [esp + 014h]
add edi, 2
add ebx, 0100h
mov ecx, dword ptr [edx + eax*4]
mov dx, word ptr [esp + 034h]
cmp edi, 0200h
mov word ptr [edi + ecx*1 - 2], dx
jl near ptr loc_7da569
mov ecx, dword ptr [esp + 01Ch]
mov ebx, dword ptr [esp + 018h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 014h], eax
jl near ptr loc_7da53f
loc_7da609:
mov edi, dword ptr [esp + 01Ch]
loc_7da60d:
test dword ptr [esi + 070h], 0600080h
je near ptr loc_7da83f
fld dword ptr [esi + 015Ch]
fdivr qword ptr ds:[unk_85a310]
lea eax, [edi*4]
push eax
push esi
fstp qword ptr [esp + 048h]
call near ptr sub_7debd0
add esp, 8
mov dword ptr [esi + 0178h], eax
test edi, edi
mov dword ptr [esp + 014h], 0
jle near ptr loc_7da71d
loc_7da651:
push 0200h
push esi
call near ptr sub_7debd0
mov edx, dword ptr [esi + 0178h]
mov ecx, dword ptr [esp + 01Ch]
add esp, 8
mov dword ptr [edx + ecx*4], eax
mov ebx, dword ptr [ebx*4 + unk_8dfaa4]
imul ebx, ecx
shr ebx, 4
xor edi, edi
loc_7da67b:
mov eax, dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 040h]
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], 0
fild qword ptr [esp + 028h]
push eax
push ecx
sub esp, 8
fmul qword ptr ds:[unk_883258]
fstp qword ptr [esp]
call near ptr _pow
fmul qword ptr ds:[unk_874b00]
add esp, 010h
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 038h]
fnstcw word ptr [esp + 010h]
fld dword ptr [esp + 038h]
mov ax, word ptr [esp + 010h]
or ah, 0Ch
mov word ptr [esp + 012h], ax
fldcw word ptr [esp + 012h]
fistp dword ptr [esp + 034h]
fldcw word ptr [esp + 010h]
mov edx, dword ptr [esi + 0178h]
mov eax, dword ptr [esp + 014h]
add edi, 2
add ebx, 0100h
mov ecx, dword ptr [edx + eax*4]
mov dx, word ptr [esp + 034h]
cmp edi, 0200h
mov word ptr [edi + ecx*1 - 2], dx
jl near ptr loc_7da67b
mov ecx, dword ptr [esp + 01Ch]
mov ebx, dword ptr [esp + 018h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 014h], eax
jl near ptr loc_7da651
mov edi, ecx
loc_7da71d:
fld dword ptr [esi + 0160h]
fcomp qword ptr ds:[unk_87b0f8]
fnstsw ax
and eax, 04100h
jne short loc_7da740
fld dword ptr [esi + 0160h]
fdivr qword ptr ds:[unk_85a310]
jmp short loc_7da746
loc_7da740:
fld dword ptr [esi + 015Ch]
loc_7da746:
fstp qword ptr [esp + 040h]
lea eax, [edi*4]
push eax
push esi
call near ptr sub_7debd0
add esp, 8
mov dword ptr [esi + 0174h], eax
test edi, edi
mov dword ptr [esp + 014h], 0
jle near ptr loc_7da83f
jmp short loc_7da777
loc_7da773:
mov ebx, dword ptr [esp + 018h]
loc_7da777:
push 0200h
push esi
call near ptr sub_7debd0
mov edx, dword ptr [esi + 0174h]
mov ecx, dword ptr [esp + 01Ch]
add esp, 8
mov dword ptr [edx + ecx*4], eax
mov eax, dword ptr [ebx*4 + unk_8dfaa4]
imul eax, ecx
shr eax, 4
xor edi, edi
mov ebx, eax
loc_7da7a3:
mov eax, dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 040h]
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], 0
fild qword ptr [esp + 028h]
push eax
push ecx
sub esp, 8
fmul qword ptr ds:[unk_883258]
fstp qword ptr [esp]
call near ptr _pow
fmul qword ptr ds:[unk_874b00]
add esp, 010h
fadd qword ptr ds:[unk_859060]
fstp dword ptr [esp + 038h]
fnstcw word ptr [esp + 010h]
fld dword ptr [esp + 038h]
mov ax, word ptr [esp + 010h]
or ah, 0Ch
mov word ptr [esp + 012h], ax
fldcw word ptr [esp + 012h]
fistp dword ptr [esp + 034h]
fldcw word ptr [esp + 010h]
mov edx, dword ptr [esi + 0174h]
mov eax, dword ptr [esp + 014h]
add edi, 2
add ebx, 0100h
mov ecx, dword ptr [edx + eax*4]
mov dx, word ptr [esp + 034h]
cmp edi, 0200h
mov word ptr [edi + ecx*1 - 2], dx
jl near ptr loc_7da7a3
mov ecx, dword ptr [esp + 01Ch]
inc eax
cmp eax, ecx
mov dword ptr [esp + 014h], eax
jl near ptr loc_7da773
loc_7da83f:
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
