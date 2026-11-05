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
extern fOne:byte
extern sub_407260:near
extern sub_56b5e0:near
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_858b40:byte
extern unk_b7cd60:byte
public _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb
public loc_56ba17
public loc_56ba25
public loc_56bb81
public loc_56bba2
public loc_56bbc0
public loc_56bbd6
public loc_56bc80
public loc_56bc95
public loc_56bcb3
public loc_56bcc9
public loc_56bd73
public loc_56bda2
public loc_56bda6
public loc_56bdca
public loc_56bdd8
public loc_56be86
public loc_56be9d
public loc_56bea1
public loc_56bec5
public loc_56bed3
public loc_56bf7f
public loc_56c080
public loc_56c130
public loc_56c150
public loc_56c1fb
public loc_56c214
public loc_56c290
public loc_56c2ae
public loc_56c2c4
public loc_56c36e
public loc_56c391
public loc_56c3af
public loc_56c3c5
public loc_56c46d
public loc_56c471
public loc_56c48a
public loc_56c4b5
public loc_56c4d3
public loc_56c4e9
public loc_56c596
public loc_56c5b0
public loc_56c5ce
public loc_56c5e4
public loc_56c691
public loc_56c780
public loc_56c833
public loc_56c850
public loc_56c8fe
public loc_56c920
public loc_56c996
public loc_56c9b4
public loc_56c9ca
public loc_56ca77
public loc_56caa0
public loc_56cabe
public loc_56cad4
public loc_56cb79
public loc_56cb7d
public loc_56cb96
public loc_56cbc5
public loc_56cbc9
public loc_56cbe3
public loc_56cbf9
public loc_56cca6
public loc_56ccd0
public loc_56ccee
public loc_56cd04
public loc_56cdac
public loc_56cdcd
.text segment byte public use32 'CODE'
_ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb:
sub esp, 060h
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
jae short loc_56ba17
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_56ba25
loc_56ba17:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_56ba25:
push ebx
mov ebx, dword ptr [esp + 074h]
push ebp
push esi
mov esi, dword ptr [esp + 070h]
mov dword ptr ds:[unk_b7cd60], 0
mov dword ptr [ebx], 0
fld dword ptr [esi]
fmul dword ptr ds:[unk_858b38]
push edi
sub esp, 8
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esi + 4]
fmul dword ptr ds:[unk_858b38]
mov ebp, eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
mov edi, dword ptr [esp + 080h]
fld dword ptr [edi]
mov dword ptr [esp + 01Ch], eax
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [edi + 4]
fmul dword ptr ds:[unk_858b38]
mov dword ptr [esp + 07Ch], eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp ebp, dword ptr [esp + 074h]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 080h], 03F800000h
jne near ptr loc_56bd73
cmp ecx, eax
jne near ptr loc_56bb81
mov eax, dword ptr [esp + 0A0h]
mov ecx, dword ptr [esp + 09Ch]
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
mov ecx, dword ptr [esp + 098h]
push edx
push eax
mov eax, dword ptr [esp + 098h]
push ecx
push ebx
lea edx, [esp + 0A4h]
push edx
push eax
push edi
push esi
lea ecx, [esp + 064h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
mov ecx, dword ptr [esp + 040h]
push eax
mov eax, ecx
and eax, 0Fh
shl eax, 4
mov edx, ebp
and edx, 0Fh
add eax, edx
lea eax, [eax + eax*2]
lea edx, [eax*4 + _ZN6CWorld17ms_aRepeatSectorsE]
push edx
push ecx
push ebp
call near ptr sub_407260
add esp, 8
push eax
call near ptr sub_56b5e0
add esp, 038h
pop edi
pop esi
pop ebp
pop ebx
add esp, 060h
ret
loc_56bb81:
mov eax, ebp
mov dword ptr [esp + 074h], ecx
jge near ptr loc_56bc80
and eax, 0Fh
mov dword ptr [esp + 028h], eax
xor eax, eax
test ebp, ebp
setle al
dec eax
and eax, ebp
mov dword ptr [esp + 078h], eax
loc_56bba2:
mov eax, dword ptr [esp + 074h]
mov ecx, dword ptr [esp + 078h]
mov ebp, eax
mov edx, 077h
and ebp, 0Fh
cmp ecx, edx
mov dword ptr [esp + 018h], ecx
jl short loc_56bbc0
mov dword ptr [esp + 018h], edx
loc_56bbc0:
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and eax, ecx
cmp eax, edx
mov dword ptr [esp + 01Ch], eax
jl short loc_56bbd6
mov dword ptr [esp + 01Ch], edx
loc_56bbd6:
mov edx, dword ptr [esp + 0A0h]
mov eax, dword ptr [esp + 09Ch]
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
push edx
mov edx, dword ptr [esp + 098h]
push eax
push ebx
lea ecx, [esp + 0A4h]
push ecx
push edx
push edi
push esi
lea ecx, [esp + 064h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
push eax
mov eax, dword ptr [esp + 058h]
shl ebp, 4
add ebp, eax
lea eax, [ebp + ebp*2]
lea ecx, [eax*4 + _ZN6CWorld17ms_aRepeatSectorsE]
mov eax, dword ptr [esp + 04Ch]
imul eax, eax, 078h
push ecx
add eax, dword ptr [esp + 04Ch]
lea edx, [eax*8 + _ZN6CWorld11ms_aSectorsE]
push edx
call near ptr sub_56b5e0
mov eax, dword ptr [esp + 0ACh]
mov ecx, dword ptr [esp + 048h]
add esp, 038h
inc eax
cmp eax, ecx
mov dword ptr [esp + 074h], eax
jle near ptr loc_56bba2
jmp near ptr loc_56cdac
loc_56bc80:
and eax, 0Fh
mov dword ptr [esp + 028h], eax
xor eax, eax
test ebp, ebp
setle al
dec eax
and eax, ebp
mov dword ptr [esp + 078h], eax
loc_56bc95:
mov eax, dword ptr [esp + 074h]
mov ecx, dword ptr [esp + 078h]
mov ebp, eax
mov edx, 077h
and ebp, 0Fh
cmp ecx, edx
mov dword ptr [esp + 018h], ecx
jl short loc_56bcb3
mov dword ptr [esp + 018h], edx
loc_56bcb3:
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and eax, ecx
cmp eax, edx
mov dword ptr [esp + 01Ch], eax
jl short loc_56bcc9
mov dword ptr [esp + 01Ch], edx
loc_56bcc9:
mov edx, dword ptr [esp + 0A0h]
mov eax, dword ptr [esp + 09Ch]
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
push edx
mov edx, dword ptr [esp + 098h]
push eax
push ebx
lea ecx, [esp + 0A4h]
push ecx
push edx
push edi
push esi
lea ecx, [esp + 064h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
push eax
mov eax, dword ptr [esp + 058h]
shl ebp, 4
add ebp, eax
lea eax, [ebp + ebp*2]
lea ecx, [eax*4 + _ZN6CWorld17ms_aRepeatSectorsE]
mov eax, dword ptr [esp + 04Ch]
imul eax, eax, 078h
push ecx
add eax, dword ptr [esp + 04Ch]
lea edx, [eax*8 + _ZN6CWorld11ms_aSectorsE]
push edx
call near ptr sub_56b5e0
mov eax, dword ptr [esp + 0ACh]
mov ecx, dword ptr [esp + 048h]
add esp, 038h
dec eax
cmp eax, ecx
mov dword ptr [esp + 074h], eax
jge near ptr loc_56bc95
jmp near ptr loc_56cdac
loc_56bd73:
cmp ecx, eax
jne near ptr loc_56bf7f
cmp ebp, dword ptr [esp + 074h]
mov dword ptr [esp + 078h], ebp
mov eax, ecx
jge near ptr loc_56be86
and eax, 0Fh
mov dword ptr [esp + 028h], eax
xor eax, eax
test ecx, ecx
setle al
dec eax
and eax, ecx
mov dword ptr [esp + 014h], eax
jmp short loc_56bda6
loc_56bda2:
mov ebp, dword ptr [esp + 078h]
loc_56bda6:
mov eax, ebp
and eax, 0Fh
mov dword ptr [esp + 024h], eax
xor eax, eax
test ebp, ebp
setle al
dec eax
and eax, ebp
cmp eax, 077h
mov dword ptr [esp + 01Ch], eax
jl short loc_56bdca
mov dword ptr [esp + 01Ch], 077h
loc_56bdca:
mov ebp, dword ptr [esp + 014h]
cmp ebp, 077h
jl short loc_56bdd8
mov ebp, 077h
loc_56bdd8:
mov ecx, dword ptr [esp + 0A0h]
mov edx, dword ptr [esp + 09Ch]
mov eax, dword ptr [esp + 098h]
push ecx
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
push ecx
mov ecx, dword ptr [esp + 098h]
push edx
push ebx
lea eax, [esp + 0A4h]
push eax
push ecx
push edi
push esi
lea ecx, [esp + 064h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
imul ebp, ebp, 078h
mov ecx, dword ptr [esp + 050h]
push eax
mov eax, dword ptr [esp + 058h]
shl eax, 4
add eax, ecx
mov ecx, dword ptr [esp + 04Ch]
lea edx, [eax + eax*2]
lea eax, [edx*4 + _ZN6CWorld17ms_aRepeatSectorsE]
add ebp, ecx
push eax
lea ecx, [ebp*8 + _ZN6CWorld11ms_aSectorsE]
push ecx
call near ptr sub_56b5e0
mov eax, dword ptr [esp + 0B0h]
mov ecx, dword ptr [esp + 0ACh]
add esp, 038h
inc eax
cmp eax, ecx
mov dword ptr [esp + 078h], eax
jle near ptr loc_56bda2
jmp near ptr loc_56cdac
loc_56be86:
and eax, 0Fh
xor edx, edx
test ecx, ecx
setle dl
mov dword ptr [esp + 028h], eax
dec edx
and edx, ecx
mov dword ptr [esp + 014h], edx
jmp short loc_56bea1
loc_56be9d:
mov ebp, dword ptr [esp + 078h]
loc_56bea1:
mov eax, ebp
and eax, 0Fh
mov dword ptr [esp + 024h], eax
xor eax, eax
test ebp, ebp
setle al
dec eax
and eax, ebp
cmp eax, 077h
mov dword ptr [esp + 01Ch], eax
jl short loc_56bec5
mov dword ptr [esp + 01Ch], 077h
loc_56bec5:
mov ebp, dword ptr [esp + 014h]
cmp ebp, 077h
jl short loc_56bed3
mov ebp, 077h
loc_56bed3:
mov eax, dword ptr [esp + 0A0h]
mov ecx, dword ptr [esp + 09Ch]
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
mov ecx, dword ptr [esp + 098h]
push edx
push eax
mov eax, dword ptr [esp + 098h]
push ecx
push ebx
lea edx, [esp + 0A4h]
push edx
push eax
push edi
push esi
lea ecx, [esp + 064h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
imul ebp, ebp, 078h
mov ecx, dword ptr [esp + 050h]
push eax
mov eax, dword ptr [esp + 058h]
shl eax, 4
add eax, ecx
lea ecx, [eax + eax*2]
lea edx, [ecx*4 + _ZN6CWorld17ms_aRepeatSectorsE]
push edx
add ebp, dword ptr [esp + 050h]
lea eax, [ebp*8 + _ZN6CWorld11ms_aSectorsE]
push eax
call near ptr sub_56b5e0
mov eax, dword ptr [esp + 0B0h]
mov ecx, dword ptr [esp + 0ACh]
add esp, 038h
dec eax
cmp eax, ecx
mov dword ptr [esp + 078h], eax
jge near ptr loc_56be9d
jmp near ptr loc_56cdac
loc_56bf7f:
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
jne near ptr loc_56c691
fstp dword ptr [esp + 028h]
fld dword ptr [esi]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [edi]
fmul dword ptr ds:[unk_858b38]
mov ebp, eax
mov dword ptr [esp + 080h], ebp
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
mov dword ptr [esp + 07Ch], eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
add ebp, -03Bh
mov dword ptr [esp + 030h], ebp
fild dword ptr [esp + 030h]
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
mov ebp, eax
mov eax, dword ptr [esp + 074h]
cmp ebp, eax
mov dword ptr [esp + 074h], eax
jle near ptr loc_56c130
cmp eax, ebp
jg near ptr loc_56c1fb
mov eax, dword ptr [esp + 078h]
and eax, 0Fh
mov dword ptr [esp + 010h], eax
nop
loc_56c080:
mov ecx, dword ptr [esp + 0A0h]
mov edx, dword ptr [esp + 09Ch]
mov eax, dword ptr [esp + 098h]
push ecx
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
push ecx
mov ecx, dword ptr [esp + 098h]
push edx
push ebx
lea eax, [esp + 0A4h]
push eax
push ecx
push edi
push esi
lea ecx, [esp + 064h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
mov ecx, dword ptr [esp + 0A0h]
mov edx, dword ptr [esp + 03Ch]
push eax
mov eax, ecx
and eax, 0Fh
shl eax, 4
add eax, edx
lea edx, [eax + eax*2]
lea eax, [edx*4 + _ZN6CWorld17ms_aRepeatSectorsE]
push eax
push ecx
mov ecx, dword ptr [esp + 0B0h]
push ecx
call near ptr sub_407260
add esp, 8
push eax
call near ptr sub_56b5e0
mov eax, dword ptr [esp + 0ACh]
add esp, 038h
inc eax
cmp eax, ebp
mov dword ptr [esp + 074h], eax
jle near ptr loc_56c080
jmp near ptr loc_56c1fb
loc_56c130:
cmp eax, ebp
jl near ptr loc_56c1fb
mov eax, dword ptr [esp + 078h]
and eax, 0Fh
mov dword ptr [esp + 010h], eax
jmp short loc_56c150
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_56c150:
mov edx, dword ptr [esp + 0A0h]
mov eax, dword ptr [esp + 09Ch]
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
push edx
mov edx, dword ptr [esp + 098h]
push eax
push ebx
lea ecx, [esp + 0A4h]
push ecx
push edx
push edi
push esi
lea ecx, [esp + 064h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
mov ecx, dword ptr [esp + 0A0h]
mov edx, dword ptr [esp + 03Ch]
push eax
mov eax, ecx
and eax, 0Fh
shl eax, 4
add eax, edx
lea eax, [eax + eax*2]
lea edx, [eax*4 + _ZN6CWorld17ms_aRepeatSectorsE]
mov eax, dword ptr [esp + 0A8h]
push edx
push ecx
push eax
call near ptr sub_407260
add esp, 8
push eax
call near ptr sub_56b5e0
mov eax, dword ptr [esp + 0ACh]
add esp, 038h
dec eax
cmp eax, ebp
mov dword ptr [esp + 074h], eax
jge near ptr loc_56c150
loc_56c1fb:
mov eax, dword ptr [esp + 078h]
mov ecx, dword ptr [esp + 014h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 074h], ebp
mov dword ptr [esp + 078h], eax
jge near ptr loc_56c48a
loc_56c214:
mov ecx, dword ptr [esp + 078h]
add ecx, -03Bh
mov dword ptr [esp + 028h], ecx
fild dword ptr [esp + 028h]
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
mov ebp, eax
mov eax, dword ptr [esp + 074h]
cmp ebp, eax
mov dword ptr [esp + 010h], ebp
mov dword ptr [esp + 074h], eax
jle near ptr loc_56c36e
cmp eax, ebp
jg near ptr loc_56c471
mov ecx, dword ptr [esp + 078h]
xor edx, edx
mov eax, ecx
and eax, 0Fh
test ecx, ecx
setle dl
mov dword ptr [esp + 02Ch], eax
dec edx
and edx, ecx
mov dword ptr [esp + 018h], edx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_56c290:
mov eax, dword ptr [esp + 074h]
mov ecx, dword ptr [esp + 018h]
mov ebp, eax
mov edx, 077h
and ebp, 0Fh
cmp ecx, edx
mov dword ptr [esp + 028h], ecx
jl short loc_56c2ae
mov dword ptr [esp + 028h], edx
loc_56c2ae:
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and eax, ecx
cmp eax, edx
mov dword ptr [esp + 024h], eax
jl short loc_56c2c4
mov dword ptr [esp + 024h], edx
loc_56c2c4:
mov edx, dword ptr [esp + 0A0h]
mov eax, dword ptr [esp + 09Ch]
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
push edx
mov edx, dword ptr [esp + 098h]
push eax
push ebx
lea ecx, [esp + 0A4h]
push ecx
push edx
push edi
push esi
lea ecx, [esp + 064h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
push eax
mov eax, dword ptr [esp + 05Ch]
shl ebp, 4
add ebp, eax
lea eax, [ebp + ebp*2]
lea ecx, [eax*4 + _ZN6CWorld17ms_aRepeatSectorsE]
mov eax, dword ptr [esp + 054h]
imul eax, eax, 078h
push ecx
add eax, dword ptr [esp + 05Ch]
lea edx, [eax*8 + _ZN6CWorld11ms_aSectorsE]
push edx
call near ptr sub_56b5e0
mov eax, dword ptr [esp + 0ACh]
mov ecx, dword ptr [esp + 048h]
add esp, 038h
inc eax
cmp eax, ecx
mov dword ptr [esp + 074h], eax
jle near ptr loc_56c290
jmp near ptr loc_56c46d
loc_56c36e:
cmp eax, ebp
jl near ptr loc_56c471
mov ecx, dword ptr [esp + 078h]
mov eax, ecx
and eax, 0Fh
mov dword ptr [esp + 02Ch], eax
xor eax, eax
test ecx, ecx
setle al
dec eax
and eax, ecx
mov dword ptr [esp + 018h], eax
loc_56c391:
mov eax, dword ptr [esp + 074h]
mov ecx, dword ptr [esp + 018h]
mov ebp, eax
mov edx, 077h
and ebp, 0Fh
cmp ecx, edx
mov dword ptr [esp + 024h], ecx
jl short loc_56c3af
mov dword ptr [esp + 024h], edx
loc_56c3af:
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and eax, ecx
cmp eax, edx
mov dword ptr [esp + 028h], eax
jl short loc_56c3c5
mov dword ptr [esp + 028h], edx
loc_56c3c5:
mov edx, dword ptr [esp + 0A0h]
mov eax, dword ptr [esp + 09Ch]
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
push edx
mov edx, dword ptr [esp + 098h]
push eax
push ebx
lea ecx, [esp + 0A4h]
push ecx
push edx
push edi
push esi
lea ecx, [esp + 084h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
push eax
mov eax, dword ptr [esp + 05Ch]
shl ebp, 4
add ebp, eax
lea eax, [ebp + ebp*2]
lea ecx, [eax*4 + _ZN6CWorld17ms_aRepeatSectorsE]
mov eax, dword ptr [esp + 058h]
imul eax, eax, 078h
push ecx
add eax, dword ptr [esp + 058h]
lea edx, [eax*8 + _ZN6CWorld11ms_aSectorsE]
push edx
call near ptr sub_56b5e0
mov eax, dword ptr [esp + 0ACh]
mov ecx, dword ptr [esp + 048h]
add esp, 038h
dec eax
cmp eax, ecx
mov dword ptr [esp + 074h], eax
jge near ptr loc_56c391
loc_56c46d:
mov ebp, dword ptr [esp + 010h]
loc_56c471:
mov eax, dword ptr [esp + 078h]
mov ecx, dword ptr [esp + 014h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 074h], ebp
mov dword ptr [esp + 078h], eax
jl near ptr loc_56c214
loc_56c48a:
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 014h]
cmp ebp, eax
mov dword ptr [esp + 074h], ebp
mov eax, ecx
jge near ptr loc_56c596
and eax, 0Fh
mov dword ptr [esp + 02Ch], eax
xor eax, eax
test ecx, ecx
setle al
dec eax
and eax, ecx
mov dword ptr [esp + 078h], eax
loc_56c4b5:
mov eax, dword ptr [esp + 074h]
mov ecx, dword ptr [esp + 078h]
mov ebp, eax
mov edx, 077h
and ebp, 0Fh
cmp ecx, edx
mov dword ptr [esp + 024h], ecx
jl short loc_56c4d3
mov dword ptr [esp + 024h], edx
loc_56c4d3:
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and eax, ecx
cmp eax, edx
mov dword ptr [esp + 028h], eax
jl short loc_56c4e9
mov dword ptr [esp + 028h], edx
loc_56c4e9:
mov edx, dword ptr [esp + 0A0h]
mov eax, dword ptr [esp + 09Ch]
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
push edx
mov edx, dword ptr [esp + 098h]
push eax
push ebx
lea ecx, [esp + 0A4h]
push ecx
push edx
push edi
push esi
lea ecx, [esp + 084h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
push eax
mov eax, dword ptr [esp + 05Ch]
shl ebp, 4
add ebp, eax
lea eax, [ebp + ebp*2]
lea ecx, [eax*4 + _ZN6CWorld17ms_aRepeatSectorsE]
mov eax, dword ptr [esp + 058h]
imul eax, eax, 078h
push ecx
add eax, dword ptr [esp + 058h]
lea edx, [eax*8 + _ZN6CWorld11ms_aSectorsE]
push edx
call near ptr sub_56b5e0
mov eax, dword ptr [esp + 0ACh]
mov ecx, dword ptr [esp + 054h]
add esp, 038h
inc eax
cmp eax, ecx
mov dword ptr [esp + 074h], eax
jle near ptr loc_56c4b5
jmp near ptr loc_56cdac
loc_56c596:
and eax, 0Fh
mov dword ptr [esp + 02Ch], eax
xor eax, eax
test ecx, ecx
setle al
dec eax
and eax, ecx
mov dword ptr [esp + 078h], eax
jmp short loc_56c5b0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_56c5b0:
mov eax, dword ptr [esp + 074h]
mov ecx, dword ptr [esp + 078h]
mov ebp, eax
mov edx, 077h
and ebp, 0Fh
cmp ecx, edx
mov dword ptr [esp + 024h], ecx
jl short loc_56c5ce
mov dword ptr [esp + 024h], edx
loc_56c5ce:
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and eax, ecx
cmp eax, edx
mov dword ptr [esp + 028h], eax
jl short loc_56c5e4
mov dword ptr [esp + 028h], edx
loc_56c5e4:
mov edx, dword ptr [esp + 0A0h]
mov eax, dword ptr [esp + 09Ch]
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
push edx
mov edx, dword ptr [esp + 098h]
push eax
push ebx
lea ecx, [esp + 0A4h]
push ecx
push edx
push edi
push esi
lea ecx, [esp + 084h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
push eax
mov eax, dword ptr [esp + 05Ch]
shl ebp, 4
add ebp, eax
lea eax, [ebp + ebp*2]
lea ecx, [eax*4 + _ZN6CWorld17ms_aRepeatSectorsE]
mov eax, dword ptr [esp + 058h]
imul eax, eax, 078h
push ecx
add eax, dword ptr [esp + 058h]
lea edx, [eax*8 + _ZN6CWorld11ms_aSectorsE]
push edx
call near ptr sub_56b5e0
mov eax, dword ptr [esp + 0ACh]
mov ecx, dword ptr [esp + 054h]
add esp, 038h
dec eax
cmp eax, ecx
mov dword ptr [esp + 074h], eax
jge near ptr loc_56c5b0
jmp near ptr loc_56cdac
loc_56c691:
fstp dword ptr [esp + 030h]
fld dword ptr [esi]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [edi]
fmul dword ptr ds:[unk_858b38]
mov ebp, eax
mov dword ptr [esp + 080h], ebp
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esi + 4]
fmul dword ptr ds:[unk_858b38]
mov dword ptr [esp + 018h], eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [edi + 4]
fmul dword ptr ds:[unk_858b38]
mov dword ptr [esp + 07Ch], eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
add ebp, -03Ch
mov dword ptr [esp + 034h], ebp
fild dword ptr [esp + 034h]
mov dword ptr [esp + 020h], eax
fmul dword ptr ds:[unk_858b40]
fsub dword ptr [esi]
fmul dword ptr [esp + 030h]
fadd dword ptr [esi + 4]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ebp, eax
mov eax, dword ptr [esp + 074h]
cmp ebp, eax
mov dword ptr [esp + 074h], eax
jle near ptr loc_56c833
cmp eax, ebp
jg near ptr loc_56c8fe
mov eax, dword ptr [esp + 078h]
and eax, 0Fh
mov dword ptr [esp + 01Ch], eax
jmp short loc_56c780
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_56c780:
mov eax, dword ptr [esp + 0A0h]
mov ecx, dword ptr [esp + 09Ch]
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
mov ecx, dword ptr [esp + 098h]
push edx
push eax
mov eax, dword ptr [esp + 098h]
push ecx
push ebx
lea edx, [esp + 0A4h]
push edx
push eax
push edi
push esi
lea ecx, [esp + 084h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
mov ecx, dword ptr [esp + 0A0h]
mov edx, dword ptr [esp + 048h]
push eax
mov eax, ecx
and eax, 0Fh
shl eax, 4
add eax, edx
lea edx, [eax + eax*2]
lea eax, [edx*4 + _ZN6CWorld17ms_aRepeatSectorsE]
push eax
push ecx
mov ecx, dword ptr [esp + 0B0h]
push ecx
call near ptr sub_407260
add esp, 8
push eax
call near ptr sub_56b5e0
mov eax, dword ptr [esp + 0ACh]
add esp, 038h
inc eax
cmp eax, ebp
mov dword ptr [esp + 074h], eax
jle near ptr loc_56c780
jmp near ptr loc_56c8fe
loc_56c833:
cmp eax, ebp
jl near ptr loc_56c8fe
mov eax, dword ptr [esp + 078h]
and eax, 0Fh
mov dword ptr [esp + 01Ch], eax
jmp short loc_56c850
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_56c850:
mov edx, dword ptr [esp + 0A0h]
mov eax, dword ptr [esp + 09Ch]
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
push edx
mov edx, dword ptr [esp + 098h]
push eax
push ebx
lea ecx, [esp + 0A4h]
push ecx
push edx
push edi
push esi
lea ecx, [esp + 084h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
mov ecx, dword ptr [esp + 0A0h]
mov edx, dword ptr [esp + 048h]
push eax
mov eax, ecx
and eax, 0Fh
shl eax, 4
add eax, edx
lea eax, [eax + eax*2]
lea edx, [eax*4 + _ZN6CWorld17ms_aRepeatSectorsE]
mov eax, dword ptr [esp + 0A8h]
push edx
push ecx
push eax
call near ptr sub_407260
add esp, 8
push eax
call near ptr sub_56b5e0
mov eax, dword ptr [esp + 0ACh]
add esp, 038h
dec eax
cmp eax, ebp
mov dword ptr [esp + 074h], eax
jge near ptr loc_56c850
loc_56c8fe:
mov eax, dword ptr [esp + 078h]
mov ecx, dword ptr [esp + 010h]
dec eax
cmp eax, ecx
mov dword ptr [esp + 074h], ebp
mov dword ptr [esp + 078h], eax
jle near ptr loc_56cb96
jmp short loc_56c920
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_56c920:
mov ecx, dword ptr [esp + 078h]
add ecx, -03Ch
mov dword ptr [esp + 02Ch], ecx
fild dword ptr [esp + 02Ch]
sub esp, 8
fmul dword ptr ds:[unk_858b40]
fsub dword ptr [esi]
fmul dword ptr [esp + 030h]
fadd dword ptr [esi + 4]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ebp, eax
mov eax, dword ptr [esp + 074h]
cmp ebp, eax
mov dword ptr [esp + 014h], ebp
mov dword ptr [esp + 074h], eax
jle near ptr loc_56ca77
cmp eax, ebp
jg near ptr loc_56cb7d
mov ecx, dword ptr [esp + 078h]
xor edx, edx
mov eax, ecx
and eax, 0Fh
test ecx, ecx
setle dl
mov dword ptr [esp + 02Ch], eax
dec edx
and edx, ecx
mov dword ptr [esp + 01Ch], edx
loc_56c996:
mov eax, dword ptr [esp + 074h]
mov ecx, dword ptr [esp + 01Ch]
mov ebp, eax
mov edx, 077h
and ebp, 0Fh
cmp ecx, edx
mov dword ptr [esp + 020h], ecx
jl short loc_56c9b4
mov dword ptr [esp + 020h], edx
loc_56c9b4:
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and eax, ecx
cmp eax, edx
mov dword ptr [esp + 024h], eax
jl short loc_56c9ca
mov dword ptr [esp + 024h], edx
loc_56c9ca:
mov edx, dword ptr [esp + 0A0h]
mov eax, dword ptr [esp + 09Ch]
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
push edx
mov edx, dword ptr [esp + 098h]
push eax
push ebx
lea ecx, [esp + 0A4h]
push ecx
push edx
push edi
push esi
lea ecx, [esp + 084h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
push eax
mov eax, dword ptr [esp + 05Ch]
shl ebp, 4
add ebp, eax
lea eax, [ebp + ebp*2]
lea ecx, [eax*4 + _ZN6CWorld17ms_aRepeatSectorsE]
mov eax, dword ptr [esp + 054h]
imul eax, eax, 078h
push ecx
add eax, dword ptr [esp + 054h]
lea edx, [eax*8 + _ZN6CWorld11ms_aSectorsE]
push edx
call near ptr sub_56b5e0
mov eax, dword ptr [esp + 0ACh]
mov ecx, dword ptr [esp + 04Ch]
add esp, 038h
inc eax
cmp eax, ecx
mov dword ptr [esp + 074h], eax
jle near ptr loc_56c996
jmp near ptr loc_56cb79
loc_56ca77:
cmp eax, ebp
jl near ptr loc_56cb7d
mov ecx, dword ptr [esp + 078h]
mov eax, ecx
and eax, 0Fh
mov dword ptr [esp + 02Ch], eax
xor eax, eax
test ecx, ecx
setle al
dec eax
and eax, ecx
mov dword ptr [esp + 01Ch], eax
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_56caa0:
mov eax, dword ptr [esp + 074h]
mov ecx, dword ptr [esp + 01Ch]
mov ebp, eax
mov edx, 077h
and ebp, 0Fh
cmp ecx, edx
mov dword ptr [esp + 020h], ecx
jl short loc_56cabe
mov dword ptr [esp + 020h], edx
loc_56cabe:
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and eax, ecx
cmp eax, edx
mov dword ptr [esp + 024h], eax
jl short loc_56cad4
mov dword ptr [esp + 024h], edx
loc_56cad4:
mov edx, dword ptr [esp + 0A0h]
mov eax, dword ptr [esp + 09Ch]
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
push edx
mov edx, dword ptr [esp + 098h]
push eax
push ebx
lea ecx, [esp + 0A4h]
push ecx
push edx
push edi
push esi
lea ecx, [esp + 064h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
push eax
mov eax, dword ptr [esp + 05Ch]
shl ebp, 4
add ebp, eax
lea eax, [ebp + ebp*2]
lea ecx, [eax*4 + _ZN6CWorld17ms_aRepeatSectorsE]
mov eax, dword ptr [esp + 054h]
imul eax, eax, 078h
push ecx
add eax, dword ptr [esp + 054h]
lea edx, [eax*8 + _ZN6CWorld11ms_aSectorsE]
push edx
call near ptr sub_56b5e0
mov eax, dword ptr [esp + 0ACh]
mov ecx, dword ptr [esp + 04Ch]
add esp, 038h
dec eax
cmp eax, ecx
mov dword ptr [esp + 074h], eax
jge near ptr loc_56caa0
loc_56cb79:
mov ebp, dword ptr [esp + 014h]
loc_56cb7d:
mov eax, dword ptr [esp + 078h]
mov ecx, dword ptr [esp + 010h]
dec eax
cmp eax, ecx
mov dword ptr [esp + 074h], ebp
mov dword ptr [esp + 078h], eax
jg near ptr loc_56c920
loc_56cb96:
mov ecx, dword ptr [esp + 018h]
cmp ebp, ecx
jge near ptr loc_56cca6
mov eax, ebp
mov ebp, dword ptr [esp + 010h]
mov ecx, ebp
and ecx, 0Fh
mov dword ptr [esp + 02Ch], ecx
xor ecx, ecx
test ebp, ebp
setle cl
mov dword ptr [esp + 074h], eax
dec ecx
and ecx, ebp
mov dword ptr [esp + 078h], ecx
jmp short loc_56cbc9
loc_56cbc5:
mov eax, dword ptr [esp + 074h]
loc_56cbc9:
mov ecx, dword ptr [esp + 078h]
mov ebp, eax
mov edx, 077h
and ebp, 0Fh
cmp ecx, edx
mov dword ptr [esp + 024h], ecx
jl short loc_56cbe3
mov dword ptr [esp + 024h], edx
loc_56cbe3:
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and eax, ecx
cmp eax, edx
mov dword ptr [esp + 028h], eax
jl short loc_56cbf9
mov dword ptr [esp + 028h], edx
loc_56cbf9:
mov edx, dword ptr [esp + 0A0h]
mov eax, dword ptr [esp + 09Ch]
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
push edx
mov edx, dword ptr [esp + 098h]
push eax
push ebx
lea ecx, [esp + 0A4h]
push ecx
push edx
push edi
push esi
lea ecx, [esp + 084h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
push eax
mov eax, dword ptr [esp + 05Ch]
shl ebp, 4
add ebp, eax
lea eax, [ebp + ebp*2]
lea ecx, [eax*4 + _ZN6CWorld17ms_aRepeatSectorsE]
mov eax, dword ptr [esp + 058h]
imul eax, eax, 078h
push ecx
add eax, dword ptr [esp + 058h]
lea edx, [eax*8 + _ZN6CWorld11ms_aSectorsE]
push edx
call near ptr sub_56b5e0
mov eax, dword ptr [esp + 0ACh]
mov ecx, dword ptr [esp + 050h]
add esp, 038h
inc eax
cmp eax, ecx
mov dword ptr [esp + 074h], eax
jle near ptr loc_56cbc5
jmp near ptr loc_56cdac
loc_56cca6:
cmp ebp, ecx
mov dword ptr [esp + 074h], ebp
jl near ptr loc_56cdac
mov ecx, dword ptr [esp + 010h]
mov eax, ecx
and eax, 0Fh
mov dword ptr [esp + 02Ch], eax
xor eax, eax
test ecx, ecx
setle al
dec eax
and eax, ecx
mov dword ptr [esp + 078h], eax
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_56ccd0:
mov eax, dword ptr [esp + 074h]
mov ecx, dword ptr [esp + 078h]
mov ebp, eax
mov edx, 077h
and ebp, 0Fh
cmp ecx, edx
mov dword ptr [esp + 024h], ecx
jl short loc_56ccee
mov dword ptr [esp + 024h], edx
loc_56ccee:
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and eax, ecx
cmp eax, edx
mov dword ptr [esp + 028h], eax
jl short loc_56cd04
mov dword ptr [esp + 028h], edx
loc_56cd04:
mov edx, dword ptr [esp + 0A0h]
mov eax, dword ptr [esp + 09Ch]
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
mov ecx, dword ptr [esp + 098h]
push edx
mov edx, dword ptr [esp + 098h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
push edx
mov edx, dword ptr [esp + 098h]
push eax
push ebx
lea ecx, [esp + 0A4h]
push ecx
push edx
push edi
push esi
lea ecx, [esp + 084h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
push eax
mov eax, dword ptr [esp + 05Ch]
shl ebp, 4
add ebp, eax
lea eax, [ebp + ebp*2]
lea ecx, [eax*4 + _ZN6CWorld17ms_aRepeatSectorsE]
mov eax, dword ptr [esp + 058h]
imul eax, eax, 078h
push ecx
add eax, dword ptr [esp + 058h]
lea edx, [eax*8 + _ZN6CWorld11ms_aSectorsE]
push edx
call near ptr sub_56b5e0
mov eax, dword ptr [esp + 0ACh]
mov ecx, dword ptr [esp + 050h]
add esp, 038h
dec eax
cmp eax, ecx
mov dword ptr [esp + 074h], eax
jge near ptr loc_56ccd0
loc_56cdac:
fld dword ptr [esp + 080h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_56cdcd
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 060h
ret
loc_56cdcd:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 060h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
