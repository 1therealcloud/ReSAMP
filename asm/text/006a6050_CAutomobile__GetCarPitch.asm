.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fMinusOne:byte
extern fZero:byte
public CAutomobile__GetCarPitch
public loc_6a607f
.text segment byte public use32 'CODE'
CAutomobile__GetCarPitch:
mov ecx, dword ptr [ecx + 014h]
fld dword ptr [ecx + 014h]
fld dword ptr [ecx + 010h]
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
jp short loc_6a607f
fmul dword ptr ds:[fMinusOne]
loc_6a607f:
fld dword ptr [ecx + 018h]
fxch st(1)
fpatan
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
