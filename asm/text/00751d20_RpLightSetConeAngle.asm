.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern unk_858fe4:byte
public _RpLightSetConeAngle
public loc_751d54
.text segment byte public use32 'CODE'
_RpLightSetConeAngle:
fld dword ptr [esp + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_751d54
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_858fe4]
fnstsw ax
and eax, 04100h
je short loc_751d54
fld dword ptr [esp + 8]
fcos
mov eax, dword ptr [esp + 4]
fchs
fstp dword ptr [eax + 028h]
ret
loc_751d54:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
