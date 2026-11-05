.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _minusPi:byte
extern _twoPi:byte
extern fZero:byte
extern unk_85862c:byte
public sub_509ae0
public loc_509b10
public loc_509b23
public loc_509b30
public loc_509b43
public loc_509b6c
public loc_509b6e
public loc_509b8a
public loc_509ba4
public loc_509ba6
public loc_509bc6
.text segment byte public use32 'CODE'
sub_509ae0:
fld dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
fsub dword ptr [edx]
mov al, byte ptr [esp + 018h]
cmp al, 1
fst dword ptr [esp + 4]
jne short loc_509b43
fstp st(0)
fld dword ptr [esp + 4]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 1
jne short loc_509b23
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_509b10:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 1
je short loc_509b10
loc_509b23:
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_509b43
loc_509b30:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_509b30
loc_509b43:
fmul dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0Ch]
fld st(0)
fsub dword ptr [ecx]
fcom dword ptr ds:[fZero]
fabs
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fnstsw ax
fmul dword ptr [esp + 014h]
test ah, 041h
jne short loc_509b6c
fadd dword ptr [ecx]
jmp short loc_509b6e
loc_509b6c:
fsubr dword ptr [ecx]
loc_509b6e:
fstp dword ptr [ecx]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_509b8a
fcom dword ptr [ecx]
fnstsw ax
test ah, 041h
jne short loc_509b8a
fstp dword ptr [ecx]
jmp short loc_509ba6
loc_509b8a:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_509ba4
fcom dword ptr [ecx]
fnstsw ax
test ah, 5
jp short loc_509ba4
fstp dword ptr [ecx]
jmp short loc_509ba6
loc_509ba4:
fstp st(0)
loc_509ba6:
fld dword ptr ds:[unk_85862c]
fcomp dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fnstsw ax
test ah, 5
jp short loc_509bc6
fld dword ptr ds:[unk_85862c]
fmul dword ptr [ecx]
fadd dword ptr [edx]
fstp dword ptr [edx]
ret
loc_509bc6:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [ecx]
fadd dword ptr [edx]
fstp dword ptr [edx]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
