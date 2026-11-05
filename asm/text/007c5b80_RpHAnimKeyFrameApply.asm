.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
public _RpHAnimKeyFrameApply
.text segment byte public use32 'CODE'
_RpHAnimKeyFrameApply:
sub esp, 028h
mov ecx, dword ptr [esp + 030h]
fld dword ptr [ecx + 8]
fld dword ptr [ecx + 0Ch]
fld st(1)
fmul st(0), st(2)
mov eax, dword ptr [ecx + 010h]
mov edx, dword ptr [ecx + 014h]
mov dword ptr [esp + 030h], eax
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
mov eax, dword ptr [esp + 02Ch]
fstp dword ptr [esp + 010h]
fld st(0)
fmul st(0), st(1)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 030h]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 030h]
fmul st(0), st(1)
fstp dword ptr [esp + 4]
fld dword ptr [esp + 030h]
fmul st(0), st(2)
fstp dword ptr [esp + 8]
fld st(0)
fmul st(0), st(2)
fstp dword ptr [esp + 0Ch]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul st(0), st(2)
fstp dword ptr [esp + 01Ch]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul st(0), st(1)
fstp st(2)
fstp st(0)
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [esp + 030h]
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 014h]
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr dword ptr ds:[fOne]
fstp dword ptr [eax]
fld dword ptr [esp + 0Ch]
fadd st(0), st(1)
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [eax + 4]
fld dword ptr [esp + 8]
fsub st(0), st(2)
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [eax + 8]
fld dword ptr [esp + 0Ch]
fsub st(0), st(1)
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [eax + 010h]
fstp st(0)
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 010h]
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr dword ptr ds:[fOne]
fstp dword ptr [eax + 014h]
fld dword ptr [esp + 01Ch]
fadd dword ptr [esp + 4]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [eax + 018h]
fadd dword ptr [esp + 8]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [eax + 020h]
fld dword ptr [esp + 4]
fsub dword ptr [esp + 01Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [eax + 024h]
fld dword ptr [esp + 014h]
fadd dword ptr [esp + 010h]
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr dword ptr ds:[fOne]
xor edx, edx
mov dword ptr [eax + 0Ch], 3
mov dword ptr [eax + 030h], edx
mov dword ptr [eax + 034h], edx
fstp dword ptr [eax + 028h]
mov dword ptr [eax + 038h], edx
mov edx, dword ptr [ecx + 018h]
mov dword ptr [eax + 030h], edx
mov edx, dword ptr [ecx + 01Ch]
mov dword ptr [eax + 034h], edx
mov ecx, dword ptr [ecx + 020h]
mov dword ptr [eax + 038h], ecx
add esp, 028h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
