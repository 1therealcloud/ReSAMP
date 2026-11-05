.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats14StatTypesFloatE:byte
extern fZero:byte
extern unk_858628:byte
extern unk_b79384:byte
public _ZN6CStats21GetPercentageProgressEv
public loc_5591fa
public loc_559223
.text segment byte public use32 'CODE'
_ZN6CStats21GetPercentageProgressEv:
fld dword ptr ds:[unk_b79384]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_5591fa
fld dword ptr ds:[fZero]
ret
loc_5591fa:
fld dword ptr ds:[_ZN6CStats14StatTypesFloatE]
fdiv dword ptr ds:[unk_b79384]
fmul dword ptr ds:[unk_858628]
fld dword ptr ds:[unk_858628]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_559223
fstp st(0)
fld dword ptr ds:[unk_858628]
loc_559223:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
