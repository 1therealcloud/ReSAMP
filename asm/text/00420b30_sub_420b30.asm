.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fMinusOne:byte
extern fZero:byte
public sub_420b30
public loc_420b62
public loc_420b6a
.text segment byte public use32 'CODE'
sub_420b30:
mov ecx, dword ptr [ecx + 014h]
test ecx, ecx
je short loc_420b6a
fld dword ptr [ecx + 4]
fld dword ptr [ecx]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fld dword ptr [ecx + 028h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_420b62
fmul dword ptr ds:[fMinusOne]
loc_420b62:
fld dword ptr [ecx + 8]
fxch st(1)
fpatan
ret
loc_420b6a:
fld dword ptr ds:[fZero]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
