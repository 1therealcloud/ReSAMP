.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN8CIdleCam18IsItTimeForIdleCamEv
public loc_50a273
.text segment byte public use32 'CODE'
_ZN8CIdleCam18IsItTimeForIdleCamEv:
fild dword ptr [ecx + 094h]
fcomp dword ptr [ecx + 028h]
fnstsw ax
test ah, 041h
jne short loc_50a273
mov al, 1
ret
loc_50a273:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
