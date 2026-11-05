.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CMatrix7RotateYEf
.text segment byte public use32 'CODE'
_ZN7CMatrix7RotateYEf:
sub esp, 020h
fld dword ptr [esp + 024h]
fcos
fld dword ptr [esp + 024h]
fsin
fst dword ptr [esp + 024h]
fmul dword ptr [ecx + 8]
fld st(1)
fmul dword ptr [ecx]
faddp st(1), st(0)
fld st(1)
fmul dword ptr [ecx + 8]
fld dword ptr [esp + 024h]
fmul dword ptr [ecx]
fsubp st(1), st(0)
fld dword ptr [esp + 024h]
fmul dword ptr [ecx + 018h]
fld st(3)
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fstp dword ptr [esp + 8]
fld st(2)
mov eax, dword ptr [esp + 8]
fmul dword ptr [ecx + 018h]
fld dword ptr [esp + 024h]
fmul dword ptr [ecx + 010h]
mov dword ptr [ecx + 010h], eax
fsubp st(1), st(0)
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 024h]
mov edx, dword ptr [esp + 0Ch]
fmul dword ptr [ecx + 028h]
mov dword ptr [ecx + 018h], edx
fld st(3)
fmul dword ptr [ecx + 020h]
faddp st(1), st(0)
fstp dword ptr [esp + 010h]
fld st(2)
mov eax, dword ptr [esp + 010h]
fmul dword ptr [ecx + 028h]
fld dword ptr [esp + 024h]
fmul dword ptr [ecx + 020h]
mov dword ptr [ecx + 020h], eax
fsubp st(1), st(0)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 024h]
mov edx, dword ptr [esp + 014h]
fmul dword ptr [ecx + 038h]
mov dword ptr [ecx + 028h], edx
fld st(3)
fmul dword ptr [ecx + 030h]
faddp st(1), st(0)
fstp dword ptr [esp + 018h]
mov eax, dword ptr [esp + 018h]
fxch st(2)
fmul dword ptr [ecx + 038h]
fld dword ptr [esp + 024h]
fmul dword ptr [ecx + 030h]
mov dword ptr [ecx + 030h], eax
fsubp st(1), st(0)
fstp dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 01Ch]
fstp dword ptr [ecx]
mov dword ptr [ecx + 038h], edx
fstp dword ptr [ecx + 8]
add esp, 020h
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
