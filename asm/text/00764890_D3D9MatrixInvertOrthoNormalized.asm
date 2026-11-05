.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _D3D9MatrixInvertOrthoNormalized
.text segment byte public use32 'CODE'
_D3D9MatrixInvertOrthoNormalized:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
fld dword ptr [eax + 034h]
fmul dword ptr [eax + 4]
fld dword ptr [eax + 030h]
fmul dword ptr [eax]
faddp st(1), st(0)
fld dword ptr [eax + 038h]
fmul dword ptr [eax + 8]
faddp st(1), st(0)
fchs
fstp dword ptr [ecx + 030h]
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 010h], edx
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx + 020h], edx
fld dword ptr [eax + 030h]
fmul dword ptr [eax + 010h]
fld dword ptr [eax + 014h]
fmul dword ptr [eax + 034h]
faddp st(1), st(0)
fld dword ptr [eax + 038h]
fmul dword ptr [eax + 018h]
faddp st(1), st(0)
fchs
fstp dword ptr [ecx + 034h]
mov edx, dword ptr [eax + 010h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [eax + 014h]
mov dword ptr [ecx + 014h], edx
mov edx, dword ptr [eax + 018h]
mov dword ptr [ecx + 024h], edx
fld dword ptr [eax + 030h]
fmul dword ptr [eax + 020h]
fld dword ptr [eax + 024h]
fmul dword ptr [eax + 034h]
faddp st(1), st(0)
fld dword ptr [eax + 038h]
fmul dword ptr [eax + 028h]
faddp st(1), st(0)
fchs
fstp dword ptr [ecx + 038h]
mov edx, dword ptr [eax + 020h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [eax + 024h]
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [eax + 028h]
mov dword ptr [ecx + 028h], eax
ret
db 090h,090h,090h
.text ends
end
