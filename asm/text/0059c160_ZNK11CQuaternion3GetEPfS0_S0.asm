.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK11CQuaternion3GetEP11RwMatrixTag:near
extern _twoPi:byte
extern fZero:byte
public _ZNK11CQuaternion3GetEPfS0_S0_
public loc_59c196
public loc_59c198
public loc_59c1d5
public loc_59c1d7
public loc_59c21e
.text segment byte public use32 'CODE'
_ZNK11CQuaternion3GetEPfS0_S0_:
sub esp, 040h
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
call near ptr _ZNK11CQuaternion3GetEP11RwMatrixTag
fld dword ptr [esp + 4]
fld dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 04Ch]
fpatan
fld st(0)
fstp dword ptr [ecx]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_59c196
fadd dword ptr ds:[_twoPi]
fstp dword ptr [ecx]
jmp short loc_59c198
loc_59c196:
fstp st(0)
loc_59c198:
fld dword ptr [ecx]
fsin
fld dword ptr [ecx]
fcos
mov ecx, dword ptr [esp + 044h]
fld dword ptr [esp + 024h]
fchs
fld st(2)
fmul dword ptr [esp + 4]
fld st(2)
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fpatan
fld st(0)
fstp dword ptr [ecx]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_59c1d5
fadd dword ptr ds:[_twoPi]
fstp dword ptr [ecx]
jmp short loc_59c1d7
loc_59c1d5:
fstp st(0)
loc_59c1d7:
fld dword ptr [esp + 8]
mov ecx, dword ptr [esp + 048h]
fmul st(0), st(1)
fld dword ptr [esp + 018h]
fmul st(0), st(3)
fsubp st(1), st(0)
fchs
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul st(0), st(2)
fld dword ptr [esp + 010h]
fmul st(0), st(4)
fsubp st(1), st(0)
fpatan
fstp st(2)
fstp st(0)
fld st(0)
fstp dword ptr [ecx]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_59c21e
fadd dword ptr ds:[_twoPi]
fstp dword ptr [ecx]
add esp, 040h
ret 0Ch
loc_59c21e:
fstp st(0)
add esp, 040h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
