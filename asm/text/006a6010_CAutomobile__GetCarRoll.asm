.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _radToDeg:byte
extern fMinusOne:byte
extern fZero:byte
public CAutomobile__GetCarRoll
public loc_6a603e
.text segment byte public use32 'CODE'
CAutomobile__GetCarRoll:
mov ecx, dword ptr [ecx + 014h]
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
jp short loc_6a603e
fmul dword ptr ds:[fMinusOne]
loc_6a603e:
fld dword ptr [ecx + 8]
fxch st(1)
fpatan
fmul dword ptr ds:[_radToDeg]
ret
db 090h,090h,090h,090h
.text ends
end
