.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _minusPi:byte
extern _twoPi:byte
public sub_509be0
public loc_509c00
public loc_509c15
public loc_509c30
public loc_509c45
.text segment byte public use32 'CODE'
sub_509be0:
mov ecx, dword ptr [esp + 4]
fld dword ptr [ecx]
fcomp dword ptr ds:[_Pi]
fnstsw ax
test ah, 1
jne short loc_509c15
fld dword ptr [ecx]
jmp short loc_509c00
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_509c00:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 1
je short loc_509c00
fstp dword ptr [ecx]
loc_509c15:
fld dword ptr [ecx]
fcomp dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_509c45
fld dword ptr [ecx]
jmp short loc_509c30
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_509c30:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_509c30
fstp dword ptr [ecx]
loc_509c45:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
