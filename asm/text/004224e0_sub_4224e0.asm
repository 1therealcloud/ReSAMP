.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _minusPi:byte
extern _twoPi:byte
extern fOne:byte
extern fZero:byte
public sub_4224e0
public loc_4224f1
public loc_422504
public loc_422511
public loc_422524
public loc_422533
public loc_42254e
public loc_422582
.text segment byte public use32 'CODE'
sub_4224e0:
fld dword ptr [esp + 4]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_422504
loc_4224f1:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_4224f1
loc_422504:
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_422524
loc_422511:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_422511
loc_422524:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_422533
fchs
loc_422533:
fsub dword ptr [esp + 8]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_42254e
fstp st(0)
fld dword ptr ds:[fZero]
loc_42254e:
fld dword ptr [esp + 0Ch]
fsub dword ptr [esp + 8]
fld st(1)
fdiv st(0), st(1)
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 010h]
fmulp st(1), st(0)
fsubr dword ptr ds:[fOne]
fstp dword ptr [esp + 8]
fxch st(1)
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_422582
fld dword ptr [esp + 010h]
ret
loc_422582:
fld dword ptr [esp + 8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
