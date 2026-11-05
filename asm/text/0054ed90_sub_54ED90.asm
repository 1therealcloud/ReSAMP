.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_54ED90
.text segment byte public use32 'CODE'
_sub_54ED90:
sub esp, 0Ch
mov eax, dword ptr [esp + 014h]
fld dword ptr [eax + 0Ch]
fcos
fld dword ptr [eax + 0Ch]
fsin
mov eax, dword ptr [esp + 018h]
fld st(1)
fmul dword ptr [eax]
fld st(1)
fmul dword ptr [eax + 4]
fsubp st(1), st(0)
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
fxch st(1)
fmul dword ptr [eax + 4]
fxch st(1)
fmul dword ptr [eax]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 8], eax
mov eax, dword ptr [esp + 010h]
faddp st(1), st(0)
mov ecx, eax
mov dword ptr [ecx], edx
fstp dword ptr [esp + 4]
mov edx, dword ptr [esp + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 8], edx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
