.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public sub_412a30
public loc_412a7a
.text segment byte public use32 'CODE'
sub_412a30:
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 4]
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 8]
fld st(1)
fmul dword ptr [esp + 0Ch]
fld st(1)
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fsubp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_412a7a
fstp st(0)
fld dword ptr ds:[fZero]
ret
loc_412a7a:
fsqrt
ret
db 090h,090h,090h
.text ends
end
