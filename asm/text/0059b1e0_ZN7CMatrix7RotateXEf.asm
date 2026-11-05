.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CMatrix7RotateXEf
.text segment byte public use32 'CODE'
_ZN7CMatrix7RotateXEf:
sub esp, 020h
fld dword ptr [esp + 024h]
fcos
fld dword ptr [esp + 024h]
fsin
fstp dword ptr [esp + 024h]
fld st(0)
fmul dword ptr [ecx + 4]
fld dword ptr [esp + 024h]
fmul dword ptr [ecx + 8]
fsubp st(1), st(0)
fld dword ptr [esp + 024h]
fmul dword ptr [ecx + 4]
fld st(2)
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fld st(2)
fmul dword ptr [ecx + 014h]
fld dword ptr [esp + 024h]
fmul dword ptr [ecx + 018h]
fsubp st(1), st(0)
fstp dword ptr [esp + 8]
fld dword ptr [esp + 024h]
mov eax, dword ptr [esp + 8]
fmul dword ptr [ecx + 014h]
mov dword ptr [ecx + 014h], eax
fld st(3)
fmul dword ptr [ecx + 018h]
faddp st(1), st(0)
fstp dword ptr [esp + 0Ch]
fld st(2)
mov edx, dword ptr [esp + 0Ch]
fmul dword ptr [ecx + 024h]
mov dword ptr [ecx + 018h], edx
fld dword ptr [esp + 024h]
fmul dword ptr [ecx + 028h]
fsubp st(1), st(0)
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 024h]
mov eax, dword ptr [esp + 010h]
fmul dword ptr [ecx + 024h]
mov dword ptr [ecx + 024h], eax
fld st(3)
fmul dword ptr [ecx + 028h]
faddp st(1), st(0)
fstp dword ptr [esp + 014h]
mov edx, dword ptr [esp + 014h]
fld st(2)
fmul dword ptr [ecx + 034h]
mov dword ptr [ecx + 028h], edx
fld dword ptr [esp + 024h]
fmul dword ptr [ecx + 038h]
fsubp st(1), st(0)
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 024h]
mov eax, dword ptr [esp + 018h]
fmul dword ptr [ecx + 034h]
mov dword ptr [ecx + 034h], eax
fxch st(3)
fmul dword ptr [ecx + 038h]
faddp st(3), st(0)
fxch st(2)
fstp dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 01Ch]
fstp dword ptr [ecx + 4]
mov dword ptr [ecx + 038h], edx
fstp dword ptr [ecx + 8]
add esp, 020h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
