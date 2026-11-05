.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CMatrix6RotateEfff
.text segment byte public use32 'CODE'
_ZN7CMatrix6RotateEfff:
sub esp, 054h
fld dword ptr [esp + 058h]
fcos
fld dword ptr [esp + 058h]
fsin
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 05Ch]
fcos
fld dword ptr [esp + 05Ch]
fsin
fld dword ptr [esp + 060h]
fcos
fld dword ptr [esp + 060h]
fsin
fst dword ptr [esp + 05Ch]
fmul dword ptr [esp + 058h]
fld st(1)
fmul dword ptr [esp + 058h]
fstp dword ptr [esp + 060h]
fld st(1)
fmul st(0), st(4)
fld st(1)
fmul st(0), st(4)
fsubp st(1), st(0)
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fld dword ptr [esp + 060h]
fmul st(0), st(3)
fld dword ptr [esp + 05Ch]
fmul st(0), st(5)
faddp st(1), st(0)
fstp dword ptr [esp + 4]
fld st(2)
fmul st(0), st(5)
fchs
fstp dword ptr [esp + 8]
fld dword ptr [esp + 05Ch]
fmul st(0), st(5)
fchs
fstp dword ptr [esp + 0Ch]
fld st(1)
fmul st(0), st(5)
fstp dword ptr [esp + 010h]
fxch st(1)
fmul st(0), st(2)
fxch st(1)
fmul st(0), st(3)
faddp st(1), st(0)
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 05Ch]
fmul st(0), st(1)
fld dword ptr [esp + 060h]
fmul st(0), st(3)
fsubp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fstp st(0)
fmulp st(1), st(0)
fld dword ptr [esp + 018h]
fmul dword ptr [ecx + 8]
fld dword ptr [esp + 0Ch]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [ecx]
faddp st(1), st(0)
fld dword ptr [esp + 01Ch]
fmul dword ptr [ecx + 8]
fld dword ptr [esp + 010h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [esp + 4]
fmul dword ptr [ecx]
faddp st(1), st(0)
fld st(2)
fmul dword ptr [ecx + 8]
fld dword ptr [esp + 058h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [esp + 8]
fmul dword ptr [ecx]
faddp st(1), st(0)
fstp dword ptr [esp + 02Ch]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [ecx + 010h]
fld dword ptr [esp + 018h]
fmul dword ptr [ecx + 018h]
faddp st(1), st(0)
fld dword ptr [esp + 0Ch]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 4]
fmul dword ptr [ecx + 010h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [ecx + 018h]
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 8]
fmul dword ptr [ecx + 010h]
fld st(3)
fmul dword ptr [ecx + 018h]
faddp st(1), st(0)
fld dword ptr [esp + 058h]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fstp dword ptr [esp + 038h]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [ecx + 020h]
fld dword ptr [esp + 018h]
fmul dword ptr [ecx + 028h]
faddp st(1), st(0)
fld dword ptr [esp + 0Ch]
fmul dword ptr [ecx + 024h]
faddp st(1), st(0)
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 4]
fmul dword ptr [ecx + 020h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [ecx + 028h]
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [ecx + 024h]
faddp st(1), st(0)
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 8]
fmul dword ptr [ecx + 020h]
fld st(3)
fmul dword ptr [ecx + 028h]
faddp st(1), st(0)
fld dword ptr [esp + 058h]
fmul dword ptr [ecx + 024h]
faddp st(1), st(0)
fstp dword ptr [esp + 044h]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [ecx + 030h]
fld dword ptr [esp + 018h]
fmul dword ptr [ecx + 038h]
faddp st(1), st(0)
fld dword ptr [esp + 0Ch]
fmul dword ptr [ecx + 034h]
faddp st(1), st(0)
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 4]
fmul dword ptr [ecx + 030h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [ecx + 038h]
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [ecx + 034h]
faddp st(1), st(0)
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 8]
fmul dword ptr [ecx + 030h]
fxch st(3)
fmul dword ptr [ecx + 038h]
mov eax, dword ptr [esp + 02Ch]
faddp st(3), st(0)
fld dword ptr [esp + 058h]
mov edx, dword ptr [esp + 030h]
fmul dword ptr [ecx + 034h]
mov dword ptr [ecx + 8], eax
mov eax, dword ptr [esp + 034h]
mov dword ptr [ecx + 010h], edx
mov edx, dword ptr [esp + 038h]
faddp st(3), st(0)
mov dword ptr [ecx + 014h], eax
fxch st(2)
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [ecx + 018h], edx
fstp dword ptr [esp + 050h]
mov edx, dword ptr [esp + 040h]
mov dword ptr [ecx + 020h], eax
fstp dword ptr [ecx]
mov eax, dword ptr [esp + 044h]
mov dword ptr [ecx + 024h], edx
fstp dword ptr [ecx + 4]
mov edx, dword ptr [esp + 048h]
mov dword ptr [ecx + 028h], eax
mov eax, dword ptr [esp + 04Ch]
mov dword ptr [ecx + 030h], edx
mov edx, dword ptr [esp + 050h]
mov dword ptr [ecx + 034h], eax
mov dword ptr [ecx + 038h], edx
add esp, 054h
ret 0Ch
db 090h,090h,090h,090h,090h
.text ends
end
