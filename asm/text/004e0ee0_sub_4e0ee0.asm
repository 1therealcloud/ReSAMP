.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
extern unk_859060:byte
extern unk_8ae5f0:byte
extern unk_8ae5f4:byte
extern unk_8ae5f8:byte
extern unk_8ae600:byte
extern unk_8ae604:byte
extern unk_8ae608:byte
extern unk_8ae610:byte
extern unk_8ae614:byte
extern unk_8ae618:byte
extern unk_8ae61c:byte
extern unk_8ae620:byte
extern unk_8ae624:byte
extern unk_8ae628:byte
extern unk_8ae62c:byte
extern unk_8ae630:byte
extern unk_8ae634:byte
extern unk_8ae638:byte
extern unk_8ae63c:byte
extern unk_8ae640:byte
extern unk_b61384:byte
extern unk_b613b0:byte
public sub_4e0ee0
public loc_4e0f4e
public loc_4e0f75
public loc_4e0f9c
public loc_4e0fcc
public loc_4e0fed
public loc_4e1014
public loc_4e103b
public loc_4e1062
public loc_4e1081
public loc_4e10a4
public loc_4e1112
.text segment byte public use32 'CODE'
sub_4e0ee0:
mov al, byte ptr [ecx + 098h]
test al, al
je near ptr loc_4e1112
mov eax, dword ptr [ecx + 0A0h]
test eax, eax
je near ptr loc_4e1112
mov edx, dword ptr [ecx + 09Ch]
test edx, edx
je near ptr loc_4e1112
mov eax, dword ptr [ecx + 0A4h]
test eax, eax
je near ptr loc_4e1112
fld dword ptr [esp + 4]
fcomp qword ptr ds:[unk_859060]
fnstsw ax
test ah, 041h
jne near ptr loc_4e0fcc
fld dword ptr ds:[unk_8ae640]
fadd dword ptr [ecx + 084h]
fcom dword ptr ds:[unk_8ae604]
fnstsw ax
test ah, 5
jnp short loc_4e0f4e
fstp st(0)
fld dword ptr ds:[unk_8ae604]
loc_4e0f4e:
fstp dword ptr [ecx + 084h]
fld dword ptr [ecx + 088h]
fsub dword ptr ds:[unk_8ae634]
fcom dword ptr ds:[unk_8ae5f0]
fnstsw ax
test ah, 041h
je short loc_4e0f75
fstp st(0)
fld dword ptr ds:[unk_8ae5f0]
loc_4e0f75:
fstp dword ptr [ecx + 088h]
fld dword ptr ds:[unk_8ae628]
fadd dword ptr [ecx + 08Ch]
fcom dword ptr ds:[unk_8ae614]
fnstsw ax
test ah, 5
jnp short loc_4e0f9c
fstp st(0)
fld dword ptr ds:[unk_8ae614]
loc_4e0f9c:
fstp dword ptr [ecx + 08Ch]
fld dword ptr ds:[unk_8ae62c]
fadd dword ptr [ecx + 090h]
fcom dword ptr ds:[unk_8ae61c]
fnstsw ax
test ah, 5
jnp near ptr loc_4e1062
fstp st(0)
fld dword ptr ds:[unk_8ae61c]
jmp near ptr loc_4e1062
loc_4e0fcc:
fld dword ptr [ecx + 084h]
fsub dword ptr ds:[unk_8ae63c]
fcom dword ptr ds:[unk_8ae600]
fnstsw ax
test ah, 041h
je short loc_4e0fed
fstp st(0)
fld dword ptr ds:[unk_8ae600]
loc_4e0fed:
fstp dword ptr [ecx + 084h]
fld dword ptr ds:[unk_8ae638]
fadd dword ptr [ecx + 088h]
fcom dword ptr ds:[unk_8ae5f4]
fnstsw ax
test ah, 5
jnp short loc_4e1014
fstp st(0)
fld dword ptr ds:[unk_8ae5f4]
loc_4e1014:
fstp dword ptr [ecx + 088h]
fld dword ptr [ecx + 08Ch]
fsub dword ptr ds:[unk_8ae624]
fcom dword ptr ds:[unk_8ae610]
fnstsw ax
test ah, 041h
je short loc_4e103b
fstp st(0)
fld dword ptr ds:[unk_8ae610]
loc_4e103b:
fstp dword ptr [ecx + 08Ch]
fld dword ptr [ecx + 090h]
fsub dword ptr ds:[unk_8ae630]
fcom dword ptr ds:[unk_8ae618]
fnstsw ax
test ah, 041h
je short loc_4e1062
fstp st(0)
fld dword ptr ds:[unk_8ae618]
loc_4e1062:
fstp dword ptr [ecx + 090h]
fld dword ptr [esp + 8]
fsin
fcom dword ptr ds:[fZero]
fst dword ptr [esp + 4]
fnstsw ax
test ah, 5
jp short loc_4e1081
fchs
loc_4e1081:
fmul dword ptr ds:[unk_b613b0]
fadd dword ptr ds:[unk_8ae608]
fld dword ptr [esp + 4]
fcomp dword ptr ds:[fZero]
fld dword ptr [esp + 4]
fnstsw ax
test ah, 5
jp short loc_4e10a4
fchs
loc_4e10a4:
fld dword ptr ds:[unk_b61384]
fadd dword ptr [ecx + 084h]
fstp dword ptr [edx + 014h]
mov eax, dword ptr [ecx + 09Ch]
fxch st(1)
fstp dword ptr [eax + 01Ch]
mov edx, dword ptr [ecx + 0A0h]
fld dword ptr ds:[unk_b61384]
fadd dword ptr [ecx + 088h]
fstp dword ptr [edx + 014h]
mov eax, dword ptr [ecx + 0A0h]
fld dword ptr ds:[unk_b61384]
mov edx, dword ptr ds:[unk_8ae5f8]
mov dword ptr [eax + 01Ch], edx
fadd dword ptr [ecx + 08Ch]
mov eax, dword ptr [ecx + 0A4h]
fstp dword ptr [eax + 014h]
fmul dword ptr ds:[unk_8ae620]
fadd dword ptr ds:[fOne]
fmul dword ptr [ecx + 090h]
mov ecx, dword ptr [ecx + 0A4h]
fstp dword ptr [ecx + 01Ch]
loc_4e1112:
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
