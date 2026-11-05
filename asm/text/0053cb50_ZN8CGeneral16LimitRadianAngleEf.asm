.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _minusPi:byte
extern _twoPi:byte
extern unk_858fe8:byte
extern unk_863ac0:byte
public _ZN8CGeneral16LimitRadianAngleEf
public loc_53cb6d
public loc_53cb86
public loc_53cba0
public loc_53cbb3
public loc_53cbc0
public loc_53cbd3
.text segment byte public use32 'CODE'
_ZN8CGeneral16LimitRadianAngleEf:
fld dword ptr [esp + 4]
fld dword ptr ds:[unk_863ac0]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_53cb6d
fstp st(0)
fld dword ptr ds:[unk_863ac0]
jmp short loc_53cbc0
loc_53cb6d:
fld dword ptr ds:[unk_858fe8]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_53cb86
fstp st(0)
fld dword ptr ds:[unk_858fe8]
jmp short loc_53cba0
loc_53cb86:
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 1
jne short loc_53cbb3
jmp short loc_53cba0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_53cba0:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 1
je short loc_53cba0
loc_53cbb3:
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_53cbd3
loc_53cbc0:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_53cbc0
loc_53cbd3:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
