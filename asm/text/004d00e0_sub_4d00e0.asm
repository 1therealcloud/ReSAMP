.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __CIacos:near
extern fOne:byte
extern fZero:byte
public sub_4d00e0
public loc_4d011d
public loc_4d014a
.text segment byte public use32 'CODE'
sub_4d00e0:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
fld dword ptr [eax + 0Ch]
fmul dword ptr [ecx + 0Ch]
fld dword ptr [eax + 8]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fld dword ptr [eax + 4]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [eax]
fmul dword ptr [ecx]
faddp st(1), st(0)
fst dword ptr [esp + 4]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_4d011d
mov dword ptr [esp + 4], 03F800000h
loc_4d011d:
fld dword ptr [esp + 4]
call near ptr __CIacos
fld st(0)
mov eax, dword ptr [esp + 0Ch]
fstp dword ptr [eax]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_4d014a
fsin
mov ecx, dword ptr [esp + 010h]
fdivr dword ptr ds:[fOne]
fstp dword ptr [ecx]
ret
loc_4d014a:
mov edx, dword ptr [esp + 010h]
fstp st(0)
mov dword ptr [edx], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
