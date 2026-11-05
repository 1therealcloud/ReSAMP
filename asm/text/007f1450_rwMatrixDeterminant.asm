.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwMatrixDeterminant
.text segment byte public use32 'CODE'
__rwMatrixDeterminant:
mov eax, dword ptr [esp + 4]
fld dword ptr [eax + 028h]
fmul dword ptr [eax + 014h]
fld dword ptr [eax + 024h]
fmul dword ptr [eax + 018h]
fsubp st(1), st(0)
fld dword ptr [eax + 018h]
fmul dword ptr [eax + 020h]
fld dword ptr [eax + 028h]
fmul dword ptr [eax + 010h]
fsubp st(1), st(0)
fld dword ptr [eax + 024h]
fmul dword ptr [eax + 010h]
fld dword ptr [eax + 014h]
fmul dword ptr [eax + 020h]
fsubp st(1), st(0)
fld dword ptr [eax + 4]
fmul st(0), st(2)
fxch st(3)
fmul dword ptr [eax]
faddp st(3), st(0)
fld dword ptr [eax + 8]
fmul st(0), st(1)
faddp st(3), st(0)
fstp st(0)
fstp st(0)
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
