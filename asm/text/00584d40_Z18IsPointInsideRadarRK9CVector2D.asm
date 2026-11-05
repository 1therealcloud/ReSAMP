.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fMinusOne:byte
extern fOne:byte
public _Z18IsPointInsideRadarRK9CVector2D
public loc_584d85
.text segment byte public use32 'CODE'
_Z18IsPointInsideRadarRK9CVector2D:
mov ecx, dword ptr [esp + 4]
fld dword ptr [ecx]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 5
jnp short loc_584d85
fld dword ptr [ecx]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
je short loc_584d85
fld dword ptr [ecx + 4]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 5
jnp short loc_584d85
fld dword ptr [ecx + 4]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
je short loc_584d85
mov al, 1
ret
loc_584d85:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
