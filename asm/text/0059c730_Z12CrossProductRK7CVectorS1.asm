.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z12CrossProductRK7CVectorS1_
.text segment byte public use32 'CODE'
_Z12CrossProductRK7CVectorS1_:
sub esp, 0Ch
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 014h]
fld dword ptr [ecx + 8]
fmul dword ptr [eax + 4]
fld dword ptr [eax + 8]
fmul dword ptr [ecx + 4]
fsubp st(1), st(0)
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
fld dword ptr [eax + 8]
fmul dword ptr [ecx]
fld dword ptr [ecx + 8]
fmul dword ptr [eax]
fsubp st(1), st(0)
fstp dword ptr [esp + 4]
fld dword ptr [eax]
fmul dword ptr [ecx + 4]
fld dword ptr [ecx]
fmul dword ptr [eax + 4]
mov eax, dword ptr [esp + 010h]
mov ecx, eax
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 4]
fsubp st(1), st(0)
mov dword ptr [ecx + 4], edx
fstp dword ptr [esp + 8]
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 8], edx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h
.text ends
end
