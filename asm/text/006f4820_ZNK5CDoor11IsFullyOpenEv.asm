.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_859060:byte
public _ZNK5CDoor11IsFullyOpenEv
public loc_6f483f
.text segment byte public use32 'CODE'
_ZNK5CDoor11IsFullyOpenEv:
fld dword ptr [ecx + 0Ch]
fabs
fld dword ptr [ecx]
fabs
fxch st(1)
fxch st(1)
fsub qword ptr ds:[unk_859060]
fcompp
fnstsw ax
test ah, 041h
jp short loc_6f483f
mov al, 1
ret
loc_6f483f:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
