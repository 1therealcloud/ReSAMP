.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
public _ZN11CAutomobile7IsInAirEv
public loc_6a61cd
public loc_6a61d0
.text segment byte public use32 'CODE'
_ZN11CAutomobile7IsInAirEv:
mov eax, dword ptr [ecx + 040h]
test ah, 020h
jne near ptr loc_6a61cd
test ah, 1
jne short loc_6a61d0
fld dword ptr [ecx + 07D4h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_6a61d0
fld dword ptr [ecx + 07D8h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_6a61d0
fld dword ptr [ecx + 07DCh]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_6a61d0
fld dword ptr [ecx + 07E0h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_6a61d0
fld dword ptr [ecx + 044h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6a61cd
fld dword ptr [ecx + 048h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6a61cd
fld dword ptr [ecx + 04Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_6a61d0
loc_6a61cd:
mov al, 1
ret
loc_6a61d0:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
