.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_54EC80
.text segment byte public use32 'CODE'
_sub_54EC80:
sub esp, 0Ch
mov eax, dword ptr [esp + 014h]
fld dword ptr [eax + 0Ch]
mov ecx, dword ptr [esp + 018h]
fcos
fld dword ptr [eax + 0Ch]
fsin
fld st(1)
fmul dword ptr [ecx]
fld st(1)
fmul dword ptr [ecx + 4]
fsubp st(1), st(0)
fadd dword ptr [eax]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
fxch st(1)
fmul dword ptr [ecx + 4]
fxch st(1)
fmul dword ptr [ecx]
faddp st(1), st(0)
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 4]
fld dword ptr [eax + 8]
mov eax, dword ptr [esp + 010h]
fadd dword ptr [ecx + 8]
mov ecx, eax
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 4]
mov dword ptr [ecx + 4], edx
fstp dword ptr [esp + 8]
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 8], edx
add esp, 0Ch
ret
.text ends
end
