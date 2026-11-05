.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CMatrix7RotateZEf
.text segment byte public use32 'CODE'
_ZN7CMatrix7RotateZEf:
sub esp, 020h
fld dword ptr [esp + 024h]
fcos
fld dword ptr [esp + 024h]
fsin
fstp dword ptr [esp + 024h]
fld st(0)
fmul dword ptr [ecx]
fld dword ptr [esp + 024h]
fmul dword ptr [ecx + 4]
fsubp st(1), st(0)
fld st(1)
fmul dword ptr [ecx + 4]
fld dword ptr [esp + 024h]
fmul dword ptr [ecx]
faddp st(1), st(0)
fld st(2)
fmul dword ptr [ecx + 010h]
fld dword ptr [esp + 024h]
fmul dword ptr [ecx + 014h]
fsubp st(1), st(0)
fstp dword ptr [esp + 8]
fld dword ptr [esp + 024h]
mov eax, dword ptr [esp + 8]
fmul dword ptr [ecx + 010h]
mov dword ptr [ecx + 010h], eax
fld st(3)
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fstp dword ptr [esp + 0Ch]
fld st(2)
mov edx, dword ptr [esp + 0Ch]
fmul dword ptr [ecx + 020h]
mov dword ptr [ecx + 014h], edx
fld dword ptr [esp + 024h]
fmul dword ptr [ecx + 024h]
fsubp st(1), st(0)
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 024h]
mov eax, dword ptr [esp + 010h]
fmul dword ptr [ecx + 020h]
mov dword ptr [ecx + 020h], eax
fld st(3)
fmul dword ptr [ecx + 024h]
faddp st(1), st(0)
fstp dword ptr [esp + 014h]
mov edx, dword ptr [esp + 014h]
fld st(2)
fmul dword ptr [ecx + 030h]
mov dword ptr [ecx + 024h], edx
fld dword ptr [esp + 024h]
fmul dword ptr [ecx + 034h]
fsubp st(1), st(0)
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 024h]
mov eax, dword ptr [esp + 018h]
fmul dword ptr [ecx + 030h]
mov dword ptr [ecx + 030h], eax
fxch st(3)
fmul dword ptr [ecx + 034h]
faddp st(3), st(0)
fxch st(2)
fstp dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 01Ch]
fstp dword ptr [ecx]
mov dword ptr [ecx + 034h], edx
fstp dword ptr [ecx + 4]
add esp, 020h
ret 4
.text ends
end
