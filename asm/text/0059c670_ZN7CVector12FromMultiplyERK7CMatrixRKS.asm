.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CVector12FromMultiplyERK7CMatrixRKS_
.text segment byte public use32 'CODE'
_ZN7CVector12FromMultiplyERK7CMatrixRKS_:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
fld dword ptr [eax + 020h]
fmul dword ptr [edx + 8]
fld dword ptr [eax + 010h]
fmul dword ptr [edx + 4]
faddp st(1), st(0)
fld dword ptr [eax]
fmul dword ptr [edx]
faddp st(1), st(0)
fadd dword ptr [eax + 030h]
fstp dword ptr [ecx]
fld dword ptr [eax + 024h]
fmul dword ptr [edx + 8]
fld dword ptr [eax + 4]
fmul dword ptr [edx]
faddp st(1), st(0)
fld dword ptr [eax + 014h]
fmul dword ptr [edx + 4]
faddp st(1), st(0)
fadd dword ptr [eax + 034h]
fstp dword ptr [ecx + 4]
fld dword ptr [eax + 028h]
fmul dword ptr [edx + 8]
fld dword ptr [eax + 8]
fmul dword ptr [edx]
faddp st(1), st(0)
fld dword ptr [eax + 018h]
fmul dword ptr [edx + 4]
faddp st(1), st(0)
fadd dword ptr [eax + 038h]
fstp dword ptr [ecx + 8]
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
