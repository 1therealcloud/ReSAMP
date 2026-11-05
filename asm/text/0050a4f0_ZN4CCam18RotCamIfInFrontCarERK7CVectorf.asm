.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN4CPad11GetLookLeftEv:near
extern _ZN4CPad12GetLookRightEv:near
extern _ZN4CPad19GetLookBehindForCarEv:near
extern _ZN4CPad19GetLookBehindForPedEv:near
extern _ZN4CPad6GetPadEi:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _minusPi:byte
extern _twoPi:byte
extern sub_509ae0:near
extern unk_858b1c:byte
extern unk_858fe4:byte
extern unk_8630dc:byte
extern unk_8630e0:byte
extern unk_8630e4:byte
extern unk_b6f042:byte
extern unk_b6f043:byte
extern unk_b6f05f:byte
extern unk_b6f080:byte
extern unk_b6f081:byte
extern unk_b6f19c:byte
public _ZN4CCam18RotCamIfInFrontCarERK7CVectorf
public loc_50a514
public loc_50a52e
public loc_50a55d
public loc_50a5a6
public loc_50a5f0
public loc_50a603
public loc_50a610
public loc_50a623
public loc_50a643
public loc_50a6a7
public loc_50a6ad
public loc_50a6d8
public loc_50a6ed
public loc_50a706
public loc_50a712
public loc_50a759
public loc_50a784
public loc_50a7ac
public loc_50a7f0
public loc_50a803
public loc_50a810
public loc_50a823
public loc_50a836
.text segment byte public use32 'CODE'
_ZN4CCam18RotCamIfInFrontCarERK7CVectorf:
sub esp, 010h
push ebp
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esi + 021Ch]
mov al, byte ptr [edi + 036h]
and al, 7
xor ebp, ebp
cmp al, 2
je short loc_50a514
pop edi
pop esi
xor al, al
pop ebp
add esp, 010h
ret 8
loc_50a514:
mov eax, dword ptr [edi + 014h]
test eax, eax
jne short loc_50a52e
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [edi + 014h]
push ecx
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_50a52e:
mov eax, dword ptr [edi + 014h]
fld dword ptr [eax + 018h]
add eax, 010h
fmul dword ptr [edi + 04Ch]
lea ecx, [edi + 044h]
fld dword ptr [eax + 4]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [eax]
fmul dword ptr [ecx]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne short loc_50a55d
mov ebp, 1
loc_50a55d:
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 010h], edx
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
mov dword ptr [esp + 014h], eax
fld dword ptr [esp + 014h]
mov dword ptr [esp + 018h], ecx
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_8630e4]
fnstsw ax
test ah, 041h
jne short loc_50a5a6
fld dword ptr [esp + 010h]
fchs
fld dword ptr [esp + 014h]
fpatan
fsub dword ptr ds:[unk_858fe4]
fstp dword ptr [esp + 024h]
loc_50a5a6:
mov eax, dword ptr [esp + 020h]
fld dword ptr [esi + 019Ch]
fsub dword ptr [eax]
lea edi, [esi + 0BCh]
fld dword ptr [esi + 01A0h]
fsub dword ptr [eax + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 024h]
fsub dword ptr [edi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_50a603
jmp short loc_50a5f0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_50a5f0:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_50a5f0
loc_50a603:
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_50a623
loc_50a610:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_50a610
loc_50a623:
fabs
fcomp dword ptr ds:[unk_8630e0]
fnstsw ax
test ah, 041h
jne short loc_50a643
test ebp, ebp
je short loc_50a643
mov al, byte ptr ds:[unk_b6f080]
test al, al
jne short loc_50a643
mov byte ptr [esi + 4], 1
loc_50a643:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad19GetLookBehindForCarEv
test al, al
jne short loc_50a6a7
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad19GetLookBehindForPedEv
test al, al
jne short loc_50a6a7
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad11GetLookLeftEv
test al, al
jne short loc_50a6a7
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad12GetLookRightEv
test al, al
jne short loc_50a6a7
cmp dword ptr [esi + 028h], 3
je short loc_50a6a7
mov cl, 1
mov byte ptr ds:[unk_b6f042], cl
jmp short loc_50a6ad
loc_50a6a7:
mov cl, byte ptr ds:[unk_b6f042]
loc_50a6ad:
mov dl, byte ptr [esi + 4]
test dl, dl
push ebx
mov bl, byte ptr ds:[unk_b6f043]
jne short loc_50a6d8
mov al, byte ptr ds:[unk_b6f05f]
test al, al
jne short loc_50a6d8
test cl, cl
jne short loc_50a6d8
test bl, bl
jne short loc_50a6d8
pop ebx
pop edi
pop esi
xor al, al
pop ebp
add esp, 010h
ret 8
loc_50a6d8:
xor al, al
cmp cl, 1
je short loc_50a6ed
cmp bl, 1
je short loc_50a6ed
cmp byte ptr ds:[unk_b6f05f], 1
jne short loc_50a706
loc_50a6ed:
movzx ecx, byte ptr ds:[unk_b6f081]
imul ecx, ecx, 0238h
add ecx, offset unk_b6f19c
cmp ecx, esi
jne short loc_50a706
mov al, 1
loc_50a706:
test dl, dl
jne short loc_50a712
test al, al
je near ptr loc_50a836
loc_50a712:
mov eax, dword ptr [esp + 028h]
push 1
push 03B449BA6h
push 03DCCCCCDh
lea edx, [esi + 0C0h]
push edx
push edi
push eax
call near ptr sub_509ae0
mov al, byte ptr ds:[unk_b6f042]
add esp, 018h
cmp al, 1
jne short loc_50a759
movzx ecx, byte ptr ds:[unk_b6f081]
imul ecx, ecx, 0238h
add ecx, offset unk_b6f19c
cmp ecx, esi
jne short loc_50a759
mov edx, dword ptr [esp + 028h]
mov dword ptr [edi], edx
loc_50a759:
cmp byte ptr ds:[unk_b6f043], 1
jne short loc_50a784
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
add eax, offset unk_b6f19c
cmp eax, esi
jne short loc_50a784
fld dword ptr [esp + 028h]
fadd dword ptr ds:[_Pi]
fstp dword ptr [edi]
loc_50a784:
mov al, byte ptr ds:[unk_b6f05f]
test al, al
je short loc_50a7ac
movzx ecx, byte ptr ds:[unk_b6f081]
imul ecx, ecx, 0238h
add ecx, offset unk_b6f19c
cmp ecx, esi
jne short loc_50a7ac
mov edx, dword ptr [esi + 09Ch]
mov dword ptr [edi], edx
loc_50a7ac:
fld dword ptr [edi]
mov eax, dword ptr [esp + 024h]
fcos
fmul dword ptr [esp + 010h]
fchs
fld dword ptr [edi]
fsin
fmul dword ptr [esp + 010h]
fchs
fld dword ptr [eax]
fsub st(0), st(2)
fstp dword ptr [esi + 019Ch]
fld dword ptr [eax + 4]
fsub st(0), st(1)
fstp dword ptr [esi + 01A0h]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 028h]
fsub dword ptr [edi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
jne short loc_50a803
loc_50a7f0:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 041h
je short loc_50a7f0
loc_50a803:
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jp short loc_50a823
loc_50a810:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[_minusPi]
fnstsw ax
test ah, 5
jnp short loc_50a810
loc_50a823:
fabs
fcomp dword ptr ds:[unk_8630dc]
fnstsw ax
test ah, 5
jp short loc_50a836
mov byte ptr [esi + 4], 0
loc_50a836:
pop ebx
pop edi
pop esi
mov byte ptr ds:[unk_b6f042], 0
mov byte ptr ds:[unk_b6f043], 0
mov al, 1
pop ebp
add esp, 010h
ret 8
.text ends
end
