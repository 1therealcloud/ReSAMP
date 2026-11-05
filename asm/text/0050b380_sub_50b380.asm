.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_50b380
.text segment byte public use32 'CODE'
sub_50b380:
sub esp, 024h
mov ecx, dword ptr [esp + 038h]
fld dword ptr [esp + 030h]
lea eax, [ecx + 030h]
mov edx, dword ptr [eax]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 8], eax
fmul dword ptr [esp + 8]
fld dword ptr [esp + 02Ch]
mov dword ptr [esp + 4], edx
fmul dword ptr [esp + 4]
mov eax, dword ptr [esp + 03Ch]
faddp st(1), st(0)
fld dword ptr [esp + 028h]
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
faddp st(1), st(0)
fsub dword ptr [esp + 034h]
db 0DCh,0C0h ; fadd st(0), st(0)
fld dword ptr [esp + 028h]
fmul st(0), st(1)
fld dword ptr [esp + 02Ch]
fmul st(0), st(2)
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 030h]
fmul st(0), st(2)
fstp dword ptr [esp + 014h]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fsub st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [esp + 4]
fsub dword ptr [esp + 010h]
fld dword ptr [esp + 8]
fsub dword ptr [esp + 014h]
fxch st(2)
fstp dword ptr [eax + 030h]
fstp dword ptr [eax + 034h]
fstp dword ptr [eax + 038h]
fld dword ptr [ecx + 010h]
fld dword ptr [ecx + 014h]
fld dword ptr [ecx + 018h]
fst dword ptr [esp + 020h]
fmul dword ptr [esp + 030h]
fld st(1)
fmul dword ptr [esp + 02Ch]
faddp st(1), st(0)
fld st(2)
fmul dword ptr [esp + 028h]
faddp st(1), st(0)
db 0DCh,0C0h ; fadd st(0), st(0)
fld dword ptr [esp + 028h]
fmul st(0), st(1)
fld dword ptr [esp + 02Ch]
fmul st(0), st(2)
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 030h]
fmul st(0), st(2)
fstp dword ptr [esp + 014h]
fxch st(3)
fsub st(0), st(3)
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fstp st(2)
fstp st(1)
fsub dword ptr [esp + 010h]
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 014h]
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
fld st(1)
mov dword ptr [eax + 010h], edx
fstp dword ptr [eax + 014h]
fst dword ptr [eax + 018h]
fld dword ptr [ecx + 020h]
fld dword ptr [ecx + 024h]
fld dword ptr [ecx + 028h]
fst dword ptr [esp + 020h]
fmul dword ptr [esp + 030h]
fld st(1)
fmul dword ptr [esp + 02Ch]
faddp st(1), st(0)
fld st(2)
fmul dword ptr [esp + 028h]
faddp st(1), st(0)
db 0DCh,0C0h ; fadd st(0), st(0)
fld dword ptr [esp + 028h]
fmul st(0), st(1)
fld dword ptr [esp + 02Ch]
fmul st(0), st(2)
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 030h]
fmul st(0), st(2)
fstp dword ptr [esp + 014h]
fxch st(3)
fsub st(0), st(3)
fstp dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 028h]
mov dword ptr [eax + 020h], ecx
fstp st(2)
fstp st(1)
fsub dword ptr [esp + 010h]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 020h]
mov edx, dword ptr [esp + 02Ch]
fsub dword ptr [esp + 014h]
mov dword ptr [eax + 024h], edx
fst dword ptr [eax + 028h]
fld dword ptr [esp + 02Ch]
fmul st(0), st(2)
fld st(1)
fmul st(0), st(4)
fsubp st(1), st(0)
fstp dword ptr [eax]
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
fld dword ptr [esp + 028h]
fmul st(0), st(2)
fsubp st(1), st(0)
fstp dword ptr [eax + 4]
fstp st(0)
fld dword ptr [esp + 028h]
fmul st(0), st(1)
fld dword ptr [esp + 02Ch]
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
fsubp st(1), st(0)
fstp dword ptr [eax + 8]
fstp st(0)
add esp, 024h
ret 018h
db 090h,090h,090h,090h,090h
.text ends
end
