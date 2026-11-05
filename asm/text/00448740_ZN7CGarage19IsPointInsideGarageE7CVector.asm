.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public _ZN7CGarage19IsPointInsideGarageE7CVector
public loc_4487b2
public loc_4487b4
public loc_4487ba
.text segment byte public use32 'CODE'
_ZN7CGarage19IsPointInsideGarageE7CVector:
push ecx
fld dword ptr [esp + 010h]
fcomp dword ptr [ecx + 8]
fnstsw ax
test ah, 5
jnp short loc_4487b4
fld dword ptr [esp + 010h]
fcomp dword ptr [ecx + 01Ch]
fnstsw ax
test ah, 041h
je short loc_4487b4
fld dword ptr [esp + 0Ch]
fsub dword ptr [ecx + 4]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fld dword ptr [esp + 8]
fsub dword ptr [ecx]
fst dword ptr [esp + 8]
fmul dword ptr [ecx + 0Ch]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_4487b2
fcomp dword ptr [ecx + 020h]
fnstsw ax
test ah, 041h
je short loc_4487b4
fld dword ptr [esp + 8]
fmul dword ptr [ecx + 014h]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [ecx + 018h]
faddp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4487ba
loc_4487b2:
fstp st(0)
loc_4487b4:
xor al, al
pop ecx
ret 0Ch
loc_4487ba:
fcomp dword ptr [ecx + 024h]
fnstsw ax
test ah, 041h
je short loc_4487b4
mov al, 1
pop ecx
ret 0Ch
db 090h,090h,090h,090h,090h,090h
.text ends
end
