.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4042d0
public loc_40431a
.text segment byte public use32 'CODE'
sub_4042d0:
fld dword ptr [ecx]
mov edx, dword ptr [esp + 4]
fsub dword ptr [esp + 8]
fcomp dword ptr [edx]
fnstsw ax
test ah, 041h
je short loc_40431a
fld dword ptr [esp + 8]
fadd dword ptr [ecx + 8]
fcomp dword ptr [edx]
fnstsw ax
test ah, 5
jnp short loc_40431a
fld dword ptr [ecx + 0Ch]
fsub dword ptr [esp + 8]
fcomp dword ptr [edx + 4]
fnstsw ax
test ah, 041h
je short loc_40431a
fld dword ptr [esp + 8]
fadd dword ptr [ecx + 4]
fcomp dword ptr [edx + 4]
fnstsw ax
test ah, 5
jnp short loc_40431a
mov al, 1
ret 8
loc_40431a:
xor al, al
ret 8
db 090h
.text ends
end
