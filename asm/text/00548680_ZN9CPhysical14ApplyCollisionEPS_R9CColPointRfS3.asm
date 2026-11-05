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
extern MI_PARKINGMETER:byte
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z12CrossProductRK7CVectorS1_:near
extern _Z17FindPlayerVehicleib:near
extern _ZN4Fx_c19TriggerWaterHydrantER7CVector:near
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld22bNoMoreCollisionTorqueE:byte
extern _ZN7CObject12ObjectDamageEfP7CVectorS1_P7CEntity11eWeaponType:near
extern _ZN8CPickups15CreateSomeMoneyE7CVectori:near
extern _ZN9CPhysical10ApplyForceE7CVectorS0_b:near
extern _ZN9CPhysical14ApplyCollisionEP7CEntityR9CColPointRf:near
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern _ZN9CPhysical15AddToMovingListEv:near
extern _ZN9CPhysical8GetSpeedE7CVector:near
extern _ZNK4CPed8IsPlayerEv:near
extern _miFireHydrant:byte
extern _miParkingmeterG:byte
extern _rand:near
extern _scaleVector:near
extern _vectorOpPlus:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern g_fx:byte
extern sub_506eb0:near
extern sub_543220:near
extern sub_548320:near
extern sub_71af70:near
extern sub_71bc40:near
extern unk_858a48:byte
extern unk_858b3c:byte
extern unk_858b8c:byte
extern unk_858c24:byte
extern unk_858c98:byte
extern unk_858cb0:byte
extern unk_858ee4:byte
extern unk_85a308:byte
extern unk_85a7d0:byte
extern unk_8631f0:byte
extern unk_863c20:byte
extern unk_8cd7f8:byte
extern unk_8cd7fc:byte
extern unk_969166:byte
extern unk_b7ced8:byte
public _ZN9CPhysical14ApplyCollisionEPS_R9CColPointRfS3_
public loc_5486db
public loc_5486f3
public loc_548730
public loc_548753
public loc_54876b
public loc_548779
public loc_54879b
public loc_5487c8
public loc_5487dc
public loc_5487e9
public loc_5487f7
public loc_548801
public loc_548874
public loc_5488b2
public loc_5488da
public loc_5488f1
public loc_5488f8
public loc_548911
public loc_54897f
public loc_54898d
public loc_548a23
public loc_548a67
public loc_548a75
public loc_548a98
public loc_548b5f
public loc_548b76
public loc_548c17
public loc_548c9b
public loc_548cb9
public loc_548d45
public loc_548d64
public loc_548d91
public loc_548e46
public loc_548e85
public loc_548e94
public loc_548e98
public loc_548e9f
public loc_548eeb
public loc_548f3e
public loc_548f45
public loc_548f77
public loc_548f87
public loc_548f9d
public loc_548fb3
public loc_548fe0
public loc_548ff8
public loc_548fff
public loc_549091
public loc_5490b1
public loc_5490cf
public loc_5490ea
public loc_5490f4
public loc_5490fe
public loc_549102
public loc_549107
public loc_549149
public loc_549155
public loc_5491de
public loc_5491fb
public loc_54920b
public loc_549258
public loc_5492ac
public loc_5492bb
public loc_5492cc
public loc_549390
public loc_549394
public loc_549443
public loc_54948b
public loc_5494b0
public loc_5494d0
public loc_549514
public loc_549520
public loc_549531
public loc_549541
public loc_5495dc
public loc_5495f8
public loc_549614
public loc_549634
public loc_549672
public loc_5496e9
public loc_549791
public loc_549836
public loc_54987e
public loc_5498fe
public loc_54990a
public loc_54991b
public loc_54992b
public loc_5499e2
public loc_549a1f
public loc_549a79
public loc_549a95
public loc_549aa6
public loc_549ac6
public loc_549b3d
public loc_549c17
public loc_549c89
public loc_549d31
public loc_549d79
public loc_549df9
public loc_549e41
public loc_549eb8
public loc_549ec4
public loc_549ed5
public loc_549ee5
public loc_549fcc
public loc_549ffb
public loc_54a067
public loc_54a0b7
public loc_54a0e6
public loc_54a155
public loc_54a185
public loc_54a1ab
public loc_54a1ef
public loc_54a207
public loc_54a245
.text segment byte public use32 'CODE'
_ZN9CPhysical14ApplyCollisionEPS_R9CColPointRfS3_:
sub esp, 090h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 0A0h]
mov eax, dword ptr [esi + 040h]
test al, 010h
push edi
mov edi, ecx
mov dword ptr [esp + 040h], 03F800000h
mov byte ptr [esp + 01Fh], 0
mov byte ptr [esp + 047h], 0
mov byte ptr [esp + 05Bh], 0
je short loc_5486db
mov ecx, dword ptr [edi + 040h]
test cl, 020h
jne short loc_5486db
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 3
mov dword ptr [esp + 068h], 041200000h
jne short loc_5486f3
cmp dword ptr [esi + 0568h], edi
jne short loc_5486f3
mov byte ptr [esp + 047h], 1
jmp short loc_5486f3
loc_5486db:
mov ecx, dword ptr [edi + 040h]
test cl, 1
mov dword ptr [esp + 068h], 040000000h
jne short loc_5486f3
mov dword ptr [esp + 068h], 03F800000h
loc_5486f3:
test cl, 010h
je near ptr loc_54879b
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 3
jne short loc_54876b
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_54876b
mov al, byte ptr [esi + 036h]
mov cl, al
and cl, 7
cmp cl, 2
jne short loc_54876b
shr al, 3
cmp al, 4
je short loc_548730
cmp al, 5
je short loc_548730
mov eax, dword ptr [edi + 01Ch]
test ah, 010h
je short loc_54876b
loc_548730:
fld dword ptr [esi + 08Ch]
fsub dword ptr ds:[unk_8631f0]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_548753
fstp st(0)
fld dword ptr ds:[fZero]
loc_548753:
fmul dword ptr ds:[unk_85a7d0]
fadd dword ptr ds:[fOne]
fdivr dword ptr ds:[fOne]
fstp dword ptr [esp + 040h]
jmp short loc_548779
loc_54876b:
test byte ptr [esi + 040h], 020h
jne short loc_548779
mov dword ptr [esp + 040h], 041200000h
loc_548779:
mov dl, byte ptr [edi + 036h]
and dl, 7
cmp dl, 3
jne short loc_5487dc
cmp dword ptr [edi + 0568h], esi
jne short loc_5487dc
mov byte ptr [esp + 01Fh], 1
mov dword ptr [esp + 040h], 041200000h
jmp short loc_5487dc
loc_54879b:
mov cl, byte ptr [edi + 036h]
and cl, 7
cmp cl, 2
jne short loc_5487c8
mov ecx, dword ptr [edi + 04C8h]
test ecx, ecx
je short loc_5487c8
fld dword ptr [ecx + 08Ch]
fadd dword ptr [edi + 08Ch]
fdiv dword ptr [edi + 08Ch]
fstp dword ptr [esp + 040h]
jmp short loc_5487dc
loc_5487c8:
test al, 1
mov dword ptr [esp + 040h], 040000000h
jne short loc_5487dc
mov dword ptr [esp + 040h], 03F800000h
loc_5487dc:
mov eax, dword ptr [esi + 040h]
test al, 4
mov bl, 040h
je short loc_5487e9
test al, 8
je short loc_5487f7
loc_5487e9:
mov ecx, dword ptr [esi + 0FCh]
test ecx, ecx
je short loc_548801
db 084h,0C3h ; test bl, al
jne short loc_548801
loc_5487f7:
mov byte ptr [esp + 05Bh], 1
mov byte ptr [esp + 01Fh], 0
loc_548801:
mov eax, dword ptr [edi + 014h]
lea edx, [edi + 0A4h]
push edx
push eax
lea ecx, [esp + 090h]
push ecx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov eax, dword ptr [esi + 014h]
lea edx, [esi + 0A4h]
push edx
push eax
lea ecx, [esp + 0A8h]
push ecx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov al, byte ptr [edi + 040h]
add esp, 018h
db 084h,0C3h ; test bl, al
je short loc_548874
mov dword ptr [esp + 010h], 0
mov edx, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], 0
mov eax, dword ptr [esp + 014h]
mov dword ptr [esp + 018h], 0
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esp + 088h], edx
mov dword ptr [esp + 08Ch], eax
mov dword ptr [esp + 090h], ecx
loc_548874:
test byte ptr [esi + 040h], bl
je short loc_5488b2
mov dword ptr [esp + 010h], 0
mov edx, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], 0
mov eax, dword ptr [esp + 014h]
mov dword ptr [esp + 018h], 0
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esp + 094h], edx
mov dword ptr [esp + 098h], eax
mov dword ptr [esp + 09Ch], ecx
loc_5488b2:
mov al, byte ptr [edi + 036h]
mov ebp, dword ptr [esp + 0A8h]
and al, 7
cmp al, 2
mov ecx, 0100h
jne short loc_5488da
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 4
jne short loc_5488da
test dword ptr [esi + 0140h], ecx
jne short loc_5488f1
loc_5488da:
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 2
jne short loc_5488f8
cmp al, 4
jne short loc_5488f8
test dword ptr [edi + 0140h], ecx
je short loc_5488f8
loc_5488f1:
mov dword ptr [ebp + 018h], 0
loc_5488f8:
mov eax, dword ptr [esi + 01Ch]
test al, 4
mov ebx, dword ptr [esp + 0ACh]
jne short loc_548911
test eax, 040000h
je near ptr loc_548a98
loc_548911:
mov al, byte ptr [esp + 05Bh]
test al, al
jne near ptr loc_548a98
test byte ptr [edi + 040h], 010h
je near ptr loc_548b76
fld dword ptr [edi + 04Ch]
fmul dword ptr [ebp + 018h]
fld dword ptr [edi + 048h]
fmul dword ptr [ebp + 014h]
faddp st(1), st(0)
fld dword ptr [ebp + 010h]
fmul dword ptr [edi + 044h]
faddp st(1), st(0)
fst dword ptr [esp + 024h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_548a75
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 4
je short loc_54898d
test byte ptr [esi + 040h], 4
je short loc_54897f
mov ecx, dword ptr [esp + 0ACh]
push ecx
push ebp
push esi
mov ecx, edi
call near ptr _ZN9CPhysical14ApplyCollisionEP7CEntityR9CColPointRf
pop edi
pop esi
pop ebp
pop ebx
add esp, 090h
ret 010h
loc_54897f:
mov edx, dword ptr [esi]
push 0
mov ecx, esi
call dword ptr [edx + 010h]
jmp near ptr loc_548a75
loc_54898d:
fld dword ptr [esp + 024h]
mov eax, dword ptr [esp + 0B0h]
fmul dword ptr [edi + 08Ch]
fchs
fst dword ptr [ebx]
fstp dword ptr [eax]
mov al, byte ptr [esi + 040h]
test al, 4
jne near ptr loc_548b5f
mov ecx, dword ptr [esi + 0160h]
fld dword ptr [ecx + 014h]
fcomp dword ptr ds:[unk_863c20]
fnstsw ax
test ah, 5
jp near ptr loc_548b5f
fld dword ptr [ebx]
fcomp dword ptr [ecx + 014h]
fnstsw ax
test ah, 041h
jne near ptr loc_548b5f
push esi
call near ptr CEntity__isBreakable?
add esp, 4
test al, al
je short loc_548a23
push 0
sub esp, 0Ch
mov edx, esp
mov ecx, ebp
mov eax, dword ptr [ecx]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [edi + 044h]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [edi + 048h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [edi + 04Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [ebx]
push ecx
push esi
mov dword ptr [edx + 8], eax
call near ptr sub_71bc40
add esp, 024h
jmp short loc_548a75
loc_548a23:
test byte ptr [esi + 040h], 4
jne short loc_548a75
mov edx, dword ptr [esi]
push 0
mov ecx, esi
call dword ptr [edx + 010h]
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
mov ecx, dword ptr [eax + unk_b7ced8]
lea eax, [eax + unk_b7ced8]
add ecx, 2
mov dword ptr [eax], ecx
call near ptr _rand
cdq
mov ecx, 01Eh
idiv ecx
add edx, ecx
mov dword ptr [esp + 024h], edx
fild dword ptr [esp + 024h]
loc_548a67:
push ecx
fstp dword ptr [esp]
push 07Dh
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
loc_548a75:
mov eax, dword ptr [esi + 01Ch]
test al, 4
jne near ptr loc_548e85
test eax, 040000h
jne near ptr loc_548e85
test byte ptr [esi + 040h], 4
jne short loc_548a98
mov ecx, esi
call near ptr _ZN9CPhysical15AddToMovingListEv
loc_548a98:
mov eax, dword ptr [edi + 040h]
mov ecx, eax
shr ecx, 4
and ecx, 1
je near ptr loc_5492cc
mov edx, dword ptr [esi + 040h]
test dl, 010h
je near ptr loc_5492cc
test al, 4
fld dword ptr [edi + 04Ch]
fmul dword ptr [ebp + 018h]
lea ebx, [ebp + 010h]
fld dword ptr [edi + 048h]
mov ecx, dword ptr [edi + 08Ch]
fmul dword ptr [ebx + 4]
mov dword ptr [esp + 028h], ecx
mov ecx, dword ptr [esi + 08Ch]
mov dword ptr [esp + 02Ch], ecx
faddp st(1), st(0)
mov byte ptr [esp + 01Fh], 0
fld dword ptr [ebx]
fmul dword ptr [edi + 044h]
faddp st(1), st(0)
fld dword ptr [esi + 04Ch]
fmul dword ptr [ebx + 8]
fld dword ptr [esi + 048h]
fmul dword ptr [ebx + 4]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [ebx]
faddp st(1), st(0)
fstp dword ptr [esp + 030h]
jne near ptr loc_5490fe
test ah, 020h
jne near ptr loc_5490fe
test dl, 4
jne near ptr loc_5490f4
test dh, 020h
jne near ptr loc_5490f4
mov eax, dword ptr [edi + 0474h]
test eax, eax
jns near ptr loc_5490cf
fld dword ptr [esp + 028h]
fmul st(0), st(1)
fmul dword ptr ds:[unk_8cd7fc]
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 030h]
faddp st(1), st(0)
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_8cd7fc]
fadd dword ptr [esp + 02Ch]
fdivp st(1), st(0)
fstp dword ptr [esp + 020h]
jmp near ptr loc_549102
loc_548b5f:
push ebx
push ebp
push esi
mov ecx, edi
call near ptr _ZN9CPhysical14ApplyCollisionEP7CEntityR9CColPointRf
pop edi
pop esi
pop ebp
pop ebx
add esp, 090h
ret 010h
loc_548b76:
mov eax, dword ptr [edi + 014h]
fld dword ptr [ebp]
fsub dword ptr [eax + 030h]
add eax, 030h
sub esp, 0Ch
mov ebx, esp
fstp dword ptr [esp + 01Ch]
fld dword ptr [ebp + 4]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 020h]
fld dword ptr [ebp + 8]
mov ecx, dword ptr [esp + 020h]
fsub dword ptr [eax + 8]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [ebx], eax
mov dword ptr [ebx + 4], ecx
fstp dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
mov dword ptr [esp + 05Ch], edx
mov dword ptr [ebx + 8], edx
lea edx, [esp + 01Ch]
mov dword ptr [esp + 058h], ecx
push edx
mov ecx, edi
mov dword ptr [esp + 058h], eax
call near ptr _ZN9CPhysical8GetSpeedE7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 064h], eax
test dword ptr [edi + 040h], 04000000h
mov dword ptr [esp + 05Ch], ecx
mov dword ptr [esp + 060h], edx
je short loc_548c17
mov cl, byte ptr [edi + 036h]
and cl, 7
cmp cl, 2
jne short loc_548c17
cmp byte ptr [ebp + 020h], 041h
jne short loc_548c17
mov edx, dword ptr [edi]
lea eax, [esp + 048h]
push eax
lea ecx, [esp + 014h]
push ecx
mov ecx, edi
call dword ptr [edx + 0C4h]
push eax
lea ecx, [esp + 060h]
call near ptr _vectorOpPlus
loc_548c17:
fld dword ptr [esp + 060h]
lea ebx, [ebp + 010h]
fmul dword ptr [ebx + 4]
fld dword ptr [esp + 064h]
fmul dword ptr [ebx + 8]
faddp st(1), st(0)
fld dword ptr [esp + 05Ch]
fmul dword ptr [ebx]
faddp st(1), st(0)
fst dword ptr [esp + 024h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_548a75
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 4
je short loc_548cb9
test byte ptr [esi + 040h], 4
jne short loc_548c9b
mov eax, dword ptr [esi]
push 0
mov ecx, esi
call dword ptr [eax + 010h]
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
mov ecx, dword ptr [eax + unk_b7ced8]
lea eax, [eax + unk_b7ced8]
add ecx, 2
mov dword ptr [eax], ecx
call near ptr _rand
cdq
mov ecx, 01Eh
idiv ecx
add edx, ecx
mov dword ptr [esp + 024h], edx
fild dword ptr [esp + 024h]
jmp near ptr loc_548a67
loc_548c9b:
mov edx, dword ptr [esp + 0ACh]
push edx
push ebp
push esi
mov ecx, edi
call near ptr _ZN9CPhysical14ApplyCollisionEP7CEntityR9CColPointRf
pop edi
pop esi
pop ebp
pop ebx
add esp, 090h
ret 010h
loc_548cb9:
fld dword ptr [esp + 048h]
push ebx
fsub dword ptr [esp + 08Ch]
lea eax, [esp + 014h]
push eax
lea ecx, [esp + 084h]
fstp dword ptr [esp + 018h]
push ecx
fld dword ptr [esp + 058h]
fsub dword ptr [esp + 098h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 05Ch]
fsub dword ptr [esp + 09Ch]
fstp dword ptr [esp + 024h]
call near ptr _Z12CrossProductRK7CVectorS1_
add esp, 0Ch
mov ecx, eax
call near ptr CVector__MagnitudeSqr
fdiv dword ptr [edi + 090h]
mov edx, dword ptr [edi + 01Ch]
shr edx, 0Ch
test dl, 1
mov edx, dword ptr [esp + 0ACh]
fld dword ptr ds:[fOne]
fdiv dword ptr [edi + 08Ch]
faddp st(1), st(0)
fdivr dword ptr ds:[fOne]
fstp dword ptr [esp + 054h]
je short loc_548d45
fld dword ptr [esp + 054h]
fmul dword ptr [esp + 024h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [edx]
jmp short loc_548d64
loc_548d45:
fld dword ptr [edi + 09Ch]
mov eax, dword ptr [esp + 0ACh]
fadd dword ptr ds:[fOne]
fmul dword ptr [esp + 054h]
fmul dword ptr [esp + 024h]
fchs
fstp dword ptr [eax]
loc_548d64:
mov ecx, dword ptr [edx]
fld dword ptr ds:[fOne]
mov eax, dword ptr [esp + 0B0h]
mov dword ptr [eax], ecx
mov cl, byte ptr [edi + 036h]
and cl, 7
cmp cl, 2
jne short loc_548d91
cmp dword ptr [edi + 0594h], 9
jne short loc_548d91
fstp st(0)
fld dword ptr ds:[unk_858b3c]
loc_548d91:
mov al, byte ptr [esi + 0144h]
test al, al
je near ptr loc_548e94
fmul dword ptr [edx]
fst dword ptr [esp + 024h]
fcomp dword ptr ds:[g_blendDist_]
fnstsw ax
test ah, 041h
jne near ptr loc_548e9f
mov edx, dword ptr [esp + 024h]
push 037h
push edi
push ebx
push ebp
push edx
mov ecx, esi
call near ptr _ZN7CObject12ObjectDamageEfP7CVectorS1_P7CEntity11eWeaponType
test byte ptr [esi + 01Ch], 1
jne near ptr loc_548e98
test byte ptr [edi + 040h], 4
jne short loc_548e46
mov eax, dword ptr [esi + 0160h]
fld dword ptr [eax + 018h]
push ecx
mov ecx, dword ptr [esp + 0B0h]
db 0DCh,0C0h ; fadd st(0), st(0)
mov edx, dword ptr [ecx]
lea eax, [esp + 014h]
fstp dword ptr [esp]
push edx
push ebx
push eax
call near ptr CVector__Scale_0
add esp, 0Ch
push eax
lea ecx, [esp + 084h]
push ecx
call near ptr _scaleVector
mov ecx, dword ptr [esp + 054h]
add esp, 0Ch
push 1
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 05Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 060h]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [eax]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov ecx, edi
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical10ApplyForceE7CVectorS0_b
loc_548e46:
mov ecx, dword ptr [esi + 0160h]
fld dword ptr [ecx + 018h]
mov edx, dword ptr [esp + 0ACh]
fdiv dword ptr [esp + 054h]
push 0
push 0
push 03F800000h
push ecx
xor eax, eax
mov al, byte ptr [ebp + 023h]
xor ecx, ecx
mov cl, byte ptr [ebp + 020h]
fmul dword ptr [edx]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp]
push ebx
push ebp
push eax
push ecx
push esi
push edi
mov ecx, offset AudioEngine
call near ptr sub_506eb0
loc_548e85:
xor al, al
pop edi
pop esi
pop ebp
pop ebx
add esp, 090h
ret 010h
loc_548e94:
fstp st(0)
jmp short loc_548e9f
loc_548e98:
mov edx, dword ptr [esp + 0ACh]
loc_548e9f:
test byte ptr [esi + 040h], 4
jne near ptr loc_549091
mov ecx, dword ptr [esi + 0160h]
fld dword ptr [ecx + 014h]
fcomp dword ptr ds:[unk_863c20]
fnstsw ax
test ah, 5
jp near ptr loc_549091
fld dword ptr [edx]
fcomp dword ptr [ecx + 014h]
fnstsw ax
test ah, 041h
je short loc_548eeb
mov eax, dword ptr [edi + 01Ch]
mov edx, eax
shr edx, 4
test dl, 1
je near ptr loc_549091
shr eax, 0Ch
test al, 1
je near ptr loc_549091
loc_548eeb:
push esi
call near ptr CEntity__isBreakable?
add esp, 4
test al, al
push 0
je short loc_548f3e
sub esp, 0Ch
mov ecx, esp
mov eax, ebp
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
sub esp, 0Ch
lea ecx, [edi + 044h]
mov eax, dword ptr [ecx]
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [esp + 0C8h]
mov eax, dword ptr [edx]
push eax
push esi
call near ptr sub_71bc40
add esp, 024h
jmp short loc_548f45
loc_548f3e:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 010h]
loc_548f45:
movsx eax, word ptr [esi + 022h]
movzx ecx, word ptr ds:[_miFireHydrant]
cmp eax, ecx
jne short loc_548f87
test byte ptr [esi + 0140h], 040h
jne short loc_548f87
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_548f77
add eax, 030h
push eax
mov ecx, offset g_fx
call near ptr _ZN4Fx_c19TriggerWaterHydrantER7CVector
jmp near ptr loc_548ff8
loc_548f77:
lea eax, [esi + 4]
push eax
mov ecx, offset g_fx
call near ptr _ZN4Fx_c19TriggerWaterHydrantER7CVector
jmp short loc_548ff8
loc_548f87:
movzx edx, word ptr ds:[MI_PARKINGMETER]
cmp eax, edx
je short loc_548f9d
movzx ecx, word ptr ds:[_miParkingmeterG]
cmp eax, ecx
jne short loc_548fe0
loc_548f9d:
test byte ptr [esi + 0140h], 040h
jne short loc_548fe0
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ebx, [eax + 030h]
jne short loc_548fb3
lea ebx, [esi + 4]
loc_548fb3:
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
jmp short loc_548ff8
loc_548fe0:
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 4
jne short loc_548fff
mov edx, dword ptr [esi + 0160h]
mov al, byte ptr [edx + 01Fh]
test al, al
jne short loc_548fff
loc_548ff8:
or dword ptr [esi + 0140h], 040h
loc_548fff:
test byte ptr [edi + 040h], 4
jne near ptr loc_548a75
mov eax, dword ptr [esi + 0160h]
fld dword ptr [eax + 014h]
fcomp dword ptr ds:[unk_858a48]
fnstsw ax
test ah, 041h
jne near ptr loc_548a75
mov ecx, dword ptr [esp + 0ACh]
mov edx, dword ptr [ecx]
push edx
lea eax, [ebp + 010h]
push eax
mov eax, dword ptr ds:[unk_8cd7f8]
push eax
lea ecx, [esp + 01Ch]
push ecx
call near ptr CVector__Scale
add esp, 0Ch
push eax
lea edx, [esp + 084h]
push edx
call near ptr CVector__Scale_0
mov edx, dword ptr [esp + 054h]
add esp, 0Ch
push 1
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 05Ch]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 060h]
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
jmp near ptr loc_548a75
loc_549091:
push esi
call near ptr CEntity__isBreakable?
add esp, 4
test al, al
je short loc_5490b1
mov ecx, dword ptr [esp + 0ACh]
mov edx, dword ptr [ecx]
push edx
push esi
call near ptr sub_71af70
add esp, 8
loc_5490b1:
mov eax, dword ptr [esp + 0ACh]
push eax
push ebp
push esi
mov ecx, edi
call near ptr _ZN9CPhysical14ApplyCollisionEP7CEntityR9CColPointRf
pop edi
pop esi
pop ebp
pop ebx
add esp, 090h
ret 010h
loc_5490cf:
fld dword ptr [esp + 030h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_5490ea
mov edx, dword ptr [esp + 030h]
mov dword ptr [esp + 020h], edx
jmp short loc_549107
loc_5490ea:
mov dword ptr [esp + 020h], 0
jmp short loc_549107
loc_5490f4:
mov eax, dword ptr [esp + 030h]
mov dword ptr [esp + 020h], eax
jmp short loc_549107
loc_5490fe:
fst dword ptr [esp + 020h]
loc_549102:
mov byte ptr [esp + 01Fh], 1
loc_549107:
fld dword ptr [esp + 020h]
fsubr st(0), st(1)
fst dword ptr [esp + 054h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_5492bb
fld dword ptr [esi + 09Ch]
mov ecx, dword ptr [edi + 01Ch]
fadd dword ptr [edi + 09Ch]
shr ecx, 0Ch
test cl, 1
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 024h]
je short loc_549149
fld dword ptr [esp + 020h]
jmp short loc_549155
loc_549149:
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 054h]
fsubr dword ptr [esp + 020h]
loc_549155:
mov edx, dword ptr [esp + 0ACh]
fsubrp st(1), st(0)
fmul dword ptr [esp + 028h]
fld st(0)
fstp dword ptr [edx]
mov eax, dword ptr [edi + 040h]
test al, 4
fld st(0)
fmul dword ptr [ebx]
fstp dword ptr [esp + 010h]
fld st(0)
fmul dword ptr [ebx + 4]
fstp dword ptr [esp + 014h]
fmul dword ptr [ebx + 8]
fstp dword ptr [esp + 018h]
jne short loc_5491de
test ah, 020h
jne short loc_5491de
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
mov edx, dword ptr [esp + 0ACh]
fld dword ptr [edx]
push 0
fdiv dword ptr [esp + 02Ch]
push 0
push 03F800000h
push ecx
xor eax, eax
mov al, byte ptr [ebp + 023h]
xor ecx, ecx
mov cl, byte ptr [ebp + 020h]
fstp dword ptr [esp]
push ebx
push ebp
push eax
push ecx
push esi
push edi
mov ecx, offset AudioEngine
call near ptr sub_506eb0
loc_5491de:
mov al, byte ptr [esp + 01Fh]
test al, al
je near ptr loc_5492ac
mov edx, dword ptr [esi + 01Ch]
shr edx, 0Ch
test dl, 1
je short loc_5491fb
fld dword ptr [esp + 020h]
jmp short loc_54920b
loc_5491fb:
fld dword ptr [esp + 030h]
fsub dword ptr [esp + 020h]
fmul dword ptr [esp + 024h]
fsubr dword ptr [esp + 020h]
loc_54920b:
fsub dword ptr [esp + 030h]
mov eax, dword ptr [esp + 0B0h]
fmul dword ptr [esp + 02Ch]
fchs
fld st(0)
fstp dword ptr [eax]
mov eax, dword ptr [esi + 040h]
test al, 4
fchs
fld st(0)
fmul dword ptr [ebx]
fstp dword ptr [esp + 010h]
fld st(0)
fmul dword ptr [ebx + 4]
fstp dword ptr [esp + 014h]
fmul dword ptr [ebx + 8]
fstp dword ptr [esp + 018h]
jne short loc_5492ac
test ah, 020h
jne short loc_5492ac
mov ecx, dword ptr [esi + 01Ch]
shr ecx, 5
test cl, 1
je short loc_549258
mov ecx, esi
call near ptr sub_548320
loc_549258:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 024h]
mov dword ptr [edx + 4], ecx
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
mov ecx, dword ptr [esp + 0B0h]
fld dword ptr [ecx]
push 0
fdiv dword ptr [esp + 030h]
push 0
push 03F800000h
push ecx
xor edx, edx
mov dl, byte ptr [ebp + 020h]
xor eax, eax
mov al, byte ptr [ebp + 023h]
mov ecx, offset AudioEngine
fstp dword ptr [esp]
push ebx
push ebp
push edx
push eax
push edi
push esi
call near ptr sub_506eb0
loc_5492ac:
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 090h
ret 010h
loc_5492bb:
fstp st(0)
xor al, al
pop edi
pop esi
pop ebp
pop ebx
add esp, 090h
ret 010h
loc_5492cc:
test ecx, ecx
fld dword ptr [ebp]
je near ptr loc_5496e9
mov eax, dword ptr [esi + 014h]
fsub dword ptr [eax + 030h]
add eax, 030h
sub esp, 0Ch
mov ebx, esp
fstp dword ptr [esp + 01Ch]
fld dword ptr [ebp + 4]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 020h]
fld dword ptr [ebp + 8]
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
mov ecx, esi
mov dword ptr [esp + 080h], eax
mov dword ptr [esp + 088h], edx
mov dword ptr [ebx + 8], edx
call near ptr _ZN9CPhysical8GetSpeedE7CVector
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 034h], edx
mov edx, dword ptr [eax + 8]
test dword ptr [esi + 040h], 04000000h
mov dword ptr [esp + 038h], ecx
mov dword ptr [esp + 03Ch], edx
je short loc_549390
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 2
jne short loc_549390
cmp byte ptr [ebp + 023h], 041h
jne short loc_549390
mov edx, dword ptr [esi]
lea eax, [esp + 070h]
push eax
lea ecx, [esp + 014h]
push ecx
mov ecx, esi
call dword ptr [edx + 0C4h]
fld dword ptr [esp + 034h]
fadd dword ptr [eax]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 038h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 03Ch]
fadd dword ptr [eax + 8]
jmp short loc_549394
loc_549390:
fld dword ptr [esp + 03Ch]
loc_549394:
fld dword ptr [edi + 04Ch]
lea ebx, [ebp + 010h]
fmul dword ptr [ebx + 8]
mov al, byte ptr [esi + 040h]
test al, 020h
fld dword ptr [edi + 048h]
fmul dword ptr [ebx + 4]
push ebx
faddp st(1), st(0)
fld dword ptr [edi + 044h]
fmul dword ptr [ebx]
faddp st(1), st(0)
fstp dword ptr [esp + 070h]
fmul dword ptr [ebx + 8]
fld dword ptr [esp + 03Ch]
fmul dword ptr [ebx + 4]
faddp st(1), st(0)
fld dword ptr [esp + 038h]
fmul dword ptr [ebx]
faddp st(1), st(0)
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 06Ch]
fmul dword ptr [edi + 08Ch]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 074h]
fsub dword ptr [esp + 098h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 078h]
fsub dword ptr [esp + 09Ch]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 07Ch]
fsub dword ptr [esp + 0A0h]
fstp dword ptr [esp + 01Ch]
je short loc_549443
lea edx, [esp + 014h]
push edx
lea eax, [esp + 084h]
push eax
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
fld dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [esp + 04Ch]
fmul dword ptr [esi + 090h]
fdivp st(1), st(0)
jmp short loc_54948b
loc_549443:
lea ecx, [esp + 014h]
push ecx
lea edx, [esp + 084h]
push edx
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
fld dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [esp + 04Ch]
fmul dword ptr [esi + 090h]
fdivp st(1), st(0)
fld dword ptr [esp + 04Ch]
fmul dword ptr [esi + 08Ch]
fdivr dword ptr ds:[fOne]
faddp st(1), st(0)
loc_54948b:
fdivr dword ptr ds:[fOne]
mov al, byte ptr [esp + 067h]
add esp, 0Ch
test al, al
fstp dword ptr [esp + 02Ch]
fstp st(0)
fstp st(0)
fstp st(0)
je short loc_5494b0
mov eax, dword ptr [esp + 030h]
mov dword ptr [esp + 020h], eax
jmp short loc_5494d0
loc_5494b0:
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 030h]
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 06Ch]
faddp st(1), st(0)
fld dword ptr [esp + 02Ch]
fadd dword ptr [esp + 028h]
fdivp st(1), st(0)
fstp dword ptr [esp + 020h]
loc_5494d0:
fld dword ptr [esp + 06Ch]
fsub dword ptr [esp + 020h]
fst dword ptr [esp + 054h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_548e85
fld dword ptr [esi + 09Ch]
mov ecx, dword ptr [edi + 01Ch]
fadd dword ptr [edi + 09Ch]
shr ecx, 0Ch
test cl, 1
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 024h]
je short loc_549514
fld dword ptr [esp + 020h]
jmp short loc_549520
loc_549514:
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 054h]
fsubr dword ptr [esp + 020h]
loc_549520:
mov edx, dword ptr [esi + 01Ch]
shr edx, 0Ch
test dl, 1
je short loc_549531
fld dword ptr [esp + 020h]
jmp short loc_549541
loc_549531:
fld dword ptr [esp + 030h]
fsub dword ptr [esp + 020h]
fmul dword ptr [esp + 024h]
fsubr dword ptr [esp + 020h]
loc_549541:
mov eax, dword ptr [esp + 0ACh]
fxch st(1)
fsub dword ptr [esp + 06Ch]
mov ecx, dword ptr [esp + 0B0h]
fmul dword ptr [esp + 028h]
fstp dword ptr [eax]
fsub dword ptr [esp + 030h]
fmul dword ptr [esp + 02Ch]
fchs
fld st(0)
fstp dword ptr [ecx]
fld dword ptr [eax]
fdiv dword ptr [esp + 068h]
fld st(0)
fmul dword ptr [ebx]
fstp dword ptr [esp + 034h]
mov edx, dword ptr [esp + 034h]
mov dword ptr [esp + 05Ch], edx
fld st(0)
fmul dword ptr [ebx + 4]
fstp dword ptr [esp + 038h]
mov eax, dword ptr [esp + 038h]
fmul dword ptr [ebx + 8]
mov dword ptr [esp + 060h], eax
test byte ptr [edi + 040h], 4
fstp dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 03Ch]
fdiv dword ptr [esp + 040h]
fchs
fld st(0)
fmul dword ptr [ebx]
fstp dword ptr [esp + 010h]
fld st(0)
fmul dword ptr [ebx + 4]
fstp dword ptr [esp + 014h]
fmul dword ptr [ebx + 8]
fstp dword ptr [esp + 018h]
jne short loc_549614
fld dword ptr [esp + 03Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_5495dc
mov dword ptr [esp + 064h], 0
mov ecx, dword ptr [esp + 064h]
loc_5495dc:
mov al, byte ptr [esp + 01Fh]
test al, al
je short loc_5495f8
fld dword ptr [esp + 05Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 05Ch]
fld dword ptr [esp + 060h]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 060h]
loc_5495f8:
mov eax, dword ptr [esp + 05Ch]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 06Ch]
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], ecx
mov ecx, edi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
loc_549614:
test byte ptr [esi + 040h], 4
jne short loc_549672
mov al, byte ptr [esp + 01Fh]
test al, al
jne short loc_549672
mov ecx, dword ptr [esi + 01Ch]
shr ecx, 5
test cl, 1
je short loc_549634
mov ecx, esi
call near ptr sub_548320
loc_549634:
mov eax, dword ptr [esp + 070h]
mov ecx, dword ptr [esp + 074h]
push 1
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 088h]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 024h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 034h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, esi
call near ptr _ZN9CPhysical10ApplyForceE7CVectorS0_b
loc_549672:
mov eax, dword ptr [esp + 0ACh]
fld dword ptr [eax]
push 0
fdiv dword ptr [esp + 02Ch]
push 0
push 03F800000h
push ecx
xor ecx, ecx
mov cl, byte ptr [ebp + 023h]
xor edx, edx
mov dl, byte ptr [ebp + 020h]
fstp dword ptr [esp]
push ebx
push ebp
push ecx
push edx
push esi
push edi
mov ecx, offset AudioEngine
call near ptr sub_506eb0
mov eax, dword ptr [esp + 0B0h]
fld dword ptr [eax]
push 0
fdiv dword ptr [esp + 030h]
push 0
push 03F800000h
push ecx
xor ecx, ecx
mov cl, byte ptr [ebp + 020h]
xor edx, edx
mov dl, byte ptr [ebp + 023h]
fstp dword ptr [esp]
push ebx
push ebp
push ecx
push edx
push edi
mov ecx, offset AudioEngine
push esi
call near ptr sub_506eb0
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 090h
ret 010h
loc_5496e9:
test byte ptr [esi + 040h], 010h
mov eax, dword ptr [edi + 014h]
je near ptr loc_549b3d
fsub dword ptr [eax + 030h]
add eax, 030h
sub esp, 0Ch
mov ebx, esp
fstp dword ptr [esp + 01Ch]
fld dword ptr [ebp + 4]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 020h]
fld dword ptr [ebp + 8]
mov ecx, dword ptr [esp + 020h]
fsub dword ptr [eax + 8]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [ebx], eax
mov dword ptr [esp + 054h], eax
fstp dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
mov dword ptr [ebx + 4], ecx
lea eax, [esp + 01Ch]
mov dword ptr [esp + 058h], ecx
push eax
mov ecx, edi
mov dword ptr [esp + 060h], edx
mov dword ptr [ebx + 8], edx
call near ptr _ZN9CPhysical8GetSpeedE7CVector
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 064h], eax
test dword ptr [edi + 040h], 04000000h
mov dword ptr [esp + 05Ch], ecx
mov dword ptr [esp + 060h], edx
je short loc_549791
mov cl, byte ptr [edi + 036h]
and cl, 7
cmp cl, 2
jne short loc_549791
cmp byte ptr [ebp + 020h], 041h
jne short loc_549791
mov edx, dword ptr [edi]
lea eax, [esp + 048h]
push eax
lea ecx, [esp + 014h]
push ecx
mov ecx, edi
call dword ptr [edx + 0C4h]
push eax
lea ecx, [esp + 060h]
call near ptr _vectorOpPlus
loc_549791:
fld dword ptr [esp + 060h]
lea ebx, [ebp + 010h]
fmul dword ptr [ebx + 4]
mov al, byte ptr [edi + 040h]
test al, 020h
fld dword ptr [esp + 064h]
fmul dword ptr [ebx + 8]
push ebx
faddp st(1), st(0)
fld dword ptr [esp + 060h]
fmul dword ptr [ebx]
faddp st(1), st(0)
fstp dword ptr [esp + 070h]
fld dword ptr [esi + 04Ch]
fmul dword ptr [ebx + 8]
fld dword ptr [esi + 048h]
fmul dword ptr [ebx + 4]
faddp st(1), st(0)
fld dword ptr [ebx]
fmul dword ptr [esi + 044h]
faddp st(1), st(0)
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 04Ch]
fsub dword ptr [esp + 08Ch]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 050h]
fsub dword ptr [esp + 090h]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 054h]
fsub dword ptr [esp + 094h]
fstp dword ptr [esp + 01Ch]
je short loc_549836
lea edx, [esp + 014h]
push edx
lea eax, [esp + 084h]
push eax
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
fld dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [esp + 074h]
fmul dword ptr [edi + 090h]
fdivp st(1), st(0)
jmp short loc_54987e
loc_549836:
lea ecx, [esp + 014h]
push ecx
lea edx, [esp + 084h]
push edx
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
fld dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [esp + 074h]
fmul dword ptr [edi + 090h]
fdivp st(1), st(0)
fld dword ptr [esp + 074h]
fmul dword ptr [edi + 08Ch]
fdivr dword ptr ds:[fOne]
faddp st(1), st(0)
loc_54987e:
fdivr dword ptr ds:[fOne]
add esp, 0Ch
fstp dword ptr [esp + 028h]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 040h]
fmul dword ptr [esi + 08Ch]
fst dword ptr [esp + 02Ch]
fmul dword ptr [esp + 030h]
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 06Ch]
faddp st(1), st(0)
fld dword ptr [esp + 02Ch]
fadd dword ptr [esp + 028h]
fdivp st(1), st(0)
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 06Ch]
fsub dword ptr [esp + 020h]
fst dword ptr [esp + 054h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_548e85
fld dword ptr [esi + 09Ch]
mov eax, dword ptr [edi + 01Ch]
fadd dword ptr [edi + 09Ch]
shr eax, 0Ch
test al, 1
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 024h]
je short loc_5498fe
fld dword ptr [esp + 020h]
jmp short loc_54990a
loc_5498fe:
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 054h]
fsubr dword ptr [esp + 020h]
loc_54990a:
mov ecx, dword ptr [esi + 01Ch]
shr ecx, 0Ch
test cl, 1
je short loc_54991b
fld dword ptr [esp + 020h]
jmp short loc_54992b
loc_54991b:
fld dword ptr [esp + 030h]
fsub dword ptr [esp + 020h]
fmul dword ptr [esp + 024h]
fsubr dword ptr [esp + 020h]
loc_54992b:
mov eax, dword ptr [esp + 0ACh]
fxch st(1)
fsub dword ptr [esp + 06Ch]
mov edx, dword ptr [esp + 0B0h]
fmul dword ptr [esp + 028h]
fstp dword ptr [eax]
fsub dword ptr [esp + 030h]
fmul dword ptr [esp + 02Ch]
fchs
fld st(0)
fstp dword ptr [edx]
fld dword ptr [eax]
fdiv dword ptr [esp + 068h]
fld st(0)
fmul dword ptr [ebx]
fstp dword ptr [esp + 07Ch]
fld st(0)
fmul dword ptr [ebx + 4]
fstp dword ptr [esp + 080h]
fmul dword ptr [ebx + 8]
fstp dword ptr [esp + 084h]
mov ecx, dword ptr [esp + 084h]
fdiv dword ptr [esp + 040h]
fchs
fld st(0)
fmul dword ptr [ebx]
fstp dword ptr [esp + 010h]
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 034h], eax
fld st(0)
fmul dword ptr [ebx + 4]
fstp dword ptr [esp + 014h]
mov edx, dword ptr [esp + 014h]
fmul dword ptr [ebx + 8]
mov dword ptr [esp + 038h], edx
fstp dword ptr [esp + 018h]
mov eax, dword ptr [esp + 018h]
mov dword ptr [esp + 03Ch], eax
test byte ptr [edi + 040h], 4
jne short loc_549a1f
mov al, byte ptr [esp + 047h]
test al, al
jne short loc_549a1f
fld dword ptr [esp + 084h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_5499e2
mov dword ptr [esp + 064h], 0
mov ecx, dword ptr [esp + 064h]
loc_5499e2:
mov eax, dword ptr [esp + 048h]
push 1
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 05Ch]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [esp + 060h]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 08Ch]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 09Ch]
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], ecx
mov ecx, edi
call near ptr _ZN9CPhysical10ApplyForceE7CVectorS0_b
loc_549a1f:
test byte ptr [esi + 040h], 4
jne near ptr loc_549ac6
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_549a79
fld dword ptr [esp + 06Ch]
mov dword ptr [esp + 03Ch], 0
fabs
fcomp qword ptr ds:[unk_85a308]
fnstsw ax
test ah, 5
jp short loc_549a79
fld dword ptr [esp + 034h]
mov dword ptr [esp + 03Ch], 0
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 038h]
loc_549a79:
mov al, byte ptr [esp + 047h]
test al, al
je short loc_549a95
fld dword ptr [esp + 034h]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 038h]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 038h]
loc_549a95:
mov eax, dword ptr [esi + 01Ch]
shr eax, 5
test al, 1
je short loc_549aa6
mov ecx, esi
call near ptr sub_548320
loc_549aa6:
mov edx, dword ptr [esp + 034h]
mov eax, dword ptr [esp + 038h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 048h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
loc_549ac6:
mov eax, dword ptr [esp + 0ACh]
fld dword ptr [eax]
push 0
fdiv dword ptr [esp + 02Ch]
push 0
push 03F800000h
push ecx
xor ecx, ecx
mov cl, byte ptr [ebp + 023h]
xor edx, edx
mov dl, byte ptr [ebp + 020h]
fstp dword ptr [esp]
push ebx
push ebp
push ecx
push edx
push esi
push edi
mov ecx, offset AudioEngine
call near ptr sub_506eb0
mov eax, dword ptr [esp + 0B0h]
fld dword ptr [eax]
push 0
fdiv dword ptr [esp + 030h]
push 0
push 03F800000h
push ecx
xor ecx, ecx
mov cl, byte ptr [ebp + 020h]
xor edx, edx
mov dl, byte ptr [ebp + 023h]
fstp dword ptr [esp]
push ebx
push ebp
push ecx
push edx
push edi
mov ecx, offset AudioEngine
push esi
call near ptr sub_506eb0
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 090h
ret 010h
loc_549b3d:
fsub dword ptr [eax + 030h]
add eax, 030h
sub esp, 0Ch
fstp dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 01Ch]
fld dword ptr [ebp + 4]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 020h]
fld dword ptr [ebp + 8]
mov edx, dword ptr [esp + 020h]
fsub dword ptr [eax + 8]
mov eax, dword ptr [esi + 014h]
add eax, 030h
mov dword ptr [esp + 054h], ecx
fstp dword ptr [esp + 024h]
mov ebx, dword ptr [esp + 024h]
fld dword ptr [ebp]
mov dword ptr [esp + 058h], edx
mov dword ptr [esp + 05Ch], ebx
fsub dword ptr [eax]
fstp dword ptr [esp + 01Ch]
fld dword ptr [ebp + 4]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 020h]
fld dword ptr [ebp + 8]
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
mov dword ptr [esp + 05Ch], edx
mov edx, dword ptr [eax + 8]
test dword ptr [edi + 040h], 04000000h
mov dword ptr [esp + 060h], ecx
mov dword ptr [esp + 064h], edx
je short loc_549c17
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 2
jne short loc_549c17
cmp byte ptr [ebp + 020h], 041h
jne short loc_549c17
mov edx, dword ptr [edi]
lea eax, [esp + 048h]
push eax
lea ecx, [esp + 014h]
push ecx
mov ecx, edi
call dword ptr [edx + 0C4h]
push eax
lea ecx, [esp + 060h]
call near ptr _vectorOpPlus
loc_549c17:
mov eax, dword ptr [esp + 070h]
mov ecx, dword ptr [esp + 074h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 084h]
mov dword ptr [edx + 4], ecx
lea ecx, [esp + 01Ch]
push ecx
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical8GetSpeedE7CVector
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 034h], edx
mov edx, dword ptr [eax + 8]
test dword ptr [esi + 040h], 04000000h
mov dword ptr [esp + 038h], ecx
mov dword ptr [esp + 03Ch], edx
je short loc_549c89
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 2
jne short loc_549c89
cmp byte ptr [ebp + 023h], 041h
jne short loc_549c89
mov edx, dword ptr [esi]
lea eax, [esp + 070h]
push eax
lea ecx, [esp + 014h]
push ecx
mov ecx, esi
call dword ptr [edx + 0C4h]
push eax
lea ecx, [esp + 038h]
call near ptr _vectorOpPlus
loc_549c89:
fld dword ptr [esp + 060h]
lea ebx, [ebp + 010h]
fmul dword ptr [ebx + 4]
mov al, byte ptr [edi + 040h]
test al, 020h
fld dword ptr [esp + 064h]
fmul dword ptr [ebx + 8]
push ebx
faddp st(1), st(0)
fld dword ptr [esp + 060h]
fmul dword ptr [ebx]
faddp st(1), st(0)
fstp dword ptr [esp + 070h]
fld dword ptr [esp + 040h]
fmul dword ptr [ebx + 8]
fld dword ptr [esp + 03Ch]
fmul dword ptr [ebx + 4]
faddp st(1), st(0)
fld dword ptr [esp + 038h]
fmul dword ptr [ebx]
faddp st(1), st(0)
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 04Ch]
fsub dword ptr [esp + 08Ch]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 050h]
fsub dword ptr [esp + 090h]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 054h]
fsub dword ptr [esp + 094h]
fstp dword ptr [esp + 01Ch]
je short loc_549d31
lea edx, [esp + 014h]
push edx
lea eax, [esp + 084h]
push eax
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
fld dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [esp + 074h]
fmul dword ptr [edi + 090h]
fdivp st(1), st(0)
jmp short loc_549d79
loc_549d31:
lea ecx, [esp + 014h]
push ecx
lea edx, [esp + 084h]
push edx
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
fld dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [esp + 074h]
fmul dword ptr [edi + 090h]
fdivp st(1), st(0)
fld dword ptr [esp + 074h]
fmul dword ptr [edi + 08Ch]
fdivr dword ptr ds:[fOne]
faddp st(1), st(0)
loc_549d79:
fdivr dword ptr ds:[fOne]
mov al, byte ptr [esi + 040h]
add esp, 0Ch
test al, 020h
push ebx
fstp dword ptr [esp + 02Ch]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 074h]
fsub dword ptr [esp + 098h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 078h]
fsub dword ptr [esp + 09Ch]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 07Ch]
fsub dword ptr [esp + 0A0h]
fstp dword ptr [esp + 01Ch]
je short loc_549df9
lea eax, [esp + 014h]
push eax
lea ecx, [esp + 084h]
push ecx
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
fld dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [esp + 04Ch]
fmul dword ptr [esi + 090h]
fdivp st(1), st(0)
jmp short loc_549e41
loc_549df9:
lea edx, [esp + 014h]
push edx
lea eax, [esp + 084h]
push eax
call near ptr _Z12CrossProductRK7CVectorS1_
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
fld dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [esp + 04Ch]
fmul dword ptr [esi + 090h]
fdivp st(1), st(0)
fld dword ptr [esp + 04Ch]
fmul dword ptr [esi + 08Ch]
fdivr dword ptr ds:[fOne]
faddp st(1), st(0)
loc_549e41:
fdivr dword ptr ds:[fOne]
add esp, 0Ch
fstp dword ptr [esp + 02Ch]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 02Ch]
fmul dword ptr [esp + 030h]
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 06Ch]
faddp st(1), st(0)
fld dword ptr [esp + 02Ch]
fadd dword ptr [esp + 028h]
fdivp st(1), st(0)
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 06Ch]
fsub dword ptr [esp + 020h]
fst dword ptr [esp + 054h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_548e85
fld dword ptr [esi + 09Ch]
mov ecx, dword ptr [edi + 01Ch]
fadd dword ptr [edi + 09Ch]
shr ecx, 0Ch
test cl, 1
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 024h]
je short loc_549eb8
fld dword ptr [esp + 020h]
jmp short loc_549ec4
loc_549eb8:
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 054h]
fsubr dword ptr [esp + 020h]
loc_549ec4:
mov edx, dword ptr [esi + 01Ch]
shr edx, 0Ch
test dl, 1
je short loc_549ed5
fld dword ptr [esp + 020h]
jmp short loc_549ee5
loc_549ed5:
fld dword ptr [esp + 030h]
fsub dword ptr [esp + 020h]
fmul dword ptr [esp + 024h]
fsubr dword ptr [esp + 020h]
loc_549ee5:
mov eax, dword ptr [esp + 0ACh]
fxch st(1)
fsub dword ptr [esp + 06Ch]
mov ecx, dword ptr [esp + 0B0h]
fmul dword ptr [esp + 028h]
fstp dword ptr [eax]
fsub dword ptr [esp + 030h]
fmul dword ptr [esp + 02Ch]
fchs
fld st(0)
fstp dword ptr [ecx]
fld dword ptr [eax]
fdiv dword ptr [esp + 068h]
fld st(0)
fmul dword ptr [ebx]
fstp dword ptr [esp + 010h]
mov edx, dword ptr [esp + 010h]
mov dword ptr [esp + 05Ch], edx
fld st(0)
fmul dword ptr [ebx + 4]
fstp dword ptr [esp + 014h]
mov eax, dword ptr [esp + 014h]
fmul dword ptr [ebx + 8]
mov dword ptr [esp + 060h], eax
fstp dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 018h]
fdiv dword ptr [esp + 040h]
mov dword ptr [esp + 064h], ecx
fchs
fld st(0)
fmul dword ptr [ebx]
fstp dword ptr [esp + 07Ch]
mov edx, dword ptr [esp + 07Ch]
mov dword ptr [esp + 034h], edx
fld st(0)
fmul dword ptr [ebx + 4]
fstp dword ptr [esp + 080h]
mov eax, dword ptr [esp + 080h]
fmul dword ptr [ebx + 8]
mov dword ptr [esp + 038h], eax
fstp dword ptr [esp + 084h]
mov ecx, dword ptr [esp + 084h]
mov dword ptr [esp + 03Ch], ecx
mov cl, byte ptr [edi + 036h]
mov dl, cl
and dl, 7
cmp dl, 2
jne near ptr loc_54a067
mov eax, dword ptr [edi + 01Ch]
shr eax, 0Ch
test al, 1
jne near ptr loc_54a067
test byte ptr [edi + 040h], 4
jne near ptr loc_54a067
fld dword ptr [ebp + 018h]
fcomp dword ptr ds:[unk_858cb0]
fnstsw ax
test ah, 5
jp short loc_549fcc
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c24]
fstp dword ptr [esp + 064h]
loc_549fcc:
test cl, 0F8h
jne short loc_549ffb
fld dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858c98]
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 04Ch]
fmul dword ptr ds:[unk_858c98]
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 050h]
fmul dword ptr ds:[unk_858c98]
fstp dword ptr [esp + 050h]
loc_549ffb:
mov al, byte ptr ds:[_ZN6CWorld22bNoMoreCollisionTorqueE]
test al, al
je short loc_54a067
fld dword ptr [esp + 05Ch]
mov edx, dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858ee4]
mov eax, dword ptr [esp + 04Ch]
sub esp, 0Ch
mov ecx, esp
fstp dword ptr [esp + 01Ch]
mov dword ptr [ecx], edx
fld dword ptr [esp + 06Ch]
mov edx, dword ptr [esp + 05Ch]
fmul dword ptr ds:[unk_858ee4]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 01Ch]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 070h]
mov edx, dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858ee4]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
fstp dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 030h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov ecx, edi
call near ptr sub_543220
loc_54a067:
mov cl, byte ptr [esi + 036h]
mov dl, cl
and dl, 7
cmp dl, 2
jne near ptr loc_54a155
mov eax, dword ptr [esi + 01Ch]
shr eax, 0Ch
test al, 1
jne near ptr loc_54a155
test byte ptr [esi + 040h], 4
jne near ptr loc_54a155
fld dword ptr [ebp + 018h]
fmul dword ptr ds:[fMinusOne]
fcomp dword ptr ds:[unk_858cb0]
fnstsw ax
test ah, 5
jp short loc_54a0b7
fld dword ptr [esp + 084h]
fmul dword ptr ds:[unk_858c24]
fstp dword ptr [esp + 03Ch]
loc_54a0b7:
test cl, 0F8h
jne short loc_54a0e6
fld dword ptr [esp + 070h]
fmul dword ptr ds:[unk_858c98]
fstp dword ptr [esp + 070h]
fld dword ptr [esp + 074h]
fmul dword ptr ds:[unk_858c98]
fstp dword ptr [esp + 074h]
fld dword ptr [esp + 078h]
fmul dword ptr ds:[unk_858c98]
fstp dword ptr [esp + 078h]
loc_54a0e6:
mov al, byte ptr ds:[_ZN6CWorld22bNoMoreCollisionTorqueE]
test al, al
je short loc_54a155
fld dword ptr [esp + 034h]
mov edx, dword ptr [esp + 070h]
fmul dword ptr ds:[unk_858ee4]
mov eax, dword ptr [esp + 074h]
sub esp, 0Ch
mov ecx, esp
fstp dword ptr [esp + 01Ch]
mov dword ptr [ecx], edx
fld dword ptr [esp + 044h]
mov edx, dword ptr [esp + 084h]
fmul dword ptr ds:[unk_858ee4]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 01Ch]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 048h]
mov edx, dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858ee4]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
fstp dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 030h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov ecx, esi
call near ptr sub_543220
loc_54a155:
mov al, byte ptr ds:[unk_969166]
test al, al
je short loc_54a1ab
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp eax, edi
jne short loc_54a185
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 2
jne short loc_54a185
cmp byte ptr [esi + 04A4h], dl
je short loc_54a185
and dword ptr [esi + 040h], 0FFFFFFFDh
loc_54a185:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp eax, esi
jne short loc_54a1ab
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 2
jne short loc_54a1ab
cmp byte ptr [edi + 04A4h], 2
je short loc_54a1ab
and dword ptr [edi + 040h], 0FFFFFFFDh
loc_54a1ab:
test byte ptr [edi + 040h], 4
jne short loc_54a1ef
mov edx, dword ptr [esp + 048h]
mov eax, dword ptr [esp + 04Ch]
push 1
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 060h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 06Ch]
mov edx, dword ptr [esp + 070h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 080h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov ecx, edi
call near ptr _ZN9CPhysical10ApplyForceE7CVectorS0_b
loc_54a1ef:
test byte ptr [esi + 040h], 4
jne short loc_54a245
mov edx, dword ptr [esi + 01Ch]
shr edx, 5
test dl, 1
je short loc_54a207
mov ecx, esi
call near ptr sub_548320
loc_54a207:
mov ecx, dword ptr [esp + 070h]
mov edx, dword ptr [esp + 074h]
push 1
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 088h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 048h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 058h]
mov dword ptr [edx + 4], ecx
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical10ApplyForceE7CVectorS0_b
loc_54a245:
mov ecx, dword ptr [esp + 0ACh]
fld dword ptr [ecx]
push 0
fdiv dword ptr [esp + 02Ch]
push 0
push 03F800000h
push ecx
xor edx, edx
mov dl, byte ptr [ebp + 023h]
xor eax, eax
mov al, byte ptr [ebp + 020h]
mov ecx, offset AudioEngine
fstp dword ptr [esp]
push ebx
push ebp
push edx
push eax
push esi
push edi
call near ptr sub_506eb0
mov ecx, dword ptr [esp + 0B0h]
fld dword ptr [ecx]
push 0
fdiv dword ptr [esp + 030h]
push 0
push 03F800000h
push ecx
xor edx, edx
mov dl, byte ptr [ebp + 020h]
xor eax, eax
mov al, byte ptr [ebp + 023h]
mov ecx, offset AudioEngine
fstp dword ptr [esp]
push ebx
push ebp
push edx
push eax
push edi
push esi
call near ptr sub_506eb0
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 090h
ret 010h
db 090h,090h,090h,090h
.text ends
end
