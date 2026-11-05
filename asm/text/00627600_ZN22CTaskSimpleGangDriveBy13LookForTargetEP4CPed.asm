.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZmlRK7CMatrixRK7CVector:near
extern __ftol2:near
extern _minusPi:byte
extern _twoPi:byte
extern fZero:byte
extern sub_621b10:near
extern unk_858f18:byte
extern unk_858f1c:byte
extern unk_858fb8:byte
extern unk_859ab0:byte
extern unk_86daf0:byte
extern unk_86daf4:byte
extern unk_86daf8:byte
extern unk_86dafc:byte
extern unk_86db00:byte
extern unk_86db04:byte
extern unk_86db08:byte
extern unk_86db0c:byte
extern unk_86db10:byte
public _ZN22CTaskSimpleGangDriveBy13LookForTargetEP4CPed
public loc_62762b
public loc_627645
public loc_627674
public loc_62767d
public loc_627680
public loc_627699
public loc_6276fc
public loc_6276ff
public loc_627726
public loc_62773d
public loc_627741
public loc_62775b
public loc_62775d
public loc_62777b
public loc_62777f
public loc_62778d
public loc_6277b2
public loc_6277ca
public loc_6277d8
public loc_6277e4
public loc_6277e7
public loc_627825
public loc_627875
public loc_6278ab
public loc_6278d2
public loc_6278fb
public loc_627922
public loc_62793c
public loc_627940
public loc_627949
public loc_627952
public loc_627964
public loc_62796d
public loc_627972
public loc_627976
public loc_62797f
public loc_627995
public loc_62799a
public loc_62799e
public loc_6279a2
public loc_6279a6
public loc_6279af
public loc_6279b1
public loc_6279c4
public loc_627a0f
public loc_627a56
public loc_627a96
public loc_627ad2
public loc_627ad9
public loc_627add
public loc_627ae8
public loc_627b0c
.text segment byte public use32 'CODE'
_ZN22CTaskSimpleGangDriveBy13LookForTargetEP4CPed:
sub esp, 034h
push ebx
push ebp
mov ebp, dword ptr [esp + 040h]
push esi
mov esi, ecx
mov eax, dword ptr [esi + 030h]
mov ecx, dword ptr [eax + 8]
mov ebx, dword ptr [esi + 034h]
test ebx, ebx
mov eax, dword ptr [ebp + 014h]
push edi
mov dword ptr [esp + 01Ch], ecx
je short loc_627674
test eax, eax
lea edi, [eax + 030h]
jne short loc_62762b
lea edi, [ebp + 4]
loc_62762b:
mov eax, dword ptr [ebx + 014h]
test eax, eax
jne short loc_627645
mov ecx, ebx
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [ebx + 014h]
push edx
lea ecx, [ebx + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_627645:
mov ebx, dword ptr [ebx + 014h]
lea eax, [esi + 038h]
push eax
lea ecx, [esp + 024h]
push ebx
push ecx
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [eax]
fsub dword ptr [edi]
add esp, 0Ch
fstp dword ptr [esp + 02Ch]
fld dword ptr [eax + 4]
fsub dword ptr [edi + 4]
fstp dword ptr [esp + 030h]
fld dword ptr [eax + 8]
fsub dword ptr [edi + 8]
jmp short loc_627699
loc_627674:
test eax, eax
je short loc_62767d
add eax, 030h
jmp short loc_627680
loc_62767d:
lea eax, [ebp + 4]
loc_627680:
fld dword ptr [esi + 038h]
fsub dword ptr [eax]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esi + 03Ch]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 030h]
fld dword ptr [esi + 040h]
fsub dword ptr [eax + 8]
loc_627699:
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 030h]
fstp dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 034h]
mov dword ptr [esp + 028h], ecx
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 028h]
mov dword ptr [esp + 020h], edx
fld dword ptr [esp + 020h]
mov dword ptr [esp + 024h], eax
fmul dword ptr [esp + 020h]
mov ecx, dword ptr [ebp + 058Ch]
mov eax, dword ptr [ecx + 014h]
test eax, eax
faddp st(1), st(0)
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 024h]
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 020h]
fchs
fld dword ptr [esp + 024h]
fpatan
je short loc_6276fc
fld dword ptr [eax + 010h]
fchs
fld dword ptr [eax + 014h]
fpatan
jmp short loc_6276ff
loc_6276fc:
fld dword ptr [ecx + 010h]
loc_6276ff:
fxch st(1)
fsub st(0), st(1)
fstp dword ptr [esp + 014h]
fstp st(0)
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[_Pi]
fld dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_627726
fsub dword ptr ds:[_twoPi]
jmp short loc_62773d
loc_627726:
fcomp dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_627741
fld dword ptr [esp + 014h]
fadd dword ptr ds:[_twoPi]
loc_62773d:
fstp dword ptr [esp + 014h]
loc_627741:
fld dword ptr [esp + 018h]
mov byte ptr [esi + 0Bh], 0
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp short loc_62775b
mov eax, 1
jmp short loc_62775d
loc_62775b:
xor eax, eax
loc_62775d:
mov cl, byte ptr [esi + 0Dh]
test cl, cl
mov byte ptr [esi + 0Ch], al
jne short loc_62777f
fld dword ptr [esp + 018h]
fcomp dword ptr [esi + 020h]
fnstsw ax
test ah, 5
jp short loc_62777b
mov byte ptr [esi + 0Dh], 1
jmp short loc_62778d
loc_62777b:
test cl, cl
je short loc_62778d
loc_62777f:
fld dword ptr [esp + 018h]
fcomp dword ptr [esi + 020h]
fnstsw ax
test ah, 041h
je short loc_6277ca
loc_62778d:
mov ecx, dword ptr [esi + 034h]
test ecx, ecx
je short loc_6277d8
mov dl, byte ptr [ecx + 036h]
and dl, 7
cmp dl, 3
jne short loc_6277b2
fld dword ptr [ecx + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp short loc_6277ca
loc_6277b2:
cmp dl, 2
jne short loc_6277d8
fld dword ptr [ecx + 04C0h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_6277d8
loc_6277ca:
pop edi
mov byte ptr [esi + 0Fh], 7
pop esi
pop ebp
pop ebx
add esp, 034h
ret 4
loc_6277d8:
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_6277e4
add eax, 030h
jmp short loc_6277e7
loc_6277e4:
lea eax, [ebp + 4]
loc_6277e7:
fld dword ptr [esp + 028h]
lea edx, [esp + 038h]
fadd dword ptr [eax + 8]
push edx
fld dword ptr [esp + 028h]
push ebp
fadd dword ptr [eax + 4]
mov ecx, esi
fld dword ptr [esp + 028h]
fadd dword ptr [eax]
fstp dword ptr [esp + 040h]
fstp dword ptr [esp + 044h]
fstp dword ptr [esp + 048h]
call near ptr sub_621b10
test al, al
jne short loc_627825
pop edi
mov byte ptr [esi + 0Bh], al
pop esi
pop ebp
pop ebx
add esp, 034h
ret 4
loc_627825:
mov bl, byte ptr [esi + 012h]
or dl, 0FFh
test bl, bl
mov byte ptr [esp + 048h], 0
mov byte ptr [esp + 013h], 0
je near ptr loc_627922
cmp bl, 1
je near ptr loc_627922
cmp bl, 5
je near ptr loc_627922
cmp bl, 6
je near ptr loc_627922
fld dword ptr [esp + 014h]
fadd dword ptr ds:[unk_859ab0]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_627875
fadd dword ptr ds:[_twoPi]
loc_627875:
fmul dword ptr ds:[unk_858fb8]
call near ptr __ftol2
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_858f1c]
mov dl, al
fnstsw ax
test ah, 041h
jne short loc_6278ab
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_86db10]
fnstsw ax
test ah, 5
jp short loc_6278ab
mov byte ptr [esp + 048h], 0FFh
jmp short loc_6278d2
loc_6278ab:
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_858f18]
fnstsw ax
test ah, 5
jp short loc_6278d2
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_86db0c]
fnstsw ax
test ah, 041h
jne short loc_6278d2
mov byte ptr [esp + 048h], 1
loc_6278d2:
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_86db08]
fnstsw ax
test ah, 5
jp short loc_6278fb
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_86db04]
fnstsw ax
test ah, 041h
jne short loc_6278fb
mov byte ptr [esp + 013h], 0FFh
jmp short loc_627922
loc_6278fb:
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_86db00]
fnstsw ax
test ah, 041h
jne short loc_627922
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_86dafc]
fnstsw ax
test ah, 5
jp short loc_627922
mov byte ptr [esp + 013h], 1
loc_627922:
movsx ecx, bl
or al, 0FFh
cmp ecx, 8
db 0Fh,087h,081h,00h,00h,00h ; ja 0x6279b1
mov edi, 0BFh
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x627ae8]
dd offset loc_627ae8
loc_62793c:
mov al, 3
jmp short loc_6279b1
loc_627940:
cmp dword ptr [esi + 024h], edi
jne short loc_62796d
mov al, 1
jmp short loc_6279b1
loc_627949:
cmp dword ptr [esi + 024h], edi
jne short loc_62796d
mov al, 3
jmp short loc_6279b1
loc_627952:
cmp dword ptr [esi + 024h], edi
jne short loc_62796d
mov cl, byte ptr [esp + 048h]
cmp cl, 0FFh
jne short loc_627964
mov al, 1
jmp short loc_6279b1
loc_627964:
cmp cl, 1
jne short loc_6279b1
mov al, 3
jmp short loc_6279b1
loc_62796d:
cmp dl, 1
jne short loc_627976
loc_627972:
mov al, 1
jmp short loc_6279b1
loc_627976:
cmp dl, 3
jne short loc_6279b1
mov al, dl
jmp short loc_6279b1
loc_62797f:
cmp dword ptr [esi + 024h], 0BFh
jne short loc_62799e
mov cl, byte ptr [esp + 013h]
cmp cl, 0FFh
jne short loc_627995
xor al, al
jmp short loc_6279b1
loc_627995:
cmp cl, 1
jne short loc_6279b1
loc_62799a:
mov al, 2
jmp short loc_6279b1
loc_62799e:
test dl, dl
jne short loc_6279a6
loc_6279a2:
xor al, al
jmp short loc_6279b1
loc_6279a6:
cmp dl, 2
jne short loc_6279b1
mov al, dl
jmp short loc_6279b1
loc_6279af:
mov al, dl
loc_6279b1:
movsx eax, al
cmp eax, 3
db 0Fh,087h,020h,01h,00h,00h ; ja 0x627add
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x627b0c]
dd offset loc_627b0c
loc_6279c4:
mov cl, byte ptr [esi + 0Ah]
fld dword ptr [esp + 018h]
fcomp dword ptr [esp + 01Ch]
xor eax, eax
test cl, cl
setne al
lea eax, [eax*4 + 0E9h]
mov dword ptr [esi + 024h], eax
fnstsw ax
test ah, 5
jp near ptr loc_627add
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_86daf8]
fnstsw ax
test ah, 1
jne near ptr loc_627add
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_859ab0]
jmp near ptr loc_627ad2
loc_627a0f:
mov cl, byte ptr [esi + 0Ah]
fld dword ptr [esp + 018h]
fcomp dword ptr [esp + 01Ch]
neg cl
fnstsw ax
sbb ecx, ecx
and ecx, 5
add ecx, 0E7h
test ah, 5
mov dword ptr [esi + 024h], ecx
jp near ptr loc_627add
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_859ab0]
fnstsw ax
test ah, 1
jne near ptr loc_627add
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_86daf4]
jmp short loc_627ad2
loc_627a56:
mov al, byte ptr [esi + 0Ah]
fld dword ptr [esp + 018h]
fcomp dword ptr [esp + 01Ch]
xor edx, edx
test al, al
setne dl
fnstsw ax
test ah, 5
lea edx, [edx*4 + 0EAh]
mov dword ptr [esi + 024h], edx
jp short loc_627add
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_86daf0]
fnstsw ax
test ah, 1
je short loc_627ad9
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_86daf4]
jmp short loc_627ad2
loc_627a96:
mov al, byte ptr [esi + 0Ah]
fld dword ptr [esp + 018h]
fcomp dword ptr [esp + 01Ch]
neg al
sbb eax, eax
and eax, 3
add eax, 0E8h
mov dword ptr [esi + 024h], eax
fnstsw ax
test ah, 5
jp short loc_627add
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_86daf0]
fnstsw ax
test ah, 1
jne short loc_627add
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_86daf8]
loc_627ad2:
fnstsw ax
test ah, 041h
jp short loc_627add
loc_627ad9:
mov byte ptr [esi + 0Bh], 1
loc_627add:
pop edi
pop esi
pop ebp
pop ebx
add esp, 034h
ret 4
nop
loc_627ae8:
dd offset loc_627972
dd offset loc_62793c
dd offset loc_627940
dd offset loc_627949
dd offset loc_627952
dd offset loc_6279a2
dd offset loc_62799a
dd offset loc_62797f
dd offset loc_6279af
loc_627b0c:
dd offset loc_6279c4
dd offset loc_627a0f
dd offset loc_627a56
dd offset loc_627a96
nop
nop
nop
nop
.text ends
end
