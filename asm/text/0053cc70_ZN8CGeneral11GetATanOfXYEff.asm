.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _twoPi:byte
extern fMinusOne:byte
extern fZero:byte
extern unk_858fe4:byte
extern unk_863ac4:byte
public _ZN8CGeneral11GetATanOfXYEff
public loc_53cc99
public loc_53ccb0
public loc_53ccc7
public loc_53cd09
public loc_53cd22
public loc_53cd40
public loc_53cd53
public loc_53cd6c
public loc_53cd85
public loc_53cda3
.text segment byte public use32 'CODE'
_ZN8CGeneral11GetATanOfXYEff:
fld dword ptr [esp + 4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_53cc99
fld dword ptr [esp + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_53cc99
fld dword ptr ds:[fZero]
ret
loc_53cc99:
fld dword ptr [esp + 4]
fcomp dword ptr ds:[fZero]
fld dword ptr [esp + 4]
fnstsw ax
test ah, 5
jp short loc_53ccb0
fchs
loc_53ccb0:
fld dword ptr [esp + 8]
fcomp dword ptr ds:[fZero]
fld dword ptr [esp + 8]
fnstsw ax
test ah, 5
jp short loc_53ccc7
fchs
loc_53ccc7:
fxch st(1)
fcomp st(1)
fstp st(0)
fld dword ptr [esp + 8]
fnstsw ax
fcomp dword ptr ds:[fZero]
fld dword ptr [esp + 4]
test ah, 5
fnstsw ax
fcomp dword ptr ds:[fZero]
jp short loc_53cd53
test ah, 041h
fnstsw ax
jne short loc_53cd22
test ah, 041h
jne short loc_53cd09
fld dword ptr [esp + 4]
fdiv dword ptr [esp + 8]
fld1
fpatan
fsubr dword ptr ds:[unk_858fe4]
ret
loc_53cd09:
fld dword ptr ds:[fMinusOne]
fdiv dword ptr [esp + 8]
fmul dword ptr [esp + 4]
fld1
fpatan
fadd dword ptr ds:[unk_858fe4]
ret
loc_53cd22:
test ah, 041h
jne short loc_53cd40
fld dword ptr ds:[fMinusOne]
fdiv dword ptr [esp + 8]
fmul dword ptr [esp + 4]
fld1
fpatan
fadd dword ptr ds:[unk_863ac4]
ret
loc_53cd40:
fld dword ptr [esp + 4]
fdiv dword ptr [esp + 8]
fld1
fpatan
fsubr dword ptr ds:[unk_863ac4]
ret
loc_53cd53:
test ah, 041h
fnstsw ax
jne short loc_53cd85
test ah, 041h
jne short loc_53cd6c
fld dword ptr [esp + 8]
fdiv dword ptr [esp + 4]
fld1
fpatan
ret
loc_53cd6c:
fld dword ptr ds:[fMinusOne]
fdiv dword ptr [esp + 4]
fmul dword ptr [esp + 8]
fld1
fpatan
fsubr dword ptr ds:[_Pi]
ret
loc_53cd85:
test ah, 041h
jne short loc_53cda3
fld dword ptr ds:[fMinusOne]
fdiv dword ptr [esp + 4]
fmul dword ptr [esp + 8]
fld1
fpatan
fsubr dword ptr ds:[_twoPi]
ret
loc_53cda3:
fld dword ptr [esp + 8]
fdiv dword ptr [esp + 4]
fld1
fpatan
fadd dword ptr ds:[_Pi]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
