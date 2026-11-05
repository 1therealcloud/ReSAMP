.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
public _ZN7CMatrix15ReorthogonaliseEv
.text segment byte public use32 'CODE'
_ZN7CMatrix15ReorthogonaliseEv:
sub esp, 028h
fld dword ptr [ecx + 4]
fmul dword ptr [ecx + 018h]
fld dword ptr [ecx + 014h]
fmul dword ptr [ecx + 8]
fsubp st(1), st(0)
fld dword ptr [ecx + 010h]
fmul dword ptr [ecx + 8]
fld dword ptr [ecx]
fmul dword ptr [ecx + 018h]
fsubp st(1), st(0)
fstp dword ptr [esp + 8]
fld dword ptr [ecx + 014h]
fmul dword ptr [ecx]
fld dword ptr [ecx + 010h]
fmul dword ptr [ecx + 4]
fsubp st(1), st(0)
fst dword ptr [esp + 0Ch]
fmul dword ptr [esp + 0Ch]
fld dword ptr [esp + 8]
fmul dword ptr [esp + 8]
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fsqrt
fdivr dword ptr ds:[fOne]
db 0D9h,054h,024h,00h ; fst dword ptr [esp]
fmulp st(1), st(0)
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [esp + 8]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [esp + 0Ch]
fst dword ptr [esp + 0Ch]
fmul dword ptr [ecx + 014h]
fld st(1)
fmul dword ptr [ecx + 018h]
fsubp st(1), st(0)
fld st(2)
fmul dword ptr [ecx + 018h]
fld dword ptr [esp + 0Ch]
fmul dword ptr [ecx + 010h]
fsubp st(1), st(0)
fstp dword ptr [esp + 014h]
fld st(1)
fmul dword ptr [ecx + 010h]
fld st(3)
fmul dword ptr [ecx + 014h]
fsubp st(1), st(0)
fst dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fsqrt
fdivr dword ptr ds:[fOne]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
fld dword ptr [esp + 014h]
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
fld dword ptr [esp + 018h]
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
fst dword ptr [esp + 018h]
fmul st(0), st(3)
fld st(1)
fmul dword ptr [esp + 0Ch]
fsubp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld st(1)
fmul dword ptr [esp + 0Ch]
fld dword ptr [esp + 018h]
fmul st(0), st(5)
fsubp st(1), st(0)
mov eax, dword ptr [esp + 018h]
fstp dword ptr [esp + 020h]
mov edx, dword ptr [esp + 01Ch]
fld st(0)
mov dword ptr [ecx + 8], eax
mov eax, dword ptr [esp + 020h]
fmul st(0), st(4)
fld st(2)
mov dword ptr [ecx + 010h], edx
fmul st(0), st(4)
mov dword ptr [ecx + 014h], eax
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 028h], eax
fsubp st(1), st(0)
fstp dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
fxch st(1)
fstp dword ptr [ecx]
mov dword ptr [ecx + 018h], edx
fstp dword ptr [ecx + 4]
fxch st(1)
fstp dword ptr [ecx + 020h]
fstp dword ptr [ecx + 024h]
add esp, 028h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
