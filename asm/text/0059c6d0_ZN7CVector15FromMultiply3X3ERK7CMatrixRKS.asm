.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CVector15FromMultiply3X3ERK7CMatrixRKS_
.text segment byte public use32 'CODE'
_ZN7CVector15FromMultiply3X3ERK7CMatrixRKS_:
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [esp + 8]
fld dword ptr [edx + 020h]
fmul dword ptr [eax + 8]
fld dword ptr [edx + 010h]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [edx]
fmul dword ptr [eax]
faddp st(1), st(0)
fstp dword ptr [ecx]
fld dword ptr [edx + 024h]
fmul dword ptr [eax + 8]
fld dword ptr [edx + 4]
fmul dword ptr [eax]
faddp st(1), st(0)
fld dword ptr [edx + 014h]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fstp dword ptr [ecx + 4]
fld dword ptr [edx + 028h]
fmul dword ptr [eax + 8]
fld dword ptr [edx + 8]
fmul dword ptr [eax]
faddp st(1), st(0)
fld dword ptr [edx + 018h]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fstp dword ptr [ecx + 8]
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
