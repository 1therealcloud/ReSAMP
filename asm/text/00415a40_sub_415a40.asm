.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern unk_858c14:byte
public sub_415a40
public loc_415b40
public loc_415b58
public loc_415b91
public loc_415bb6
public loc_415bd9
public loc_415bfa
public loc_415c11
public loc_415c24
public loc_415c2c
public loc_415c47
public loc_415c4b
public loc_415c66
public loc_415c6e
.text segment byte public use32 'CODE'
sub_415a40:
sub esp, 040h
mov eax, dword ptr [esp + 048h]
mov ecx, dword ptr [esp + 04Ch]
fld dword ptr [ecx]
fsub dword ptr [eax]
fstp dword ptr [esp + 010h]
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [ecx + 8]
mov ecx, dword ptr [esp + 044h]
fsub dword ptr [eax + 8]
fstp dword ptr [esp + 018h]
fld dword ptr [ecx]
fsub dword ptr [eax]
fstp dword ptr [esp + 01Ch]
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 020h]
fld dword ptr [ecx + 8]
mov ecx, dword ptr [esp + 050h]
fsub dword ptr [eax + 8]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 018h]
fmul dword ptr [ecx + 8]
fld dword ptr [esp + 014h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [ecx]
faddp st(1), st(0)
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fstp dword ptr [esp + 8]
fld dword ptr [esp + 024h]
fmul dword ptr [ecx + 8]
fld dword ptr [esp + 020h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [esp + 01Ch]
fmul dword ptr [ecx]
faddp st(1), st(0)
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fstp dword ptr [esp + 4]
fld dword ptr [esp + 8]
fmul dword ptr [esp + 054h]
fld dword ptr [esp + 048h]
fmul dword ptr [esp + 048h]
fsubp st(1), st(0)
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
fcomp dword ptr ds:[unk_858c14]
mov edx, eax
mov dword ptr [esp + 044h], eax
mov dword ptr [esp + 050h], edx
fnstsw ax
test ah, 5
jp short loc_415b58
mov dword ptr [esp + 044h], 03F800000h
loc_415b40:
mov eax, dword ptr [esp + 4]
fld dword ptr ds:[fZero]
mov edx, dword ptr [esp + 8]
mov dword ptr [esp + 04Ch], eax
mov dword ptr [esp + 050h], edx
jmp short loc_415bb6
loc_415b58:
fld dword ptr [esp + 4]
fmul dword ptr [esp + 048h]
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 8]
fsubp st(1), st(0)
fld dword ptr [esp + 4]
fmul dword ptr [esp + 054h]
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 048h]
fsubp st(1), st(0)
fstp dword ptr [esp + 04Ch]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_415b91
fstp st(0)
jmp short loc_415b40
loc_415b91:
db 0D8h,054h,024h,00h ; fcom dword ptr [esp]
fnstsw ax
test ah, 041h
jne short loc_415bb6
mov eax, dword ptr [esp + 8]
fstp st(0)
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
mov dword ptr [esp + 050h], eax
fld dword ptr [esp + 4]
fadd dword ptr [esp + 048h]
fstp dword ptr [esp + 04Ch]
loc_415bb6:
fld dword ptr [esp + 04Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_415bd9
fstp st(0)
mov dword ptr [esp + 04Ch], 0
fld dword ptr [esp + 0Ch]
fchs
jmp short loc_415bfa
loc_415bd9:
fld dword ptr [esp + 04Ch]
fcomp dword ptr [esp + 050h]
fnstsw ax
test ah, 041h
jne short loc_415c2c
mov eax, dword ptr [esp + 050h]
fstp st(0)
fld dword ptr [esp + 048h]
mov dword ptr [esp + 04Ch], eax
fsub dword ptr [esp + 0Ch]
loc_415bfa:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_415c11
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_415c2c
loc_415c11:
fcom dword ptr [esp + 054h]
fnstsw ax
test ah, 041h
jne short loc_415c24
fstp st(0)
fld dword ptr [esp + 044h]
jmp short loc_415c2c
loc_415c24:
mov edx, dword ptr [esp + 054h]
mov dword ptr [esp + 044h], edx
loc_415c2c:
fld st(0)
fabs
fcomp dword ptr ds:[unk_858c14]
fnstsw ax
test ah, 5
jp short loc_415c47
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_415c4b
loc_415c47:
fdiv dword ptr [esp + 044h]
loc_415c4b:
fld dword ptr [esp + 04Ch]
fabs
fcomp dword ptr ds:[unk_858c14]
fnstsw ax
test ah, 5
jp short loc_415c66
fld dword ptr ds:[fZero]
jmp short loc_415c6e
loc_415c66:
fld dword ptr [esp + 04Ch]
fdiv dword ptr [esp + 050h]
loc_415c6e:
fld dword ptr [esp + 010h]
fmul st(0), st(1)
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 014h]
fmul st(0), st(1)
fstp dword ptr [esp + 02Ch]
fmul dword ptr [esp + 018h]
fld st(1)
fmul dword ptr [ecx]
fld st(2)
fmul dword ptr [ecx + 4]
fxch st(3)
fmul dword ptr [ecx + 8]
fstp dword ptr [esp + 03Ch]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 010h]
fxch st(1)
fadd dword ptr [esp + 020h]
fxch st(1)
fld dword ptr [esp + 03Ch]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 028h]
fstp dword ptr [esp + 01Ch]
fxch st(1)
fsub dword ptr [esp + 02Ch]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 018h]
fsub st(0), st(1)
fxch st(1)
fstp st(0)
fld st(0)
fmulp st(1), st(0)
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
faddp st(1), st(0)
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
add esp, 040h
ret
.text ends
end
