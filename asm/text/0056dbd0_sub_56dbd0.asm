.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern __ftol2:near
extern _floor:near
extern fZero:byte
extern unk_85862c:byte
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_858b3c:byte
extern unk_858b8c:byte
extern unk_858c4c:byte
extern unk_863214:byte
extern unk_b992c0:byte
public sub_56dbd0
public loc_56dc2a
public loc_56dc2d
public loc_56dcc1
public loc_56dcc7
public loc_56dd0b
public loc_56dd58
public loc_56dd5c
public loc_56dda4
public loc_56dda8
public loc_56ddba
public loc_56ddc3
public loc_56dde0
public loc_56ddf2
public loc_56de10
public loc_56de21
public loc_56de24
public loc_56def2
public loc_56df05
public loc_56df0d
public loc_56df22
public loc_56df41
.text segment byte public use32 'CODE'
sub_56dbd0:
sub esp, 030h
mov ecx, dword ptr [esp + 034h]
mov eax, dword ptr [ecx + 014h]
fld dword ptr [eax + 010h]
push ebx
fmul dword ptr ds:[unk_858b8c]
push ebp
fld dword ptr [eax + 014h]
push esi
fmul dword ptr ds:[unk_858b8c]
xor esi, esi
fld dword ptr [eax + 018h]
xor ebx, ebx
cmp eax, esi
fmul dword ptr ds:[unk_858b8c]
push edi
mov dword ptr [esp + 020h], ebx
fstp dword ptr [esp + 03Ch]
fxch st(1)
fmul dword ptr ds:[unk_858b3c]
fstp dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858b3c]
fld dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858b3c]
je short loc_56dc2a
add eax, 030h
jmp short loc_56dc2d
loc_56dc2a:
lea eax, [ecx + 4]
loc_56dc2d:
fld dword ptr [esp + 028h]
sub esp, 8
fadd dword ptr [eax]
fstp dword ptr [esp + 03Ch]
fxch st(1)
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 040h]
fadd dword ptr [eax + 8]
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 03Ch]
fsub dword ptr ds:[unk_858b3c]
fld dword ptr [esp + 03Ch]
fadd dword ptr ds:[unk_858b3c]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 040h]
fsub dword ptr ds:[unk_858b3c]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 040h]
fadd dword ptr ds:[unk_858b3c]
fstp dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 020h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_56dcc1
fld dword ptr [esp + 018h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov edi, eax
mov dword ptr [esp + 014h], edi
jmp short loc_56dcc7
loc_56dcc1:
mov dword ptr [esp + 014h], esi
mov edi, esi
loc_56dcc7:
fld dword ptr [esp + 01Ch]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 020h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_56dd0b
fld dword ptr [esp + 018h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov esi, eax
loc_56dd0b:
fld dword ptr [esp + 010h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 020h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ebp, 077h
cmp eax, ebp
jge short loc_56dd58
fld dword ptr [esp + 018h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 010h], eax
jmp short loc_56dd5c
loc_56dd58:
mov dword ptr [esp + 010h], ebp
loc_56dd5c:
fld dword ptr [esp + 024h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 020h]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp eax, ebp
jge short loc_56dda4
fld dword ptr [esp + 018h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 018h], eax
jmp short loc_56dda8
loc_56dda4:
mov dword ptr [esp + 018h], ebp
loc_56dda8:
mov bp, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
db 066h,081h,0FDh,0FFh,0FFh ; cmp bp, 0xffff
jae short loc_56ddba
inc bp
jmp short loc_56ddc3
loc_56ddba:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov bp, 1
loc_56ddc3:
cmp esi, dword ptr [esp + 018h]
mov eax, esi
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], bp
mov dword ptr [esp + 01Ch], eax
jg near ptr loc_56df41
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_56dde0:
cmp edi, dword ptr [esp + 010h]
jg near ptr loc_56df22
and eax, 0Fh
shl eax, 4
mov ebx, eax
loc_56ddf2:
mov eax, edi
and eax, 0Fh
add eax, ebx
lea eax, [eax + eax*2]
mov esi, dword ptr [eax*4 + unk_b992c0]
test esi, esi
je near ptr loc_56df0d
jmp short loc_56de10
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_56de10:
mov edx, dword ptr [esi]
mov eax, dword ptr [edx + 014h]
test eax, eax
mov esi, dword ptr [esi + 4]
je short loc_56de21
add eax, 030h
jmp short loc_56de24
loc_56de21:
lea eax, [edx + 4]
loc_56de24:
fld dword ptr [eax]
fsub dword ptr [esp + 034h]
fstp dword ptr [esp + 028h]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 038h]
fstp dword ptr [esp + 02Ch]
fld dword ptr [eax + 8]
mov eax, dword ptr [edx + 0140h]
test ah, 020h
fsub dword ptr [esp + 03Ch]
fstp dword ptr [esp + 030h]
je near ptr loc_56df05
cmp word ptr [edx + 02Ch], bp
je near ptr loc_56df05
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 030h]
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 02Ch]
faddp st(1), st(0)
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 028h]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_863214]
fnstsw ax
test ah, 5
jp short loc_56df05
mov ecx, dword ptr [esp + 044h]
fld dword ptr [esp + 030h]
mov ecx, dword ptr [ecx + 014h]
fmul dword ptr [ecx + 8]
fld dword ptr [esp + 02Ch]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [esp + 028h]
fmul dword ptr [ecx]
faddp st(1), st(0)
fabs
fmul dword ptr ds:[unk_858b3c]
fld dword ptr [esp + 030h]
fmul dword ptr [ecx + 018h]
fld dword ptr [esp + 02Ch]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld dword ptr [esp + 028h]
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fld dword ptr [esp + 030h]
fmul dword ptr [ecx + 018h]
fld dword ptr [esp + 02Ch]
fmul dword ptr [ecx + 014h]
fnstsw ax
faddp st(1), st(0)
test ah, 5
fld dword ptr [esp + 028h]
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
jp short loc_56def2
fsubr dword ptr ds:[unk_85862c]
loc_56def2:
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858c4c]
fnstsw ax
test ah, 5
jp short loc_56df05
mov dword ptr [esp + 020h], edx
loc_56df05:
test esi, esi
jne near ptr loc_56de10
loc_56df0d:
mov eax, dword ptr [esp + 010h]
inc edi
cmp edi, eax
jle near ptr loc_56ddf2
mov edi, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 01Ch]
loc_56df22:
mov ecx, dword ptr [esp + 018h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 01Ch], eax
jle near ptr loc_56dde0
mov eax, dword ptr [esp + 020h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret 4
loc_56df41:
pop edi
pop esi
pop ebp
mov eax, ebx
pop ebx
add esp, 030h
ret 4
db 090h,090h,090h
.text ends
end
