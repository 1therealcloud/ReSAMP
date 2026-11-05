.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern CEntity__isBreakable?:near
extern CVector__MagnitudeSqr:near
extern CVector__Scale:near
extern CVector__Scale_0:near
extern CVector__Scale_1:near
extern MI_PARKINGMETER:byte
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z12CrossProductRK7CVectorS1_:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN4Fx_c19TriggerWaterHydrantER7CVector:near
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld22bNoMoreCollisionTorqueE:byte
extern _ZN7CObject12ObjectDamageEfP7CVectorS1_P7CEntity11eWeaponType:near
extern _ZN8CPickups15CreateSomeMoneyE7CVectori:near
extern _ZN9CPhysical10ApplyForceE7CVectorS0_b:near
extern _ZN9CPhysical10ApplySpeedEv:near
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern _ZN9CPhysical15AddToMovingListEv:near
extern _ZN9CPhysical18ApplySoftCollisionEP7CEntityR9CColPointRf:near
extern _ZN9CPhysical8GetSpeedE7CVector:near
extern _ZNK4CPed8IsPlayerEv:near
extern _miFireHydrant:byte
extern _miParkingmeterG:byte
extern _rand:near
extern _vectorOpPlus:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern g_fx:byte
extern sub_506eb0:near
extern sub_543220:near
extern sub_71af70:near
extern sub_71bc40:near
extern unk_858b8c:byte
extern unk_858c24:byte
extern unk_858c98:byte
extern unk_858cb0:byte
extern unk_858cc4:byte
extern unk_858ee4:byte
extern unk_85a308:byte
extern unk_85a7d0:byte
extern unk_8631f0:byte
extern unk_b7ced8:byte
public _ZN9CPhysical18ApplySoftCollisionEPS_R9CColPointRfS3_
public loc_54a308
public loc_54a320
public loc_54a365
public loc_54a388
public loc_54a3a0
public loc_54a3a8
public loc_54a3c2
public loc_54a3d6
public loc_54a3eb
public loc_54a45f
public loc_54a49e
public loc_54a4b7
public loc_54a4ed
public loc_54a5ec
public loc_54a678
public loc_54a697
public loc_54a74e
public loc_54a788
public loc_54a797
public loc_54a79e
public loc_54a7be
public loc_54a81b
public loc_54a82b
public loc_54a857
public loc_54a85a
public loc_54a865
public loc_54a86c
public loc_54a88f
public loc_54a92d
public loc_54a943
public loc_54a959
public loc_54a989
public loc_54a9b1
public loc_54a9d1
public loc_54aa22
public loc_54aa3a
public loc_54aa3e
public loc_54aa74
public loc_54aab7
public loc_54aad2
public loc_54aada
public loc_54ab1c
public loc_54ab28
public loc_54ab78
public loc_54abe6
public loc_54abf2
public loc_54ac3f
public loc_54ac73
public loc_54ac82
public loc_54ac93
public loc_54ad57
public loc_54ad5b
public loc_54ae3e
public loc_54ae5e
public loc_54aea2
public loc_54aeae
public loc_54aebe
public loc_54aece
public loc_54af69
public loc_54af85
public loc_54afa1
public loc_54afed
public loc_54b095
public loc_54b1c4
public loc_54b1d0
public loc_54b1e1
public loc_54b1f1
public loc_54b2a8
public loc_54b2e5
public loc_54b33f
public loc_54b35b
public loc_54b380
public loc_54b45c
public loc_54b4cb
public loc_54b681
public loc_54b68d
public loc_54b69e
public loc_54b6ae
public loc_54b78a
public loc_54b7b9
public loc_54b825
public loc_54b86b
public loc_54b89a
public loc_54b909
public loc_54b94a
public loc_54b99d
public loc_54b9ce
public loc_54b9db
.text segment byte public use32 'CODE'
_ZN9CPhysical18ApplySoftCollisionEPS_R9CColPointRfS3_:
sub esp, 090h
push ebx
push ebp
mov ebp, dword ptr [esp + 09Ch]
mov eax, dword ptr [ebp + 040h]
test al, 010h
push esi
push edi
mov edi, ecx
mov byte ptr [esp + 02Fh], 0
mov byte ptr [esp + 023h], 0
mov byte ptr [esp + 047h], 0
je short loc_54a308
mov ecx, dword ptr [edi + 040h]
test cl, 060h
jne short loc_54a308
cmp dword ptr [ebp + 0568h], edi
mov dword ptr [esp + 058h], 041200000h
jne short loc_54a320
mov byte ptr [esp + 023h], 1
jmp short loc_54a320
loc_54a308:
mov ecx, dword ptr [edi + 040h]
test cl, 1
mov dword ptr [esp + 058h], 040000000h
jne short loc_54a320
mov dword ptr [esp + 058h], 03F800000h
loc_54a320:
test cl, 010h
je near ptr loc_54a3c2
test al, 060h
jne near ptr loc_54a3c2
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 3
jne short loc_54a3a0
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_54a3a0
mov al, byte ptr [ebp + 036h]
mov cl, al
and cl, 7
cmp cl, 2
jne short loc_54a3a0
shr al, 3
cmp al, 4
je short loc_54a365
cmp al, 5
je short loc_54a365
mov eax, dword ptr [edi + 01Ch]
test ah, 010h
je short loc_54a3a0
loc_54a365:
fld dword ptr [ebp + 08Ch]
fsub dword ptr ds:[unk_8631f0]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_54a388
fstp st(0)
fld dword ptr ds:[fZero]
loc_54a388:
fmul dword ptr ds:[unk_85a7d0]
fadd dword ptr ds:[fOne]
fdivr dword ptr ds:[fOne]
fstp dword ptr [esp + 06Ch]
jmp short loc_54a3a8
loc_54a3a0:
mov dword ptr [esp + 06Ch], 041200000h
loc_54a3a8:
mov dl, byte ptr [edi + 036h]
and dl, 7
cmp dl, 3
jne short loc_54a3d6
cmp dword ptr [edi + 0568h], ebp
jne short loc_54a3d6
mov byte ptr [esp + 02Fh], 1
jmp short loc_54a3d6
loc_54a3c2:
test al, 1
mov dword ptr [esp + 06Ch], 040000000h
jne short loc_54a3d6
mov dword ptr [esp + 06Ch], 03F800000h
loc_54a3d6:
mov eax, dword ptr [ebp + 040h]
test al, 4
je short loc_54a3eb
test al, 8
jne short loc_54a3eb
mov byte ptr [esp + 047h], 1
mov byte ptr [esp + 02Fh], 0
loc_54a3eb:
mov ecx, dword ptr [edi + 014h]
lea eax, [edi + 0A4h]
push eax
push ecx
lea edx, [esp + 090h]
push edx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [ebp + 014h]
lea eax, [ebp + 0A4h]
push eax
push ecx
lea edx, [esp + 0A8h]
push edx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [edi + 040h]
add esp, 018h
test cl, 040h
je short loc_54a45f
mov dword ptr [esp + 010h], 0
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], 0
mov edx, dword ptr [esp + 014h]
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 088h], eax
mov eax, dword ptr [esp + 018h]
mov dword ptr [esp + 08Ch], edx
mov dword ptr [esp + 090h], eax
loc_54a45f:
test byte ptr [ebp + 040h], 040h
je short loc_54a49e
mov dword ptr [esp + 010h], 0
mov edx, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], 0
mov eax, dword ptr [esp + 014h]
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 094h], edx
mov edx, dword ptr [esp + 018h]
mov dword ptr [esp + 098h], eax
mov dword ptr [esp + 09Ch], edx
loc_54a49e:
mov eax, dword ptr [ebp + 01Ch]
test al, 4
mov esi, dword ptr [esp + 0A8h]
jne short loc_54a4b7
test eax, 040000h
je near ptr loc_54a88f
loc_54a4b7:
mov al, byte ptr [esp + 047h]
test al, al
jne near ptr loc_54a88f
test cl, 010h
je short loc_54a4ed
mov eax, dword ptr [esp + 0ACh]
mov ecx, dword ptr [esp + 0A8h]
push eax
push ecx
push ebp
mov ecx, edi
call near ptr _ZN9CPhysical18ApplySoftCollisionEP7CEntityR9CColPointRf
pop edi
pop esi
pop ebp
pop ebx
add esp, 090h
ret 010h
loc_54a4ed:
mov eax, dword ptr [edi + 014h]
fld dword ptr [esi]
fsub dword ptr [eax + 030h]
add eax, 030h
sub esp, 0Ch
mov ebx, esp
fstp dword ptr [esp + 01Ch]
fld dword ptr [esi + 4]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 020h]
fld dword ptr [esi + 8]
mov ecx, dword ptr [esp + 020h]
fsub dword ptr [eax + 8]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [ebx], eax
mov dword ptr [ebx + 4], ecx
fstp dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
mov dword ptr [esp + 070h], edx
mov dword ptr [ebx + 8], edx
lea edx, [esp + 01Ch]
mov dword ptr [esp + 06Ch], ecx
push edx
mov ecx, edi
mov dword ptr [esp + 06Ch], eax
call near ptr _ZN9CPhysical8GetSpeedE7CVector
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [eax]
mov eax, dword ptr [eax + 8]
lea ebx, [esi + 010h]
mov dword ptr [esp + 03Ch], edx
fld dword ptr [esp + 03Ch]
fmul dword ptr [ebx + 4]
mov dword ptr [esp + 040h], eax
fld dword ptr [esp + 040h]
mov dword ptr [esp + 038h], ecx
fmul dword ptr [ebx + 8]
faddp st(1), st(0)
fld dword ptr [esp + 038h]
fmul dword ptr [ebx]
faddp st(1), st(0)
fst dword ptr [esp + 048h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_54a86c
mov cl, byte ptr [ebp + 036h]
and cl, 7
cmp cl, 4
je short loc_54a5ec
test byte ptr [ebp + 040h], 4
jne near ptr loc_54a86c
mov edx, dword ptr [ebp]
push 0
mov ecx, ebp
call dword ptr [edx + 010h]
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
mov ecx, dword ptr [eax + unk_b7ced8]
lea eax, [eax + unk_b7ced8]
add ecx, 2
mov dword ptr [eax], ecx
call near ptr _rand
mov ecx, 01Eh
cdq
idiv ecx
push ecx
add edx, ecx
mov dword ptr [esp + 034h], edx
fild dword ptr [esp + 034h]
fstp dword ptr [esp]
push 07Dh
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
jmp near ptr loc_54a86c
loc_54a5ec:
fld dword ptr [esp + 05Ch]
push ebx
fsub dword ptr [esp + 08Ch]
lea edx, [esp + 014h]
push edx
lea eax, [esp + 084h]
fstp dword ptr [esp + 018h]
push eax
fld dword ptr [esp + 06Ch]
fsub dword ptr [esp + 098h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 070h]
fsub dword ptr [esp + 09Ch]
fstp dword ptr [esp + 024h]
call near ptr _Z12CrossProductRK7CVectorS1_
add esp, 0Ch
mov ecx, eax
call near ptr CVector__MagnitudeSqr
fdiv dword ptr [edi + 090h]
mov ecx, dword ptr [edi + 01Ch]
shr ecx, 0Ch
test cl, 1
mov ecx, dword ptr [esp + 0ACh]
fld dword ptr ds:[fOne]
fdiv dword ptr [edi + 08Ch]
faddp st(1), st(0)
fdivr dword ptr ds:[fOne]
fstp dword ptr [esp + 030h]
je short loc_54a678
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 048h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [ecx]
jmp short loc_54a697
loc_54a678:
fld dword ptr [edi + 09Ch]
mov edx, dword ptr [esp + 0ACh]
fadd dword ptr ds:[fOne]
fmul dword ptr [esp + 030h]
fmul dword ptr [esp + 048h]
fchs
fstp dword ptr [edx]
loc_54a697:
mov eax, dword ptr [ecx]
mov edx, dword ptr [esp + 0B0h]
mov dword ptr [edx], eax
mov al, byte ptr [ebp + 0144h]
test al, al
je near ptr loc_54a79e
fld dword ptr [ecx]
fcomp dword ptr ds:[g_blendDist_]
fnstsw ax
test ah, 041h
jne near ptr loc_54a79e
mov eax, dword ptr [esp + 0ACh]
mov ecx, dword ptr [eax]
push 037h
push edi
push ebx
push esi
push ecx
mov ecx, ebp
call near ptr _ZN7CObject12ObjectDamageEfP7CVectorS1_P7CEntity11eWeaponType
test byte ptr [ebp + 01Ch], 1
jne near ptr loc_54a797
test byte ptr [edi + 040h], 4
jne short loc_54a74e
mov edx, dword ptr [esp + 0ACh]
mov eax, dword ptr [edx]
push eax
push ebx
lea ecx, [esp + 018h]
push 03E4CCCCDh
push ecx
call near ptr CVector__Scale
add esp, 0Ch
push eax
lea edx, [esp + 084h]
push edx
call near ptr CVector__Scale_0
mov edx, dword ptr [esp + 068h]
add esp, 0Ch
push 1
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 070h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 074h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, edi
call near ptr _ZN9CPhysical10ApplyForceE7CVectorS0_b
loc_54a74e:
mov ecx, dword ptr [esp + 0ACh]
fld dword ptr [ecx]
push 0
fdiv dword ptr [esp + 034h]
push 0
push 03F800000h
push ecx
xor edx, edx
mov dl, byte ptr [esi + 023h]
xor eax, eax
mov al, byte ptr [esi + 020h]
mov ecx, offset AudioEngine
fmul dword ptr ds:[unk_858cc4]
fstp dword ptr [esp]
push ebx
push esi
push edx
push eax
push ebp
push edi
call near ptr sub_506eb0
loc_54a788:
xor al, al
pop edi
pop esi
pop ebp
pop ebx
add esp, 090h
ret 010h
loc_54a797:
mov ecx, dword ptr [esp + 0ACh]
loc_54a79e:
mov edx, dword ptr [ebp + 0160h]
fld dword ptr [ecx]
fcomp dword ptr [edx + 014h]
fnstsw ax
test ah, 041h
je short loc_54a7be
mov eax, dword ptr [edi + 01Ch]
shr eax, 4
test al, 1
je near ptr loc_54a9b1
loc_54a7be:
test byte ptr [ebp + 040h], 4
jne near ptr loc_54a9b1
push ebp
call near ptr CEntity__isBreakable?
add esp, 4
test al, al
je short loc_54a81b
push 0
sub esp, 0Ch
mov edx, esp
mov ecx, esi
mov eax, dword ptr [ecx]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], ecx
sub esp, 0Ch
lea edx, [edi + 044h]
mov ecx, dword ptr [edx]
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], edx
mov eax, dword ptr [esp + 0C8h]
mov ecx, dword ptr [eax]
push ecx
push ebp
call near ptr sub_71bc40
add esp, 024h
jmp short loc_54a82b
loc_54a81b:
test byte ptr [ebp + 040h], 4
jne short loc_54a82b
mov edx, dword ptr [ebp]
push 0
mov ecx, ebp
call dword ptr [edx + 010h]
loc_54a82b:
movsx eax, word ptr [ebp + 022h]
movzx ecx, word ptr ds:[_miFireHydrant]
cmp eax, ecx
jne near ptr loc_54a92d
test byte ptr [ebp + 0140h], 040h
jne near ptr loc_54a92d
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_54a857
add eax, 030h
jmp short loc_54a85a
loc_54a857:
lea eax, [ebp + 4]
loc_54a85a:
push eax
mov ecx, offset g_fx
call near ptr _ZN4Fx_c19TriggerWaterHydrantER7CVector
loc_54a865:
or dword ptr [ebp + 0140h], 040h
loc_54a86c:
mov eax, dword ptr [ebp + 01Ch]
test al, 4
jne near ptr loc_54a788
test eax, 040000h
jne near ptr loc_54a788
test byte ptr [ebp + 040h], 4
jne short loc_54a88f
mov ecx, ebp
call near ptr _ZN9CPhysical15AddToMovingListEv
loc_54a88f:
mov eax, dword ptr [edi + 040h]
shr eax, 4
and eax, 1
je near ptr loc_54ac93
test byte ptr [ebp + 040h], 010h
je near ptr loc_54ac93
fld dword ptr [edi + 04Ch]
lea ebx, [esi + 010h]
fmul dword ptr [ebx + 8]
mov eax, dword ptr [edi + 0530h]
cmp eax, 0Bh
fld dword ptr [edi + 048h]
fmul dword ptr [ebx + 4]
mov ecx, dword ptr [edi + 08Ch]
mov edx, dword ptr [ebp + 08Ch]
mov dword ptr [esp + 024h], ecx
faddp st(1), st(0)
mov dword ptr [esp + 028h], edx
fld dword ptr [edi + 044h]
mov byte ptr [esp + 023h], 0
fmul dword ptr [ebx]
faddp st(1), st(0)
fld dword ptr [ebp + 04Ch]
fmul dword ptr [ebx + 8]
fld dword ptr [ebp + 048h]
fmul dword ptr [ebx + 4]
faddp st(1), st(0)
fld dword ptr [ebp + 044h]
fmul dword ptr [ebx]
faddp st(1), st(0)
fstp dword ptr [esp + 034h]
jne near ptr loc_54aab7
fld dword ptr [esp + 028h]
mov byte ptr [esp + 023h], 1
fmul dword ptr [esp + 034h]
fld dword ptr [esp + 024h]
fmul st(0), st(2)
db 0DCh,0C0h ; fadd st(0), st(0)
faddp st(1), st(0)
fld dword ptr [esp + 024h]
db 0DCh,0C0h ; fadd st(0), st(0)
fadd dword ptr [esp + 028h]
fdivp st(1), st(0)
fstp dword ptr [esp + 01Ch]
jmp near ptr loc_54aada
loc_54a92d:
movzx edx, word ptr ds:[MI_PARKINGMETER]
cmp eax, edx
je short loc_54a943
movzx ecx, word ptr ds:[_miParkingmeterG]
cmp eax, ecx
jne short loc_54a989
loc_54a943:
test byte ptr [ebp + 0140h], 040h
jne short loc_54a989
mov eax, dword ptr [ebp + 014h]
test eax, eax
lea ebx, [eax + 030h]
jne short loc_54a959
lea ebx, [ebp + 4]
loc_54a959:
call near ptr _rand
cdq
mov ecx, 064h
idiv ecx
mov eax, dword ptr [ebx]
mov ecx, dword ptr [ebx + 4]
push edx
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [ebx + 8]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
call near ptr _ZN8CPickups15CreateSomeMoneyE7CVectori
add esp, 010h
jmp near ptr loc_54a865
loc_54a989:
mov cl, byte ptr [ebp + 036h]
and cl, 7
cmp cl, 4
jne near ptr loc_54a86c
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx]
call dword ptr [edx + 4]
test eax, eax
jne near ptr loc_54a86c
jmp near ptr loc_54a865
loc_54a9b1:
push ebp
call near ptr CEntity__isBreakable?
add esp, 4
test al, al
je short loc_54a9d1
mov eax, dword ptr [esp + 0ACh]
mov ecx, dword ptr [eax]
push ecx
push ebp
call near ptr sub_71af70
add esp, 8
loc_54a9d1:
mov edx, dword ptr [esp + 0ACh]
mov eax, dword ptr [edx]
push eax
lea ecx, [esp + 014h]
push ebx
push ecx
call near ptr CVector__Scale_0
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr [eax]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 05Ch], ecx
mov cl, byte ptr [edi + 036h]
and cl, 7
add esp, 0Ch
cmp cl, 2
mov dword ptr [esp + 054h], eax
jne short loc_54aa22
fld dword ptr [esi + 018h]
fcomp dword ptr ds:[unk_858cb0]
fnstsw ax
test ah, 5
jp short loc_54aa22
fld dword ptr [esp + 054h]
fmul dword ptr ds:[unk_858c24]
fstp dword ptr [esp + 054h]
loc_54aa22:
test byte ptr [edi + 040h], 4
jne short loc_54aa74
cmp cl, 2
jne short loc_54aa3a
mov al, byte ptr ds:[_ZN6CWorld22bNoMoreCollisionTorqueE]
test al, al
je short loc_54aa3a
xor al, al
jmp short loc_54aa3e
loc_54aa3a:
xor eax, eax
mov al, 1
loc_54aa3e:
push eax
mov eax, dword ptr [esp + 060h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], eax
mov eax, dword ptr [esp + 070h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 074h]
mov dword ptr [ecx + 8], eax
mov eax, dword ptr [esp + 064h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 06Ch]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, edi
call near ptr _ZN9CPhysical10ApplyForceE7CVectorS0_b
loc_54aa74:
mov ecx, dword ptr [esp + 0ACh]
fld dword ptr [ecx]
push 0
fdiv dword ptr [esp + 034h]
push 0
push 03F800000h
push ecx
xor edx, edx
mov dl, byte ptr [esi + 023h]
xor eax, eax
mov al, byte ptr [esi + 020h]
mov ecx, offset AudioEngine
fstp dword ptr [esp]
push ebx
push esi
push edx
push eax
push ebp
push edi
call near ptr sub_506eb0
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 090h
ret 010h
loc_54aab7:
fld dword ptr [esp + 034h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_54aad2
mov eax, dword ptr [esp + 034h]
mov dword ptr [esp + 01Ch], eax
jmp short loc_54aada
loc_54aad2:
mov dword ptr [esp + 01Ch], 0
loc_54aada:
fld dword ptr [esp + 01Ch]
fsubr st(0), st(1)
fst dword ptr [esp + 048h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_54ac82
fld dword ptr [ebp + 09Ch]
mov ecx, dword ptr [edi + 01Ch]
fadd dword ptr [edi + 09Ch]
shr ecx, 0Ch
test cl, 1
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 030h]
je short loc_54ab1c
fld dword ptr [esp + 01Ch]
jmp short loc_54ab28
loc_54ab1c:
fld dword ptr [esp + 048h]
fmul dword ptr [esp + 030h]
fsubr dword ptr [esp + 01Ch]
loc_54ab28:
mov edx, dword ptr [esp + 0ACh]
fsubrp st(1), st(0)
fmul dword ptr [esp + 024h]
fld st(0)
fstp dword ptr [edx]
mov al, byte ptr [edi + 040h]
test al, 4
fld st(0)
fmul dword ptr [ebx]
fstp dword ptr [esp + 010h]
fld st(0)
fmul dword ptr [ebx + 4]
fstp dword ptr [esp + 014h]
fmul dword ptr [ebx + 8]
fstp dword ptr [esp + 018h]
jne short loc_54ab78
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 024h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov ecx, edi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
loc_54ab78:
mov edx, dword ptr [esp + 0ACh]
fld dword ptr [edx]
push 0
fdiv dword ptr [esp + 028h]
push 0
push 03F800000h
push ecx
xor eax, eax
mov al, byte ptr [esi + 023h]
xor ecx, ecx
mov cl, byte ptr [esi + 020h]
fstp dword ptr [esp]
push ebx
push esi
push eax
push ecx
push ebp
push edi
mov ecx, offset AudioEngine
call near ptr sub_506eb0
mov al, byte ptr [esp + 023h]
test al, al
je near ptr loc_54ac73
fld dword ptr [esp + 034h]
fsub dword ptr [esp + 01Ch]
fst dword ptr [esp + 058h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_54ac73
mov edx, dword ptr [ebp + 01Ch]
shr edx, 0Ch
test dl, 1
je short loc_54abe6
fld dword ptr [esp + 01Ch]
jmp short loc_54abf2
loc_54abe6:
fld dword ptr [esp + 058h]
fmul dword ptr [esp + 030h]
fsubr dword ptr [esp + 01Ch]
loc_54abf2:
fsub dword ptr [esp + 034h]
mov eax, dword ptr [esp + 0B0h]
push ecx
lea ecx, [esp + 014h]
fmul dword ptr [esp + 02Ch]
fchs
fld st(0)
fstp dword ptr [eax]
fchs
fstp dword ptr [esp]
push ebx
push ecx
call near ptr CVector__Scale_0
mov cl, byte ptr [ebp + 040h]
add esp, 0Ch
test cl, 4
jne short loc_54ac3f
mov ecx, dword ptr [eax]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov ecx, ebp
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
loc_54ac3f:
mov ecx, dword ptr [esp + 0B0h]
fld dword ptr [ecx]
push 0
fdiv dword ptr [esp + 02Ch]
push 0
push 03F800000h
push ecx
xor edx, edx
mov dl, byte ptr [esi + 020h]
xor eax, eax
mov al, byte ptr [esi + 023h]
mov ecx, offset AudioEngine
fstp dword ptr [esp]
push ebx
push esi
push edx
push eax
push edi
push ebp
call near ptr sub_506eb0
loc_54ac73:
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 090h
ret 010h
loc_54ac82:
fstp st(0)
xor al, al
pop edi
pop esi
pop ebp
pop ebx
add esp, 090h
ret 010h
loc_54ac93:
test eax, eax
fld dword ptr [esi]
je near ptr loc_54afed
mov eax, dword ptr [ebp + 014h]
fsub dword ptr [eax + 030h]
add eax, 030h
sub esp, 0Ch
mov ebx, esp
fstp dword ptr [esp + 01Ch]
fld dword ptr [esi + 4]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 020h]
fld dword ptr [esi + 8]
mov ecx, dword ptr [esp + 020h]
fsub dword ptr [eax + 8]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [ebx], eax
mov dword ptr [ebx + 4], ecx
mov dword ptr [esp + 080h], ecx
lea ecx, [esp + 01Ch]
fstp dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
push ecx
mov ecx, ebp
mov dword ptr [esp + 080h], eax
mov dword ptr [esp + 088h], edx
mov dword ptr [ebx + 8], edx
call near ptr _ZN9CPhysical8GetSpeedE7CVector
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 04Ch], edx
mov edx, dword ptr [eax + 8]
test dword ptr [ebp + 040h], 04000000h
mov dword ptr [esp + 050h], ecx
mov dword ptr [esp + 054h], edx
je short loc_54ad57
mov al, byte ptr [ebp + 036h]
and al, 7
cmp al, 2
jne short loc_54ad57
cmp byte ptr [esi + 023h], 041h
jne short loc_54ad57
mov edx, dword ptr [ebp]
lea eax, [esp + 070h]
push eax
lea ecx, [esp + 014h]
push ecx
mov ecx, ebp
call dword ptr [edx + 0C4h]
fld dword ptr [esp + 04Ch]
fadd dword ptr [eax]
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 050h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 054h]
fadd dword ptr [eax + 8]
jmp short loc_54ad5b
loc_54ad57:
fld dword ptr [esp + 054h]
loc_54ad5b:
fld dword ptr [edi + 04Ch]
lea ebx, [esi + 010h]
fmul dword ptr [ebx + 8]
push ebx
fld dword ptr [edi + 048h]
lea edx, [esp + 014h]
fmul dword ptr [ebx + 4]
push edx
lea eax, [esp + 084h]
push eax
faddp st(1), st(0)
fld dword ptr [edi + 044h]
fmul dword ptr [ebx]
faddp st(1), st(0)
fstp dword ptr [esp + 074h]
fmul dword ptr [ebx + 8]
fld dword ptr [esp + 05Ch]
fmul dword ptr [ebx + 4]
faddp st(1), st(0)
fld dword ptr [esp + 058h]
fmul dword ptr [ebx]
faddp st(1), st(0)
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 064h]
fmul dword ptr [edi + 08Ch]
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 07Ch]
fsub dword ptr [esp + 0A0h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 080h]
fsub dword ptr [esp + 0A4h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 084h]
fsub dword ptr [esp + 0A8h]
fstp dword ptr [esp + 024h]
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
add esp, 0Ch
fld dword ptr [eax]
mov al, byte ptr [esp + 047h]
test al, al
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [esp + 06Ch]
fmul dword ptr [ebp + 090h]
fdivp st(1), st(0)
fld dword ptr [esp + 06Ch]
fmul dword ptr [ebp + 08Ch]
fdivr dword ptr ds:[fOne]
faddp st(1), st(0)
fdivr dword ptr ds:[fOne]
fstp dword ptr [esp + 028h]
fstp st(0)
fstp st(0)
fstp st(0)
je short loc_54ae3e
mov ecx, dword ptr [esp + 034h]
mov dword ptr [esp + 01Ch], ecx
jmp short loc_54ae5e
loc_54ae3e:
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 034h]
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 068h]
faddp st(1), st(0)
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 024h]
fdivp st(1), st(0)
fstp dword ptr [esp + 01Ch]
loc_54ae5e:
fld dword ptr [esp + 068h]
fsub dword ptr [esp + 01Ch]
fst dword ptr [esp + 048h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_54a788
fld dword ptr [ebp + 09Ch]
mov edx, dword ptr [edi + 01Ch]
fadd dword ptr [edi + 09Ch]
shr edx, 0Ch
test dl, 1
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 030h]
je short loc_54aea2
fld dword ptr [esp + 01Ch]
jmp short loc_54aeae
loc_54aea2:
fld dword ptr [esp + 048h]
fmul dword ptr [esp + 030h]
fsubr dword ptr [esp + 01Ch]
loc_54aeae:
mov eax, dword ptr [ebp + 01Ch]
shr eax, 0Ch
test al, 1
je short loc_54aebe
fld dword ptr [esp + 01Ch]
jmp short loc_54aece
loc_54aebe:
fld dword ptr [esp + 034h]
fsub dword ptr [esp + 01Ch]
fmul dword ptr [esp + 030h]
fsubr dword ptr [esp + 01Ch]
loc_54aece:
mov eax, dword ptr [esp + 0ACh]
fxch st(1)
fsub dword ptr [esp + 068h]
mov ecx, dword ptr [esp + 0B0h]
fmul dword ptr [esp + 024h]
fstp dword ptr [eax]
fsub dword ptr [esp + 034h]
fmul dword ptr [esp + 028h]
fchs
fld st(0)
fstp dword ptr [ecx]
fld dword ptr [eax]
fdiv dword ptr [esp + 058h]
fld st(0)
fmul dword ptr [ebx]
fstp dword ptr [esp + 038h]
mov edx, dword ptr [esp + 038h]
mov dword ptr [esp + 04Ch], edx
fld st(0)
fmul dword ptr [ebx + 4]
fstp dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 03Ch]
fmul dword ptr [ebx + 8]
mov dword ptr [esp + 050h], eax
test byte ptr [edi + 040h], 4
fstp dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 040h]
fdiv dword ptr [esp + 06Ch]
fchs
fld st(0)
fmul dword ptr [ebx]
fstp dword ptr [esp + 010h]
fld st(0)
fmul dword ptr [ebx + 4]
fstp dword ptr [esp + 014h]
fmul dword ptr [ebx + 8]
fstp dword ptr [esp + 018h]
jne short loc_54afa1
fld dword ptr [esp + 040h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_54af69
mov dword ptr [esp + 054h], 0
mov ecx, dword ptr [esp + 054h]
loc_54af69:
mov al, byte ptr [esp + 02Fh]
test al, al
je short loc_54af85
fld dword ptr [esp + 04Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 050h]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 050h]
loc_54af85:
mov eax, dword ptr [esp + 04Ch]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 05Ch]
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], ecx
mov ecx, edi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
loc_54afa1:
test byte ptr [ebp + 040h], 4
jne near ptr loc_54b9db
mov al, byte ptr [esp + 02Fh]
test al, al
jne near ptr loc_54b9db
mov edx, dword ptr [esp + 070h]
mov eax, dword ptr [esp + 074h]
push 1
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 088h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 024h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 034h]
jmp near ptr loc_54b9ce
loc_54afed:
test byte ptr [ebp + 040h], 010h
mov eax, dword ptr [edi + 014h]
je near ptr loc_54b380
fsub dword ptr [eax + 030h]
add eax, 030h
sub esp, 0Ch
mov ebx, esp
fstp dword ptr [esp + 01Ch]
fld dword ptr [esi + 4]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 020h]
fld dword ptr [esi + 8]
mov ecx, dword ptr [esp + 020h]
fsub dword ptr [eax + 8]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [ebx], eax
mov dword ptr [ebx + 4], ecx
fstp dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
mov dword ptr [esp + 070h], edx
mov dword ptr [ebx + 8], edx
lea edx, [esp + 01Ch]
mov dword ptr [esp + 06Ch], ecx
push edx
mov ecx, edi
mov dword ptr [esp + 06Ch], eax
call near ptr _ZN9CPhysical8GetSpeedE7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 040h], eax
test dword ptr [edi + 040h], 04000000h
mov dword ptr [esp + 038h], ecx
mov dword ptr [esp + 03Ch], edx
je short loc_54b095
mov cl, byte ptr [edi + 036h]
and cl, 7
cmp cl, 2
jne short loc_54b095
cmp byte ptr [esi + 020h], 041h
jne short loc_54b095
mov edx, dword ptr [edi]
lea eax, [esp + 05Ch]
push eax
lea ecx, [esp + 014h]
push ecx
mov ecx, edi
call dword ptr [edx + 0C4h]
push eax
lea ecx, [esp + 03Ch]
call near ptr _vectorOpPlus
loc_54b095:
fld dword ptr [esp + 03Ch]
lea ebx, [esi + 010h]
fmul dword ptr [ebx + 4]
push ebx
fld dword ptr [esp + 044h]
lea edx, [esp + 014h]
fmul dword ptr [ebx + 8]
push edx
lea eax, [esp + 084h]
push eax
faddp st(1), st(0)
fld dword ptr [esp + 044h]
fmul dword ptr [ebx]
faddp st(1), st(0)
fstp dword ptr [esp + 074h]
fld dword ptr [ebp + 04Ch]
fmul dword ptr [ebx + 8]
fld dword ptr [ebp + 048h]
fmul dword ptr [ebx + 4]
faddp st(1), st(0)
fld dword ptr [ebx]
fmul dword ptr [ebp + 044h]
faddp st(1), st(0)
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 068h]
fsub dword ptr [esp + 094h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 06Ch]
fsub dword ptr [esp + 098h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 070h]
fsub dword ptr [esp + 09Ch]
fstp dword ptr [esp + 024h]
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
add esp, 0Ch
fld dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [esp + 058h]
fmul dword ptr [edi + 090h]
fdivp st(1), st(0)
fld dword ptr [esp + 058h]
fmul dword ptr [edi + 08Ch]
fdivr dword ptr ds:[fOne]
faddp st(1), st(0)
fdivr dword ptr ds:[fOne]
fstp dword ptr [esp + 024h]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 06Ch]
fmul dword ptr [ebp + 08Ch]
fst dword ptr [esp + 028h]
fmul dword ptr [esp + 034h]
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 068h]
faddp st(1), st(0)
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 024h]
fdivp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 068h]
fsub dword ptr [esp + 01Ch]
fst dword ptr [esp + 048h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_54a788
fld dword ptr [ebp + 09Ch]
mov ecx, dword ptr [edi + 01Ch]
fadd dword ptr [edi + 09Ch]
shr ecx, 0Ch
test cl, 1
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 030h]
je short loc_54b1c4
fld dword ptr [esp + 01Ch]
jmp short loc_54b1d0
loc_54b1c4:
fld dword ptr [esp + 048h]
fmul dword ptr [esp + 030h]
fsubr dword ptr [esp + 01Ch]
loc_54b1d0:
mov edx, dword ptr [ebp + 01Ch]
shr edx, 0Ch
test dl, 1
je short loc_54b1e1
fld dword ptr [esp + 01Ch]
jmp short loc_54b1f1
loc_54b1e1:
fld dword ptr [esp + 034h]
fsub dword ptr [esp + 01Ch]
fmul dword ptr [esp + 030h]
fsubr dword ptr [esp + 01Ch]
loc_54b1f1:
mov eax, dword ptr [esp + 0ACh]
fxch st(1)
fsub dword ptr [esp + 068h]
mov ecx, dword ptr [esp + 0B0h]
fmul dword ptr [esp + 024h]
fstp dword ptr [eax]
fsub dword ptr [esp + 034h]
fmul dword ptr [esp + 028h]
fchs
fld st(0)
fstp dword ptr [ecx]
fld dword ptr [eax]
fdiv dword ptr [esp + 058h]
fld st(0)
fmul dword ptr [ebx]
fstp dword ptr [esp + 07Ch]
fld st(0)
fmul dword ptr [ebx + 4]
fstp dword ptr [esp + 080h]
fmul dword ptr [ebx + 8]
fstp dword ptr [esp + 084h]
mov ecx, dword ptr [esp + 084h]
fdiv dword ptr [esp + 06Ch]
fchs
fld st(0)
fmul dword ptr [ebx]
fstp dword ptr [esp + 010h]
mov edx, dword ptr [esp + 010h]
mov dword ptr [esp + 038h], edx
fld st(0)
fmul dword ptr [ebx + 4]
fstp dword ptr [esp + 014h]
mov eax, dword ptr [esp + 014h]
fmul dword ptr [ebx + 8]
mov dword ptr [esp + 03Ch], eax
test byte ptr [edi + 040h], 4
fstp dword ptr [esp + 018h]
mov edx, dword ptr [esp + 018h]
mov dword ptr [esp + 040h], edx
jne short loc_54b2e5
mov al, byte ptr [esp + 023h]
test al, al
jne short loc_54b2e5
fld dword ptr [esp + 084h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_54b2a8
mov dword ptr [esp + 054h], 0
mov ecx, dword ptr [esp + 054h]
loc_54b2a8:
mov edx, dword ptr [esp + 05Ch]
push 1
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], edx
mov edx, dword ptr [esp + 070h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 074h]
mov dword ptr [eax + 8], edx
mov eax, dword ptr [esp + 08Ch]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 09Ch]
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], ecx
mov ecx, edi
call near ptr _ZN9CPhysical10ApplyForceE7CVectorS0_b
loc_54b2e5:
test byte ptr [ebp + 040h], 4
jne near ptr loc_54b9db
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_54b33f
fld dword ptr [esp + 068h]
mov dword ptr [esp + 040h], 0
fabs
fcomp qword ptr ds:[unk_85a308]
fnstsw ax
test ah, 5
jp short loc_54b33f
fld dword ptr [esp + 038h]
mov dword ptr [esp + 040h], 0
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 03Ch]
loc_54b33f:
mov al, byte ptr [esp + 023h]
test al, al
je short loc_54b35b
fld dword ptr [esp + 038h]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 03Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 03Ch]
loc_54b35b:
mov ecx, dword ptr [esp + 038h]
mov edx, dword ptr [esp + 03Ch]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov ecx, ebp
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
jmp near ptr loc_54b9db
loc_54b380:
fsub dword ptr [eax + 030h]
add eax, 030h
sub esp, 0Ch
fstp dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 01Ch]
fld dword ptr [esi + 4]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 020h]
fld dword ptr [esi + 8]
mov edx, dword ptr [esp + 020h]
fsub dword ptr [eax + 8]
mov eax, dword ptr [ebp + 014h]
add eax, 030h
mov dword ptr [esp + 068h], ecx
fstp dword ptr [esp + 024h]
mov ebx, dword ptr [esp + 024h]
fld dword ptr [esi]
mov dword ptr [esp + 06Ch], edx
mov dword ptr [esp + 070h], ebx
fsub dword ptr [eax]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esi + 4]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 020h]
fld dword ptr [esi + 8]
fsub dword ptr [eax + 8]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 07Ch], eax
mov eax, dword ptr [esp + 020h]
mov dword ptr [esp + 080h], eax
fstp dword ptr [esp + 024h]
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 084h], eax
mov eax, esp
mov dword ptr [eax], ecx
lea ecx, [esp + 01Ch]
mov dword ptr [eax + 4], edx
push ecx
mov ecx, edi
mov dword ptr [eax + 8], ebx
call near ptr _ZN9CPhysical8GetSpeedE7CVector
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 038h], edx
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [edi + 040h]
mov ebx, 04000000h
db 085h,0C3h ; test ebx, eax
mov dword ptr [esp + 03Ch], ecx
mov dword ptr [esp + 040h], edx
je short loc_54b45c
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 2
jne short loc_54b45c
cmp byte ptr [esi + 020h], 041h
jne short loc_54b45c
mov edx, dword ptr [edi]
lea eax, [esp + 05Ch]
push eax
lea ecx, [esp + 014h]
push ecx
mov ecx, edi
call dword ptr [edx + 0C4h]
push eax
lea ecx, [esp + 03Ch]
call near ptr _vectorOpPlus
loc_54b45c:
mov eax, dword ptr [esp + 070h]
mov ecx, dword ptr [esp + 074h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 084h]
mov dword ptr [edx + 4], ecx
lea ecx, [esp + 01Ch]
push ecx
mov ecx, ebp
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical8GetSpeedE7CVector
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 04Ch], edx
mov edx, dword ptr [eax + 8]
test dword ptr [ebp + 040h], ebx
mov dword ptr [esp + 050h], ecx
mov dword ptr [esp + 054h], edx
je short loc_54b4cb
mov al, byte ptr [ebp + 036h]
and al, 7
cmp al, 2
jne short loc_54b4cb
cmp byte ptr [esi + 023h], 041h
jne short loc_54b4cb
mov edx, dword ptr [ebp]
lea eax, [esp + 070h]
push eax
lea ecx, [esp + 014h]
push ecx
mov ecx, ebp
call dword ptr [edx + 0C4h]
push eax
lea ecx, [esp + 050h]
call near ptr _vectorOpPlus
loc_54b4cb:
fld dword ptr [esp + 03Ch]
lea ebx, [esi + 010h]
fmul dword ptr [ebx + 4]
push ebx
fld dword ptr [esp + 044h]
lea edx, [esp + 014h]
fmul dword ptr [ebx + 8]
push edx
lea eax, [esp + 084h]
push eax
faddp st(1), st(0)
fld dword ptr [esp + 044h]
fmul dword ptr [ebx]
faddp st(1), st(0)
fstp dword ptr [esp + 074h]
fld dword ptr [esp + 060h]
fmul dword ptr [ebx + 8]
fld dword ptr [esp + 05Ch]
fmul dword ptr [ebx + 4]
faddp st(1), st(0)
fld dword ptr [esp + 058h]
fmul dword ptr [ebx]
faddp st(1), st(0)
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 068h]
fsub dword ptr [esp + 094h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 06Ch]
fsub dword ptr [esp + 098h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 070h]
fsub dword ptr [esp + 09Ch]
fstp dword ptr [esp + 024h]
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
push ebx
fld dword ptr [eax]
lea ecx, [esp + 020h]
fld st(0)
push ecx
fmul st(0), st(1)
lea edx, [esp + 090h]
fld st(2)
push edx
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [esp + 070h]
fmul dword ptr [edi + 090h]
fdivp st(1), st(0)
fld dword ptr [esp + 070h]
fmul dword ptr [edi + 08Ch]
fdivr dword ptr ds:[fOne]
faddp st(1), st(0)
fdivr dword ptr ds:[fOne]
fstp dword ptr [esp + 03Ch]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 088h]
fsub dword ptr [esp + 0ACh]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 08Ch]
fsub dword ptr [esp + 0B0h]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 090h]
fsub dword ptr [esp + 0B4h]
fstp dword ptr [esp + 030h]
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
add esp, 018h
fld dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [esp + 06Ch]
fmul dword ptr [ebp + 090h]
fdivp st(1), st(0)
fld dword ptr [esp + 06Ch]
fmul dword ptr [ebp + 08Ch]
fdivr dword ptr ds:[fOne]
faddp st(1), st(0)
fdivr dword ptr ds:[fOne]
fstp dword ptr [esp + 028h]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 034h]
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 068h]
faddp st(1), st(0)
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 024h]
fdivp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 068h]
fsub dword ptr [esp + 01Ch]
fst dword ptr [esp + 048h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_54a788
fld dword ptr [ebp + 09Ch]
mov eax, dword ptr [edi + 01Ch]
fadd dword ptr [edi + 09Ch]
shr eax, 0Ch
test al, 1
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 030h]
je short loc_54b681
fld dword ptr [esp + 01Ch]
jmp short loc_54b68d
loc_54b681:
fld dword ptr [esp + 048h]
fmul dword ptr [esp + 030h]
fsubr dword ptr [esp + 01Ch]
loc_54b68d:
mov ecx, dword ptr [ebp + 01Ch]
shr ecx, 0Ch
test cl, 1
je short loc_54b69e
fld dword ptr [esp + 01Ch]
jmp short loc_54b6ae
loc_54b69e:
fld dword ptr [esp + 034h]
fsub dword ptr [esp + 01Ch]
fmul dword ptr [esp + 030h]
fsubr dword ptr [esp + 01Ch]
loc_54b6ae:
mov eax, dword ptr [esp + 0ACh]
fxch st(1)
fsub dword ptr [esp + 068h]
mov edx, dword ptr [esp + 0B0h]
fmul dword ptr [esp + 024h]
fstp dword ptr [eax]
fsub dword ptr [esp + 034h]
fmul dword ptr [esp + 028h]
fchs
fld st(0)
fstp dword ptr [edx]
fld dword ptr [eax]
fdiv dword ptr [esp + 058h]
fld st(0)
fmul dword ptr [ebx]
fstp dword ptr [esp + 010h]
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 04Ch], eax
fld st(0)
fmul dword ptr [ebx + 4]
fstp dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 014h]
fmul dword ptr [ebx + 8]
mov dword ptr [esp + 050h], ecx
fstp dword ptr [esp + 018h]
mov edx, dword ptr [esp + 018h]
fdiv dword ptr [esp + 06Ch]
mov dword ptr [esp + 054h], edx
fchs
fld st(0)
fmul dword ptr [ebx]
fstp dword ptr [esp + 07Ch]
mov eax, dword ptr [esp + 07Ch]
mov dword ptr [esp + 038h], eax
fld st(0)
fmul dword ptr [ebx + 4]
fstp dword ptr [esp + 080h]
mov ecx, dword ptr [esp + 080h]
fmul dword ptr [ebx + 8]
mov dword ptr [esp + 03Ch], ecx
mov cl, byte ptr [edi + 036h]
mov al, cl
fstp dword ptr [esp + 084h]
mov edx, dword ptr [esp + 084h]
and al, 7
cmp al, 2
mov dword ptr [esp + 040h], edx
jne near ptr loc_54b825
mov edx, dword ptr [edi + 01Ch]
shr edx, 0Ch
test dl, 1
jne near ptr loc_54b825
fld dword ptr [esi + 018h]
fcomp dword ptr ds:[unk_858cb0]
fnstsw ax
test ah, 5
jp short loc_54b78a
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c24]
fstp dword ptr [esp + 054h]
loc_54b78a:
test cl, 0F8h
jne short loc_54b7b9
fld dword ptr [esp + 05Ch]
fmul dword ptr ds:[unk_858c98]
fstp dword ptr [esp + 05Ch]
fld dword ptr [esp + 060h]
fmul dword ptr ds:[unk_858c98]
fstp dword ptr [esp + 060h]
fld dword ptr [esp + 064h]
fmul dword ptr ds:[unk_858c98]
fstp dword ptr [esp + 064h]
loc_54b7b9:
mov al, byte ptr ds:[_ZN6CWorld22bNoMoreCollisionTorqueE]
test al, al
je short loc_54b825
fld dword ptr [esp + 04Ch]
mov ecx, dword ptr [esp + 05Ch]
fmul dword ptr ds:[unk_858ee4]
mov edx, dword ptr [esp + 060h]
sub esp, 0Ch
mov eax, esp
fstp dword ptr [esp + 01Ch]
mov dword ptr [eax], ecx
fld dword ptr [esp + 05Ch]
mov ecx, dword ptr [esp + 070h]
fmul dword ptr ds:[unk_858ee4]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 01Ch]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 060h]
mov ecx, dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858ee4]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
fstp dword ptr [esp + 030h]
mov eax, dword ptr [esp + 030h]
mov dword ptr [edx + 4], ecx
mov ecx, edi
mov dword ptr [edx + 8], eax
call near ptr sub_543220
loc_54b825:
mov cl, byte ptr [ebp + 036h]
mov dl, cl
and dl, 7
cmp dl, 2
jne near ptr loc_54b909
mov eax, dword ptr [ebp + 01Ch]
shr eax, 0Ch
test al, 1
jne near ptr loc_54b909
fld dword ptr [esi + 018h]
fmul dword ptr ds:[fMinusOne]
fcomp dword ptr ds:[unk_858cb0]
fnstsw ax
test ah, 5
jp short loc_54b86b
fld dword ptr [esp + 084h]
fmul dword ptr ds:[unk_858c24]
fstp dword ptr [esp + 040h]
loc_54b86b:
test cl, 0F8h
jne short loc_54b89a
fld dword ptr [esp + 070h]
fmul dword ptr ds:[unk_858c98]
fstp dword ptr [esp + 070h]
fld dword ptr [esp + 074h]
fmul dword ptr ds:[unk_858c98]
fstp dword ptr [esp + 074h]
fld dword ptr [esp + 078h]
fmul dword ptr ds:[unk_858c98]
fstp dword ptr [esp + 078h]
loc_54b89a:
mov al, byte ptr ds:[_ZN6CWorld22bNoMoreCollisionTorqueE]
test al, al
je short loc_54b909
fld dword ptr [esp + 038h]
mov edx, dword ptr [esp + 070h]
fmul dword ptr ds:[unk_858ee4]
mov eax, dword ptr [esp + 074h]
sub esp, 0Ch
mov ecx, esp
fstp dword ptr [esp + 01Ch]
mov dword ptr [ecx], edx
fld dword ptr [esp + 048h]
mov edx, dword ptr [esp + 084h]
fmul dword ptr ds:[unk_858ee4]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 01Ch]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 04Ch]
mov edx, dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858ee4]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
fstp dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 030h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov ecx, ebp
call near ptr sub_543220
loc_54b909:
test byte ptr [edi + 040h], 4
jne short loc_54b94a
mov eax, dword ptr [esp + 05Ch]
mov ecx, dword ptr [esp + 060h]
push 1
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 074h]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 05Ch]
mov eax, dword ptr [esp + 060h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 070h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, edi
call near ptr _ZN9CPhysical10ApplyForceE7CVectorS0_b
loc_54b94a:
test byte ptr [ebp + 040h], 4
jne near ptr loc_54b9db
mov eax, dword ptr [ebp + 01Ch]
shr eax, 5
test al, 1
je short loc_54b99d
lea ecx, [ebp + 044h]
push 0BF800000h
call near ptr CVector__Scale_1
lea ecx, [ebp + 050h]
push 0BF800000h
call near ptr CVector__Scale_1
mov ecx, ebp
call near ptr _ZN9CPhysical10ApplySpeedEv
push 0BF800000h
lea ecx, [ebp + 044h]
call near ptr CVector__Scale_1
push 0BF800000h
lea ecx, [ebp + 050h]
call near ptr CVector__Scale_1
and dword ptr [ebp + 01Ch], 0FFFFFFDFh
loc_54b99d:
mov edx, dword ptr [esp + 070h]
mov eax, dword ptr [esp + 074h]
push 1
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 088h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 048h]
mov edx, dword ptr [esp + 04Ch]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 05Ch]
loc_54b9ce:
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov ecx, ebp
call near ptr _ZN9CPhysical10ApplyForceE7CVectorS0_b
loc_54b9db:
mov edx, dword ptr [esp + 0ACh]
fld dword ptr [edx]
push 0
fdiv dword ptr [esp + 028h]
push 0
push 03F800000h
push ecx
xor eax, eax
mov al, byte ptr [esi + 023h]
xor ecx, ecx
mov cl, byte ptr [esi + 020h]
fstp dword ptr [esp]
push ebx
push esi
push eax
push ecx
push ebp
mov ecx, offset AudioEngine
push edi
call near ptr sub_506eb0
mov edx, dword ptr [esp + 0B0h]
fld dword ptr [edx]
push 0
fdiv dword ptr [esp + 02Ch]
push 0
push 03F800000h
push ecx
xor eax, eax
mov al, byte ptr [esi + 020h]
xor ecx, ecx
mov cl, byte ptr [esi + 023h]
fstp dword ptr [esp]
push ebx
push esi
push eax
push ecx
push edi
mov ecx, offset AudioEngine
push ebp
call near ptr sub_506eb0
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 090h
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
