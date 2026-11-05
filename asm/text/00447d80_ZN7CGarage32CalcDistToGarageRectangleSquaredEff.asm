.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public _ZN7CGarage32CalcDistToGarageRectangleSquaredEff
public loc_447d97
public loc_447daa
public loc_447db0
public loc_447dd6
public loc_447df8
.text segment byte public use32 'CODE'
_ZN7CGarage32CalcDistToGarageRectangleSquaredEff:
fld dword ptr [esp + 4]
fcomp dword ptr [ecx + 028h]
fld dword ptr [esp + 4]
fnstsw ax
test ah, 5
jp short loc_447d97
fsub dword ptr [ecx + 028h]
jmp short loc_447db0
loc_447d97:
fcomp dword ptr [ecx + 02Ch]
fnstsw ax
test ah, 041h
jne short loc_447daa
fld dword ptr [esp + 4]
fsub dword ptr [ecx + 02Ch]
jmp short loc_447db0
loc_447daa:
fld dword ptr ds:[fZero]
loc_447db0:
fld dword ptr [esp + 8]
fcomp dword ptr [ecx + 030h]
fld dword ptr [esp + 8]
fnstsw ax
test ah, 5
jp short loc_447dd6
fsub dword ptr [ecx + 030h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp st(2)
fstp st(0)
ret 8
loc_447dd6:
fcomp dword ptr [ecx + 034h]
fnstsw ax
test ah, 041h
jne short loc_447df8
fld dword ptr [esp + 8]
fsub dword ptr [ecx + 034h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp st(2)
fstp st(0)
ret 8
loc_447df8:
fld dword ptr ds:[fZero]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp st(2)
fstp st(0)
ret 8
db 090h
.text ends
end
