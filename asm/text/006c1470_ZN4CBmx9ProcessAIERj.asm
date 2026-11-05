.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlayerPed__GetMovingSpeed:near
extern CPlayerPed__StillCanRun:near
extern CVector__Add:near
extern CVector__Magnitude:near
extern CVector__Scale:near
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN13cTransmission25CalculateGearForSimpleCarEfRh:near
extern _ZN4CBmx15ProcessBunnyHopEv:near
extern _ZN4CPad13GetAccelerateEv:near
extern _ZN4CPad14CarGunJustDownEv:near
extern _ZN4CPad20GetSteeringLeftRightEv:near
extern _ZN4CPad21GetAccelerateJustDownEv:near
extern _ZN5CBike22DoSoftGroundResistanceERj:near
extern _ZN6CCarAI11UpdateCarAIEP8CVehicle:near
extern _ZN6CStats22UpdateStatsWhenCyclingEbP4CBmx:near
extern _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CEntity15PruneReferencesEv:near
extern _ZN8CCarCtrl16UpdateCarOnRailsEP8CVehicle:near
extern _ZN8CCarCtrl21SteerAICarWithPhysicsEP8CVehicle:near
extern _ZN8CVehicle12ActivateBombEv:near
extern _ZN8CVehicle18DoDriveByShootingsEv:near
extern _ZN8CVehicle20ProcessWheelRotationE11tWheelStateRK7CVectorS3_f:near
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern _ZN9CPhysical14ApplyTurnForceE7CVectorS0_:near
extern _ZN9CPhysical14ProcessControlEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern _max_0:near
extern dotProduct:near
extern dummy_6B5F90:near
extern fOne:byte
extern fZero:byte
extern gravity:byte
extern sub_60a820:near
extern sub_6b7130:near
extern unk_858b1c:byte
extern unk_858b38:byte
extern unk_858b88:byte
extern unk_858b8c:byte
extern unk_858c24:byte
extern unk_858c58:byte
extern unk_858c80:byte
extern unk_858ca0:byte
extern unk_858cb0:byte
extern unk_858ce8:byte
extern unk_858fb0:byte
extern unk_8595f0:byte
extern unk_859a3c:byte
extern unk_8714c4:byte
extern unk_8714c8:byte
extern unk_8714cc:byte
extern unk_8714d0:byte
extern unk_8714d4:byte
extern unk_8714d8:byte
extern unk_8714dc:byte
public _ZN4CBmx9ProcessAIERj
public loc_6c14b2
public loc_6c1557
public loc_6c1565
public loc_6c158c
public loc_6c1593
public loc_6c15a7
public loc_6c15b4
public loc_6c15bb
public loc_6c15cd
public loc_6c161f
public loc_6c165e
public loc_6c167d
public loc_6c1684
public loc_6c16d1
public loc_6c1704
public loc_6c1718
public loc_6c17a0
public loc_6c17d8
public loc_6c184e
public loc_6c18b6
public loc_6c1952
public loc_6c197f
public loc_6c19a1
public loc_6c19ad
public loc_6c19ce
public loc_6c19fc
public loc_6c19fe
public loc_6c1a33
public loc_6c1a4c
public loc_6c1a79
public loc_6c1a92
public loc_6c1aa6
public loc_6c1abf
public loc_6c1ad3
public loc_6c1aef
public loc_6c1b52
public loc_6c1b65
public loc_6c1b71
public loc_6c1c5a
public loc_6c1cb3
public loc_6c1cbb
public loc_6c1cf3
public loc_6c1d05
public loc_6c1d33
public loc_6c1d78
public loc_6c1d80
public loc_6c1dac
public loc_6c1dbc
public loc_6c1e0e
public loc_6c1e4e
public loc_6c1e56
public loc_6c1e87
public loc_6c1ed7
public loc_6c1f18
public loc_6c1f66
public loc_6c1f7b
public loc_6c1f7f
public loc_6c1f97
public loc_6c1fa6
public loc_6c1ffe
public loc_6c200c
.text segment byte public use32 'CODE'
_ZN4CBmx9ProcessAIERj:
sub esp, 044h
push ebx
push ebp
push esi
mov esi, ecx
movsx eax, word ptr [esi + 022h]
mov bl, byte ptr [esi + 03DBh]
push edi
mov edi, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movzx eax, byte ptr [esi + 036h]
and bl, 0FCh
mov byte ptr [esi + 03DBh], bl
xor ebx, ebx
shr eax, 3
cmp eax, 9
mov byte ptr [esi + 0834h], bl
db 0Fh,087h,053h,05h,00h,00h ; ja 0x6c19fe
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6c200c]
dd offset loc_6c200c
loc_6c14b2:
mov eax, dword ptr [esp + 058h]
add dword ptr [eax], 2
and byte ptr [esi + 0614h], 0F7h
mov ecx, dword ptr [esi + 0460h]
cmp ecx, ebx
je near ptr loc_6c19fe
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_6c19fc
mov eax, dword ptr [esi + 0460h]
mov edx, dword ptr [esi]
xor ecx, ecx
mov cl, byte ptr [eax + 0598h]
push ecx
mov ecx, esi
call dword ptr [edx + 060h]
mov ecx, dword ptr [esi + 0460h]
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
fld dword ptr [esi + 0650h]
fcomp dword ptr ds:[fZero]
mov ebx, dword ptr [esi + 0460h]
mov dword ptr [esp + 010h], eax
fnstsw ax
test ah, 5
jp near ptr loc_6c161f
mov ebp, dword ptr [esi + 063Ch]
fld dword ptr [ebp + 0Ch]
mov edx, dword ptr [esi + 0384h]
fmul dword ptr [esi + 0650h]
fadd dword ptr [edx + 018h]
fstp dword ptr [esi + 0A8h]
fld dword ptr [esi + 04A0h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6c1557
test byte ptr [esi + 0428h], 020h
je short loc_6c1565
loc_6c1557:
mov al, byte ptr [esi + 0804h]
test al, al
jne near ptr loc_6c1704
loc_6c1565:
lea edi, [esi + 044h]
mov ecx, edi
call near ptr CVector__Magnitude
fcomp dword ptr ds:[unk_858b1c]
cmp word ptr [esi + 022h], 01D4h
fnstsw ax
jne short loc_6c15a7
test ah, 041h
jne short loc_6c158c
fld dword ptr ds:[unk_858b1c]
jmp short loc_6c1593
loc_6c158c:
mov ecx, edi
call near ptr CVector__Magnitude
loc_6c1593:
fld dword ptr [esi + 049Ch]
fmul dword ptr ds:[unk_858cb0]
fadd dword ptr ds:[unk_858c24]
jmp short loc_6c15cd
loc_6c15a7:
test ah, 041h
jne short loc_6c15b4
fld dword ptr ds:[unk_858b1c]
jmp short loc_6c15bb
loc_6c15b4:
mov ecx, edi
call near ptr CVector__Magnitude
loc_6c15bb:
fld dword ptr [esi + 049Ch]
fadd dword ptr ds:[fOne]
fmul dword ptr ds:[unk_858b8c]
loc_6c15cd:
fmul dword ptr [ebp + 010h]
mov ebp, dword ptr [esi + 014h]
lea eax, [ebp + 010h]
fmul dword ptr [esi + 090h]
push eax
lea ecx, [esi + 0A4h]
push ecx
fmul dword ptr [esi + 0650h]
lea edx, [esp + 020h]
push edx
fmul st(0), st(1)
fstp dword ptr [esp + 020h]
fstp st(0)
call near ptr CVector__Add
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
add esp, 0Ch
fmul dword ptr [esp + 014h]
add ebp, 020h
push ebp
push ecx
mov edi, eax
fchs
lea eax, [esp + 02Ch]
fstp dword ptr [esp]
push eax
jmp near ptr loc_6c16d1
loc_6c161f:
mov edi, dword ptr [esi + 063Ch]
fld dword ptr [edi + 4]
mov ecx, dword ptr [esi + 0384h]
fmul dword ptr [esi + 0650h]
fadd dword ptr [ecx + 018h]
fstp dword ptr [esi + 0A8h]
fld dword ptr [esi + 04A0h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_6c165e
mov al, byte ptr [esi + 0804h]
test al, al
jne near ptr loc_6c1704
loc_6c165e:
lea ebp, [esi + 044h]
mov ecx, ebp
call near ptr CVector__Magnitude
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne short loc_6c167d
fld dword ptr ds:[unk_858b1c]
jmp short loc_6c1684
loc_6c167d:
mov ecx, ebp
call near ptr CVector__Magnitude
loc_6c1684:
fld dword ptr [edi + 8]
mov ebp, dword ptr [esi + 014h]
fmul dword ptr [esi + 090h]
lea edx, [ebp + 010h]
push edx
lea eax, [esi + 0A4h]
fmul st(0), st(1)
push eax
lea ecx, [esp + 038h]
push ecx
fmul dword ptr [esi + 0650h]
fstp dword ptr [esp + 020h]
fstp st(0)
call near ptr CVector__Add
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
add esp, 0Ch
fmul dword ptr [esp + 014h]
add ebp, 020h
push ebp
push ecx
fchs
lea edx, [esp + 044h]
fstp dword ptr [esp]
mov edi, eax
push edx
loc_6c16d1:
call near ptr CVector__Scale
mov edx, dword ptr [edi]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [edi + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [edi + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
loc_6c1704:
mov ecx, esi
call near ptr _ZN7CEntity15PruneReferencesEv
test byte ptr [esi + 036h], 0F8h
jne short loc_6c1718
mov ecx, esi
call near ptr _ZN8CVehicle18DoDriveByShootingsEv
loc_6c1718:
mov ecx, dword ptr [esp + 058h]
push ecx
mov ecx, esi
call near ptr _ZN5CBike22DoSoftGroundResistanceERj
mov eax, dword ptr [esi + 0710h]
mov ebp, 03F800000h
cmp eax, ebp
jne near ptr loc_6c184e
cmp dword ptr [esi + 0714h], ebp
jne near ptr loc_6c184e
cmp dword ptr [esi + 0718h], ebp
jne near ptr loc_6c184e
cmp dword ptr [esi + 071Ch], ebp
jne near ptr loc_6c184e
mov edx, dword ptr [esi + 014h]
add edx, 020h
push edx
lea eax, [esi + 050h]
push eax
call near ptr dotProduct
fst dword ptr [esp + 060h]
fcomp dword ptr ds:[unk_8714c8]
add esp, 8
fnstsw ax
test ah, 5
jp short loc_6c17a0
mov ecx, dword ptr [esp + 010h]
call near ptr _ZN4CPad20GetSteeringLeftRightEv
movsx ecx, ax
mov dword ptr [esp + 014h], ecx
fild dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_6c17d8
loc_6c17a0:
fld dword ptr ds:[unk_8714c8]
fchs
fcomp dword ptr [esp + 058h]
fnstsw ax
test ah, 5
jp near ptr loc_6c184e
mov ecx, dword ptr [esp + 010h]
call near ptr _ZN4CPad20GetSteeringLeftRightEv
movsx edx, ax
mov dword ptr [esp + 058h], edx
fild dword ptr [esp + 058h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6c184e
loc_6c17d8:
mov edi, dword ptr [esi + 014h]
mov eax, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov ecx, dword ptr [esp + 010h]
push edi
mov dword ptr [esp + 018h], eax
call near ptr _ZN4CPad20GetSteeringLeftRightEv
movsx ecx, ax
mov dword ptr [esp + 05Ch], ecx
push ecx
lea edx, [esp + 050h]
fild dword ptr [esp + 060h]
fmul dword ptr ds:[unk_858b88]
fmul dword ptr [esi + 090h]
fmul dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_8714c4]
fstp dword ptr [esp]
push edx
call near ptr CVector__Scale
add edi, 010h
mov edx, dword ptr [edi]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [edi + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [edi + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
loc_6c184e:
mov ecx, esi
call near ptr _ZN4CBmx15ProcessBunnyHopEv
mov ecx, dword ptr [esi + 0460h]
mov edx, dword ptr [ecx + 018h]
push 0D0h
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
push 1
mov ecx, ebx
mov edi, eax
call near ptr CPlayerPed__GetMovingSpeed
fcomp dword ptr ds:[unk_8714d4]
fnstsw ax
test ah, 041h
je near ptr loc_6c19ad
push 1
mov ecx, ebx
call near ptr sub_60a820
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_6c18b6
test edi, edi
je short loc_6c18b6
fld dword ptr [edi + 018h]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
je near ptr loc_6c19ad
loc_6c18b6:
mov edi, dword ptr [esp + 010h]
mov ecx, edi
call near ptr _ZN4CPad13GetAccelerateEv
movsx eax, ax
mov dword ptr [esp + 058h], eax
push ecx
fild dword ptr [esp + 05Ch]
fmul dword ptr ds:[unk_859a3c]
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr ds:[fOne]
fstp dword ptr [esp]
push 03F000000h
call near ptr _max_0
fstp dword ptr [esp + 4]
add esp, 4
push 0
mov ecx, ebx
call near ptr CPlayerPed__StillCanRun
push 1
mov ecx, ebx
call near ptr sub_60a820
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6c1952
fld dword ptr [esi + 049Ch]
mov dword ptr [esi + 0818h], 0409CCCCDh
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_6c19ce
fld dword ptr [esi + 04A0h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_6c19ce
mov dword ptr [esi + 049Ch], ebp
jmp short loc_6c19ce
loc_6c1952:
mov ecx, dword ptr [ebx + 0480h]
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6c19a1
mov ecx, edi
call near ptr _ZN4CPad21GetAccelerateJustDownEv
test al, al
je short loc_6c197f
mov dword ptr [esi + 0818h], 0409CCCCDh
jmp short loc_6c19ce
loc_6c197f:
fld dword ptr [esi + 0818h]
push ecx
fsub dword ptr ds:[unk_8714d0]
fstp dword ptr [esp]
push 0
call near ptr _max_0
fstp dword ptr [esi + 0818h]
add esp, 8
jmp short loc_6c19ce
loc_6c19a1:
mov dword ptr [esi + 0818h], 0
jmp short loc_6c19ce
loc_6c19ad:
mov al, byte ptr [esi + 0614h]
mov edi, dword ptr [esp + 010h]
or al, 020h
mov byte ptr [esi + 0614h], al
mov edx, dword ptr [ebx + 0480h]
mov eax, dword ptr [edx + 01Ch]
mov dword ptr [esi + 0818h], eax
loc_6c19ce:
xor ecx, ecx
mov cl, byte ptr [esi + 0614h]
shr cl, 5
push esi
and ecx, 0FFFFFF01h
push ecx
call near ptr _ZN6CStats22UpdateStatsWhenCyclingEbP4CBmx
add esp, 8
mov ecx, edi
call near ptr _ZN4CPad14CarGunJustDownEv
test ax, ax
je short loc_6c19fc
mov ecx, esi
call near ptr _ZN8CVehicle12ActivateBombEv
loc_6c19fc:
xor ebx, ebx
loc_6c19fe:
mov eax, dword ptr [esi + 0460h]
cmp eax, ebx
je near ptr loc_6c1ed7
mov ecx, dword ptr [eax + 018h]
push 0C7h
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov edi, eax
add esp, 8
cmp edi, ebx
je short loc_6c1a33
fld dword ptr [edi + 018h]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 5
jp short loc_6c1a4c
loc_6c1a33:
mov edx, dword ptr [esi + 0460h]
mov eax, dword ptr [edx + 018h]
push 0C6h
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
mov edi, eax
loc_6c1a4c:
mov ecx, dword ptr [esi + 0460h]
mov edx, dword ptr [ecx + 018h]
push 0CAh
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, eax
add esp, 8
cmp ecx, ebx
je short loc_6c1a79
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 5
jp short loc_6c1a92
loc_6c1a79:
mov eax, dword ptr [esi + 0460h]
mov ecx, dword ptr [eax + 018h]
push 0CBh
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
mov ecx, eax
loc_6c1a92:
cmp ecx, ebx
je short loc_6c1aa6
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 5
jp short loc_6c1abf
loc_6c1aa6:
mov edx, dword ptr [esi + 0460h]
mov eax, dword ptr [edx + 018h]
push 0CCh
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
mov ecx, eax
loc_6c1abf:
cmp edi, ebx
je short loc_6c1ad3
fld dword ptr [edi + 018h]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
je short loc_6c1aef
loc_6c1ad3:
cmp ecx, ebx
je near ptr loc_6c1ed7
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
jne near ptr loc_6c1ed7
loc_6c1aef:
test byte ptr [esi + 0428h], 020h
mov dword ptr [esi + 049Ch], ebx
jne near ptr loc_6c1ffe
fld dword ptr [esi + 0710h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_6c1b52
fld dword ptr [esi + 0714h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_6c1b52
fld dword ptr [esi + 0718h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_6c1b52
fld dword ptr [esi + 071Ch]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp near ptr loc_6c1ffe
loc_6c1b52:
mov byte ptr [esi + 0834h], 1
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 044h
ret 4
loc_6c1b65:
mov eax, dword ptr [esp + 058h]
add dword ptr [eax], 2
jmp near ptr loc_6c19fe
loc_6c1b71:
push esi
call near ptr _ZN6CCarAI11UpdateCarAIEP8CVehicle
add esp, 4
mov ecx, esi
call near ptr _ZN9CPhysical14ProcessControlEv
push esi
call near ptr _ZN8CCarCtrl16UpdateCarOnRailsEP8CVehicle
fld dword ptr [esi + 03C8h]
mov dl, byte ptr [esi + 0805h]
fmul dword ptr ds:[unk_858b38]
add esp, 4
lea eax, [esi + 04B4h]
push eax
push ecx
mov ecx, dword ptr [esi + 0384h]
fstp dword ptr [esp]
add ecx, 02Ch
mov byte ptr [esi + 0804h], 2
mov byte ptr [esi + 0806h], dl
mov byte ptr [esi + 0805h], 2
call near ptr _ZN13cTransmission25CalculateGearForSimpleCarEfRh
fld dword ptr [edi + 040h]
fmul dword ptr ds:[unk_858b8c]
mov eax, dword ptr [esi + 014h]
push ecx
lea ebp, [esi + 044h]
fstp dword ptr [esp]
push ebp
add eax, 010h
push eax
push 0
mov ecx, esi
call near ptr _ZN8CVehicle20ProcessWheelRotationE11tWheelStateRK7CVectorS3_f
fadd dword ptr [esi + 0750h]
mov eax, dword ptr [esi + 014h]
push ecx
fstp dword ptr [esi + 0750h]
add eax, 010h
fld dword ptr [edi + 044h]
mov ecx, esi
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp]
push ebp
push eax
push 0
call near ptr _ZN8CVehicle20ProcessWheelRotationE11tWheelStateRK7CVectorS3_f
fadd dword ptr [esi + 0754h]
mov ecx, esi
fstp dword ptr [esi + 0754h]
call near ptr sub_6b7130
mov ecx, esi
call near ptr dummy_6B5F90
mov cl, byte ptr [esi + 042Bh]
mov al, byte ptr [esi + 0614h]
and cl, 0DEh
and al, 07Fh
mov byte ptr [esi + 042Bh], cl
mov byte ptr [esi + 0614h], al
mov dword ptr [esi + 0818h], 0
jmp near ptr loc_6c19fc
loc_6c1c5a:
push esi
call near ptr _ZN6CCarAI11UpdateCarAIEP8CVehicle
push esi
call near ptr _ZN8CCarCtrl21SteerAICarWithPhysicsEP8CVehicle
add esp, 8
mov ecx, esi
call near ptr sub_6b7130
mov eax, dword ptr [esp + 058h]
add dword ptr [eax], 2
mov dl, byte ptr [esi + 0614h]
mov cl, byte ptr [esi + 042Ah]
and dl, 07Fh
test cl, 8
mov byte ptr [esi + 0614h], dl
mov al, dl
je short loc_6c1cb3
mov al, byte ptr [esi + 0428h]
or al, 020h
mov dword ptr [esi + 049Ch], ebx
mov dword ptr [esi + 04A0h], 03F800000h
mov byte ptr [esi + 0428h], al
jmp short loc_6c1cbb
loc_6c1cb3:
and al, 0F7h
mov byte ptr [esi + 0614h], al
loc_6c1cbb:
fld dword ptr [esi + 0818h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6c19fe
fld dword ptr [esi + 0818h]
fcomp dword ptr ds:[unk_858c80]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fnstsw ax
test ah, 041h
jne short loc_6c1cf3
fmul dword ptr ds:[unk_8714d8]
jmp short loc_6c1d05
loc_6c1cf3:
mov al, byte ptr [esi + 042Fh]
fmul dword ptr ds:[unk_8714dc]
test al, 2
je short loc_6c1d05
db 0DCh,0C0h ; fadd st(0), st(0)
loc_6c1d05:
fsubr dword ptr [esi + 0818h]
fstp dword ptr [esi + 0818h]
fld dword ptr [esi + 0818h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_6c19fe
mov dword ptr [esi + 0818h], ebx
jmp near ptr loc_6c19fe
loc_6c1d33:
mov dword ptr [esi + 04A0h], ebx
fld dword ptr [esi + 04Ch]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858c58]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jnp short loc_6c1d78
test byte ptr [esi + 0614h], 010h
jne short loc_6c1d78
mov al, byte ptr [esi + 0428h]
and al, 0DFh
jmp short loc_6c1d80
loc_6c1d78:
mov al, byte ptr [esi + 0428h]
or al, 020h
loc_6c1d80:
mov byte ptr [esi + 0428h], al
cmp dword ptr [esi + 0460h], ebx
mov dword ptr [esi + 049Ch], ebx
mov dword ptr [esi + 0514h], ebx
mov cl, 8
jne short loc_6c1dac
cmp dword ptr [esi + 0464h], ebx
jne short loc_6c1dac
test byte ptr [esi + 042Ah], cl
je short loc_6c1dbc
loc_6c1dac:
test byte ptr [esi + 0614h], 010h
jne short loc_6c1dbc
mov eax, dword ptr [esp + 058h]
add dword ptr [eax], 2
loc_6c1dbc:
mov dl, byte ptr [esi + 0614h]
mov al, byte ptr [esi + 042Ah]
and dl, 07Fh
db 084h,0C1h ; test cl, al
mov dword ptr [esi + 0654h], ebx
mov dword ptr [esi + 0658h], ebx
mov byte ptr [esi + 0614h], dl
mov dword ptr [esi + 0818h], ebx
je near ptr loc_6c19fe
mov al, byte ptr [esi + 0428h]
or al, 020h
mov dword ptr [esi + 049Ch], ebx
mov dword ptr [esi + 04A0h], 03F800000h
mov byte ptr [esi + 0428h], al
jmp near ptr loc_6c19fe
loc_6c1e0e:
fld dword ptr [esi + 04Ch]
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858c58]
fstp st(0)
fnstsw ax
mov al, byte ptr [esi + 0428h]
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_6c1e4e
mov dword ptr [esi + 04A0h], 03F800000h
or al, 020h
jmp short loc_6c1e56
loc_6c1e4e:
mov dword ptr [esi + 04A0h], ebx
and al, 0DFh
loc_6c1e56:
mov byte ptr [esi + 0428h], al
mov eax, dword ptr [esp + 058h]
mov dword ptr [esi + 0494h], ebx
mov dword ptr [esi + 049Ch], ebx
mov dword ptr [esi + 0514h], ebx
add dword ptr [eax], 2
and byte ptr [esi + 0614h], 07Fh
mov dword ptr [esi + 0818h], ebx
jmp near ptr loc_6c19fe
loc_6c1e87:
mov cl, byte ptr [esi + 0428h]
mov al, byte ptr [esi + 0614h]
or cl, 020h
and al, 07Fh
mov dword ptr [esi + 04A0h], 03D4CCCCDh
mov byte ptr [esi + 0428h], cl
mov dword ptr [esi + 0494h], ebx
mov dword ptr [esi + 049Ch], ebx
mov dword ptr [esi + 0514h], ebx
mov byte ptr [esi + 0614h], al
mov dword ptr [esi + 0818h], ebx
mov dword ptr [esi + 0654h], ebx
mov dword ptr [esi + 0658h], ebx
jmp near ptr loc_6c19fe
loc_6c1ed7:
fld dword ptr [esi + 0818h]
fcomp dword ptr ds:[unk_858c80]
fnstsw ax
test ah, 041h
jne near ptr loc_6c1ffe
fld dword ptr [esi + 0718h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_6c1f18
fld dword ptr [esi + 071Ch]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp near ptr loc_6c1ffe
loc_6c1f18:
mov eax, dword ptr [esi + 014h]
fld dword ptr [esi + 04Ch]
fmul dword ptr [eax + 018h]
mov ecx, dword ptr [esi + 0384h]
fld dword ptr [esi + 048h]
add eax, 010h
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [eax]
faddp st(1), st(0)
fdiv dword ptr [ecx + 088h]
fmul dword ptr ds:[unk_858ce8]
fsubr dword ptr ds:[unk_858fb0]
fcom dword ptr ds:[unk_858ca0]
fst dword ptr [esp + 058h]
fnstsw ax
test ah, 041h
jne short loc_6c1f66
fstp st(0)
fld dword ptr ds:[unk_858ca0]
jmp short loc_6c1f7b
loc_6c1f66:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6c1f7f
fstp st(0)
fld dword ptr ds:[fZero]
loc_6c1f7b:
fst dword ptr [esp + 058h]
loc_6c1f7f:
test byte ptr [esi + 036h], 0F8h
jne short loc_6c1f97
push 5
fstp st(0)
call near ptr _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities
fmul dword ptr [esp + 05Ch]
add esp, 4
jmp short loc_6c1fa6
loc_6c1f97:
test byte ptr [esi + 042Fh], 2
je short loc_6c1fa6
fmul dword ptr ds:[unk_8595f0]
loc_6c1fa6:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov eax, dword ptr [esi + 014h]
fmul dword ptr [esi + 08Ch]
add eax, 010h
sub esp, 0Ch
mov edx, esp
fmul dword ptr ds:[unk_8714cc]
fmulp st(1), st(0)
fmul dword ptr ds:[gravity]
fld st(0)
fmul dword ptr [eax]
fstp dword ptr [esp + 024h]
fld st(0)
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 028h]
fmul dword ptr [eax + 8]
mov eax, dword ptr [esp + 024h]
mov dword ptr [edx], eax
mov dword ptr [edx + 4], ecx
fstp dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 02Ch]
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
loc_6c1ffe:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 044h
ret 4
mov edi, edi
loc_6c200c:
dd offset loc_6c14b2
dd offset loc_6c1b65
dd offset loc_6c1b71
dd offset loc_6c1c5a
dd offset loc_6c1d33
dd offset loc_6c1e87
dd offset loc_6c19fe
dd offset loc_6c19fe
dd offset loc_6c19fe
dd offset loc_6c1e0e
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
