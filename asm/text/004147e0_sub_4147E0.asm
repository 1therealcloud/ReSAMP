.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Add:near
extern CVector__Scale_0:near
extern CVector__Sub:near
extern fZero:byte
extern unk_858b88:byte
extern unk_858bfc:byte
public _sub_4147E0
public loc_414901
public loc_414913
public loc_41493d
public loc_414945
public loc_414958
public loc_414a65
public loc_414aa2
public loc_414adf
public loc_414b1c
public loc_414b56
public loc_414b78
public loc_414b98
public loc_414bb2
public loc_414bba
public loc_414beb
public loc_414bed
public loc_414bf6
public loc_414d34
public loc_414d44
.text segment byte public use32 'CODE'
_sub_4147E0:
sub esp, 064h
mov ecx, dword ptr [esp + 06Ch]
push esi
push edi
mov edi, dword ptr [esp + 078h]
movzx eax, word ptr [edi]
lea eax, [eax + eax*2]
movsx edx, word ptr [ecx + eax*2]
lea eax, [ecx + eax*2]
mov dword ptr [esp + 078h], edx
movsx edx, word ptr [eax + 2]
fild dword ptr [esp + 078h]
movsx eax, word ptr [eax + 4]
fmul dword ptr ds:[unk_858b88]
mov dword ptr [esp + 078h], edx
mov esi, dword ptr [esp + 070h]
fstp dword ptr [esp + 030h]
fild dword ptr [esp + 078h]
mov dword ptr [esp + 078h], eax
movzx eax, word ptr [edi + 2]
lea edx, [eax + eax*2]
fmul dword ptr ds:[unk_858b88]
lea eax, [ecx + edx*2]
movsx edx, word ptr [eax]
fstp dword ptr [esp + 034h]
fild dword ptr [esp + 078h]
mov dword ptr [esp + 078h], edx
movsx edx, word ptr [eax + 2]
movsx eax, word ptr [eax + 4]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 038h]
fild dword ptr [esp + 078h]
mov dword ptr [esp + 078h], edx
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 018h]
fild dword ptr [esp + 078h]
mov dword ptr [esp + 078h], eax
movzx eax, word ptr [edi + 4]
lea edx, [eax + eax*2]
fmul dword ptr ds:[unk_858b88]
lea eax, [ecx + edx*2]
movsx ecx, word ptr [eax]
movsx edx, word ptr [eax + 2]
movsx eax, word ptr [eax + 4]
fstp dword ptr [esp + 01Ch]
fild dword ptr [esp + 078h]
mov dword ptr [esp + 078h], ecx
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 020h]
fild dword ptr [esp + 078h]
mov dword ptr [esp + 078h], edx
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 024h]
fild dword ptr [esp + 078h]
mov dword ptr [esp + 078h], eax
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 028h]
fild dword ptr [esp + 078h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esi]
fcomp dword ptr [esp + 030h]
fld dword ptr [esi]
fnstsw ax
fcomp dword ptr [esp + 018h]
test ah, 5
fnstsw ax
jp short loc_414901
test ah, 5
jp short loc_414913
fld dword ptr [esi]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jp short loc_414913
pop edi
xor al, al
pop esi
add esp, 064h
ret
loc_414901:
test ah, 041h
jne short loc_414913
fld dword ptr [esi]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 041h
je short loc_41493d
loc_414913:
fld dword ptr [esi + 4]
fcomp dword ptr [esp + 034h]
fld dword ptr [esi + 4]
fnstsw ax
fcomp dword ptr [esp + 01Ch]
test ah, 5
fnstsw ax
jp short loc_414945
test ah, 5
jp short loc_414958
fld dword ptr [esi + 4]
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 5
jp short loc_414958
loc_41493d:
pop edi
xor al, al
pop esi
add esp, 064h
ret
loc_414945:
test ah, 041h
jne short loc_414958
fld dword ptr [esi + 4]
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 041h
je short loc_41493d
loc_414958:
mov edx, dword ptr [esp + 07Ch]
movsx ecx, word ptr [edx]
movsx eax, word ptr [edx + 2]
mov dword ptr [esp + 078h], ecx
movsx ecx, word ptr [edx + 4]
fild dword ptr [esp + 078h]
mov dword ptr [esp + 078h], eax
movsx eax, word ptr [edx + 6]
fmul dword ptr ds:[unk_858bfc]
push ebp
fstp dword ptr [esp + 04Ch]
fild dword ptr [esp + 07Ch]
mov dword ptr [esp + 07Ch], ecx
lea ecx, [esi + 010h]
fmul dword ptr ds:[unk_858bfc]
fstp dword ptr [esp + 050h]
fild dword ptr [esp + 07Ch]
mov dword ptr [esp + 07Ch], eax
fmul dword ptr ds:[unk_858bfc]
fstp dword ptr [esp + 054h]
fild dword ptr [esp + 07Ch]
fmul dword ptr ds:[unk_858b88]
fld dword ptr [esp + 054h]
fmul dword ptr [esi + 8]
fstp dword ptr [esp + 07Ch]
fld dword ptr [esp + 054h]
fmul dword ptr [ecx + 8]
fld dword ptr [esp + 050h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [esp + 04Ch]
fmul dword ptr [ecx]
faddp st(1), st(0)
fsub st(0), st(1)
fld dword ptr [esp + 04Ch]
fmul dword ptr [esi]
fld dword ptr [esp + 050h]
fmul dword ptr [esi + 4]
faddp st(1), st(0)
fadd dword ptr [esp + 07Ch]
fsub st(0), st(2)
fmulp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
db 0Fh,08Ah,0EBh,01h,00h,00h ; jp 0x414beb
fld dword ptr [esi + 018h]
push ebx
fsub dword ptr [esi + 8]
mov eax, esi
fld dword ptr [esp + 050h]
mov ebx, dword ptr [eax]
fmul dword ptr [esi]
mov dword ptr [esp + 044h], ebx
mov ebx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
fsubr st(0), st(2)
mov dword ptr [esp + 04Ch], eax
fld dword ptr [esp + 054h]
movzx eax, byte ptr [edx + 8]
cmp eax, 5
fmul dword ptr [esi + 4]
mov dword ptr [esp + 048h], ebx
pop ebx
fsubp st(1), st(0)
fsub dword ptr [esp + 07Ch]
fld dword ptr [esp + 054h]
fmul st(0), st(2)
fdivp st(1), st(0)
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 018h]
fmul st(0), st(1)
fadd dword ptr [esp + 048h]
fstp dword ptr [esp + 048h]
fstp st(0)
fstp st(0)
db 0Fh,087h,054h,01h,00h,00h ; ja 0x414bb2
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x414d44]
dd offset loc_414d44
loc_414a65:
mov edx, dword ptr [esp + 020h]
fld dword ptr [esp + 038h]
mov eax, dword ptr [esp + 024h]
fld dword ptr [esp + 03Ch]
mov dword ptr [esp + 0Ch], edx
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esp + 030h]
mov dword ptr [esp + 07Ch], edx
mov edx, dword ptr [esp + 044h]
mov dword ptr [esp + 078h], eax
mov eax, dword ptr [esp + 048h]
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 074h], eax
jmp near ptr loc_414bba
loc_414aa2:
mov edx, dword ptr [esp + 020h]
fld dword ptr [esp + 038h]
mov eax, dword ptr [esp + 024h]
fld dword ptr [esp + 03Ch]
mov dword ptr [esp + 07Ch], edx
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [esp + 078h], eax
mov eax, dword ptr [esp + 030h]
mov dword ptr [esp + 0Ch], edx
mov edx, dword ptr [esp + 044h]
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esp + 048h]
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 074h], eax
jmp near ptr loc_414bba
loc_414adf:
mov edx, dword ptr [esp + 024h]
fld dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 01Ch]
fld dword ptr [esp + 034h]
mov dword ptr [esp + 0Ch], edx
mov edx, dword ptr [esp + 030h]
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esp + 028h]
mov dword ptr [esp + 07Ch], edx
mov edx, dword ptr [esp + 048h]
mov dword ptr [esp + 078h], eax
mov eax, dword ptr [esp + 040h]
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 074h], eax
jmp near ptr loc_414bba
loc_414b1c:
mov edx, dword ptr [esp + 024h]
fld dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 01Ch]
fld dword ptr [esp + 034h]
mov dword ptr [esp + 07Ch], edx
mov edx, dword ptr [esp + 030h]
mov dword ptr [esp + 078h], eax
mov eax, dword ptr [esp + 028h]
mov dword ptr [esp + 0Ch], edx
mov edx, dword ptr [esp + 048h]
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esp + 040h]
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 074h], eax
jmp short loc_414bba
loc_414b56:
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 020h]
mov dword ptr [esp + 0Ch], edx
mov edx, dword ptr [esp + 028h]
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [esp + 07Ch], edx
mov dword ptr [esp + 078h], eax
jmp short loc_414b98
loc_414b78:
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 020h]
mov dword ptr [esp + 07Ch], edx
mov edx, dword ptr [esp + 028h]
mov dword ptr [esp + 078h], eax
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [esp + 0Ch], edx
mov dword ptr [esp + 014h], eax
loc_414b98:
mov edx, dword ptr [esp + 040h]
fld dword ptr [esp + 034h]
mov eax, dword ptr [esp + 044h]
fld dword ptr [esp + 038h]
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 074h], eax
jmp short loc_414bba
loc_414bb2:
fld dword ptr [esp + 07Ch]
fld dword ptr [esp + 07Ch]
loc_414bba:
fld dword ptr [esp + 074h]
fsub st(0), st(1)
fld dword ptr [esp + 010h]
fsub st(0), st(3)
fld dword ptr [esp + 07Ch]
fsub st(0), st(4)
fmul st(0), st(2)
fld dword ptr [esp + 078h]
fsub st(0), st(4)
fmul st(0), st(2)
fsubp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_414bf6
fstp st(0)
fstp st(0)
fstp st(0)
loc_414beb:
fstp st(0)
loc_414bed:
pop ebp
pop edi
xor al, al
pop esi
add esp, 064h
ret
loc_414bf6:
fld dword ptr [esp + 0Ch]
fsub st(0), st(4)
fmul st(0), st(2)
fld dword ptr [esp + 014h]
fsub st(0), st(4)
fmul st(0), st(2)
fsubp st(1), st(0)
fcomp dword ptr ds:[fZero]
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je short loc_414bed
fld dword ptr [esp + 074h]
fsub dword ptr [esp + 078h]
fld dword ptr [esp + 0Ch]
fsub dword ptr [esp + 07Ch]
fmulp st(1), st(0)
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 07Ch]
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 078h]
fmulp st(1), st(0)
fsubp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_414bed
fld dword ptr [esp + 018h]
mov ebp, dword ptr [esp + 088h]
fcomp dword ptr [ebp]
fnstsw ax
test ah, 5
jp short loc_414bed
mov edx, dword ptr [esp + 018h]
push edx
push esi
push ecx
lea eax, [esp + 04Ch]
push eax
call near ptr CVector__Sub
add esp, 0Ch
push eax
lea ecx, [esp + 060h]
push ecx
call near ptr CVector__Scale_0
push eax
lea edx, [esp + 074h]
push esi
push edx
call near ptr CVector__Add
mov esi, dword ptr [eax]
mov ecx, dword ptr [esp + 09Ch]
mov edx, ecx
mov dword ptr [edx], esi
mov esi, dword ptr [eax + 4]
mov dword ptr [edx + 4], esi
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 064h]
lea edx, [ecx + 010h]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 068h]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [esp + 06Ch]
mov dword ptr [edx + 8], eax
mov dl, byte ptr [edi + 6]
mov byte ptr [ecx + 023h], dl
xor edx, edx
mov byte ptr [ecx + 024h], dl
mov al, byte ptr [edi + 7]
mov byte ptr [ecx + 025h], al
mov eax, dword ptr [esp + 0A4h]
add esp, 018h
cmp eax, edx
mov byte ptr [ecx + 020h], dl
mov byte ptr [ecx + 021h], dl
je short loc_414d34
mov edx, dword ptr [esp + 034h]
mov ecx, eax
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 038h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 03Ch]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 01Ch]
lea ecx, [eax + 0Ch]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 020h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 024h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 028h]
lea ecx, [eax + 018h]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 030h]
mov dword ptr [ecx + 8], edx
mov byte ptr [eax + 024h], 1
movzx ecx, byte ptr [edi + 7]
mov dword ptr [eax + 028h], ecx
loc_414d34:
mov edx, dword ptr [esp + 018h]
mov dword ptr [ebp], edx
pop ebp
pop edi
mov al, 1
pop esi
add esp, 064h
ret
loc_414d44:
dd offset loc_414a65
dd offset loc_414aa2
dd offset loc_414adf
dd offset loc_414b1c
dd offset loc_414b56
dd offset loc_414b78
nop
nop
nop
nop
.text ends
end
