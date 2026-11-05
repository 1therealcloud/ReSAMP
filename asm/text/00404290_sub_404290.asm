.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_404290
public loc_4042ca
.text segment byte public use32 'CODE'
_sub_404290:
mov edx, dword ptr [esp + 4]
fld dword ptr [edx]
fcomp dword ptr [ecx]
fnstsw ax
test ah, 5
jnp short loc_4042ca
fld dword ptr [edx]
fcomp dword ptr [ecx + 8]
fnstsw ax
test ah, 041h
je short loc_4042ca
fld dword ptr [edx + 4]
fcomp dword ptr [ecx + 0Ch]
fnstsw ax
test ah, 5
jnp short loc_4042ca
fld dword ptr [edx + 4]
fcomp dword ptr [ecx + 4]
fnstsw ax
test ah, 041h
je short loc_4042ca
mov al, 1
ret 4
loc_4042ca:
xor al, al
ret 4
db 090h
.text ends
end
