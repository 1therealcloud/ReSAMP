.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6F4EA0
public loc_6f4ebd
public loc_6f4ec0
public loc_6f4ed0
.text segment byte public use32 'CODE'
_sub_6F4EA0:
fld dword ptr [ecx + 0Ch]
fld dword ptr [ecx + 4]
fabs
fld dword ptr [ecx]
fabs
fxch st(1)
fxch st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_6f4ebd
fld dword ptr [ecx]
jmp short loc_6f4ec0
loc_6f4ebd:
fld dword ptr [ecx + 4]
loc_6f4ec0:
fxch st(1)
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 044h
jp short loc_6f4ed0
mov al, 1
ret
loc_6f4ed0:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
