.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern sub_415730:near
extern sub_415a40:near
extern unk_858b88:byte
extern unk_858bfc:byte
public sub_415cf0
public loc_415efa
public loc_415f01
public loc_415f43
public loc_415f97
public loc_4160b0
public loc_4160b7
public loc_4160e9
.text segment byte public use32 'CODE'
sub_415cf0:
sub esp, 078h
mov ecx, dword ptr [esp + 080h]
fld dword ptr [ecx]
mov eax, dword ptr [esp + 07Ch]
fsub dword ptr [eax]
push esi
fstp dword ptr [esp + 01Ch]
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 020h]
fld dword ptr [ecx + 8]
mov ecx, eax
fsub dword ptr [eax + 8]
mov edx, dword ptr [ecx]
mov dword ptr [esp + 028h], edx
mov edx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
fst dword ptr [esp + 024h]
fmul dword ptr [esp + 024h]
mov dword ptr [esp + 02Ch], edx
fld dword ptr [esp + 020h]
mov edx, dword ptr [eax + 0Ch]
fmul dword ptr [esp + 020h]
mov eax, dword ptr [esp + 08Ch]
mov dword ptr [esp + 030h], ecx
movsx ecx, word ptr [eax]
faddp st(1), st(0)
mov dword ptr [esp + 8], ecx
fld dword ptr [esp + 01Ch]
movsx ecx, word ptr [eax + 4]
fmul dword ptr [esp + 01Ch]
mov dword ptr [esp + 4], edx
faddp st(1), st(0)
movsx edx, word ptr [eax + 2]
fstp dword ptr [esp + 0Ch]
fild dword ptr [esp + 8]
mov dword ptr [esp + 8], edx
movsx edx, word ptr [eax + 6]
fmul dword ptr ds:[unk_858bfc]
fstp dword ptr [esp + 010h]
fild dword ptr [esp + 8]
mov dword ptr [esp + 8], ecx
mov ecx, dword ptr [esp + 088h]
movzx eax, word ptr [ecx]
fmul dword ptr ds:[unk_858bfc]
lea eax, [eax + eax*2]
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 8]
mov dword ptr [esp + 8], edx
mov edx, dword ptr [esp + 090h]
movsx esi, word ptr [edx + eax*2]
fmul dword ptr ds:[unk_858bfc]
lea eax, [edx + eax*2]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 018h]
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fild dword ptr [esp + 8]
mov dword ptr [esp + 8], esi
movsx esi, word ptr [eax + 2]
fmul dword ptr ds:[unk_858b88]
fsubp st(1), st(0)
fild dword ptr [esp + 8]
mov dword ptr [esp + 8], esi
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 058h]
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b88]
movsx eax, word ptr [eax + 4]
mov dword ptr [esp + 8], eax
fstp dword ptr [esp + 05Ch]
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 060h]
fld st(0)
fabs
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 041h
jne near ptr loc_415f43
fstp st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 4]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 4]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 4]
fstp dword ptr [esp + 054h]
fld dword ptr [esp + 028h]
fsub st(0), st(2)
fstp dword ptr [esp + 040h]
mov eax, dword ptr [esp + 040h]
fld dword ptr [esp + 02Ch]
mov dword ptr [esp + 034h], eax
fsub st(0), st(1)
fstp dword ptr [esp + 044h]
mov eax, dword ptr [esp + 044h]
fstp st(0)
mov dword ptr [esp + 038h], eax
fstp st(0)
fld dword ptr [esp + 030h]
fsub dword ptr [esp + 054h]
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 058h]
mov eax, dword ptr [esp + 048h]
fsub dword ptr [esp + 040h]
mov dword ptr [esp + 03Ch], eax
fld dword ptr [esp + 05Ch]
fsub dword ptr [esp + 044h]
fld dword ptr [esp + 060h]
fsub dword ptr [esp + 048h]
fmul dword ptr [esp + 018h]
fxch st(1)
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fst dword ptr [esp + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_415efa
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 024h]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
fld dword ptr [esp + 8]
fcomp st(1)
fnstsw ax
test ah, 041h
jp short loc_415f01
fstp st(0)
loc_415efa:
xor al, al
pop esi
add esp, 078h
ret
loc_415f01:
fdivr dword ptr [esp + 8]
fld dword ptr [esp + 01Ch]
fmul st(0), st(1)
fld dword ptr [esp + 020h]
fmul st(0), st(2)
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 024h]
fmul st(0), st(2)
fstp dword ptr [esp + 054h]
fadd dword ptr [esp + 040h]
fstp dword ptr [esp + 034h]
fstp st(0)
fld dword ptr [esp + 050h]
fadd dword ptr [esp + 038h]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 054h]
fadd dword ptr [esp + 03Ch]
fstp dword ptr [esp + 03Ch]
jmp short loc_415f97
loc_415f43:
fld dword ptr [esp + 010h]
fmul st(0), st(1)
fld dword ptr [esp + 014h]
fmul st(0), st(2)
fld dword ptr [esp + 018h]
fmul st(0), st(3)
fstp dword ptr [esp + 054h]
fld dword ptr [esp + 028h]
fsub st(0), st(2)
fstp dword ptr [esp + 040h]
mov eax, dword ptr [esp + 040h]
fld dword ptr [esp + 02Ch]
mov dword ptr [esp + 034h], eax
fsub st(0), st(1)
fstp dword ptr [esp + 044h]
mov eax, dword ptr [esp + 044h]
fstp st(0)
mov dword ptr [esp + 038h], eax
fstp st(0)
fstp st(0)
fld dword ptr [esp + 030h]
fsub dword ptr [esp + 054h]
fstp dword ptr [esp + 048h]
mov eax, dword ptr [esp + 048h]
mov dword ptr [esp + 03Ch], eax
loc_415f97:
movzx eax, word ptr [ecx + 2]
lea eax, [eax + eax*2]
movsx esi, word ptr [edx + eax*2]
lea eax, [edx + eax*2]
mov dword ptr [esp + 8], esi
movsx esi, word ptr [eax + 2]
fild dword ptr [esp + 8]
movsx eax, word ptr [eax + 4]
fmul dword ptr ds:[unk_858b88]
mov dword ptr [esp + 8], esi
fstp dword ptr [esp + 064h]
fild dword ptr [esp + 8]
mov dword ptr [esp + 8], eax
movzx eax, word ptr [ecx + 4]
lea eax, [eax + eax*2]
fmul dword ptr ds:[unk_858b88]
lea eax, [edx + eax*2]
movsx edx, word ptr [eax]
fstp dword ptr [esp + 068h]
fild dword ptr [esp + 8]
mov dword ptr [esp + 8], edx
movsx edx, word ptr [eax + 2]
movsx eax, word ptr [eax + 4]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 06Ch]
fild dword ptr [esp + 8]
mov dword ptr [esp + 8], edx
lea edx, [esp + 058h]
push edx
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 074h]
fild dword ptr [esp + 0Ch]
mov dword ptr [esp + 0Ch], eax
lea eax, [esp + 014h]
push eax
fmul dword ptr ds:[unk_858b88]
push ecx
lea ecx, [esp + 040h]
push ecx
fstp dword ptr [esp + 084h]
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b88]
fstp dword ptr [esp + 088h]
call near ptr sub_415730
add esp, 010h
test al, al
jne short loc_4160b0
mov esi, dword ptr [esp + 0Ch]
fld dword ptr [esp + 4]
fmul dword ptr [esp + 4]
push esi
lea edx, [esp + 020h]
push edx
lea eax, [esp + 06Ch]
fstp dword ptr [esp + 0Ch]
push eax
lea ecx, [esp + 064h]
push ecx
lea edx, [esp + 038h]
push edx
call near ptr sub_415a40
fcomp dword ptr [esp + 018h]
add esp, 014h
fnstsw ax
test ah, 5
jnp short loc_4160b0
push esi
lea eax, [esp + 020h]
push eax
lea ecx, [esp + 06Ch]
push ecx
lea edx, [esp + 07Ch]
push edx
lea eax, [esp + 038h]
push eax
call near ptr sub_415a40
fcomp dword ptr [esp + 018h]
add esp, 014h
fnstsw ax
test ah, 5
jp short loc_4160b7
loc_4160b0:
mov al, 1
pop esi
add esp, 078h
ret
loc_4160b7:
push esi
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 078h]
push edx
lea eax, [esp + 064h]
push eax
lea ecx, [esp + 038h]
push ecx
call near ptr sub_415a40
fcomp dword ptr [esp + 018h]
add esp, 014h
fnstsw ax
test ah, 5
jp short loc_4160e9
mov eax, 1
pop esi
add esp, 078h
ret
loc_4160e9:
xor eax, eax
pop esi
add esp, 078h
ret
.text ends
end
