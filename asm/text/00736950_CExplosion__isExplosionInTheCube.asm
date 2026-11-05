.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c88954:byte
extern unk_c89114:byte
public CExplosion__isExplosionInTheCube
public loc_736960
public loc_736971
public loc_7369c3
public loc_7369d1
.text segment byte public use32 'CODE'
CExplosion__isExplosionInTheCube:
mov edx, dword ptr [esp + 4]
mov ecx, offset unk_c88954
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_736960:
mov al, byte ptr [ecx + 024h]
test al, al
je short loc_7369c3
cmp dword ptr [ecx - 4], edx
je short loc_736971
cmp edx, -1
jne short loc_7369c3
loc_736971:
fld dword ptr [ecx]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 1
jne short loc_7369c3
fld dword ptr [ecx]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 041h
jp short loc_7369c3
fld dword ptr [ecx + 4]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 1
jne short loc_7369c3
fld dword ptr [ecx + 4]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jp short loc_7369c3
fld dword ptr [ecx + 8]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 1
jne short loc_7369c3
fld dword ptr [ecx + 8]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jnp short loc_7369d1
loc_7369c3:
add ecx, 07Ch
cmp ecx, offset unk_c89114
jl short loc_736960
xor al, al
ret
loc_7369d1:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
