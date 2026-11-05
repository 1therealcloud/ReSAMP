.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_410420
public loc_410464
.text segment byte public use32 'CODE'
_sub_410420:
mov ecx, dword ptr [esp + 8]
mov al, byte ptr [ecx + 02Bh]
test al, al
je short loc_410464
mov edx, dword ptr [esp + 4]
fld dword ptr [edx]
fcomp dword ptr [ecx]
fnstsw ax
test ah, 5
jnp short loc_410464
fld dword ptr [edx]
fcomp dword ptr [ecx + 8]
fnstsw ax
test ah, 041h
je short loc_410464
fld dword ptr [edx + 4]
fcomp dword ptr [ecx + 0Ch]
fnstsw ax
test ah, 5
jnp short loc_410464
fld dword ptr [edx + 4]
fcomp dword ptr [ecx + 4]
fnstsw ax
test ah, 041h
je short loc_410464
mov byte ptr [ecx + 029h], 1
loc_410464:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
