.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK5CDoor8IsClosedEv
public loc_6f4812
.text segment byte public use32 'CODE'
_ZNK5CDoor8IsClosedEv:
fld dword ptr [ecx + 0Ch]
fld dword ptr [ecx + 4]
fcompp
fnstsw ax
test ah, 044h
jp short loc_6f4812
mov al, 1
ret
loc_6f4812:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
