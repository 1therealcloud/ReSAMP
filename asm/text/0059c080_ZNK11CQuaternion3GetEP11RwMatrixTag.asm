.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
public _ZNK11CQuaternion3GetEP11RwMatrixTag
.text segment byte public use32 'CODE'
_ZNK11CQuaternion3GetEP11RwMatrixTag:
sub esp, 020h
fld dword ptr [ecx]
mov eax, dword ptr [esp + 024h]
db 0DCh,0C0h ; fadd st(0), st(0)
fld dword ptr [ecx + 4]
db 0DCh,0C0h ; fadd st(0), st(0)
fld dword ptr [ecx + 8]
db 0DCh,0C0h ; fadd st(0), st(0)
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fld st(1)
fmul dword ptr [ecx]
fstp dword ptr [esp + 01Ch]
fld st(0)
fmul dword ptr [ecx]
fstp dword ptr [esp + 4]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [ecx]
fstp dword ptr [esp + 0Ch]
fld st(0)
fmul dword ptr [ecx + 4]
fstp dword ptr [esp + 018h]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [ecx + 4]
fstp dword ptr [esp + 014h]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [ecx + 8]
fstp dword ptr [esp + 8]
fxch st(1)
fmul dword ptr [ecx + 0Ch]
fstp dword ptr [esp + 010h]
fmul dword ptr [ecx + 0Ch]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [ecx + 0Ch]
fld dword ptr [esp + 8]
fadd dword ptr [esp + 018h]
fsubr dword ptr ds:[fOne]
fstp dword ptr [eax]
fld dword ptr [esp + 4]
fsub st(0), st(1)
fstp dword ptr [eax + 010h]
fld st(1)
fadd dword ptr [esp + 0Ch]
fstp dword ptr [eax + 020h]
fadd dword ptr [esp + 4]
fstp dword ptr [eax + 4]
fld dword ptr [esp + 8]
fadd dword ptr [esp + 01Ch]
fsubr dword ptr ds:[fOne]
fstp dword ptr [eax + 014h]
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 010h]
fstp dword ptr [eax + 024h]
fld dword ptr [esp + 0Ch]
fsub st(0), st(1)
fstp dword ptr [eax + 8]
fstp st(0)
fld dword ptr [esp + 010h]
fadd dword ptr [esp + 014h]
fstp dword ptr [eax + 018h]
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 01Ch]
fsubr dword ptr ds:[fOne]
fstp dword ptr [eax + 028h]
add esp, 020h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
