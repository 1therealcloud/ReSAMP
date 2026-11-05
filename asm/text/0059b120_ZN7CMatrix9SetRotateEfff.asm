.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CMatrix9SetRotateEfff
.text segment byte public use32 'CODE'
_ZN7CMatrix9SetRotateEfff:
fld dword ptr [esp + 4]
xor eax, eax
fcos
mov dword ptr [ecx + 030h], eax
mov dword ptr [ecx + 034h], eax
mov dword ptr [ecx + 038h], eax
fld dword ptr [esp + 4]
fsin
fld dword ptr [esp + 8]
fcos
fstp dword ptr [esp + 4]
fld dword ptr [esp + 8]
fsin
fld dword ptr [esp + 0Ch]
fcos
fld dword ptr [esp + 0Ch]
fsin
fst dword ptr [esp + 8]
fmul st(0), st(3)
fld st(1)
fmul st(0), st(4)
fstp dword ptr [esp + 0Ch]
fld st(1)
fmul dword ptr [esp + 4]
fld st(1)
fmul st(0), st(4)
fsubp st(1), st(0)
fstp dword ptr [ecx]
fld dword ptr [esp + 0Ch]
fmul st(0), st(3)
fld dword ptr [esp + 8]
fmul dword ptr [esp + 4]
faddp st(1), st(0)
fstp dword ptr [ecx + 4]
fld st(2)
fmul st(0), st(5)
fchs
fstp dword ptr [ecx + 8]
fld dword ptr [esp + 8]
fmul st(0), st(5)
fchs
fstp dword ptr [ecx + 010h]
fld st(1)
fmul st(0), st(5)
fstp dword ptr [ecx + 014h]
fxch st(3)
fstp dword ptr [ecx + 018h]
fmul st(0), st(1)
fxch st(2)
fmul dword ptr [esp + 4]
faddp st(2), st(0)
fxch st(1)
fstp dword ptr [ecx + 020h]
fld dword ptr [esp + 8]
fmul st(0), st(1)
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 4]
fsubp st(1), st(0)
fstp dword ptr [ecx + 024h]
fstp st(0)
fld dword ptr [esp + 4]
fmul st(0), st(1)
fstp dword ptr [ecx + 028h]
fstp st(0)
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
