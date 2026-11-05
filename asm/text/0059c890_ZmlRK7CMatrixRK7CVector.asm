.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZmlRK7CMatrixRK7CVector
.text segment byte public use32 'CODE'
_ZmlRK7CMatrixRK7CVector:
sub esp, 0Ch
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
fld dword ptr [eax + 020h]
fmul dword ptr [ecx + 8]
fld dword ptr [eax + 010h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [eax]
fmul dword ptr [ecx]
faddp st(1), st(0)
fadd dword ptr [eax + 030h]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
fld dword ptr [eax + 024h]
fmul dword ptr [ecx + 8]
fld dword ptr [eax + 4]
fmul dword ptr [ecx]
faddp st(1), st(0)
fld dword ptr [eax + 014h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fadd dword ptr [eax + 034h]
fstp dword ptr [esp + 4]
fld dword ptr [eax + 028h]
fmul dword ptr [ecx + 8]
fld dword ptr [eax + 8]
fmul dword ptr [ecx]
faddp st(1), st(0)
fld dword ptr [eax + 018h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fadd dword ptr [eax + 038h]
mov eax, dword ptr [esp + 010h]
mov ecx, eax
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 4]
fstp dword ptr [esp + 8]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 8], edx
add esp, 0Ch
ret
db 090h,090h,090h,090h
.text ends
end
