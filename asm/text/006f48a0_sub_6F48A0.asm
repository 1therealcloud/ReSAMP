.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6F48A0
public loc_6f48ba
.text segment byte public use32 'CODE'
_sub_6F48A0:
fld dword ptr [ecx + 4]
fabs
fld dword ptr [ecx]
fabs
fxch st(1)
fxch st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_6f48ba
fld dword ptr [ecx + 4]
ret
loc_6f48ba:
fld dword ptr [ecx]
ret
db 090h,090h,090h
.text ends
end
