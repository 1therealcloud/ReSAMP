.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN10CPhoneInfo19PhoneAtThisPositionE7CVector
public loc_453fe0
public loc_453ffb
public loc_454003
public loc_454009
.text segment byte public use32 'CODE'
_ZN10CPhoneInfo19PhoneAtThisPositionE7CVector:
push esi
mov esi, dword ptr [ecx]
xor edx, edx
test esi, esi
jle short loc_454003
add ecx, 0Ch
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_453fe0:
fld dword ptr [esp + 8]
fcomp dword ptr [ecx - 4]
fnstsw ax
test ah, 044h
jp short loc_453ffb
fld dword ptr [esp + 0Ch]
fcomp dword ptr [ecx]
fnstsw ax
test ah, 044h
jnp short loc_454009
loc_453ffb:
inc edx
add ecx, 034h
cmp edx, esi
jl short loc_453fe0
loc_454003:
xor al, al
pop esi
ret 0Ch
loc_454009:
mov al, 1
pop esi
ret 0Ch
db 090h
.text ends
end
