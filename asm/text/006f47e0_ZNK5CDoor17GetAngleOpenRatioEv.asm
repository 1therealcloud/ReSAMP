.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public _ZNK5CDoor17GetAngleOpenRatioEv
public loc_6f47f5
.text segment byte public use32 'CODE'
_ZNK5CDoor17GetAngleOpenRatioEv:
fld dword ptr [ecx]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_6f47f5
fld dword ptr [ecx + 0Ch]
fdiv dword ptr [ecx]
ret
loc_6f47f5:
fld dword ptr ds:[fZero]
ret
db 090h,090h,090h,090h
.text ends
end
