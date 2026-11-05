.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN8CColLineC2ERK7CVectorS2_:near
extern __ftol2:near
extern _floor:near
extern sub_407260:near
extern sub_568ad0:near
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_858b40:byte
public _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
public loc_56a4a7
public loc_56a4b5
public loc_56a5c8
public loc_56a5f0
public loc_56a60a
public loc_56a624
public loc_56a6bc
public loc_56a6d1
public loc_56a6eb
public loc_56a705
public loc_56a79d
public loc_56a7cc
public loc_56a7d0
public loc_56a7f0
public loc_56a7fe
public loc_56a896
public loc_56a8ad
public loc_56a8b1
public loc_56a8d1
public loc_56a8df
public loc_56a977
public loc_56aa60
public loc_56aaed
public loc_56ab00
public loc_56ab88
public loc_56aba0
public loc_56ac10
public loc_56ac28
public loc_56ac42
public loc_56acd5
public loc_56ad00
public loc_56ad18
public loc_56ad32
public loc_56adbe
public loc_56add9
public loc_56ae02
public loc_56ae1a
public loc_56ae34
public loc_56aecc
public loc_56aee1
public loc_56aef9
public loc_56af13
public loc_56afab
public loc_56b080
public loc_56b10d
public loc_56b120
public loc_56b1a8
public loc_56b1c0
public loc_56b230
public loc_56b248
public loc_56b262
public loc_56b2f5
public loc_56b320
public loc_56b338
public loc_56b352
public loc_56b3de
public loc_56b3f9
public loc_56b422
public loc_56b43a
public loc_56b454
public loc_56b4ec
public loc_56b501
public loc_56b519
public loc_56b533
public loc_56b5c7
.text segment byte public use32 'CODE'
_ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:
sub esp, 05Ch
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
jae short loc_56a4a7
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_56a4b5
loc_56a4a7:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_56a4b5:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 06Ch]
fld dword ptr [esi]
push edi
fmul dword ptr ds:[unk_858b38]
sub esp, 8
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esi + 4]
fmul dword ptr ds:[unk_858b38]
mov ebx, eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
mov edi, dword ptr [esp + 07Ch]
fld dword ptr [edi]
mov ebp, eax
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [edi + 4]
fmul dword ptr ds:[unk_858b38]
mov dword ptr [esp + 078h], eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp ebx, dword ptr [esp + 070h]
mov dword ptr [esp + 01Ch], eax
jne near ptr loc_56a79d
cmp ebp, eax
jne short loc_56a5c8
mov eax, dword ptr [esp + 090h]
mov ecx, dword ptr [esp + 08Ch]
mov edx, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push ecx
mov ecx, dword ptr [esp + 088h]
push edx
mov edx, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push ecx
push edx
push eax
push edi
push esi
lea ecx, [esp + 050h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
push eax
mov eax, ebp
and eax, 0Fh
shl eax, 4
mov ecx, ebx
and ecx, 0Fh
add eax, ecx
lea edx, [eax + eax*2]
lea eax, [edx*4 + _ZN6CWorld17ms_aRepeatSectorsE]
push eax
push ebp
push ebx
call near ptr sub_407260
add esp, 8
push eax
call near ptr sub_568ad0
add esp, 028h
pop edi
pop esi
pop ebp
pop ebx
add esp, 05Ch
ret
loc_56a5c8:
mov eax, ebx
mov dword ptr [esp + 070h], ebp
jge near ptr loc_56a6bc
and eax, 0Fh
xor ecx, ecx
test ebx, ebx
setle cl
mov dword ptr [esp + 024h], eax
dec ecx
and ecx, ebx
mov dword ptr [esp + 074h], ecx
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_56a5f0:
mov eax, dword ptr [esp + 074h]
mov ebx, ebp
and ebx, 0Fh
cmp eax, 077h
mov dword ptr [esp + 020h], eax
jl short loc_56a60a
mov dword ptr [esp + 020h], 077h
loc_56a60a:
mov eax, dword ptr [esp + 070h]
xor edx, edx
test eax, eax
setle dl
dec edx
and edx, eax
mov ebp, edx
cmp ebp, 077h
jl short loc_56a624
mov ebp, 077h
loc_56a624:
mov eax, dword ptr [esp + 090h]
mov ecx, dword ptr [esp + 08Ch]
mov edx, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push ecx
mov ecx, dword ptr [esp + 088h]
push edx
mov edx, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push ecx
push edx
push eax
push edi
push esi
lea ecx, [esp + 050h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
imul ebp, ebp, 078h
mov edx, dword ptr [esp + 040h]
push eax
mov eax, dword ptr [esp + 040h]
shl ebx, 4
add ebx, edx
lea ecx, [ebx + ebx*2]
lea edx, [ecx*4 + _ZN6CWorld17ms_aRepeatSectorsE]
add ebp, eax
push edx
lea eax, [ebp*8 + _ZN6CWorld11ms_aSectorsE]
push eax
call near ptr sub_568ad0
add esp, 028h
test al, al
je near ptr loc_56b5c7
mov ebp, dword ptr [esp + 070h]
mov eax, dword ptr [esp + 01Ch]
inc ebp
cmp ebp, eax
mov dword ptr [esp + 070h], ebp
jle near ptr loc_56a5f0
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 05Ch
ret
loc_56a6bc:
and eax, 0Fh
xor ecx, ecx
test ebx, ebx
setle cl
mov dword ptr [esp + 024h], eax
dec ecx
and ecx, ebx
mov dword ptr [esp + 074h], ecx
loc_56a6d1:
mov eax, dword ptr [esp + 074h]
mov ebx, ebp
and ebx, 0Fh
cmp eax, 077h
mov dword ptr [esp + 020h], eax
jl short loc_56a6eb
mov dword ptr [esp + 020h], 077h
loc_56a6eb:
mov eax, dword ptr [esp + 070h]
xor edx, edx
test eax, eax
setle dl
dec edx
and edx, eax
mov ebp, edx
cmp ebp, 077h
jl short loc_56a705
mov ebp, 077h
loc_56a705:
mov eax, dword ptr [esp + 090h]
mov ecx, dword ptr [esp + 08Ch]
mov edx, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push ecx
mov ecx, dword ptr [esp + 088h]
push edx
mov edx, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push ecx
push edx
push eax
push edi
push esi
lea ecx, [esp + 050h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
imul ebp, ebp, 078h
mov edx, dword ptr [esp + 040h]
push eax
mov eax, dword ptr [esp + 040h]
shl ebx, 4
add ebx, edx
lea ecx, [ebx + ebx*2]
lea edx, [ecx*4 + _ZN6CWorld17ms_aRepeatSectorsE]
add ebp, eax
push edx
lea eax, [ebp*8 + _ZN6CWorld11ms_aSectorsE]
push eax
call near ptr sub_568ad0
add esp, 028h
test al, al
je near ptr loc_56b5c7
mov ebp, dword ptr [esp + 070h]
mov eax, dword ptr [esp + 01Ch]
dec ebp
cmp ebp, eax
mov dword ptr [esp + 070h], ebp
jge near ptr loc_56a6d1
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 05Ch
ret
loc_56a79d:
cmp ebp, eax
jne near ptr loc_56a977
cmp ebx, dword ptr [esp + 070h]
mov dword ptr [esp + 074h], ebx
mov eax, ebp
jge near ptr loc_56a896
and eax, 0Fh
xor ecx, ecx
test ebp, ebp
setle cl
mov dword ptr [esp + 024h], eax
dec ecx
and ecx, ebp
mov dword ptr [esp + 010h], ecx
jmp short loc_56a7d0
loc_56a7cc:
mov ebx, dword ptr [esp + 074h]
loc_56a7d0:
xor eax, eax
mov ebp, ebx
and ebp, 0Fh
test ebx, ebx
setle al
dec eax
and eax, ebx
cmp eax, 077h
mov dword ptr [esp + 020h], eax
jl short loc_56a7f0
mov dword ptr [esp + 020h], 077h
loc_56a7f0:
mov ebx, dword ptr [esp + 010h]
cmp ebx, 077h
jl short loc_56a7fe
mov ebx, 077h
loc_56a7fe:
mov edx, dword ptr [esp + 090h]
mov eax, dword ptr [esp + 08Ch]
mov ecx, dword ptr [esp + 088h]
push edx
mov edx, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push ecx
mov ecx, dword ptr [esp + 088h]
push edx
mov edx, dword ptr [esp + 088h]
push eax
push ecx
push edx
push edi
push esi
lea ecx, [esp + 050h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
imul ebx, ebx, 078h
push eax
mov eax, dword ptr [esp + 044h]
shl eax, 4
add eax, ebp
mov ebp, dword ptr [esp + 040h]
lea eax, [eax + eax*2]
lea ecx, [eax*4 + _ZN6CWorld17ms_aRepeatSectorsE]
add ebx, ebp
push ecx
lea edx, [ebx*8 + _ZN6CWorld11ms_aSectorsE]
push edx
call near ptr sub_568ad0
add esp, 028h
test al, al
je near ptr loc_56b5c7
mov eax, dword ptr [esp + 074h]
mov ecx, dword ptr [esp + 070h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 074h], eax
jle near ptr loc_56a7cc
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 05Ch
ret
loc_56a896:
and eax, 0Fh
mov dword ptr [esp + 024h], eax
xor eax, eax
test ebp, ebp
setle al
dec eax
and eax, ebp
mov dword ptr [esp + 010h], eax
jmp short loc_56a8b1
loc_56a8ad:
mov ebx, dword ptr [esp + 074h]
loc_56a8b1:
xor eax, eax
mov ebp, ebx
and ebp, 0Fh
test ebx, ebx
setle al
dec eax
and eax, ebx
cmp eax, 077h
mov dword ptr [esp + 020h], eax
jl short loc_56a8d1
mov dword ptr [esp + 020h], 077h
loc_56a8d1:
mov ebx, dword ptr [esp + 010h]
cmp ebx, 077h
jl short loc_56a8df
mov ebx, 077h
loc_56a8df:
mov ecx, dword ptr [esp + 090h]
mov edx, dword ptr [esp + 08Ch]
mov eax, dword ptr [esp + 088h]
push ecx
mov ecx, dword ptr [esp + 088h]
push edx
mov edx, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push ecx
mov ecx, dword ptr [esp + 088h]
push edx
push eax
push ecx
push edi
push esi
lea ecx, [esp + 050h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
imul ebx, ebx, 078h
push eax
mov eax, dword ptr [esp + 044h]
shl eax, 4
add eax, ebp
mov ebp, dword ptr [esp + 040h]
lea edx, [eax + eax*2]
lea eax, [edx*4 + _ZN6CWorld17ms_aRepeatSectorsE]
add ebx, ebp
push eax
lea ecx, [ebx*8 + _ZN6CWorld11ms_aSectorsE]
push ecx
call near ptr sub_568ad0
add esp, 028h
test al, al
je near ptr loc_56b5c7
mov eax, dword ptr [esp + 074h]
mov ecx, dword ptr [esp + 070h]
dec eax
cmp eax, ecx
mov dword ptr [esp + 074h], eax
jge near ptr loc_56a8ad
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 05Ch
ret
loc_56a977:
fld dword ptr [edi]
sub esp, 8
fcomp dword ptr [esi]
fld dword ptr [edi + 4]
fsub dword ptr [esi + 4]
fnstsw ax
fld dword ptr [edi]
test ah, 041h
fsub dword ptr [esi]
fdivp st(1), st(0)
jne near ptr loc_56afab
fstp dword ptr [esp + 028h]
fld dword ptr [esi]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [edi]
fmul dword ptr ds:[unk_858b38]
mov ebx, eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esi + 4]
fmul dword ptr ds:[unk_858b38]
mov dword ptr [esp + 020h], eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [edi + 4]
fmul dword ptr ds:[unk_858b38]
mov ebp, eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
lea edx, [ebx - 03Bh]
mov dword ptr [esp + 078h], edx
fild dword ptr [esp + 078h]
mov dword ptr [esp + 024h], eax
fmul dword ptr ds:[unk_858b40]
fsub dword ptr [esi]
fmul dword ptr [esp + 028h]
fadd dword ptr [esi + 4]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp ebp, eax
mov dword ptr [esp + 070h], eax
jge near ptr loc_56aaed
mov eax, ebx
and eax, 0Fh
mov dword ptr [esp + 074h], eax
mov edi, edi
loc_56aa60:
mov eax, dword ptr [esp + 090h]
mov ecx, dword ptr [esp + 08Ch]
mov edx, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push ecx
mov ecx, dword ptr [esp + 088h]
push edx
mov edx, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push ecx
push edx
push eax
push edi
push esi
lea ecx, [esp + 050h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
mov ecx, dword ptr [esp + 090h]
push eax
mov eax, ebp
and eax, 0Fh
shl eax, 4
add eax, ecx
lea ecx, [eax + eax*2]
lea edx, [ecx*4 + _ZN6CWorld17ms_aRepeatSectorsE]
push edx
push ebp
push ebx
call near ptr sub_407260
add esp, 8
push eax
call near ptr sub_568ad0
add esp, 028h
test al, al
je near ptr loc_56b5c7
mov eax, dword ptr [esp + 070h]
inc ebp
cmp ebp, eax
jle near ptr loc_56aa60
jmp near ptr loc_56ab88
loc_56aaed:
cmp ebp, dword ptr [esp + 070h]
jl near ptr loc_56ab88
mov eax, ebx
and eax, 0Fh
mov dword ptr [esp + 074h], eax
loc_56ab00:
mov eax, dword ptr [esp + 090h]
mov ecx, dword ptr [esp + 08Ch]
mov edx, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push ecx
mov ecx, dword ptr [esp + 088h]
push edx
mov edx, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push ecx
push edx
push eax
push edi
push esi
lea ecx, [esp + 050h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
mov ecx, dword ptr [esp + 090h]
push eax
mov eax, ebp
and eax, 0Fh
shl eax, 4
add eax, ecx
lea ecx, [eax + eax*2]
lea edx, [ecx*4 + _ZN6CWorld17ms_aRepeatSectorsE]
push edx
push ebp
push ebx
call near ptr sub_407260
add esp, 8
push eax
call near ptr sub_568ad0
add esp, 028h
test al, al
je near ptr loc_56b5c7
mov eax, dword ptr [esp + 070h]
dec ebp
cmp ebp, eax
jge near ptr loc_56ab00
loc_56ab88:
mov eax, dword ptr [esp + 018h]
mov ebp, dword ptr [esp + 070h]
inc ebx
cmp ebx, eax
mov dword ptr [esp + 074h], ebx
jge near ptr loc_56add9
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_56aba0:
mov eax, dword ptr [esp + 074h]
add eax, -03Bh
mov dword ptr [esp + 070h], eax
fild dword ptr [esp + 070h]
sub esp, 8
fmul dword ptr ds:[unk_858b40]
fsub dword ptr [esi]
fmul dword ptr [esp + 028h]
fadd dword ptr [esi + 4]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp ebp, eax
mov dword ptr [esp + 070h], eax
jge near ptr loc_56acd5
mov eax, dword ptr [esp + 074h]
mov ecx, eax
and ecx, 0Fh
mov dword ptr [esp + 028h], ecx
xor ecx, ecx
test eax, eax
setle cl
mov dword ptr [esp + 010h], ebp
mov ebx, ebp
dec ecx
and ecx, eax
mov dword ptr [esp + 014h], ecx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_56ac10:
mov eax, dword ptr [esp + 014h]
and ebx, 0Fh
cmp eax, 077h
mov dword ptr [esp + 024h], eax
jl short loc_56ac28
mov dword ptr [esp + 024h], 077h
loc_56ac28:
mov eax, dword ptr [esp + 010h]
xor edx, edx
test eax, eax
setle dl
dec edx
and edx, eax
mov ebp, edx
cmp ebp, 077h
jl short loc_56ac42
mov ebp, 077h
loc_56ac42:
mov eax, dword ptr [esp + 090h]
mov ecx, dword ptr [esp + 08Ch]
mov edx, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push ecx
mov ecx, dword ptr [esp + 088h]
push edx
mov edx, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push ecx
push edx
push eax
push edi
push esi
lea ecx, [esp + 050h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
imul ebp, ebp, 078h
mov edx, dword ptr [esp + 044h]
push eax
mov eax, dword ptr [esp + 044h]
shl ebx, 4
add ebx, edx
lea ecx, [ebx + ebx*2]
lea edx, [ecx*4 + _ZN6CWorld17ms_aRepeatSectorsE]
add ebp, eax
push edx
lea eax, [ebp*8 + _ZN6CWorld11ms_aSectorsE]
push eax
call near ptr sub_568ad0
add esp, 028h
test al, al
je near ptr loc_56b5c7
mov ebx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 070h]
inc ebx
cmp ebx, eax
mov dword ptr [esp + 010h], ebx
jle near ptr loc_56ac10
jmp near ptr loc_56adbe
loc_56acd5:
cmp ebp, eax
mov ebx, ebp
mov dword ptr [esp + 010h], ebx
jl near ptr loc_56adbe
mov ecx, dword ptr [esp + 074h]
xor edx, edx
mov eax, ecx
and eax, 0Fh
test ecx, ecx
setle dl
mov dword ptr [esp + 028h], eax
dec edx
and edx, ecx
mov dword ptr [esp + 014h], edx
mov edi, edi
loc_56ad00:
mov eax, dword ptr [esp + 014h]
and ebx, 0Fh
cmp eax, 077h
mov dword ptr [esp + 024h], eax
jl short loc_56ad18
mov dword ptr [esp + 024h], 077h
loc_56ad18:
mov eax, dword ptr [esp + 010h]
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and ecx, eax
mov ebp, ecx
cmp ebp, 077h
jl short loc_56ad32
mov ebp, 077h
loc_56ad32:
mov edx, dword ptr [esp + 090h]
mov eax, dword ptr [esp + 08Ch]
mov ecx, dword ptr [esp + 088h]
push edx
mov edx, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push ecx
mov ecx, dword ptr [esp + 088h]
push edx
mov edx, dword ptr [esp + 088h]
push eax
push ecx
push edx
push edi
push esi
lea ecx, [esp + 070h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
imul ebp, ebp, 078h
push eax
mov eax, dword ptr [esp + 048h]
shl ebx, 4
add ebx, eax
lea eax, [ebx + ebx*2]
lea ecx, [eax*4 + _ZN6CWorld17ms_aRepeatSectorsE]
add ebp, dword ptr [esp + 044h]
push ecx
lea edx, [ebp*8 + _ZN6CWorld11ms_aSectorsE]
push edx
call near ptr sub_568ad0
add esp, 028h
test al, al
je near ptr loc_56b5c7
mov ebx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 070h]
dec ebx
cmp ebx, eax
mov dword ptr [esp + 010h], ebx
jge near ptr loc_56ad00
loc_56adbe:
mov eax, dword ptr [esp + 074h]
mov ecx, dword ptr [esp + 018h]
mov ebp, dword ptr [esp + 070h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 074h], eax
jl near ptr loc_56aba0
mov eax, ecx
loc_56add9:
mov ecx, dword ptr [esp + 01Ch]
mov ebx, ebp
cmp ebp, ecx
mov dword ptr [esp + 070h], ebx
mov ecx, eax
jge near ptr loc_56aecc
and ecx, 0Fh
mov dword ptr [esp + 028h], ecx
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and ecx, eax
mov dword ptr [esp + 074h], ecx
loc_56ae02:
mov eax, dword ptr [esp + 074h]
and ebx, 0Fh
cmp eax, 077h
mov dword ptr [esp + 024h], eax
jl short loc_56ae1a
mov dword ptr [esp + 024h], 077h
loc_56ae1a:
mov eax, dword ptr [esp + 070h]
xor edx, edx
test eax, eax
setle dl
dec edx
and edx, eax
mov ebp, edx
cmp ebp, 077h
jl short loc_56ae34
mov ebp, 077h
loc_56ae34:
mov eax, dword ptr [esp + 090h]
mov ecx, dword ptr [esp + 08Ch]
mov edx, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push ecx
mov ecx, dword ptr [esp + 088h]
push edx
mov edx, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push ecx
push edx
push eax
push edi
push esi
lea ecx, [esp + 070h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
imul ebp, ebp, 078h
mov edx, dword ptr [esp + 044h]
push eax
mov eax, dword ptr [esp + 044h]
shl ebx, 4
add ebx, edx
lea ecx, [ebx + ebx*2]
lea edx, [ecx*4 + _ZN6CWorld17ms_aRepeatSectorsE]
add ebp, eax
push edx
lea eax, [ebp*8 + _ZN6CWorld11ms_aSectorsE]
push eax
call near ptr sub_568ad0
add esp, 028h
test al, al
je near ptr loc_56b5c7
mov ebx, dword ptr [esp + 070h]
mov eax, dword ptr [esp + 01Ch]
inc ebx
cmp ebx, eax
mov dword ptr [esp + 070h], ebx
jle near ptr loc_56ae02
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 05Ch
ret
loc_56aecc:
and ecx, 0Fh
mov dword ptr [esp + 028h], ecx
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and ecx, eax
mov dword ptr [esp + 074h], ecx
loc_56aee1:
mov eax, dword ptr [esp + 074h]
and ebx, 0Fh
cmp eax, 077h
mov dword ptr [esp + 024h], eax
jl short loc_56aef9
mov dword ptr [esp + 024h], 077h
loc_56aef9:
mov eax, dword ptr [esp + 070h]
xor edx, edx
test eax, eax
setle dl
dec edx
and edx, eax
mov ebp, edx
cmp ebp, 077h
jl short loc_56af13
mov ebp, 077h
loc_56af13:
mov eax, dword ptr [esp + 090h]
mov ecx, dword ptr [esp + 08Ch]
mov edx, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push ecx
mov ecx, dword ptr [esp + 088h]
push edx
mov edx, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push ecx
push edx
push eax
push edi
push esi
lea ecx, [esp + 070h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
imul ebp, ebp, 078h
mov edx, dword ptr [esp + 044h]
push eax
mov eax, dword ptr [esp + 044h]
shl ebx, 4
add ebx, edx
lea ecx, [ebx + ebx*2]
lea edx, [ecx*4 + _ZN6CWorld17ms_aRepeatSectorsE]
add ebp, eax
push edx
lea eax, [ebp*8 + _ZN6CWorld11ms_aSectorsE]
push eax
call near ptr sub_568ad0
add esp, 028h
test al, al
je near ptr loc_56b5c7
mov ebx, dword ptr [esp + 070h]
mov eax, dword ptr [esp + 01Ch]
dec ebx
cmp ebx, eax
mov dword ptr [esp + 070h], ebx
jge near ptr loc_56aee1
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 05Ch
ret
loc_56afab:
fstp dword ptr [esp + 02Ch]
fld dword ptr [esi]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [edi]
fmul dword ptr ds:[unk_858b38]
mov ebx, eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esi + 4]
fmul dword ptr ds:[unk_858b38]
mov dword ptr [esp + 01Ch], eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [edi + 4]
fmul dword ptr ds:[unk_858b38]
mov ebp, eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
lea ecx, [ebx - 03Ch]
mov dword ptr [esp + 078h], ecx
fild dword ptr [esp + 078h]
mov dword ptr [esp + 028h], eax
fmul dword ptr ds:[unk_858b40]
fsub dword ptr [esi]
fmul dword ptr [esp + 02Ch]
fadd dword ptr [esi + 4]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp ebp, eax
mov dword ptr [esp + 070h], eax
jge near ptr loc_56b10d
mov eax, ebx
and eax, 0Fh
mov dword ptr [esp + 074h], eax
jmp short loc_56b080
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_56b080:
mov edx, dword ptr [esp + 090h]
mov eax, dword ptr [esp + 08Ch]
mov ecx, dword ptr [esp + 088h]
push edx
mov edx, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push ecx
mov ecx, dword ptr [esp + 088h]
push edx
mov edx, dword ptr [esp + 088h]
push eax
push ecx
push edx
push edi
push esi
lea ecx, [esp + 070h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
mov ecx, dword ptr [esp + 090h]
push eax
mov eax, ebp
and eax, 0Fh
shl eax, 4
add eax, ecx
lea eax, [eax + eax*2]
lea ecx, [eax*4 + _ZN6CWorld17ms_aRepeatSectorsE]
push ecx
push ebp
push ebx
call near ptr sub_407260
add esp, 8
push eax
call near ptr sub_568ad0
add esp, 028h
test al, al
je near ptr loc_56b5c7
mov eax, dword ptr [esp + 070h]
inc ebp
cmp ebp, eax
jle near ptr loc_56b080
jmp near ptr loc_56b1a8
loc_56b10d:
cmp ebp, dword ptr [esp + 070h]
jl near ptr loc_56b1a8
mov eax, ebx
and eax, 0Fh
mov dword ptr [esp + 074h], eax
loc_56b120:
mov edx, dword ptr [esp + 090h]
mov eax, dword ptr [esp + 08Ch]
mov ecx, dword ptr [esp + 088h]
push edx
mov edx, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push ecx
mov ecx, dword ptr [esp + 088h]
push edx
mov edx, dword ptr [esp + 088h]
push eax
push ecx
push edx
push edi
push esi
lea ecx, [esp + 070h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
mov ecx, dword ptr [esp + 090h]
push eax
mov eax, ebp
and eax, 0Fh
shl eax, 4
add eax, ecx
lea eax, [eax + eax*2]
lea ecx, [eax*4 + _ZN6CWorld17ms_aRepeatSectorsE]
push ecx
push ebp
push ebx
call near ptr sub_407260
add esp, 8
push eax
call near ptr sub_568ad0
add esp, 028h
test al, al
je near ptr loc_56b5c7
mov eax, dword ptr [esp + 070h]
dec ebp
cmp ebp, eax
jge near ptr loc_56b120
loc_56b1a8:
mov eax, dword ptr [esp + 014h]
mov ebp, dword ptr [esp + 070h]
dec ebx
cmp ebx, eax
mov dword ptr [esp + 074h], ebx
jle near ptr loc_56b3f9
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_56b1c0:
mov edx, dword ptr [esp + 074h]
add edx, -03Ch
mov dword ptr [esp + 070h], edx
fild dword ptr [esp + 070h]
sub esp, 8
fmul dword ptr ds:[unk_858b40]
fsub dword ptr [esi]
fmul dword ptr [esp + 02Ch]
fadd dword ptr [esi + 4]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp ebp, eax
mov dword ptr [esp + 070h], eax
jge near ptr loc_56b2f5
mov eax, dword ptr [esp + 074h]
mov ecx, eax
and ecx, 0Fh
mov dword ptr [esp + 028h], ecx
xor ecx, ecx
test eax, eax
setle cl
mov dword ptr [esp + 010h], ebp
mov ebx, ebp
dec ecx
and ecx, eax
mov dword ptr [esp + 01Ch], ecx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_56b230:
mov eax, dword ptr [esp + 01Ch]
and ebx, 0Fh
cmp eax, 077h
mov dword ptr [esp + 018h], eax
jl short loc_56b248
mov dword ptr [esp + 018h], 077h
loc_56b248:
mov eax, dword ptr [esp + 010h]
xor edx, edx
test eax, eax
setle dl
dec edx
and edx, eax
mov ebp, edx
cmp ebp, 077h
jl short loc_56b262
mov ebp, 077h
loc_56b262:
mov eax, dword ptr [esp + 090h]
mov ecx, dword ptr [esp + 08Ch]
mov edx, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push ecx
mov ecx, dword ptr [esp + 088h]
push edx
mov edx, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push ecx
push edx
push eax
push edi
push esi
lea ecx, [esp + 070h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
imul ebp, ebp, 078h
mov edx, dword ptr [esp + 044h]
push eax
mov eax, dword ptr [esp + 038h]
shl ebx, 4
add ebx, edx
lea ecx, [ebx + ebx*2]
lea edx, [ecx*4 + _ZN6CWorld17ms_aRepeatSectorsE]
add ebp, eax
push edx
lea eax, [ebp*8 + _ZN6CWorld11ms_aSectorsE]
push eax
call near ptr sub_568ad0
add esp, 028h
test al, al
je near ptr loc_56b5c7
mov ebx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 070h]
inc ebx
cmp ebx, eax
mov dword ptr [esp + 010h], ebx
jle near ptr loc_56b230
jmp near ptr loc_56b3de
loc_56b2f5:
cmp ebp, eax
mov ebx, ebp
mov dword ptr [esp + 018h], ebx
jl near ptr loc_56b3de
mov ecx, dword ptr [esp + 074h]
xor edx, edx
mov eax, ecx
and eax, 0Fh
test ecx, ecx
setle dl
mov dword ptr [esp + 028h], eax
dec edx
and edx, ecx
mov dword ptr [esp + 01Ch], edx
mov edi, edi
loc_56b320:
mov eax, dword ptr [esp + 01Ch]
and ebx, 0Fh
cmp eax, 077h
mov dword ptr [esp + 010h], eax
jl short loc_56b338
mov dword ptr [esp + 010h], 077h
loc_56b338:
mov eax, dword ptr [esp + 018h]
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and ecx, eax
mov ebp, ecx
cmp ebp, 077h
jl short loc_56b352
mov ebp, 077h
loc_56b352:
mov edx, dword ptr [esp + 090h]
mov eax, dword ptr [esp + 08Ch]
mov ecx, dword ptr [esp + 088h]
push edx
mov edx, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push ecx
mov ecx, dword ptr [esp + 088h]
push edx
mov edx, dword ptr [esp + 088h]
push eax
push ecx
push edx
push edi
push esi
lea ecx, [esp + 050h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
imul ebp, ebp, 078h
push eax
mov eax, dword ptr [esp + 048h]
shl ebx, 4
add ebx, eax
lea eax, [ebx + ebx*2]
lea ecx, [eax*4 + _ZN6CWorld17ms_aRepeatSectorsE]
add ebp, dword ptr [esp + 030h]
push ecx
lea edx, [ebp*8 + _ZN6CWorld11ms_aSectorsE]
push edx
call near ptr sub_568ad0
add esp, 028h
test al, al
je near ptr loc_56b5c7
mov ebx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 070h]
dec ebx
cmp ebx, eax
mov dword ptr [esp + 018h], ebx
jge near ptr loc_56b320
loc_56b3de:
mov eax, dword ptr [esp + 074h]
mov ecx, dword ptr [esp + 014h]
mov ebp, dword ptr [esp + 070h]
dec eax
cmp eax, ecx
mov dword ptr [esp + 074h], eax
jg near ptr loc_56b1c0
mov eax, ecx
loc_56b3f9:
mov ecx, dword ptr [esp + 020h]
mov ebx, ebp
cmp ebp, ecx
mov dword ptr [esp + 070h], ebx
mov ecx, eax
jge near ptr loc_56b4ec
and ecx, 0Fh
mov dword ptr [esp + 028h], ecx
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and ecx, eax
mov dword ptr [esp + 074h], ecx
loc_56b422:
mov eax, dword ptr [esp + 074h]
and ebx, 0Fh
cmp eax, 077h
mov dword ptr [esp + 024h], eax
jl short loc_56b43a
mov dword ptr [esp + 024h], 077h
loc_56b43a:
mov eax, dword ptr [esp + 070h]
xor edx, edx
test eax, eax
setle dl
dec edx
and edx, eax
mov ebp, edx
cmp ebp, 077h
jl short loc_56b454
mov ebp, 077h
loc_56b454:
mov eax, dword ptr [esp + 090h]
mov ecx, dword ptr [esp + 08Ch]
mov edx, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push ecx
mov ecx, dword ptr [esp + 088h]
push edx
mov edx, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push ecx
push edx
push eax
push edi
push esi
lea ecx, [esp + 070h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
imul ebp, ebp, 078h
mov edx, dword ptr [esp + 044h]
push eax
mov eax, dword ptr [esp + 044h]
shl ebx, 4
add ebx, edx
lea ecx, [ebx + ebx*2]
lea edx, [ecx*4 + _ZN6CWorld17ms_aRepeatSectorsE]
add ebp, eax
push edx
lea eax, [ebp*8 + _ZN6CWorld11ms_aSectorsE]
push eax
call near ptr sub_568ad0
add esp, 028h
test al, al
je near ptr loc_56b5c7
mov ebx, dword ptr [esp + 070h]
mov eax, dword ptr [esp + 020h]
inc ebx
cmp ebx, eax
mov dword ptr [esp + 070h], ebx
jle near ptr loc_56b422
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 05Ch
ret
loc_56b4ec:
and ecx, 0Fh
mov dword ptr [esp + 028h], ecx
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and ecx, eax
mov dword ptr [esp + 074h], ecx
loc_56b501:
mov eax, dword ptr [esp + 074h]
and ebx, 0Fh
cmp eax, 077h
mov dword ptr [esp + 024h], eax
jl short loc_56b519
mov dword ptr [esp + 024h], 077h
loc_56b519:
mov eax, dword ptr [esp + 070h]
xor edx, edx
test eax, eax
setle dl
dec edx
and edx, eax
mov ebp, edx
cmp ebp, 077h
jl short loc_56b533
mov ebp, 077h
loc_56b533:
mov eax, dword ptr [esp + 090h]
mov ecx, dword ptr [esp + 08Ch]
mov edx, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push ecx
mov ecx, dword ptr [esp + 088h]
push edx
mov edx, dword ptr [esp + 088h]
push eax
mov eax, dword ptr [esp + 088h]
push ecx
push edx
push eax
push edi
push esi
lea ecx, [esp + 070h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
imul ebp, ebp, 078h
mov edx, dword ptr [esp + 044h]
push eax
mov eax, dword ptr [esp + 044h]
shl ebx, 4
add ebx, edx
lea ecx, [ebx + ebx*2]
lea edx, [ecx*4 + _ZN6CWorld17ms_aRepeatSectorsE]
add ebp, eax
push edx
lea eax, [ebp*8 + _ZN6CWorld11ms_aSectorsE]
push eax
call near ptr sub_568ad0
add esp, 028h
test al, al
je short loc_56b5c7
mov ebx, dword ptr [esp + 070h]
mov eax, dword ptr [esp + 020h]
dec ebx
cmp ebx, eax
mov dword ptr [esp + 070h], ebx
jge near ptr loc_56b501
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 05Ch
ret
loc_56b5c7:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 05Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
