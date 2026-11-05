.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CGarage19IsPointInsideGarageE7CVectorf
public loc_44885a
public loc_44885c
public loc_448864
.text segment byte public use32 'CODE'
_ZN7CGarage19IsPointInsideGarageE7CVectorf:
fld dword ptr [ecx + 8]
sub esp, 8
fsub dword ptr [esp + 018h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
je short loc_44885c
fld dword ptr [esp + 018h]
fadd dword ptr [ecx + 01Ch]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jnp short loc_44885c
fld dword ptr [esp + 010h]
fsub dword ptr [ecx + 4]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fld dword ptr [esp + 0Ch]
fsub dword ptr [ecx]
fst dword ptr [esp + 0Ch]
fmul dword ptr [ecx + 0Ch]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fld dword ptr [esp + 018h]
fchs
fstp dword ptr [esp + 4]
fcom dword ptr [esp + 4]
fnstsw ax
test ah, 5
jnp short loc_44885a
fld dword ptr [esp + 018h]
fadd dword ptr [ecx + 020h]
fxch st(1)
fcompp
fnstsw ax
test ah, 041h
je short loc_44885c
fld dword ptr [esp + 0Ch]
fmul dword ptr [ecx + 014h]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [ecx + 018h]
faddp st(1), st(0)
fcom dword ptr [esp + 4]
fnstsw ax
test ah, 5
jp short loc_448864
loc_44885a:
fstp st(0)
loc_44885c:
xor al, al
add esp, 8
ret 010h
loc_448864:
fld dword ptr [esp + 018h]
fadd dword ptr [ecx + 024h]
fxch st(1)
fcompp
fnstsw ax
test ah, 041h
je short loc_44885c
mov al, 1
add esp, 8
ret 010h
db 090h,090h
.text ends
end
