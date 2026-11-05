.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public _sub_412700
public loc_4127f8
public loc_4127fa
public loc_412802
.text segment byte public use32 'CODE'
_sub_412700:
sub esp, 020h
mov eax, dword ptr [esp + 028h]
fld dword ptr [eax + 0Ch]
mov ecx, dword ptr [esp + 024h]
fsub dword ptr [eax]
fld dword ptr [eax + 010h]
fsub dword ptr [eax + 4]
fld dword ptr [eax + 014h]
fsub dword ptr [eax + 8]
fld dword ptr [eax + 018h]
fsub dword ptr [eax]
fstp dword ptr [esp + 8]
fld dword ptr [eax + 01Ch]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 0Ch]
fld dword ptr [eax + 020h]
fsub dword ptr [eax + 8]
fstp dword ptr [esp + 010h]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp dword ptr [esp + 4]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 0Ch]
faddp st(1), st(0)
fld dword ptr [esp + 8]
fmul dword ptr [esp + 8]
faddp st(1), st(0)
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fld dword ptr [esp + 010h]
fmul st(0), st(1)
fld dword ptr [esp + 0Ch]
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [esp + 8]
fmul st(0), st(4)
faddp st(1), st(0)
fstp dword ptr [esp + 028h]
fld dword ptr [ecx]
fsub dword ptr [eax]
fstp dword ptr [esp + 014h]
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 018h]
fld dword ptr [ecx + 8]
fsub dword ptr [eax + 8]
fst dword ptr [esp + 01Ch]
fmul st(0), st(1)
fld dword ptr [esp + 014h]
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [esp + 018h]
fmul st(0), st(3)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 0Ch]
faddp st(1), st(0)
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 8]
faddp st(1), st(0)
fld st(1)
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
fld st(1)
fmul dword ptr [esp + 028h]
fsubp st(1), st(0)
fst dword ptr [esp + 024h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_412802
fstp st(0)
loc_4127f8:
fstp st(0)
loc_4127fa:
xor al, al
add esp, 020h
ret 8
loc_412802:
fmul dword ptr [esp + 4]
fxch st(1)
fmul dword ptr [esp + 028h]
fsubp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_4127f8
fld dword ptr [esp + 024h]
fadd st(0), st(1)
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [esp + 4]
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 028h]
fsubp st(1), st(0)
fcompp
fnstsw ax
fstp st(0)
test ah, 5
jnp short loc_4127fa
mov al, 1
add esp, 020h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
