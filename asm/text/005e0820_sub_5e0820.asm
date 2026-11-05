.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPathNode__GetCoors:near
extern CPlaceable__SetPositionVector:near
extern CVector__Sub:near
extern ThePaths:byte
extern _ZN6CWorld13pIgnoreEntityE:byte
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CMatrix14SetRotateZOnlyEf:near
extern _ZN9CPathFind22FindNodeClosestToCoorsE7CVectorhfbbbbb:near
extern _ZN9CPhysical14CheckCollisionEv:near
extern _ZNK8CVehicle11IsOnItsSideEv:near
extern fOne:byte
extern g_blendDistInv_:byte
extern sub_616920:near
extern sub_64e740:near
extern unk_858b38:byte
extern unk_859040:byte
extern unk_86c300:byte
extern unk_96f854:byte
public sub_5e0820
public loc_5e083f
public loc_5e0866
public loc_5e0869
public loc_5e0889
public loc_5e088c
public loc_5e0978
public loc_5e09e2
public loc_5e09f5
public loc_5e0a04
public loc_5e0a56
public loc_5e0a62
public loc_5e0a67
public loc_5e0a8b
public loc_5e0aa9
public loc_5e0ab6
public loc_5e0b7b
public loc_5e0ba0
public loc_5e0c54
public loc_5e0c61
public loc_5e0c94
public loc_5e0d1b
public loc_5e0d28
public loc_5e0d5b
public loc_5e0dd8
public loc_5e0de9
public loc_5e0e1c
public loc_5e0ecd
public loc_5e0eda
public loc_5e0f0d
public loc_5e0fbe
public loc_5e0fcb
public loc_5e0ffe
public loc_5e108d
public loc_5e10a2
public loc_5e10d1
public loc_5e10d6
public loc_5e114c
public loc_5e116e
public loc_5e117a
public loc_5e1242
public loc_5e12e8
public loc_5e12f0
public loc_5e1323
public loc_5e132d
public loc_5e1343
public loc_5e134d
public loc_5e139e
public loc_5e13aa
.text segment byte public use32 'CODE'
sub_5e0820:
sub esp, 064h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 07Ch]
test edi, edi
mov esi, ecx
jne short loc_5e083f
mov edi, dword ptr [esi + 058Ch]
test edi, edi
je near ptr loc_5e13aa
loc_5e083f:
test byte ptr [esi + 0474h], 1
jne near ptr loc_5e139e
mov ecx, edi
mov byte ptr [esp + 07Ch], 0
call near ptr _ZN7CEntity11GetColModelEv
mov ebp, eax
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_5e0866
add eax, 030h
jmp short loc_5e0869
loc_5e0866:
lea eax, [edi + 4]
loc_5e0869:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 02Ch], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 030h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 034h], eax
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_5e0889
add eax, 030h
jmp short loc_5e088c
loc_5e0889:
lea eax, [esi + 4]
loc_5e088c:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 04Ch], eax
mov dword ptr [esp + 028h], eax
mov al, byte ptr [esi + 01Ch]
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], edi
mov ebx, dword ptr [esi + 01Ch]
mov dword ptr [esp + 048h], edx
mov dword ptr [esp + 024h], edx
mov edx, dword ptr [esi + 040h]
and al, 1
mov dword ptr [esp + 044h], ecx
mov dword ptr [esp + 020h], ecx
mov byte ptr [esp + 013h], al
or edx, 010000h
mov dword ptr [esp + 038h], 0
mov ecx, dword ptr [esp + 038h]
lea eax, [esi + 044h]
mov dword ptr [eax], ecx
mov dword ptr [esi + 040h], edx
mov dword ptr [esp + 03Ch], 0
mov edx, dword ptr [esp + 03Ch]
mov dword ptr [esp + 040h], 0
mov ecx, dword ptr [esp + 040h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
and ebx, 0FFFFFFFEh
mov ecx, edi
mov dword ptr [esi + 01Ch], ebx
call near ptr _ZNK8CVehicle11IsOnItsSideEv
test al, al
mov ebx, dword ptr [esp + 078h]
je short loc_5e0978
cmp dword ptr [edi + 0590h], 9
je short loc_5e0978
mov edx, dword ptr [esp + 02Ch]
fld dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 034h]
mov eax, dword ptr [esp + 030h]
mov dword ptr [esp + 028h], ecx
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 024h], eax
fadd dword ptr [ebp + 0Ch]
lea edx, [esp + 020h]
push edx
fadd dword ptr ds:[fOne]
mov ecx, esi
fstp dword ptr [esp + 02Ch]
call near ptr CPlaceable__SetPositionVector
mov ecx, esi
call near ptr _ZN9CPhysical14CheckCollisionEv
test al, al
jne near ptr loc_5e0a67
push 0
push 0
push 0
push 1
push 0
push 0
push 1
lea eax, [esp + 03Ch]
push eax
lea ecx, [esp + 04Ch]
push ecx
jmp near ptr loc_5e0a56
loc_5e0978:
test ebx, ebx
je near ptr loc_5e0a67
push ebx
lea edx, [esp + 06Ch]
push edi
push edx
call near ptr sub_64e740
mov ecx, dword ptr [eax]
mov dword ptr [esp + 02Ch], ecx
mov edx, dword ptr [eax + 4]
add esp, 0Ch
lea ecx, [esp + 020h]
mov dword ptr [esp + 024h], edx
mov eax, dword ptr [eax + 8]
push ecx
mov ecx, esi
mov dword ptr [esp + 02Ch], eax
call near ptr CPlaceable__SetPositionVector
mov ecx, esi
call near ptr _ZN9CPhysical14CheckCollisionEv
test al, al
jne short loc_5e09e2
push 0
push 0
push 0
push 1
push 0
push 0
push 1
lea edx, [esp + 03Ch]
push edx
lea eax, [esp + 04Ch]
push eax
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
jne near ptr loc_5e0a62
loc_5e09e2:
cmp dword ptr [edi + 0590h], 9
jne short loc_5e0a67
cmp ebx, 0Ah
je short loc_5e09f5
cmp ebx, 0Bh
jne short loc_5e0a67
loc_5e09f5:
cmp ebx, 0Bh
mov eax, 8
jne short loc_5e0a04
mov eax, 9
loc_5e0a04:
push eax
lea ecx, [esp + 06Ch]
push edi
push ecx
call near ptr sub_64e740
mov edx, dword ptr [eax]
mov dword ptr [esp + 02Ch], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 030h], ecx
mov edx, dword ptr [eax + 8]
add esp, 0Ch
lea eax, [esp + 020h]
push eax
mov ecx, esi
mov dword ptr [esp + 02Ch], edx
call near ptr CPlaceable__SetPositionVector
mov ecx, esi
call near ptr _ZN9CPhysical14CheckCollisionEv
test al, al
jne short loc_5e0a67
push 0
push 0
push 0
push 1
push 0
push 0
push 1
lea ecx, [esp + 03Ch]
push ecx
lea edx, [esp + 04Ch]
push edx
loc_5e0a56:
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
je short loc_5e0a67
loc_5e0a62:
mov byte ptr [esp + 07Ch], 1
loc_5e0a67:
fld dword ptr [ebp]
fsub dword ptr ds:[unk_86c300]
fld dword ptr [ebp + 8]
fchs
fld dword ptr [ebp + 014h]
fst dword ptr [esp + 078h]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_5e0a8b
fstp st(0)
fld dword ptr [esp + 078h]
loc_5e0a8b:
cmp ebx, 8
mov eax, dword ptr [edi + 014h]
fld dword ptr [eax + 8]
fabs
fmul st(0), st(1)
fadd st(0), st(2)
fstp dword ptr [esp + 078h]
fstp st(0)
fstp st(0)
je short loc_5e0aa9
cmp ebx, 9
jne short loc_5e0ab6
loc_5e0aa9:
fld dword ptr [ebp + 0Ch]
fadd dword ptr ds:[unk_86c300]
fstp dword ptr [esp + 078h]
loc_5e0ab6:
mov cl, byte ptr [esp + 07Ch]
test cl, cl
jne near ptr loc_5e10d6
fld dword ptr [esp + 044h]
fsub dword ptr [esp + 02Ch]
fld dword ptr [esp + 048h]
fsub dword ptr [esp + 030h]
fld dword ptr [esp + 04Ch]
fsub dword ptr [esp + 034h]
fmul dword ptr [eax + 8]
fxch st(1)
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr [eax]
faddp st(1), st(0)
fsubr dword ptr [esp + 078h]
fld st(0)
fmul dword ptr [eax]
fld st(1)
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 060h]
fxch st(1)
fmul dword ptr [eax + 8]
fstp dword ptr [esp + 064h]
fadd dword ptr [esp + 044h]
fstp dword ptr [esp + 050h]
mov eax, dword ptr [esp + 050h]
fld dword ptr [esp + 060h]
mov dword ptr [esp + 020h], eax
fadd dword ptr [esp + 048h]
lea eax, [esp + 020h]
push eax
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 068h]
mov ecx, dword ptr [esp + 058h]
fadd dword ptr [esp + 050h]
mov dword ptr [esp + 028h], ecx
mov ecx, esi
fstp dword ptr [esp + 05Ch]
mov edx, dword ptr [esp + 05Ch]
mov dword ptr [esp + 02Ch], edx
call near ptr CPlaceable__SetPositionVector
mov ecx, esi
call near ptr _ZN9CPhysical14CheckCollisionEv
test al, al
jne short loc_5e0b7b
push 0
push 0
push 0
push 1
push 0
push 0
push 1
lea ecx, [esp + 03Ch]
push ecx
lea edx, [esp + 04Ch]
push edx
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
jne near ptr loc_5e10d1
loc_5e0b7b:
mov eax, dword ptr [ebp + 4]
fld dword ptr [ebp + 010h]
mov dword ptr [esp + 014h], eax
fsub dword ptr [esp + 014h]
xor ebx, ebx
mov dword ptr [esp + 018h], ebx
fmul dword ptr ds:[unk_859040]
fstp dword ptr [esp + 01Ch]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5e0ba0:
fild dword ptr [esp + 018h]
mov eax, dword ptr [edi + 014h]
fmul dword ptr [esp + 01Ch]
fadd dword ptr [esp + 014h]
fld st(0)
fmul dword ptr [eax + 010h]
fld st(1)
fmul dword ptr [eax + 014h]
fstp dword ptr [esp + 060h]
fxch st(1)
fmul dword ptr [eax + 018h]
fstp dword ptr [esp + 064h]
fld dword ptr [esp + 078h]
fmul dword ptr [eax]
fld dword ptr [esp + 078h]
fmul dword ptr [eax + 4]
fld dword ptr [esp + 078h]
fmul dword ptr [eax + 8]
fstp dword ptr [esp + 070h]
fxch st(1)
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 050h]
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 054h]
fld dword ptr [esp + 070h]
fadd dword ptr [esp + 034h]
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 050h]
fadd st(0), st(1)
fst dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 044h]
fstp st(1)
mov dword ptr [esp + 020h], ecx
fld dword ptr [esp + 054h]
fadd dword ptr [esp + 060h]
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 058h]
mov edx, dword ptr [esp + 048h]
fadd dword ptr [esp + 064h]
mov dword ptr [esp + 024h], edx
fstp dword ptr [esp + 04Ch]
mov eax, dword ptr [esp + 04Ch]
mov dword ptr [esp + 028h], eax
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_5e0c54
fstp dword ptr [eax + 030h]
mov ecx, dword ptr [esi + 014h]
mov dword ptr [ecx + 034h], edx
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr [eax + 038h], ecx
jmp short loc_5e0c61
loc_5e0c54:
mov eax, dword ptr [esp + 04Ch]
fstp dword ptr [esi + 4]
mov dword ptr [esi + 8], edx
mov dword ptr [esi + 0Ch], eax
loc_5e0c61:
mov ecx, esi
call near ptr _ZN9CPhysical14CheckCollisionEv
test al, al
jne short loc_5e0c94
push 0
push 0
push 0
push 1
push 0
push 0
push 1
lea ecx, [esp + 03Ch]
push ecx
lea edx, [esp + 04Ch]
push edx
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
jne near ptr loc_5e10d1
loc_5e0c94:
inc ebx
cmp ebx, 4
mov dword ptr [esp + 018h], ebx
jl near ptr loc_5e0ba0
fld dword ptr [ebp + 4]
mov eax, dword ptr [edi + 014h]
fsub dword ptr ds:[unk_86c300]
add eax, 010h
fld st(0)
fmul dword ptr [eax]
fld st(1)
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 060h]
fxch st(1)
fmul dword ptr [eax + 8]
fstp dword ptr [esp + 064h]
fadd dword ptr [esp + 02Ch]
fst dword ptr [esp + 044h]
mov eax, dword ptr [esp + 044h]
fld dword ptr [esp + 060h]
mov dword ptr [esp + 020h], eax
fadd dword ptr [esp + 030h]
mov eax, dword ptr [esi + 014h]
test eax, eax
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 064h]
mov ecx, dword ptr [esp + 048h]
fadd dword ptr [esp + 034h]
mov dword ptr [esp + 024h], ecx
fstp dword ptr [esp + 04Ch]
mov edx, dword ptr [esp + 04Ch]
mov dword ptr [esp + 028h], edx
je short loc_5e0d1b
fstp dword ptr [eax + 030h]
mov eax, dword ptr [esi + 014h]
mov dword ptr [eax + 034h], ecx
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esp + 04Ch]
mov dword ptr [edx + 038h], eax
jmp short loc_5e0d28
loc_5e0d1b:
mov edx, dword ptr [esp + 04Ch]
fstp dword ptr [esi + 4]
mov dword ptr [esi + 8], ecx
mov dword ptr [esi + 0Ch], edx
loc_5e0d28:
mov ecx, esi
call near ptr _ZN9CPhysical14CheckCollisionEv
test al, al
jne short loc_5e0d5b
push 0
push 0
push 0
push 1
push 0
push 0
push 1
lea eax, [esp + 03Ch]
push eax
lea ecx, [esp + 04Ch]
push ecx
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
jne near ptr loc_5e10d1
loc_5e0d5b:
fld dword ptr [ebp + 010h]
mov eax, dword ptr [edi + 014h]
fadd dword ptr ds:[unk_86c300]
add eax, 010h
fld st(0)
fmul dword ptr [eax]
fld st(1)
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 060h]
fxch st(1)
fmul dword ptr [eax + 8]
fstp dword ptr [esp + 064h]
fadd dword ptr [esp + 02Ch]
fst dword ptr [esp + 044h]
mov edx, dword ptr [esp + 044h]
fld dword ptr [esp + 060h]
mov dword ptr [esp + 020h], edx
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 064h]
mov eax, dword ptr [esp + 048h]
fadd dword ptr [esp + 034h]
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [esi + 014h]
test eax, eax
fstp dword ptr [esp + 04Ch]
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr [esp + 028h], ecx
je short loc_5e0dd8
fstp dword ptr [eax + 030h]
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esp + 048h]
mov dword ptr [edx + 034h], eax
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esp + 04Ch]
mov dword ptr [ecx + 038h], edx
jmp short loc_5e0de9
loc_5e0dd8:
mov eax, dword ptr [esp + 048h]
fstp dword ptr [esi + 4]
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 0Ch], ecx
loc_5e0de9:
mov ecx, esi
call near ptr _ZN9CPhysical14CheckCollisionEv
test al, al
jne short loc_5e0e1c
push 0
push 0
push 0
push 1
push 0
push 0
push 1
lea edx, [esp + 03Ch]
push edx
lea eax, [esp + 04Ch]
push eax
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
jne near ptr loc_5e10d1
loc_5e0e1c:
mov eax, dword ptr [edi + 014h]
fld dword ptr [ebp + 4]
fld st(0)
fmul dword ptr [eax + 010h]
fld st(1)
fmul dword ptr [eax + 014h]
fstp dword ptr [esp + 060h]
fxch st(1)
fmul dword ptr [eax + 018h]
fstp dword ptr [esp + 064h]
fld dword ptr [esp + 078h]
fmul dword ptr [eax]
fld dword ptr [esp + 078h]
fmul dword ptr [eax + 4]
fld dword ptr [esp + 078h]
fmul dword ptr [eax + 8]
fstp dword ptr [esp + 070h]
fld dword ptr [esp + 02Ch]
fsub st(0), st(2)
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 030h]
fsub st(0), st(1)
fstp dword ptr [esp + 054h]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 034h]
fsub dword ptr [esp + 070h]
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 050h]
fadd st(0), st(1)
fst dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 044h]
fstp st(1)
mov dword ptr [esp + 020h], ecx
fld dword ptr [esp + 054h]
fadd dword ptr [esp + 060h]
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 058h]
mov edx, dword ptr [esp + 048h]
fadd dword ptr [esp + 064h]
mov dword ptr [esp + 024h], edx
fstp dword ptr [esp + 04Ch]
mov eax, dword ptr [esp + 04Ch]
mov dword ptr [esp + 028h], eax
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_5e0ecd
fstp dword ptr [eax + 030h]
mov ecx, dword ptr [esi + 014h]
mov dword ptr [ecx + 034h], edx
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr [eax + 038h], ecx
jmp short loc_5e0eda
loc_5e0ecd:
mov eax, dword ptr [esp + 04Ch]
fstp dword ptr [esi + 4]
mov dword ptr [esi + 8], edx
mov dword ptr [esi + 0Ch], eax
loc_5e0eda:
mov ecx, esi
call near ptr _ZN9CPhysical14CheckCollisionEv
test al, al
jne short loc_5e0f0d
push 0
push 0
push 0
push 1
push 0
push 0
push 1
lea ecx, [esp + 03Ch]
push ecx
lea edx, [esp + 04Ch]
push edx
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
jne near ptr loc_5e10d1
loc_5e0f0d:
mov eax, dword ptr [edi + 014h]
fld dword ptr [ebp + 010h]
fld st(0)
fmul dword ptr [eax + 010h]
fld st(1)
fmul dword ptr [eax + 014h]
fstp dword ptr [esp + 060h]
fxch st(1)
fmul dword ptr [eax + 018h]
fstp dword ptr [esp + 064h]
fld dword ptr [esp + 078h]
fmul dword ptr [eax]
fld dword ptr [esp + 078h]
fmul dword ptr [eax + 4]
fld dword ptr [esp + 078h]
fmul dword ptr [eax + 8]
fstp dword ptr [esp + 070h]
fld dword ptr [esp + 02Ch]
fsub st(0), st(2)
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 030h]
fsub st(0), st(1)
fstp dword ptr [esp + 054h]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 034h]
fsub dword ptr [esp + 070h]
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 050h]
fadd st(0), st(1)
fst dword ptr [esp + 044h]
mov eax, dword ptr [esp + 044h]
fstp st(1)
mov dword ptr [esp + 020h], eax
fld dword ptr [esp + 054h]
mov eax, dword ptr [esi + 014h]
test eax, eax
fadd dword ptr [esp + 060h]
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 058h]
mov ecx, dword ptr [esp + 048h]
fadd dword ptr [esp + 064h]
mov dword ptr [esp + 024h], ecx
fstp dword ptr [esp + 04Ch]
mov edx, dword ptr [esp + 04Ch]
mov dword ptr [esp + 028h], edx
je short loc_5e0fbe
fstp dword ptr [eax + 030h]
mov eax, dword ptr [esi + 014h]
mov dword ptr [eax + 034h], ecx
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esp + 04Ch]
mov dword ptr [edx + 038h], eax
jmp short loc_5e0fcb
loc_5e0fbe:
mov edx, dword ptr [esp + 04Ch]
fstp dword ptr [esi + 4]
mov dword ptr [esi + 8], ecx
mov dword ptr [esi + 0Ch], edx
loc_5e0fcb:
mov ecx, esi
call near ptr _ZN9CPhysical14CheckCollisionEv
test al, al
jne short loc_5e0ffe
push 0
push 0
push 0
push 1
push 0
push 0
push 1
lea eax, [esp + 03Ch]
push eax
lea ecx, [esp + 04Ch]
push ecx
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
jne near ptr loc_5e10d1
loc_5e0ffe:
mov eax, dword ptr [edi + 0590h]
test eax, eax
jne near ptr loc_5e10d6
mov eax, dword ptr [edi + 014h]
fld dword ptr [ebp + 014h]
fld st(0)
add eax, 020h
fmul dword ptr [eax]
fld st(1)
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 060h]
fxch st(1)
fmul dword ptr [eax + 8]
fstp dword ptr [esp + 064h]
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 044h]
mov edx, dword ptr [esp + 044h]
fld dword ptr [esp + 060h]
mov dword ptr [esp + 020h], edx
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 064h]
mov eax, dword ptr [esp + 048h]
fadd dword ptr [esp + 034h]
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [esi + 014h]
test eax, eax
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 04Ch]
mov ecx, dword ptr [esp + 04Ch]
fadd dword ptr ds:[fOne]
mov dword ptr [esp + 028h], ecx
fst dword ptr [esp + 028h]
fld dword ptr [esp + 024h]
je short loc_5e108d
mov dword ptr [eax + 030h], edx
mov eax, dword ptr [esi + 014h]
fstp dword ptr [eax + 034h]
mov ecx, dword ptr [esi + 014h]
fstp dword ptr [ecx + 038h]
jmp short loc_5e10a2
loc_5e108d:
mov eax, dword ptr [esp + 024h]
fstp st(0)
mov ecx, dword ptr [esp + 028h]
fstp st(0)
mov dword ptr [esi + 4], edx
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 0Ch], ecx
loc_5e10a2:
mov ecx, esi
call near ptr _ZN9CPhysical14CheckCollisionEv
test al, al
jne short loc_5e10d6
push 0
push 0
push 0
push 1
push 0
push 0
push 1
lea edx, [esp + 03Ch]
push edx
lea eax, [esp + 04Ch]
push eax
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
je short loc_5e10d6
loc_5e10d1:
mov byte ptr [esp + 07Ch], 1
loc_5e10d6:
xor eax, eax
mov al, byte ptr [esp + 013h]
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], 0
mov ebp, dword ptr [esi + 01Ch]
mov ecx, dword ptr [esi + 040h]
mov edx, ebp
and ecx, 0FFFEFFFFh
mov dword ptr [esi + 040h], ecx
xor eax, ebp
and eax, 1
xor edx, eax
mov al, byte ptr [esp + 07Ch]
test al, al
mov dword ptr [esi + 01Ch], edx
je short loc_5e117a
mov ebx, dword ptr [esi + 0474h]
mov eax, dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 040h]
mov dword ptr [esi + 044h], eax
mov dword ptr [esi + 048h], ecx
or ebx, 1
mov dword ptr [esi + 0474h], ebx
mov dword ptr [esi + 04Ch], edx
add esi, 050h
mov dword ptr [esi], eax
mov dword ptr [esi + 4], ecx
mov dword ptr [esi + 8], edx
cmp dword ptr [edi + 0590h], 9
jne short loc_5e114c
mov bl, byte ptr [esp + 080h]
test bl, bl
je short loc_5e116e
loc_5e114c:
lea esi, [edi + 044h]
mov dword ptr [esi], eax
mov dword ptr [esi + 4], ecx
mov dword ptr [esi + 8], edx
fld dword ptr [edi + 04Ch]
fsub dword ptr ds:[g_blendDistInv_]
lea esi, [edi + 050h]
mov dword ptr [esi], eax
mov dword ptr [esi + 4], ecx
fstp dword ptr [edi + 04Ch]
mov dword ptr [esi + 8], edx
loc_5e116e:
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 064h
ret 0Ch
loc_5e117a:
mov al, byte ptr [esp + 080h]
test al, al
je near ptr loc_5e13aa
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 030h]
push 0
push 0
push 0
push 0
push 0
push 0497423FEh
push 1
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 05Ch]
mov dword ptr [ecx + 4], eax
lea eax, [esp + 0A4h]
mov dword ptr [ecx + 8], edx
push eax
mov ecx, offset ThePaths
call near ptr _ZN9CPathFind22FindNodeClosestToCoorsE7CVectorhfbbbbb
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 030h]
push 0
push 0
push 0
push 0
push 0
push 0497423FEh
push 0
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 05Ch]
mov dword ptr [ecx + 4], eax
lea eax, [esp + 0A0h]
mov dword ptr [ecx + 8], edx
push eax
mov ecx, offset ThePaths
call near ptr _ZN9CPathFind22FindNodeClosestToCoorsE7CVectorhfbbbbb
mov eax, dword ptr [esp + 07Ch]
xor bl, bl
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_5e1242
lea ecx, [esp + 068h]
push ecx
movzx ecx, word ptr [esp + 082h]
imul ecx, ecx, 01Ch
movzx edx, ax
add ecx, dword ptr [edx*4 + unk_96f854]
mov bl, 1
call near ptr CPathNode__GetCoors
mov ecx, dword ptr [eax]
mov dword ptr [esp + 020h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 024h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 028h], eax
loc_5e1242:
mov eax, dword ptr [esp + 078h]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je near ptr loc_5e12e8
movzx edx, word ptr [esp + 07Ah]
imul edx, edx, 01Ch
movzx ecx, ax
mov eax, dword ptr [ecx*4 + unk_96f854]
lea ebx, [eax + edx*1]
lea ecx, [esp + 02Ch]
push ecx
lea edx, [esp + 06Ch]
push edx
mov ecx, ebx
call near ptr CPathNode__GetCoors
push eax
lea eax, [esp + 064h]
push eax
call near ptr CVector__Sub
fld dword ptr [esp + 02Ch]
add esp, 0Ch
fsub dword ptr [esp + 02Ch]
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 030h]
fld dword ptr [eax + 4]
fld dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fxch st(1)
fxch st(2)
fcompp
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_5e12f0
lea ecx, [esp + 068h]
push ecx
mov ecx, ebx
call near ptr CPathNode__GetCoors
mov edx, dword ptr [eax]
mov dword ptr [esp + 020h], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 024h], ecx
mov edx, dword ptr [eax + 8]
mov dword ptr [esp + 028h], edx
jmp short loc_5e12f0
loc_5e12e8:
test bl, bl
je near ptr loc_5e13aa
loc_5e12f0:
lea eax, [esp + 020h]
push eax
call near ptr sub_616920
add esp, 4
lea ecx, [esp + 020h]
push ecx
mov ecx, esi
call near ptr CPlaceable__SetPositionVector
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_5e1323
fld dword ptr [eax + 010h]
fchs
fld dword ptr [eax + 014h]
fpatan
fstp dword ptr [esp + 080h]
jmp short loc_5e132d
loc_5e1323:
mov edx, dword ptr [edi + 010h]
mov dword ptr [esp + 080h], edx
loc_5e132d:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je short loc_5e1343
mov eax, dword ptr [esp + 080h]
push eax
call near ptr _ZN7CMatrix14SetRotateZOnlyEf
jmp short loc_5e134d
loc_5e1343:
mov ecx, dword ptr [esp + 080h]
mov dword ptr [esi + 010h], ecx
loc_5e134d:
mov eax, dword ptr [esi + 0474h]
mov ecx, dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 040h]
or eax, 1
mov dword ptr [esi + 0474h], eax
mov eax, dword ptr [esp + 038h]
mov dword ptr [esi + 044h], eax
mov dword ptr [esi + 048h], ecx
mov dword ptr [esi + 04Ch], edx
add esi, 050h
mov dword ptr [esi], eax
mov dword ptr [esi + 4], ecx
mov dword ptr [esi + 8], edx
lea esi, [edi + 050h]
mov dword ptr [esi], eax
mov dword ptr [esi + 4], ecx
mov dword ptr [esi + 8], edx
lea esi, [edi + 044h]
mov dword ptr [esi], eax
mov dword ptr [esi + 4], ecx
mov dword ptr [esi + 8], edx
fld dword ptr [edi + 04Ch]
fadd dword ptr ds:[unk_858b38]
fstp dword ptr [edi + 04Ch]
loc_5e139e:
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 064h
ret 0Ch
loc_5e13aa:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 064h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
