.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CMatrix13ForceUpVectorE7CVector
.text segment byte public use32 'CODE'
_ZN7CMatrix13ForceUpVectorE7CVector:
sub esp, 018h
fld dword ptr [esp + 024h]
fmul dword ptr [ecx + 014h]
fld dword ptr [esp + 020h]
fmul dword ptr [ecx + 018h]
fsubp st(1), st(0)
fld dword ptr [esp + 01Ch]
fmul dword ptr [ecx + 018h]
fld dword ptr [esp + 024h]
fmul dword ptr [ecx + 010h]
fsubp st(1), st(0)
fld dword ptr [esp + 020h]
fmul dword ptr [ecx + 010h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [ecx + 014h]
fsubp st(1), st(0)
fst dword ptr [esp + 014h]
fmul dword ptr [esp + 020h]
mov eax, dword ptr [esp + 014h]
fld st(1)
mov dword ptr [ecx + 8], eax
fmul dword ptr [esp + 024h]
fsubp st(1), st(0)
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
fld st(1)
fmul dword ptr [esp + 024h]
mov dword ptr [ecx + 010h], edx
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 01Ch]
fsubp st(1), st(0)
fstp dword ptr [esp + 4]
fld dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 4]
fmul st(0), st(1)
mov dword ptr [ecx + 014h], eax
mov eax, dword ptr [esp + 01Ch]
fld st(2)
fmul dword ptr [esp + 020h]
mov dword ptr [ecx + 020h], eax
mov eax, dword ptr [esp + 024h]
mov dword ptr [ecx + 028h], eax
fsubp st(1), st(0)
fstp dword ptr [esp + 8]
mov edx, dword ptr [esp + 8]
fxch st(1)
fstp dword ptr [ecx]
mov dword ptr [ecx + 018h], edx
mov edx, dword ptr [esp + 020h]
fstp dword ptr [ecx + 4]
mov dword ptr [ecx + 024h], edx
add esp, 018h
ret 0Ch
db 090h,090h,090h,090h,090h
.text ends
end
