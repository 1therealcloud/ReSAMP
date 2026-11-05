.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern unk_858fc4:byte
extern unk_858fe4:byte
extern unk_859998:byte
public _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
public loc_53cc05
public loc_53cc38
public loc_53cc45
public loc_53cc57
.text segment byte public use32 'CODE'
_ZN8CGeneral27GetRadianAngleBetweenPointsEffff:
fld dword ptr [esp + 0Ch]
fsub dword ptr [esp + 4]
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 8]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_53cc05
fstp st(0)
fld dword ptr ds:[unk_858fc4]
loc_53cc05:
fld st(1)
fcomp dword ptr ds:[fZero]
fnstsw ax
fcom dword ptr ds:[fZero]
fxch st(1)
test ah, 041h
fdiv st(0), st(1)
fld1
fpatan
fstp st(1)
fnstsw ax
jne short loc_53cc45
test ah, 041h
jne short loc_53cc38
fsubr dword ptr ds:[unk_858fe4]
fadd dword ptr ds:[unk_858fe4]
ret
loc_53cc38:
fadd dword ptr ds:[unk_858fe4]
fsubr dword ptr ds:[unk_858fe4]
ret
loc_53cc45:
test ah, 041h
jne short loc_53cc57
fadd dword ptr ds:[unk_858fe4]
fsubr dword ptr ds:[unk_859998]
ret
loc_53cc57:
fsubr dword ptr ds:[unk_858fe4]
fsub dword ptr ds:[unk_858fe4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
