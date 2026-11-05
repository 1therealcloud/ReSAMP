.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__GetMatrix:near
extern _Pi:byte
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern _ZmlRK7CMatrixRK7CVector:near
extern __ftol2:near
extern _twoPi:byte
extern fOne:byte
extern fZero:byte
extern unk_85862c:byte
extern unk_858b3c:byte
extern unk_858cc4:byte
extern unk_858fe4:byte
extern unk_8703c4:byte
extern unk_8703c8:byte
extern unk_8703cc:byte
extern unk_8703d0:byte
extern unk_8703d4:byte
extern unk_8705c0:byte
extern unk_8d2f30:byte
extern unk_c18f7c:byte
public sub_67a5d0
public loc_67a66a
public loc_67a66d
public loc_67a671
public loc_67a705
public loc_67a715
public loc_67a719
public loc_67a72e
public loc_67a75e
public loc_67a76b
public loc_67a796
public loc_67a799
public loc_67a7be
public loc_67a7d7
public loc_67a7ff
public loc_67a82b
public loc_67a82d
public loc_67a834
public loc_67a864
.text segment byte public use32 'CODE'
sub_67a5d0:
sub esp, 044h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 02Ch]
test eax, eax
je near ptr loc_67a82d
cmp word ptr [eax + 02Ch], 085h
jne near ptr loc_67a76b
mov al, byte ptr [esi + 010h]
test al, al
jge near ptr loc_67a719
fld dword ptr [esi + 014h]
lea eax, [esi + 018h]
mov ecx, dword ptr [eax]
fst dword ptr [esp + 05Ch]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 4], ecx
mov ecx, dword ptr [esi + 024h]
mov dword ptr [esp + 0Ch], eax
mov dword ptr [esp + 8], edx
mov al, byte ptr [ecx + 036h]
and al, 7
cmp al, 1
jbe short loc_67a671
cmp al, 5
jae short loc_67a671
lea edx, [esp + 4]
fstp st(0)
push edx
call near ptr CPlaceable__GetMatrix
push eax
lea eax, [esp + 018h]
push eax
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 010h], ecx
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [esi + 024h]
mov dword ptr [esp + 014h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [ecx + 014h]
add esp, 0Ch
test eax, eax
je short loc_67a66a
fld dword ptr [eax + 010h]
fchs
fld dword ptr [eax + 014h]
fpatan
jmp short loc_67a66d
loc_67a66a:
fld dword ptr [ecx + 010h]
loc_67a66d:
fadd dword ptr [esp + 05Ch]
loc_67a671:
fld st(0)
push 0
fsin
push 0
push 0
push 1
push 0
push 1
push 1
lea ecx, [esp + 068h]
push ecx
lea edx, [esp + 03Ch]
push edx
push ecx
lea eax, [esp + 02Ch]
mov dword ptr [esp + 074h], 0
fmul dword ptr ds:[unk_8d2f30]
fsubr dword ptr [esp + 02Ch]
fstp dword ptr [esp + 02Ch]
fcos
fmul dword ptr ds:[unk_8d2f30]
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 030h]
fld dword ptr ds:[unk_c18f7c]
fadd dword ptr [esp + 034h]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 034h]
fsub dword ptr ds:[unk_858b3c]
fstp dword ptr [esp]
push eax
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
je short loc_67a715
fld dword ptr [esp + 0Ch]
fsub dword ptr [esp + 024h]
fsub dword ptr ds:[fOne]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_67a705
fstp st(0)
fld dword ptr ds:[fZero]
loc_67a705:
fmul dword ptr ds:[unk_85862c]
call near ptr __ftol2
mov byte ptr [esi + 010h], al
jmp short loc_67a719
loc_67a715:
mov byte ptr [esi + 010h], 014h
loc_67a719:
mov al, byte ptr [esi + 010h]
fld dword ptr ds:[unk_8703c4]
cmp al, 8
jle short loc_67a72e
fstp st(0)
fld dword ptr ds:[unk_8703c8]
loc_67a72e:
mov ecx, dword ptr [esp + 050h]
fcom dword ptr [ecx]
fnstsw ax
test ah, 5
jp near ptr loc_67a82b
fsubr dword ptr [ecx]
fmul dword ptr ds:[unk_8703cc]
fld dword ptr ds:[unk_8703d0]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_67a75e
fstp st(0)
fld dword ptr ds:[unk_8703d0]
loc_67a75e:
mov ecx, dword ptr [esp + 058h]
fstp dword ptr [ecx]
pop esi
add esp, 044h
ret 014h
loc_67a76b:
test eax, eax
je near ptr loc_67a82d
cmp word ptr [eax + 02Ch], 081h
jne near ptr loc_67a82d
mov ecx, dword ptr [esp + 04Ch]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_67a796
fld dword ptr [eax + 010h]
fchs
fld dword ptr [eax + 014h]
fpatan
jmp short loc_67a799
loc_67a796:
fld dword ptr [ecx + 010h]
loc_67a799:
fsub dword ptr ds:[unk_858fe4]
mov edx, dword ptr [esp + 054h]
fld dword ptr [edx]
fadd dword ptr ds:[_Pi]
fld st(1)
fcompp
fnstsw ax
test ah, 041h
jne short loc_67a7be
fsub dword ptr ds:[_twoPi]
jmp short loc_67a7d7
loc_67a7be:
fld dword ptr [edx]
fsub dword ptr ds:[_Pi]
fld st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_67a7d7
fadd dword ptr ds:[_twoPi]
loc_67a7d7:
fld dword ptr [edx]
fadd dword ptr ds:[unk_8705c0]
fld st(1)
fcompp
fnstsw ax
test ah, 041h
jne short loc_67a7ff
mov edx, dword ptr [esp + 05Ch]
fstp st(0)
fld dword ptr ds:[unk_8703d4]
pop esi
fstp dword ptr [edx]
add esp, 044h
ret 014h
loc_67a7ff:
fld dword ptr [edx]
mov ecx, dword ptr [esp + 05Ch]
fadd dword ptr ds:[unk_858fe4]
fld st(1)
fcompp
fnstsw ax
test ah, 041h
jne short loc_67a834
fld dword ptr [ecx]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_67a834
mov dword ptr [ecx], 0
loc_67a82b:
fstp st(0)
loc_67a82d:
pop esi
add esp, 044h
ret 014h
loc_67a834:
fld dword ptr [edx]
fsub dword ptr ds:[unk_858fe4]
fld dword ptr ds:[unk_858cc4]
fsubr st(0), st(1)
fld st(2)
fcompp
fnstsw ax
test ah, 5
jp short loc_67a864
fstp st(0)
pop esi
fstp st(0)
fld dword ptr ds:[unk_8703d4]
fchs
fstp dword ptr [ecx]
add esp, 044h
ret 014h
loc_67a864:
fxch st(1)
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_67a82d
fld dword ptr [ecx]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_67a82d
mov dword ptr [ecx], 0
pop esi
add esp, 044h
ret 014h
db 090h,090h,090h
.text ends
end
