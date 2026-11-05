.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CAutomobile28ProcessControlCollisionCheckEb:near
extern _ZN13CMonsterTruck16ExtendSuspensionEv:near
extern fOne:byte
public _ZN13CMonsterTruck28ProcessControlCollisionCheckEb
public loc_6c8360
public loc_6c8387
public loc_6c838d
.text segment byte public use32 'CODE'
_ZN13CMonsterTruck28ProcessControlCollisionCheckEb:
push esi
mov esi, ecx
call near ptr _ZN13CMonsterTruck16ExtendSuspensionEv
mov eax, dword ptr [esp + 8]
push eax
mov ecx, esi
call near ptr _ZN11CAutomobile28ProcessControlCollisionCheckEb
lea ecx, [esi + 0878h]
mov edx, 4
mov esi, 03F800000h
jmp short loc_6c8360
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6c8360:
fld dword ptr [ecx - 0A4h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6c8387
fld dword ptr [ecx]
fsub dword ptr [ecx - 040h]
fld dword ptr [ecx]
fsub dword ptr [ecx + 010h]
fdivp st(1), st(0)
fstp dword ptr [ecx - 0A4h]
jmp short loc_6c838d
loc_6c8387:
mov dword ptr [ecx - 0A4h], esi
loc_6c838d:
add ecx, 4
dec edx
jne short loc_6c8360
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
