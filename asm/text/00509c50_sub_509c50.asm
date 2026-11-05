.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _minusPi:byte
extern _twoPi:byte
public sub_509c50
public loc_509c76
public loc_509c95
.text segment byte public use32 'CODE'
sub_509c50:
fld dword ptr [ecx + 0BCh]
fcomp dword ptr ds:[_Pi]
fld dword ptr [ecx + 0BCh]
fnstsw ax
test ah, 041h
jne short loc_509c76
fsub dword ptr ds:[_twoPi]
fstp dword ptr [ecx + 0BCh]
ret
loc_509c76:
fcomp dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_509c95
fld dword ptr [ecx + 0BCh]
fadd dword ptr ds:[_twoPi]
fstp dword ptr [ecx + 0BCh]
loc_509c95:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
