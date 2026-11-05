.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _MatrixMultiply
.text segment byte public use32 'CODE'
_MatrixMultiply:
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 4]
fld dword ptr [ecx]
fmul dword ptr [eax]
fld dword ptr [ecx + 8]
fmul dword ptr [eax + 020h]
faddp st(1), st(0)
fld dword ptr [eax + 010h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fstp dword ptr [edx]
fld dword ptr [eax + 014h]
fmul dword ptr [ecx + 4]
fld dword ptr [eax + 4]
fmul dword ptr [ecx]
faddp st(1), st(0)
fld dword ptr [eax + 024h]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fstp dword ptr [edx + 4]
fld dword ptr [eax + 018h]
fmul dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fmul dword ptr [ecx]
faddp st(1), st(0)
fld dword ptr [eax + 028h]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fstp dword ptr [edx + 8]
fld dword ptr [ecx + 018h]
fmul dword ptr [eax + 020h]
fld dword ptr [ecx + 010h]
fmul dword ptr [eax]
faddp st(1), st(0)
fld dword ptr [ecx + 014h]
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fstp dword ptr [edx + 010h]
fld dword ptr [ecx + 010h]
fmul dword ptr [eax + 4]
fld dword ptr [ecx + 018h]
fmul dword ptr [eax + 024h]
faddp st(1), st(0)
fld dword ptr [ecx + 014h]
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fstp dword ptr [edx + 014h]
fld dword ptr [ecx + 010h]
fmul dword ptr [eax + 8]
fld dword ptr [ecx + 018h]
fmul dword ptr [eax + 028h]
faddp st(1), st(0)
fld dword ptr [ecx + 014h]
fmul dword ptr [eax + 018h]
faddp st(1), st(0)
fstp dword ptr [edx + 018h]
fld dword ptr [ecx + 024h]
fmul dword ptr [eax + 010h]
fld dword ptr [ecx + 028h]
fmul dword ptr [eax + 020h]
faddp st(1), st(0)
fld dword ptr [ecx + 020h]
fmul dword ptr [eax]
faddp st(1), st(0)
fstp dword ptr [edx + 020h]
fld dword ptr [eax + 024h]
fmul dword ptr [ecx + 028h]
fld dword ptr [eax + 014h]
fmul dword ptr [ecx + 024h]
faddp st(1), st(0)
fld dword ptr [ecx + 020h]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fstp dword ptr [edx + 024h]
fld dword ptr [eax + 028h]
fmul dword ptr [ecx + 028h]
fld dword ptr [eax + 018h]
fmul dword ptr [ecx + 024h]
faddp st(1), st(0)
fld dword ptr [ecx + 020h]
fmul dword ptr [eax + 8]
faddp st(1), st(0)
fstp dword ptr [edx + 028h]
fld dword ptr [ecx + 038h]
fmul dword ptr [eax + 020h]
fld dword ptr [ecx + 030h]
fmul dword ptr [eax]
faddp st(1), st(0)
fld dword ptr [ecx + 034h]
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fadd dword ptr [eax + 030h]
fstp dword ptr [edx + 030h]
fld dword ptr [ecx + 030h]
fmul dword ptr [eax + 4]
fld dword ptr [ecx + 038h]
fmul dword ptr [eax + 024h]
faddp st(1), st(0)
fld dword ptr [ecx + 034h]
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fadd dword ptr [eax + 034h]
fstp dword ptr [edx + 034h]
fld dword ptr [ecx + 030h]
fmul dword ptr [eax + 8]
fld dword ptr [ecx + 038h]
fmul dword ptr [eax + 028h]
faddp st(1), st(0)
fld dword ptr [ecx + 034h]
fmul dword ptr [eax + 018h]
faddp st(1), st(0)
fadd dword ptr [eax + 038h]
fstp dword ptr [edx + 038h]
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
