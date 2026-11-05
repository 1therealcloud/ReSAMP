.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CAutomobile14ProcessControlEv:near
extern _ZN13CMonsterTruck16ExtendSuspensionEv:near
extern fOne:byte
extern fZero:byte
extern unk_8d33b0:byte
public _ZN13CMonsterTruck14ProcessControlEv
public loc_6c8265
public loc_6c82a6
public loc_6c82ac
public loc_6c8323
public loc_6c832c
.text segment byte public use32 'CODE'
_ZN13CMonsterTruck14ProcessControlEv:
push ebx
mov bl, byte ptr ds:[unk_8d33b0]
push esi
mov esi, ecx
lea ecx, [esi + 07D4h]
mov edx, 4
loc_6c8265:
fld dword ptr [ecx]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6c82a6
fld dword ptr [ecx + 0A4h]
fsub dword ptr [ecx + 064h]
fld dword ptr [ecx + 0A4h]
fsub dword ptr [ecx + 0B4h]
fdivp st(1), st(0)
fst dword ptr [ecx]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6c82ac
test bl, bl
je short loc_6c82ac
mov dword ptr [ecx], 0
jmp short loc_6c82ac
loc_6c82a6:
mov dword ptr [ecx], 03F800000h
loc_6c82ac:
add ecx, 4
dec edx
jne short loc_6c8265
mov ecx, esi
call near ptr _ZN11CAutomobile14ProcessControlEv
mov eax, dword ptr [esi + 01Ch]
shr eax, 6
test al, 1
jne short loc_6c832c
fld dword ptr [esi + 044h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6c8323
fld dword ptr [esi + 048h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6c8323
fld dword ptr [esi + 04Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6c8323
fld dword ptr [esi + 050h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6c8323
fld dword ptr [esi + 054h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6c8323
fld dword ptr [esi + 058h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_6c832c
loc_6c8323:
mov ecx, esi
pop esi
pop ebx
jmp near ptr _ZN13CMonsterTruck16ExtendSuspensionEv
loc_6c832c:
pop esi
pop ebx
ret
db 090h
.text ends
end
