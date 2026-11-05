.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5524E0
public loc_55251b
.text segment byte public use32 'CODE'
_sub_5524E0:
fld dword ptr [ecx]
mov edx, dword ptr [esp + 4]
fcomp dword ptr [edx + 8]
fnstsw ax
test ah, 041h
je short loc_55251b
fld dword ptr [ecx + 8]
fcomp dword ptr [edx]
fnstsw ax
test ah, 5
jnp short loc_55251b
fld dword ptr [ecx + 0Ch]
fcomp dword ptr [edx + 4]
fnstsw ax
test ah, 041h
je short loc_55251b
fld dword ptr [ecx + 4]
fcomp dword ptr [edx + 0Ch]
fnstsw ax
test ah, 5
jnp short loc_55251b
mov al, 1
ret 4
loc_55251b:
xor al, al
ret 4
.text ends
end
