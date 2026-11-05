.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN10CCollision13TestSphereBoxERK7CSphereRK4CBox
public loc_412128
.text segment byte public use32 'CODE'
_ZN10CCollision13TestSphereBoxERK7CSphereRK4CBox:
mov ecx, dword ptr [esp + 4]
fld dword ptr [ecx]
mov edx, dword ptr [esp + 8]
fadd dword ptr [ecx + 0Ch]
fcomp dword ptr [edx]
fnstsw ax
test ah, 5
jnp short loc_412128
fld dword ptr [ecx]
fsub dword ptr [ecx + 0Ch]
fcomp dword ptr [edx + 0Ch]
fnstsw ax
test ah, 041h
je short loc_412128
fld dword ptr [ecx + 0Ch]
fadd dword ptr [ecx + 4]
fcomp dword ptr [edx + 4]
fnstsw ax
test ah, 5
jnp short loc_412128
fld dword ptr [ecx + 4]
fsub dword ptr [ecx + 0Ch]
fcomp dword ptr [edx + 010h]
fnstsw ax
test ah, 041h
je short loc_412128
fld dword ptr [ecx + 8]
fadd dword ptr [ecx + 0Ch]
fcomp dword ptr [edx + 8]
fnstsw ax
test ah, 5
jnp short loc_412128
fld dword ptr [ecx + 8]
fsub dword ptr [ecx + 0Ch]
fcomp dword ptr [edx + 014h]
fnstsw ax
test ah, 041h
je short loc_412128
mov al, 1
ret
loc_412128:
xor al, al
ret
db 090h,090h,090h,090h,090h
.text ends
end
