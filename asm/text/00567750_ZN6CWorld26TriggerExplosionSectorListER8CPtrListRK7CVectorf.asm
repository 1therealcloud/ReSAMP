.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEntity__isBreakable?:near
extern CPedDamageResponseCalculator__dtor:near
extern CVector__Scale_1:near
extern ColBox__set:near
extern _CEvent_85B2E0__destructor:near
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z11Multiply3x3RK7CVectorRK7CMatrix:near
extern _Z13FindPlayerPedi:near
extern _ZN10CColSphere3SetEfRK7CVectorhhh:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb:near
extern _ZN12CEventDamageD2Ev:near
extern _ZN28CPedDamageResponseCalculator21ComputeDamageResponseEP4CPedR18CPedDamageResponseb:near
extern _ZN28CPedDamageResponseCalculatorC2EPK7CEntityf11eWeaponType14ePedPieceTypesb:near
extern _ZN4CPed17GetLocalDirectionERK9CVector2D:near
extern _ZN4Fx_c19TriggerWaterHydrantER7CVector:near
extern _ZN6CCrime11ReportCrimeE10eCrimeTypeP7CEntityP4CPed:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CObject12ObjectDamageEfP7CVectorS1_P7CEntity11eWeaponType:near
extern _ZN7CObject12TryToExplodeEv:near
extern _ZN7CWeapon19GenerateDamageEventEP4CPedP7CEntity11eWeaponTypei14ePedPieceTypesi:near
extern _ZN8CCarCtrl26SwitchVehicleToRealPhysicsEP8CVehicle:near
extern _ZN8CVehicle13InflictDamageEP7CEntity11eWeaponTypef7CVector:near
extern _ZN9CPhysical10ApplyForceE7CVectorS0_b:near
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern _ZN9CPhysical14ApplyTurnForceE7CVectorS0_:near
extern _ZN9CPhysical15AddToMovingListEv:near
extern _ZN9CPhysical8GetSpeedE7CVector:near
extern _ZNK12CEventDamage10AffectsPedEP4CPed:near
extern __ftol2:near
extern _eh_handler_567750:near
extern _max:near
extern _max_0:near
extern _miBarBarrier10:byte
extern _miBarBarrier12:byte
extern _miFireHydrant:byte
extern _miKmbAtm3:byte
extern fOne:byte
extern fZero:byte
extern g_fx:byte
extern gravity:byte
extern sub_412130:near
extern sub_4afcf0:near
extern sub_71c1a0:near
extern unk_858b1c:byte
extern unk_858b3c:byte
extern unk_858b8c:byte
extern unk_858b90:byte
extern unk_858c58:byte
extern unk_858c84:byte
extern unk_858cc4:byte
extern unk_858fd8:byte
extern unk_858fdc:byte
extern unk_859f80:byte
extern unk_864f94:byte
extern unk_864f98:byte
extern unk_8cdf0c:byte
extern unk_8cdf10:byte
public _ZN6CWorld26TriggerExplosionSectorListER8CPtrListRK7CVectorffP7CEntityS6_bf
public loc_567785
public loc_567789
public loc_5677a5
public loc_5677a8
public loc_567804
public loc_56782d
public loc_567841
public loc_567886
public loc_5678ba
public loc_5678f9
public loc_567909
public loc_567921
public loc_567928
public loc_567957
public loc_567965
public loc_56798c
public loc_567996
public loc_5679b4
public loc_5679ca
public loc_567a1d
public loc_567a27
public loc_567a5b
public loc_567a5f
public loc_567aa0
public loc_567b7a
public loc_567b8e
public loc_567c12
public loc_567d8f
public loc_567dbf
public loc_567dcb
public loc_567dce
public loc_567e4a
public loc_567e59
public loc_567e7c
public loc_567f05
public loc_567f07
public loc_567f6d
public loc_567f86
public loc_567f8f
public loc_567f92
public loc_568008
public loc_5680da
public loc_5680e2
public loc_56811a
public loc_568122
public loc_568147
public loc_56818b
public loc_56818d
public loc_5681d0
public loc_5681ea
public loc_56820a
public loc_568293
public loc_56829b
public loc_5682ce
public loc_56830f
public loc_56831e
public loc_568349
public loc_568399
public loc_56839b
public loc_568457
public loc_568473
public loc_56847f
.text segment byte public use32 'CODE'
_ZN6CWorld26TriggerExplosionSectorListER8CPtrListRK7CVectorffP7CEntityS6_bf:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_567750
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
mov eax, dword ptr [eax]
sub esp, 0224h
test eax, eax
push ebp
push esi
push edi
je near ptr loc_56847f
mov ebp, dword ptr [esp + 0254h]
jmp short loc_567789
loc_567785:
mov eax, dword ptr [esp + 040h]
loc_567789:
mov esi, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [esi + 014h]
test eax, eax
mov ecx, dword ptr [esp + 0244h]
mov dword ptr [esp + 040h], edx
je short loc_5677a5
add eax, 030h
jmp short loc_5677a8
loc_5677a5:
lea eax, [esi + 4]
loc_5677a8:
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fstp dword ptr [esp + 034h]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 038h]
fld dword ptr [eax]
fsub dword ptr [ecx]
fst dword ptr [esp + 060h]
fmul dword ptr [esp + 060h]
fld dword ptr [esp + 038h]
fmul dword ptr [esp + 038h]
faddp st(1), st(0)
fld dword ptr [esp + 034h]
fmul dword ptr [esp + 034h]
faddp st(1), st(0)
fsqrt
fst dword ptr [esp + 028h]
fcomp dword ptr [esp + 0248h]
fnstsw ax
test ah, 5
jp near ptr loc_568473
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 4
jne short loc_567804
mov ecx, esi
call near ptr _ZN7CObject12TryToExplodeEv
loc_567804:
mov edx, dword ptr [esi + 040h]
mov ecx, edx
shr ecx, 017h
test cl, 1
jne near ptr loc_568473
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 3
jne short loc_56782d
mov ecx, dword ptr [esi + 046Ch]
test ch, 1
jne near ptr loc_568473
loc_56782d:
mov ecx, dword ptr [esi + 01Ch]
test cl, 4
jne short loc_567841
test ecx, 040000h
je near ptr loc_5679ca
loc_567841:
cmp al, 4
jne near ptr loc_5679b4
db 084h,0D0h ; test al, dl
jne near ptr loc_567928
mov edx, dword ptr [esi + 0160h]
fld dword ptr [esp + 024Ch]
fcomp dword ptr [edx + 014h]
fnstsw ax
test ah, 041h
je short loc_567886
movsx eax, word ptr [esi + 022h]
movzx ecx, word ptr ds:[_miBarBarrier10]
cmp eax, ecx
je short loc_567886
movzx edx, word ptr ds:[_miBarBarrier12]
cmp eax, edx
jne near ptr loc_567928
loc_567886:
push esi
call near ptr CEntity__isBreakable?
add esp, 4
test al, al
je short loc_5678ba
mov eax, dword ptr [esp + 0244h]
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
push esi
mov dword ptr [ecx + 8], eax
call near ptr sub_71c1a0
add esp, 010h
jmp short loc_567928
loc_5678ba:
mov edx, dword ptr [esi]
push 0
mov ecx, esi
call dword ptr [edx + 010h]
mov ecx, esi
call near ptr _ZN9CPhysical15AddToMovingListEv
movsx eax, word ptr [esi + 022h]
movzx ecx, word ptr ds:[_miFireHydrant]
cmp eax, ecx
jne short loc_567909
test byte ptr [esi + 0140h], 040h
jne short loc_567909
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_5678f9
add eax, 030h
push eax
mov ecx, offset g_fx
call near ptr _ZN4Fx_c19TriggerWaterHydrantER7CVector
jmp short loc_567921
loc_5678f9:
lea eax, [esi + 4]
push eax
mov ecx, offset g_fx
call near ptr _ZN4Fx_c19TriggerWaterHydrantER7CVector
jmp short loc_567921
loc_567909:
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 4
jne short loc_567928
mov eax, dword ptr [esi + 0160h]
mov cl, byte ptr [eax + 01Fh]
test cl, cl
jne short loc_567928
loc_567921:
or dword ptr [esi + 0140h], 040h
loc_567928:
movsx ecx, word ptr [esi + 022h]
movzx edx, word ptr ds:[_miKmbAtm3]
cmp ecx, edx
jne short loc_567957
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp ebp, eax
jne short loc_567957
fld dword ptr [esp + 0Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr dword ptr [esi + 0154h]
fstp dword ptr [esi + 0154h]
loc_567957:
mov eax, dword ptr [esi + 01Ch]
test al, 4
jne short loc_567965
test eax, 040000h
je short loc_5679ca
loc_567965:
fld dword ptr [esp + 0248h]
fsub dword ptr [esp + 028h]
fdiv dword ptr [esp + 0248h]
db 0DCh,0C0h ; fadd st(0), st(0)
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_56798c
fstp dword ptr [esp + 0Ch]
jmp short loc_567996
loc_56798c:
fstp st(0)
mov dword ptr [esp + 0Ch], 03F800000h
loc_567996:
fld dword ptr [esp + 0Ch]
push 033h
fmul dword ptr ds:[unk_858fd8]
push ebp
push 0
push 0
push ecx
mov ecx, esi
fstp dword ptr [esp]
call near ptr _ZN7CObject12ObjectDamageEfP7CVectorS1_P7CEntity11eWeaponType
jmp short loc_5679ca
loc_5679b4:
test byte ptr [esi + 01Ch], 1
je short loc_5679ca
mov eax, dword ptr [esi]
push 0
mov ecx, esi
call dword ptr [eax + 010h]
mov ecx, esi
call near ptr _ZN9CPhysical15AddToMovingListEv
loc_5679ca:
mov eax, dword ptr [esi + 01Ch]
test al, 4
jne near ptr loc_568473
test eax, 040000h
jne near ptr loc_568473
test al, 1
je near ptr loc_568473
fld dword ptr ds:[fOne]
fdiv dword ptr [esp + 0248h]
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 0248h]
fsub dword ptr [esp + 028h]
fmul dword ptr [esp + 030h]
db 0DCh,0C0h ; fadd st(0), st(0)
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_567a1d
fstp dword ptr [esp + 0Ch]
jmp short loc_567a27
loc_567a1d:
fstp st(0)
mov dword ptr [esp + 0Ch], 03F800000h
loc_567a27:
fld dword ptr [esi + 08Ch]
fmul dword ptr ds:[unk_864f98]
fmul dword ptr [esp + 0Ch]
fmul dword ptr [esp + 024Ch]
fstp dword ptr [esp + 02Ch]
fld dword ptr ds:[unk_858c58]
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 041h
jne short loc_567a5b
fld dword ptr ds:[unk_858c58]
jmp short loc_567a5f
loc_567a5b:
fld dword ptr [esp + 028h]
loc_567a5f:
fdivr dword ptr ds:[fOne]
fld dword ptr [esp + 034h]
fmul st(0), st(1)
fld st(1)
fmul dword ptr [esp + 038h]
fstp dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 03Ch]
fxch st(1)
fmul dword ptr [esp + 060h]
mov dword ptr [esp + 014h], ecx
fstp dword ptr [esp + 010h]
fst dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_567aa0
mov dword ptr [esp + 018h], 0
loc_567aa0:
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 2
jne near ptr loc_568008
cmp dword ptr [esi + 0594h], 0Ah
jne near ptr loc_567b7a
mov eax, dword ptr [esi + 0460h]
test eax, eax
je near ptr loc_567b7a
push 0
push 1
push 0
push 0
push 0
push 033h
push 0
push 0
lea edx, [esp + 030h]
push edx
lea eax, [esi + 044h]
push eax
push esi
lea ecx, [esp + 0220h]
call near ptr sub_4afcf0
mov ecx, dword ptr [esi + 0460h]
mov eax, dword ptr [ecx + 047Ch]
push 0
lea edx, [esp + 01F8h]
push edx
lea ecx, [eax + 068h]
mov dword ptr [esp + 0240h], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 010h]
lea edx, [esp + 06Ch]
mov dword ptr [esp + 070h], ecx
mov ecx, dword ptr [esi + 0460h]
push edx
mov dword ptr [esp + 070h], eax
call near ptr _ZN4CPed17GetLocalDirectionERK9CVector2D
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 025Ch]
push eax
push 3
fmul dword ptr ds:[unk_864f94]
call near ptr __ftol2
push eax
mov eax, dword ptr [esi + 0460h]
push 033h
push esi
push eax
call near ptr _ZN7CWeapon19GenerateDamageEventEP4CPedP7CEntity11eWeaponTypei14ePedPieceTypesi
add esp, 018h
lea ecx, [esp + 01F4h]
mov dword ptr [esp + 0238h], 0FFFFFFFFh
call near ptr _CEvent_85B2E0__destructor
loc_567b7a:
mov cl, byte ptr [esi + 036h]
and cl, 0F8h
cmp cl, 010h
jne short loc_567b8e
push esi
call near ptr _ZN8CCarCtrl26SwitchVehicleToRealPhysicsEP8CVehicle
add esp, 4
loc_567b8e:
fld dword ptr [esp + 0Ch]
sub esp, 0Ch
fmul dword ptr [esp + 0268h]
mov edx, esp
mov dword ptr [esp + 054h], 0
mov eax, dword ptr [esp + 054h]
fmul dword ptr ds:[unk_864f94]
mov dword ptr [edx], eax
mov dword ptr [esp + 058h], 0
mov ecx, dword ptr [esp + 058h]
mov dword ptr [edx + 4], ecx
push ecx
mov dword ptr [esp + 060h], 0
mov eax, dword ptr [esp + 060h]
mov dword ptr [edx + 8], eax
fstp dword ptr [esp]
push 033h
push ebp
mov ecx, esi
call near ptr _ZN8CVehicle13InflictDamageEP7CEntity11eWeaponTypef7CVector
mov al, byte ptr [esp + 0258h]
test al, al
je short loc_567c12
mov ax, word ptr [esi + 04DEh]
test ax, ax
jbe short loc_567c12
movzx ecx, ax
mov eax, 066666667h
imul ecx
sar edx, 2
mov ecx, edx
shr ecx, 01Fh
lea edx, [edx + ecx*1 + 1]
mov word ptr [esi + 04DEh], dx
loc_567c12:
fld dword ptr [esp + 060h]
mov eax, dword ptr [esi + 014h]
fchs
push 0FFh
fstp dword ptr [esp + 080h]
push 0
fld dword ptr [esp + 040h]
push 0
fchs
push eax
fstp dword ptr [esp + 090h]
fld dword ptr [esp + 044h]
lea eax, [esp + 08Ch]
fchs
push eax
lea ecx, [esp + 01E0h]
fstp dword ptr [esp + 098h]
push ecx
call near ptr _Z11Multiply3x3RK7CVectorRK7CMatrix
mov edx, dword ptr [esp + 040h]
add esp, 0Ch
push eax
push edx
lea ecx, [esp + 0120h]
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
mov ecx, esi
mov edi, eax
call near ptr _ZN7CEntity11GetColModelEv
push 0FFh
push 0
push 0
add edi, 0Ch
push edi
push eax
lea ecx, [esp + 01ECh]
call near ptr ColBox__set
lea eax, [esp + 044h]
push eax
lea ecx, [esp + 0B0h]
push ecx
lea edx, [esp + 01E0h]
push edx
lea eax, [esp + 0118h]
push eax
mov dword ptr [esp + 054h], 047C35000h
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 030h], 0
mov dword ptr [esp + 034h], 0
call near ptr sub_412130
add esp, 010h
test al, al
je near ptr loc_567f6d
mov eax, dword ptr [esi + 014h]
lea ecx, [esp + 0ACh]
push ecx
push eax
lea edx, [esp + 01BCh]
push edx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
fld dword ptr [esp + 0C8h]
mov ecx, dword ptr [eax]
fchs
fstp dword ptr [esp + 094h]
mov dword ptr [esp + 028h], ecx
mov edx, dword ptr [eax + 4]
fld dword ptr [esp + 0CCh]
fchs
mov dword ptr [esp + 02Ch], edx
mov eax, dword ptr [eax + 8]
lea ecx, [esp + 094h]
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [esi + 014h]
fstp dword ptr [esp + 098h]
fld dword ptr [esp + 0D0h]
push ecx
fchs
push eax
lea edx, [esp + 01D4h]
fstp dword ptr [esp + 0A4h]
push edx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 028h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 02Ch], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 030h], eax
fld dword ptr [esp + 030h]
fcomp dword ptr ds:[unk_858fdc]
add esp, 018h
fnstsw ax
test ah, 5
jp short loc_567d8f
mov dword ptr [esp + 018h], 0BE4CCCCDh
jmp short loc_567dbf
loc_567d8f:
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 5
jp short loc_567dbf
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_567dbf
fld dword ptr [esp + 018h]
fadd dword ptr ds:[unk_858cc4]
fstp dword ptr [esp + 018h]
loc_567dbf:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_567dcb
add eax, 030h
jmp short loc_567dce
loc_567dcb:
lea eax, [esi + 4]
loc_567dce:
fld dword ptr [esp + 01Ch]
fadd dword ptr [eax]
fld dword ptr [esp + 020h]
fadd dword ptr [eax + 4]
fld dword ptr [esp + 024h]
fadd dword ptr [eax + 8]
mov eax, dword ptr [esp + 0244h]
fstp dword ptr [esp + 0E0h]
fxch st(1)
fsub dword ptr [eax]
fstp dword ptr [esp + 0A0h]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 0E0h]
fsub dword ptr [eax + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [esp + 0A0h]
fmul dword ptr [esp + 0A0h]
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fsubr dword ptr [esp + 0248h]
fmul dword ptr [esp + 030h]
db 0DCh,0C0h ; fadd st(0), st(0)
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_567e4a
fstp st(0)
fld dword ptr ds:[fOne]
loc_567e4a:
cmp esi, dword ptr [esp + 0250h]
jne short loc_567e59
fmul dword ptr ds:[unk_8cdf10]
loc_567e59:
fld dword ptr [esi + 08Ch]
fdiv dword ptr ds:[unk_8cdf0c]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_567e7c
fstp st(0)
fld dword ptr ds:[fOne]
loc_567e7c:
mov edx, dword ptr [esp + 01Ch]
fmul st(0), st(1)
mov eax, dword ptr [esp + 020h]
sub esp, 0Ch
fmul dword ptr [esp + 0258h]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 030h]
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 018h]
lea eax, [esp + 01B4h]
mov dword ptr [ecx + 8], edx
fstp st(0)
push eax
mov ecx, esi
call near ptr _ZN9CPhysical8GetSpeedE7CVector
fld dword ptr [esp + 014h]
fmul dword ptr [eax + 4]
fld dword ptr [esp + 018h]
fmul dword ptr [eax + 8]
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [eax]
faddp st(1), st(0)
fmul dword ptr [esi + 08Ch]
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b3c]
fld st(1)
fcompp
fnstsw ax
test ah, 041h
jne short loc_567f05
fsubr dword ptr [esp + 0Ch]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne near ptr loc_567f86
mov dword ptr [esp + 0Ch], 0
loc_567f05:
fstp st(0)
loc_567f07:
fld dword ptr [esp + 010h]
mov al, byte ptr [esi + 040h]
test al, 4
fmul dword ptr [esp + 0Ch]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 0Ch]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 0Ch]
fstp dword ptr [esp + 018h]
jne short loc_567f6d
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 020h]
push 1
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 034h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 024h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 034h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov ecx, esi
call near ptr _ZN9CPhysical10ApplyForceE7CVectorS0_b
loc_567f6d:
cmp dword ptr [esi + 0594h], 4
jne near ptr loc_568473
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_567f8f
add eax, 030h
jmp short loc_567f92
loc_567f86:
fstp dword ptr [esp + 0Ch]
jmp near ptr loc_567f07
loc_567f8f:
lea eax, [esi + 4]
loc_567f92:
fld dword ptr [esp + 01Ch]
mov edx, dword ptr [esi]
fadd dword ptr [eax]
push 033h
lea ecx, [esp + 020h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 024h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 028h]
fadd dword ptr [eax + 8]
lea eax, [esp + 098h]
push eax
push ecx
fstp dword ptr [esp + 030h]
push ebp
fld dword ptr [esp + 0CCh]
push 0
fchs
push 0447A0000h
fstp dword ptr [esp + 0ACh]
mov ecx, esi
fld dword ptr [esp + 0D8h]
fchs
fstp dword ptr [esp + 0B0h]
fld dword ptr [esp + 0DCh]
fchs
fstp dword ptr [esp + 0B4h]
call dword ptr [edx + 0E0h]
jmp near ptr loc_568473
loc_568008:
cmp al, 3
jne near ptr loc_56831e
fld dword ptr [esp + 03Ch]
lea edx, [esp + 074h]
fchs
push edx
fld dword ptr [esp + 014h]
mov ecx, esi
fchs
fstp dword ptr [esp + 078h]
fstp dword ptr [esp + 07Ch]
call near ptr _ZN4CPed17GetLocalDirectionERK9CVector2D
mov ecx, dword ptr [esi + 0FCh]
test ecx, ecx
mov edi, eax
je near ptr loc_568122
mov al, byte ptr [ecx + 036h]
mov dl, al
and dl, 7
cmp dl, 2
jne near ptr loc_56811a
and al, 0F8h
cmp al, 028h
jne near ptr loc_56811a
push 0
push 3
push 033h
push 0447A0000h
push ebp
lea ecx, [esp + 0F8h]
call near ptr _ZN28CPedDamageResponseCalculatorC2EPK7CEntityf11eWeaponType14ePedPieceTypesb
mov eax, dword ptr [esi + 046Ch]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
shr eax, 8
and eax, 0FFFFFF01h
push eax
push 0
push edi
push 3
push 033h
push ecx
push ebp
lea ecx, [esp + 0180h]
mov dword ptr [esp + 0254h], 1
call near ptr _ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb
push esi
lea ecx, [esp + 0168h]
mov byte ptr [esp + 023Ch], 2
call near ptr _ZNK12CEventDamage10AffectsPedEP4CPed
test al, al
je short loc_5680da
push 1
lea edx, [esp + 01A0h]
push edx
push esi
lea ecx, [esp + 0F0h]
call near ptr _ZN28CPedDamageResponseCalculator21ComputeDamageResponseEP4CPedR18CPedDamageResponseb
jmp short loc_5680e2
loc_5680da:
mov byte ptr [esp + 01A6h], 1
loc_5680e2:
mov eax, dword ptr [esi + 047Ch]
push 0
lea ecx, [esp + 0168h]
push ecx
lea ecx, [eax + 068h]
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 0164h]
mov byte ptr [esp + 0238h], 1
call near ptr _ZN12CEventDamageD2Ev
lea ecx, [esp + 0E4h]
jmp near ptr loc_5682ce
loc_56811a:
test ecx, ecx
jne near ptr loc_56820a
loc_568122:
fld dword ptr [esi + 08Ch]
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 02Ch]
fcom dword ptr [esp + 030h]
fnstsw ax
test ah, 041h
jne short loc_568147
fstp st(0)
fld dword ptr [esp + 030h]
loc_568147:
fld dword ptr [esp + 014h]
fmul dword ptr [esi + 048h]
fld dword ptr [esp + 018h]
fmul dword ptr [esi + 04Ch]
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [esi + 044h]
faddp st(1), st(0)
fmul dword ptr [esi + 08Ch]
fld st(1)
db 0DCh,0C0h ; fadd st(0), st(0)
fld st(1)
fcompp
fnstsw ax
test ah, 041h
jne short loc_56818b
fxch st(1)
push ecx
fsub st(0), st(1)
fstp dword ptr [esp]
push 0
fstp st(0)
call near ptr _max_0
add esp, 8
jmp short loc_56818d
loc_56818b:
fstp st(0)
loc_56818d:
fld dword ptr [esp + 010h]
mov al, byte ptr [esi + 046Ch]
test al, 1
fmul st(0), st(1)
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fmul st(0), st(1)
fstp dword ptr [esp + 014h]
fmul dword ptr [esp + 018h]
je short loc_5681d0
test byte ptr [esi + 01Ch], 1
je short loc_5681d0
mov eax, dword ptr [esi + 046Ch]
fadd dword ptr ds:[unk_858b90]
and eax, 0FFFFFFFEh
mov dword ptr [esi + 046Ch], eax
fstp dword ptr [esp + 018h]
jmp short loc_5681ea
loc_5681d0:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [esi + 08Ch]
fmul dword ptr ds:[gravity]
fadd st(0), st(1)
fstp dword ptr [esp + 018h]
fstp st(0)
loc_5681ea:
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
loc_56820a:
fld dword ptr [esp + 0Ch]
push 0
fmul dword ptr ds:[unk_859f80]
push 3
push 033h
push ecx
fstp dword ptr [esp]
push ebp
lea ecx, [esp + 010Ch]
call near ptr _ZN28CPedDamageResponseCalculatorC2EPK7CEntityf11eWeaponType14ePedPieceTypesb
mov ecx, dword ptr [esi + 046Ch]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
shr ecx, 8
and ecx, 0FFFFFF01h
push ecx
push 0
push edi
push 3
push 033h
push edx
push ebp
lea ecx, [esp + 013Ch]
mov dword ptr [esp + 0254h], 3
call near ptr _ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb
push esi
lea ecx, [esp + 0124h]
mov byte ptr [esp + 023Ch], 4
call near ptr _ZNK12CEventDamage10AffectsPedEP4CPed
test al, al
je short loc_568293
push 1
lea eax, [esp + 015Ch]
push eax
push esi
lea ecx, [esp + 0104h]
call near ptr _ZN28CPedDamageResponseCalculator21ComputeDamageResponseEP4CPedR18CPedDamageResponseb
jmp short loc_56829b
loc_568293:
mov byte ptr [esp + 0162h], 1
loc_56829b:
mov eax, dword ptr [esi + 047Ch]
push 0
lea ecx, [esp + 0124h]
push ecx
lea ecx, [eax + 068h]
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 0120h]
mov byte ptr [esp + 0238h], 3
call near ptr _ZN12CEventDamageD2Ev
lea ecx, [esp + 0F8h]
loc_5682ce:
mov dword ptr [esp + 0238h], 0FFFFFFFFh
call near ptr CPedDamageResponseCalculator__dtor
test ebp, ebp
je near ptr loc_568473
mov dl, byte ptr [ebp + 036h]
and dl, 7
cmp dl, 3
jne near ptr loc_568473
cmp dword ptr [esi + 0598h], 6
push ebp
push esi
jne short loc_56830f
push 5
call near ptr _ZN6CCrime11ReportCrimeE10eCrimeTypeP7CEntityP4CPed
add esp, 0Ch
jmp near ptr loc_568473
loc_56830f:
push 4
call near ptr _ZN6CCrime11ReportCrimeE10eCrimeTypeP7CEntityP4CPed
add esp, 0Ch
jmp near ptr loc_568473
loc_56831e:
cmp al, 4
jne near ptr loc_568473
test byte ptr [esi + 040h], 084h
jne near ptr loc_568457
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 5
jp short loc_568349
mov dword ptr [esp + 018h], 03E4CCCCDh
loc_568349:
fld dword ptr [esp + 018h]
fmul dword ptr [esi + 04Ch]
fld dword ptr [esp + 03Ch]
fmul dword ptr [esi + 048h]
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [esi + 044h]
faddp st(1), st(0)
fmul dword ptr [esi + 08Ch]
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858b90]
fld st(1)
fcompp
fnstsw ax
test ah, 041h
jne short loc_568399
fld dword ptr [esp + 02Ch]
push ecx
fsub st(0), st(1)
fstp dword ptr [esp]
push 0
fstp st(0)
call near ptr _max_0
fstp dword ptr [esp + 034h]
add esp, 8
jmp short loc_56839b
loc_568399:
fstp st(0)
loc_56839b:
mov eax, dword ptr [esp + 02Ch]
push eax
lea ecx, [esp + 014h]
call near ptr CVector__Scale_1
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 024h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx + 014h]
push ecx
mov dword ptr [esp + 058h], 0
fld dword ptr [edx + 024h]
mov dword ptr [esp + 05Ch], 0
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 060h]
fld dword ptr [esi + 090h]
fdiv dword ptr [esi + 08Ch]
fstp dword ptr [esp]
push 03F800000h
call near ptr _max
fstp dword ptr [esp + 4]
add esp, 4
lea ecx, [esp + 014h]
call near ptr CVector__Scale_1
mov ecx, dword ptr [esp + 054h]
mov edx, dword ptr [esp + 058h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 068h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 020h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 030h]
mov dword ptr [edx + 4], ecx
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
loc_568457:
fld dword ptr [esp + 0Ch]
push 033h
fmul dword ptr ds:[unk_858fd8]
push ebp
push 0
push 0
push ecx
mov ecx, esi
fstp dword ptr [esp]
call near ptr _ZN7CObject12ObjectDamageEfP7CVectorS1_P7CEntity11eWeaponType
loc_568473:
mov eax, dword ptr [esp + 040h]
test eax, eax
jne near ptr loc_567785
loc_56847f:
mov ecx, dword ptr [esp + 0230h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebp
add esp, 0230h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
