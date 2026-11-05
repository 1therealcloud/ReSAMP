.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
public _ZN7CMatrix9SetRotateERK11CQuaternion
.text segment byte public use32 'CODE'
_ZN7CMatrix9SetRotateERK11CQuaternion:
sub esp, 020h
mov eax, dword ptr [esp + 024h]
fld dword ptr [eax]
mov edx, dword ptr [eax + 8]
fld dword ptr [eax + 4]
mov dword ptr [esp + 8], edx
fld st(1)
mov eax, dword ptr [eax + 0Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
mov dword ptr [esp + 4], eax
fstp dword ptr [esp + 0Ch]
fld st(0)
fadd st(0), st(1)
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fld dword ptr [esp + 8]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 0Ch]
fmul st(0), st(2)
fstp dword ptr [esp + 01Ch]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul st(0), st(2)
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 024h]
fmul st(0), st(2)
fstp dword ptr [esp + 014h]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul st(0), st(1)
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 024h]
fmul st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 8]
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 4]
fstp dword ptr [esp + 0Ch]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [esp + 4]
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 4]
fld st(2)
fadd dword ptr [esp + 018h]
fsubr dword ptr ds:[fOne]
fstp dword ptr [ecx]
fld dword ptr [esp + 010h]
fadd st(0), st(1)
fstp dword ptr [ecx + 4]
fld dword ptr [esp + 014h]
fsub st(0), st(2)
fstp dword ptr [ecx + 8]
fld dword ptr [esp + 010h]
fsub st(0), st(1)
fstp dword ptr [ecx + 010h]
fstp st(0)
fxch st(1)
fadd dword ptr [esp + 01Ch]
fsubr dword ptr ds:[fOne]
fstp dword ptr [ecx + 014h]
fld dword ptr [esp + 0Ch]
fadd st(0), st(2)
fstp dword ptr [ecx + 018h]
fadd dword ptr [esp + 014h]
fstp dword ptr [ecx + 020h]
fsub dword ptr [esp + 0Ch]
fstp dword ptr [ecx + 024h]
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 01Ch]
fsubr dword ptr ds:[fOne]
fstp dword ptr [ecx + 028h]
add esp, 020h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
