.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z11Multiply3x3RK7CMatrixRK7CVector
.text segment byte public use32 'CODE'
_Z11Multiply3x3RK7CMatrixRK7CVector:
sub esp, 0Ch
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 018h]
fld dword ptr [ecx + 020h]
fmul dword ptr [eax + 8]
fld dword ptr [ecx + 010h]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [ecx]
fmul dword ptr [eax]
faddp st(1), st(0)
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
fld dword ptr [ecx + 024h]
fmul dword ptr [eax + 8]
fld dword ptr [ecx + 4]
fmul dword ptr [eax]
faddp st(1), st(0)
fld dword ptr [ecx + 014h]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fstp dword ptr [esp + 4]
fld dword ptr [ecx + 028h]
fmul dword ptr [eax + 8]
fld dword ptr [ecx + 8]
fmul dword ptr [eax]
faddp st(1), st(0)
fld dword ptr [ecx + 018h]
fmul dword ptr [eax + 4]
mov eax, dword ptr [esp + 010h]
mov ecx, eax
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 4]
faddp st(1), st(0)
mov dword ptr [ecx + 4], edx
fstp dword ptr [esp + 8]
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 8], edx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
