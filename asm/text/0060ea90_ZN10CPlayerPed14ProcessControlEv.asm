.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern CPad__DPadUpJustDown:near
extern CPlayerPed__StillCanRun:near
extern CVector__Add:near
extern CVector__MagnitudeSqr:near
extern CVector__Scale_0:near
extern CVector__Sub:near
extern TheCamera:byte
extern _Z17FindPlayerVehicleib:near
extern _ZN10CPedGroups9ms_groupsE:byte
extern _ZN10CPlayerPed17ClearWeaponTargetEv:near
extern _ZN10CPlayerPed17ProcessAnimGroupsEv:near
extern _ZN10CPlayerPed19ProcessWeaponSwitchEP4CPad:near
extern _ZN10CPlayerPed21ProcessGroupBehaviourEP4CPad:near
extern _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN14CWeaponEffects10MarkTargetEi7CVectorhhhhfh:near
extern _ZN23CAEPedWeaponAudioEntity13AddAudioEventEi:near
extern _ZN4CPad14WeaponJustDownEP10CPlayerPed:near
extern _ZN4CPad6GetPadEi:near
extern _ZN4CPad9GetTargetEv:near
extern _ZN4CPad9GetWeaponEP10CPlayerPed:near
extern _ZN4CPed12SetLookTimerEj:near
extern _ZN4CPed14GetWeaponSkillEv:near
extern _ZN4CPed14IsPedShootableEv:near
extern _ZN4CPed14ProcessControlEv:near
extern _ZN4CPed26GetTransformedBonePositionER5RwV3djb:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN5CGame8currAreaE:byte
extern _ZN6CMBlur12SetDrunkBlurEf:near
extern _ZN6CMBlur14ClearDrunkBlurEv:near
extern _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld28FindPlayerSlotWithPedPointerEPv:near
extern _ZN7CCamera24Using1stPersonWeaponModeEv:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CEntity13UpdateRpHAnimEv:near
extern _ZN7CEntity15PruneReferencesEv:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN7CWanted6UpdateEv:near
extern _ZN7CWeapon6UpdateEP4CPed:near
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZNK16CPedIntelligence11GetTaskSwimEv:near
extern _ZNK16CPedIntelligence13GetTaskUseGunEv:near
extern _ZNK19CPedGroupMembership27CountMembersExcludingLeaderEv:near
extern _ZNK19CPedGroupMembership9GetMemberEi:near
extern _ZNK4CPed7IsAliveEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK9CPhysical16GetLightingTotalEv:near
extern __ftol2:near
extern _vectorOpPlus:near
extern dummy_43E400:near
extern fOne:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern g_blendDist_:byte
extern random:near
extern randomf:near
extern sniperZoomValue:byte
extern sub_423de0:near
extern sub_5dedc0:near
extern sub_5e1950:near
extern sub_5fb0a0:near
extern sub_743d50:near
extern unk_858628:byte
extern unk_858b1c:byte
extern unk_858b38:byte
extern unk_858b8c:byte
extern unk_858c4c:byte
extern unk_858c54:byte
extern unk_858c80:byte
extern unk_858cdc:byte
extern unk_858ce8:byte
extern unk_858f20:byte
extern unk_858fcc:byte
extern unk_859a3c:byte
extern unk_86d090:byte
extern unk_86d094:byte
extern unk_86d098:byte
extern unk_86d1f8:byte
extern unk_86d1fc:byte
extern unk_86d200:byte
extern unk_b6f081:byte
extern unk_b6f1a8:byte
extern unk_b6f1c4:byte
extern unk_b6f32c:byte
extern unk_b6f330:byte
extern unk_b7ce48:byte
extern unk_c09924:byte
extern unk_c09928:byte
public _ZN10CPlayerPed14ProcessControlEv
public loc_60eaab
public loc_60eabf
public loc_60eaea
public loc_60eaed
public loc_60eb17
public loc_60eb4c
public loc_60eb59
public loc_60eba2
public loc_60ebb4
public loc_60ebb6
public loc_60ebc8
public loc_60ebca
public loc_60ec82
public loc_60ecc2
public loc_60ecd4
public loc_60ed19
public loc_60ed4c
public loc_60ed7b
public loc_60ee31
public loc_60ee3d
public loc_60ee40
public loc_60ee83
public loc_60ee99
public loc_60eefd
public loc_60ef14
public loc_60ef23
public loc_60ef54
public loc_60efab
public loc_60efae
public loc_60efdc
public loc_60efe0
public loc_60f00e
public loc_60f064
public loc_60f086
public loc_60f0bf
public loc_60f0c8
public loc_60f0cb
public loc_60f0e4
public loc_60f0f3
public loc_60f0ff
public loc_60f102
public loc_60f17c
public loc_60f195
public loc_60f1c9
public loc_60f1e7
public loc_60f1f5
public loc_60f21c
public loc_60f22b
public loc_60f275
public loc_60f293
public loc_60f29d
public loc_60f2a6
public loc_60f2b0
public loc_60f2e5
public loc_60f43d
public loc_60f447
public loc_60f44f
public loc_60f487
public loc_60f49c
public loc_60f4a3
public loc_60f4c8
public loc_60f509
public loc_60f519
public loc_60f528
public loc_60f52b
public loc_60f566
public loc_60f592
public loc_60f5b8
public loc_60f5c6
public loc_60f5f2
public loc_60f613
public loc_60f628
public loc_60f62b
public loc_60f6aa
public loc_60f6c4
public loc_60f6eb
public loc_60f6f4
public loc_60f701
public loc_60f7df
public loc_60f7e4
public loc_60f7f0
public loc_60f854
public loc_60f85a
public loc_60f89b
.text segment byte public use32 'CODE'
_ZN10CPlayerPed14ProcessControlEv:
sub esp, 034h
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0480h]
mov cl, byte ptr [eax + 021h]
test cl, cl
push edi
jbe short loc_60eaab
dec cl
mov byte ptr [eax + 021h], cl
loc_60eaab:
mov eax, dword ptr [esi + 0480h]
mov cl, byte ptr [eax + 021h]
test cl, cl
jne short loc_60eabf
mov dword ptr [eax + 030h], 0
loc_60eabf:
mov eax, dword ptr [esi + 0480h]
mov cl, byte ptr [eax + 041h]
test cl, cl
je short loc_60eaed
movzx ecx, byte ptr [eax + 040h]
dec ecx
test ecx, ecx
jg short loc_60eaea
mov byte ptr [eax + 040h], 0
call near ptr _ZN6CMBlur14ClearDrunkBlurEv
mov edx, dword ptr [esi + 0480h]
mov byte ptr [edx + 041h], 0
jmp short loc_60eaed
loc_60eaea:
dec byte ptr [eax + 040h]
loc_60eaed:
mov eax, dword ptr [esi + 0480h]
mov al, byte ptr [eax + 040h]
test al, al
je short loc_60eb17
movzx ecx, al
mov dword ptr [esp + 01Ch], ecx
push ecx
fild dword ptr [esp + 020h]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [esp]
call near ptr _ZN6CMBlur12SetDrunkBlurEf
add esp, 4
loc_60eb17:
mov edi, dword ptr [esi + 0480h]
mov al, byte ptr [edi + 034h]
test al, al
jns short loc_60eb59
push 8
call near ptr _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities
fcomp dword ptr [edi + 044h]
add esp, 4
fnstsw ax
test ah, 041h
jne short loc_60eb4c
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov eax, dword ptr [esi + 0480h]
db 0DCh,0C0h ; fadd st(0), st(0)
fadd dword ptr [eax + 044h]
fstp dword ptr [eax + 044h]
loc_60eb4c:
mov eax, dword ptr [esi + 0480h]
and dword ptr [eax + 034h], 0FFFFFF7Fh
loc_60eb59:
mov eax, dword ptr [esi + 0480h]
mov edi, dword ptr [eax + 034h]
or edi, 080h
mov ecx, esi
mov dword ptr [eax + 034h], edi
call near ptr _ZN4CPed14ProcessControlEv
or dword ptr [esi + 0478h], 0100h
mov edx, dword ptr [esi + 01Ch]
shr edx, 6
test dl, 1
jne near ptr loc_60f89b
mov eax, dword ptr [esi + 0598h]
test eax, eax
jne short loc_60eba2
push eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ebx, eax
jmp short loc_60ebb6
loc_60eba2:
cmp eax, 1
jne short loc_60ebb4
push eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ebx, eax
jmp short loc_60ebb6
loc_60ebb4:
xor ebx, ebx
loc_60ebb6:
mov eax, dword ptr [esi + 0480h]
test eax, eax
mov dword ptr [esp + 014h], ebx
je short loc_60ebc8
mov eax, dword ptr [eax]
jmp short loc_60ebca
loc_60ebc8:
xor eax, eax
loc_60ebca:
mov ecx, eax
call near ptr _ZN7CWanted6UpdateEv
mov ecx, esi
call near ptr _ZN7CEntity15PruneReferencesEv
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
cmp dword ptr [eax + esi*1 + 05A0h], 026h
jne near ptr loc_60ed19
push 1
push 026h
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [esi + 047Ch]
add esp, 8
mov ebp, eax
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
test eax, eax
je near ptr loc_60ecd4
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
mov edi, dword ptr [eax + 02Ch]
test edi, edi
je near ptr loc_60ecd4
fld dword ptr [edi + 028h]
fsubr dword ptr [edi + 020h]
fcomp dword ptr [ebp + 044h]
fnstsw ax
test ah, 5
jp near ptr loc_60ecd4
mov ecx, dword ptr [esi + 0480h]
fld dword ptr [ecx + 064h]
fcomp dword ptr ds:[unk_86d098]
fnstsw ax
test ah, 5
jp short loc_60ec82
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_86d090]
fadd dword ptr [ecx + 064h]
fstp dword ptr [ecx + 064h]
mov ecx, dword ptr [esi + 0480h]
fld dword ptr [ecx + 064h]
fcomp dword ptr ds:[unk_86d098]
fnstsw ax
test ah, 041h
jne short loc_60ec82
mov edx, dword ptr ds:[unk_86d098]
mov dword ptr [ecx + 064h], edx
loc_60ec82:
push esi
mov ecx, ebx
call near ptr _ZN4CPad9GetWeaponEP10CPlayerPed
test eax, eax
je short loc_60ecc2
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
mov ecx, dword ptr [eax + esi*1 + 05ACh]
test ecx, ecx
jle short loc_60ecc2
fld dword ptr [edi + 020h]
fcomp dword ptr [ebp + 040h]
fnstsw ax
test ah, 1
jne short loc_60ecc2
push 096h
lea ecx, [esi + 0394h]
call near ptr _ZN23CAEPedWeaponAudioEntity13AddAudioEventEi
jmp short loc_60ed19
loc_60ecc2:
push 097h
lea ecx, [esi + 0394h]
call near ptr _ZN23CAEPedWeaponAudioEntity13AddAudioEventEi
jmp short loc_60ed19
loc_60ecd4:
mov ecx, dword ptr [esi + 0480h]
fld dword ptr [ecx + 064h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_60ed19
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_86d094]
fsubr dword ptr [ecx + 064h]
fstp dword ptr [ecx + 064h]
mov ecx, dword ptr [esi + 0480h]
fld dword ptr [ecx + 064h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_60ed19
mov dword ptr [ecx + 064h], 0
loc_60ed19:
movsx ecx, byte ptr [esi + 0718h]
imul ecx, ecx, 01Ch
cmp dword ptr [ecx + esi*1 + 05A0h], 9
jne short loc_60ed4c
cmp dword ptr [esi + 0530h], 010h
je short loc_60ed4c
mov eax, dword ptr [esi + 046Ch]
test ah, 1
jne short loc_60ed4c
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence11GetTaskSwimEv
loc_60ed4c:
mov eax, dword ptr [esi + 071Ch]
test eax, eax
mov ebx, 3
je near ptr loc_60f17c
mov ecx, dword ptr [esi + 079Ch]
test ecx, ecx
lea edi, [esi + 079Ch]
je short loc_60ed7b
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [edi], 0
loc_60ed7b:
mov eax, dword ptr [esi + 071Ch]
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 028h], 0
mov cl, byte ptr [eax + 036h]
and cl, 7
db 03Ah,0CBh ; cmp cl, bl
mov dword ptr [esp + 010h], 03F800000h
jne near ptr loc_60ef54
movsx edx, byte ptr [esi + 0718h]
imul edx, edx, 01Ch
mov edi, dword ptr [edx + esi*1 + 05A0h]
mov ecx, esi
call near ptr _ZN4CPed14GetWeaponSkillEv
push eax
push edi
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov edi, dword ptr [esi + 071Ch]
fld dword ptr [edi + 0540h]
add esp, 8
fdiv dword ptr [edi + 0544h]
mov ecx, eax
fstp dword ptr [esp + 010h]
call near ptr sub_743d50
fstp dword ptr [esp + 018h]
mov ecx, edi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je near ptr loc_60ee83
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
mov eax, dword ptr [eax + esi*1 + 05A0h]
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax]
add esp, 8
cmp ecx, 1
jne short loc_60ee83
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_60ee31
lea ecx, [esi + 4]
loc_60ee31:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_60ee3d
add eax, 030h
jmp short loc_60ee40
loc_60ee3d:
lea eax, [edi + 4]
loc_60ee40:
push ecx
push eax
lea ecx, [esp + 040h]
push ecx
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__MagnitudeSqr
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
fcompp
fnstsw ax
test ah, 041h
jne short loc_60ee83
mov edx, dword ptr [esi + 0480h]
mov dword ptr [edx + 070h], 5
mov eax, dword ptr [esi + 0480h]
mov dword ptr [eax + 074h], 03D4CCCCDh
jmp short loc_60ee99
loc_60ee83:
mov ecx, dword ptr [esi + 0480h]
mov dword ptr [ecx + 070h], ebx
mov edx, dword ptr [esi + 0480h]
mov dword ptr [edx + 074h], 03E4CCCCDh
loc_60ee99:
mov eax, dword ptr [esi + 0480h]
lea ecx, [eax + 074h]
mov edx, dword ptr [ecx]
mov dword ptr [esp + 020h], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [esp + 024h], edx
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 028h], ecx
mov edx, dword ptr [eax + 070h]
push 0
push edx
lea eax, [esp + 028h]
push eax
mov ecx, edi
call near ptr _ZN4CPed26GetTransformedBonePositionER5RwV3djb
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_60ef14
mov eax, dword ptr [edi + 046Ch]
test ah, 1
jne short loc_60ef23
cmp dword ptr [edi + 0534h], 1
je short loc_60ef14
mov ecx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push ecx
add edi, 044h
push edi
lea edx, [esp + 040h]
push edx
loc_60eefd:
call near ptr CVector__Scale_0
add esp, 0Ch
push eax
lea ecx, [esp + 024h]
call near ptr _vectorOpPlus
jmp near ptr loc_60efe0
loc_60ef14:
mov eax, dword ptr [edi + 046Ch]
test ah, 1
je near ptr loc_60efe0
loc_60ef23:
mov edi, dword ptr [edi + 058Ch]
test edi, edi
je near ptr loc_60efe0
mov eax, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push eax
lea ecx, [edi + 050h]
push ecx
add edi, 044h
lea edx, [esp + 040h]
push edi
push edx
call near ptr CVector__Add
add esp, 0Ch
push eax
lea eax, [esp + 034h]
push eax
jmp short loc_60eefd
loc_60ef54:
cmp cl, 2
jne near ptr loc_60f064
fld dword ptr [eax + 04C0h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
fmul dword ptr ds:[unk_858cdc]
fstp dword ptr [esp + 010h]
fld dword ptr [eax + 044h]
fadd dword ptr [eax + 050h]
fld dword ptr [eax + 048h]
fadd dword ptr [eax + 054h]
fld dword ptr [eax + 04Ch]
fadd dword ptr [eax + 058h]
fstp dword ptr [esp + 034h]
fxch st(1)
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esp + 038h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fld dword ptr [esp + 034h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
je short loc_60efab
lea eax, [ecx + 030h]
jmp short loc_60efae
loc_60efab:
add eax, 4
loc_60efae:
fld dword ptr [esp + 038h]
fadd dword ptr [eax]
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
fxch st(1)
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 030h]
mov edx, dword ptr [esp + 030h]
fadd dword ptr [eax + 8]
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 024h], edx
fstp dword ptr [esp + 034h]
mov eax, dword ptr [esp + 034h]
loc_60efdc:
mov dword ptr [esp + 028h], eax
loc_60efe0:
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_60f0e4
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_60f00e
mov dword ptr [esp + 010h], 03F800000h
loc_60f00e:
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 010h]
fld dword ptr [esp + 010h]
fmul dword ptr ds:[fZero]
fld st(1)
fmul dword ptr ds:[sniperZoomValue]
fadd st(0), st(1)
call near ptr __ftol2
fxch st(1)
fmul dword ptr ds:[fZero]
mov byte ptr [esp + 01Ch], al
fld dword ptr [esp + 010h]
fmul dword ptr ds:[sniperZoomValue]
fadd st(0), st(1)
call near ptr __ftol2
fadd st(0), st(1)
mov byte ptr [esp + 010h], al
call near ptr __ftol2
fstp st(0)
mov byte ptr [esp + 018h], al
jmp near ptr loc_60f0f3
loc_60f064:
cmp cl, 4
mov ecx, dword ptr [eax + 014h]
jne short loc_60f0bf
test ecx, ecx
fld dword ptr [eax + 0154h]
fmul dword ptr ds:[unk_858cdc]
lea edi, [ecx + 030h]
fstp dword ptr [esp + 010h]
jne short loc_60f086
lea edi, [eax + 4]
loc_60f086:
mov ecx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push ecx
add eax, 044h
push eax
lea edx, [esp + 040h]
push edx
call near ptr CVector__Scale_0
push eax
lea eax, [esp + 03Ch]
push edi
push eax
call near ptr CVector__Add
mov ecx, dword ptr [eax]
mov dword ptr [esp + 038h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 03Ch], edx
mov eax, dword ptr [eax + 8]
add esp, 018h
jmp near ptr loc_60efdc
loc_60f0bf:
test ecx, ecx
je short loc_60f0c8
lea eax, [ecx + 030h]
jmp short loc_60f0cb
loc_60f0c8:
add eax, 4
loc_60f0cb:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 020h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 024h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 028h], eax
jmp near ptr loc_60f00e
loc_60f0e4:
mov byte ptr [esp + 018h], 0
mov byte ptr [esp + 010h], 0
mov byte ptr [esp + 01Ch], 0
loc_60f0f3:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_60f0ff
add eax, 030h
jmp short loc_60f102
loc_60f0ff:
lea eax, [esi + 4]
loc_60f102:
fld dword ptr [esp + 020h]
mov edx, dword ptr [esp + 010h]
fsub dword ptr [eax]
push 0
fld dword ptr [esp + 028h]
push ecx
fsub dword ptr [eax + 4]
mov ecx, dword ptr [esp + 020h]
fld dword ptr [esp + 030h]
fsub dword ptr [eax + 8]
mov eax, dword ptr [esp + 024h]
fld st(2)
fmulp st(3), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(3), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(3), st(0)
fxch st(2)
fsqrt
fstp st(2)
fstp st(0)
fmul dword ptr ds:[unk_858b38]
fsubr dword ptr ds:[fOne]
fstp dword ptr [esp]
push 0FFh
push ecx
push edx
mov edx, dword ptr [esp + 034h]
push eax
mov eax, dword ptr [esp + 03Ch]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 04Ch]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esi + 0598h]
push eax
mov dword ptr [ecx + 8], edx
call near ptr _ZN14CWeaponEffects10MarkTargetEi7CVectorhhhhfh
add esp, 028h
loc_60f17c:
mov eax, dword ptr [esi + 0534h]
test eax, eax
je short loc_60f1c9
cmp eax, 6
je short loc_60f195
cmp eax, 7
jne short loc_60f1e7
cmp eax, 6
jne short loc_60f1f5
loc_60f195:
mov edi, dword ptr [esi + 0480h]
push 7
call near ptr _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities
fcomp dword ptr [edi + 018h]
add esp, 4
fnstsw ax
test ah, 041h
jne short loc_60f1f5
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov eax, dword ptr [esi + 0480h]
fmul dword ptr ds:[unk_858fcc]
fadd dword ptr [eax + 018h]
fstp dword ptr [eax + 018h]
jmp short loc_60f1f5
loc_60f1c9:
mov eax, dword ptr [esi + 046Ch]
test ah, 1
je short loc_60f1f5
mov eax, dword ptr [esi + 058Ch]
test eax, eax
je short loc_60f1f5
cmp dword ptr [eax + 0594h], 0Ah
je short loc_60f1f5
loc_60f1e7:
push 03F800000h
mov ecx, esi
push 0
call near ptr CPlayerPed__StillCanRun
loc_60f1f5:
movsx ecx, byte ptr [esi + 0718h]
imul ecx, ecx, 01Ch
push esi
lea ecx, [ecx + esi*1 + 05A0h]
call near ptr _ZN7CWeapon6UpdateEP4CPed
mov eax, dword ptr [esi + 0530h]
cmp eax, 037h
je short loc_60f21c
cmp eax, 036h
jne short loc_60f22b
loc_60f21c:
mov ecx, esi
call near ptr _ZN10CPlayerPed17ClearWeaponTargetEv
pop edi
pop esi
pop ebp
pop ebx
add esp, 034h
ret
loc_60f22b:
mov ebp, dword ptr [esp + 014h]
test ebp, ebp
je near ptr loc_60f2e5
push esi
mov ecx, ebp
call near ptr _ZN4CPad14WeaponJustDownEP10CPlayerPed
test al, al
je short loc_60f2b0
movsx edx, byte ptr [esi + 0718h]
imul edx, edx, 01Ch
mov edi, dword ptr [edx + esi*1 + 05A0h]
mov ecx, offset TheCamera
call near ptr _ZN7CCamera24Using1stPersonWeaponModeEv
test al, al
je short loc_60f275
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
cmp dword ptr [eax + esi*1 + 05A4h], ebx
jne short loc_60f2b0
loc_60f275:
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZNK16CPedIntelligence11GetTaskSwimEv
test eax, eax
jne short loc_60f2b0
cmp edi, 022h
jne short loc_60f293
push 03F800000h
push eax
push 029h
jmp short loc_60f2a6
loc_60f293:
cmp edi, 023h
je short loc_60f29d
cmp edi, 024h
jne short loc_60f2b0
loc_60f29d:
push 03F800000h
push 0
push 02Ah
loc_60f2a6:
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
loc_60f2b0:
mov ecx, esi
call near ptr _ZN4CPed14IsPedShootableEv
test al, al
je short loc_60f2e5
cmp dword ptr [esi + 0530h], 024h
je short loc_60f2e5
push esi
call near ptr _ZN6CWorld28FindPlayerSlotWithPedPointerEPv
imul eax, eax, 0190h
mov ecx, dword ptr [eax + unk_b7ce48]
add esp, 4
test ecx, ecx
jne short loc_60f2e5
push ebp
mov ecx, esi
call near ptr _ZN10CPlayerPed19ProcessWeaponSwitchEP4CPad
loc_60f2e5:
mov ecx, esi
call near ptr _ZN10CPlayerPed17ProcessAnimGroupsEv
xor ebx, ebx
cmp ebp, ebx
je near ptr loc_60f4a3
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
cmp word ptr [eax + unk_b6f1a8], 4
jne near ptr loc_60f4a3
cmp dword ptr [eax + unk_b6f1c4], ebx
jne near ptr loc_60f4a3
mov dword ptr [esi + 0748h], ebx
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
push ecx
fld dword ptr [eax + unk_b6f330]
fld dword ptr [eax + unk_b6f32c]
fchs
fxch st(1)
fpatan
fstp dword ptr [esp]
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fst dword ptr [esp + 014h]
fsub dword ptr [esi + 0558h]
mov eax, dword ptr [esi + 0530h]
add esp, 4
cmp eax, 010h
fabs
fstp dword ptr [esp + 014h]
je near ptr loc_60f49c
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_858f20]
fnstsw ax
test ah, 041h
jne near ptr loc_60f49c
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_86d200]
fnstsw ax
test ah, 5
jp near ptr loc_60f49c
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_86d1fc]
fnstsw ax
test ah, 041h
jne near ptr loc_60f44f
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_86d1f8]
fnstsw ax
test ah, 5
jp near ptr loc_60f44f
fld dword ptr [esi + 0558h]
push ecx
fsub dword ptr ds:[unk_86d1fc]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fstp dword ptr [esp + 018h]
fld dword ptr [esi + 0558h]
fadd dword ptr ds:[unk_86d1fc]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral16LimitRadianAngleEf
mov eax, dword ptr [esi + 073Ch]
fstp dword ptr [esp + 020h]
add esp, 4
cmp eax, 0497423F0h
je short loc_60f447
test dword ptr [esi + 046Ch], 04000000h
jne short loc_60f447
fld dword ptr [esp + 014h]
fsub dword ptr [esi + 073Ch]
fabs
fld dword ptr [esp + 01Ch]
fsub dword ptr [esi + 073Ch]
fabs
fxch st(1)
fxch st(1)
fcompp
fnstsw ax
test ah, 041h
jne short loc_60f43d
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esp + 010h], ecx
jmp short loc_60f44f
loc_60f43d:
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 010h], edx
jmp short loc_60f44f
loc_60f447:
mov eax, dword ptr [esp + 014h]
mov dword ptr [esp + 010h], eax
loc_60f44f:
mov ecx, dword ptr [esp + 010h]
push ebx
push 1
push ecx
mov ecx, esi
call near ptr sub_5dedc0
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
test eax, eax
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 01Ch]
jge short loc_60f487
fadd dword ptr ds:[unk_858c54]
loc_60f487:
fmul dword ptr ds:[unk_858c80]
call near ptr __ftol2
push eax
mov ecx, esi
call near ptr _ZN4CPed12SetLookTimerEj
jmp short loc_60f4a3
loc_60f49c:
mov ecx, esi
call near ptr sub_5e1950
loc_60f4a3:
cmp dword ptr [esi + 0534h], 7
jne short loc_60f4c8
test byte ptr [esi + 046Ch], 4
je short loc_60f4c8
mov ecx, esi
call near ptr sub_5e1950
push 0FAh
mov ecx, esi
call near ptr _ZN4CPed12SetLookTimerEj
loc_60f4c8:
fld dword ptr [esi + 044h]
fld dword ptr [esi + 048h]
fld st(1)
fmulp st(2), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fxch st(1)
fsqrt
fstp st(1)
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 5
mov eax, dword ptr [esi + 0480h]
jp short loc_60f519
mov ecx, dword ptr [eax + 024h]
cmp ecx, ebx
jne short loc_60f509
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, 01F4h
mov dword ptr [eax + 024h], edx
jmp short loc_60f52b
loc_60f509:
cmp dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE], ecx
jbe short loc_60f52b
mov ecx, dword ptr [eax + 034h]
or ecx, 1
jmp short loc_60f528
loc_60f519:
mov dword ptr [eax + 024h], ebx
mov eax, dword ptr [esi + 0480h]
mov ecx, dword ptr [eax + 034h]
and ecx, 0FFFFFFFEh
loc_60f528:
mov dword ptr [eax + 034h], ecx
loc_60f52b:
mov ecx, dword ptr [esi + 0480h]
mov al, byte ptr [ecx + 085h]
test al, al
je short loc_60f566
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_60f566
push ebx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad9GetTargetEv
test al, al
jne short loc_60f566
mov edx, dword ptr [esi + 0480h]
mov byte ptr [edx + 085h], al
loc_60f566:
cmp dword ptr [esi + 0530h], 0Ch
je short loc_60f592
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
cmp dword ptr [eax + esi*1 + 05A4h], 1
jne short loc_60f592
mov ecx, dword ptr [esi + 0480h]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + 06Ch], edx
loc_60f592:
push ebp
mov ecx, esi
call near ptr _ZN10CPlayerPed21ProcessGroupBehaviourEP4CPad
mov eax, dword ptr [esi + 046Ch]
mov edi, 0100h
db 085h,0C7h ; test edi, eax
je short loc_60f5b8
mov eax, dword ptr [esi + 058Ch]
push eax
call near ptr sub_423de0
add esp, 4
loc_60f5b8:
mov al, byte ptr [esi + 01Ch]
test al, al
js short loc_60f5c6
mov ecx, esi
call near ptr _ZN7CEntity13UpdateRpHAnimEv
loc_60f5c6:
test dword ptr [esi + 046Ch], edi
je short loc_60f613
push ebx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 012h], bx
je short loc_60f5f2
cmp word ptr [eax + 042h], bx
jne short loc_60f5f2
mov ecx, dword ptr [esi + 0480h]
mov byte ptr [ecx + 08Dh], 0
jmp short loc_60f613
loc_60f5f2:
push ebx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr CPad__DPadUpJustDown
test al, al
je short loc_60f613
mov edx, dword ptr [esi + 0480h]
mov byte ptr [edx + 08Dh], 1
loc_60f613:
test dword ptr [esi + 040h], edi
je near ptr loc_60f6f4
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
je short loc_60f628
add eax, 030h
jmp short loc_60f62b
loc_60f628:
lea eax, [esi + 4]
loc_60f62b:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 034h], eax
fld dword ptr [esp + 034h]
mov eax, dword ptr [esi + 0480h]
fadd dword ptr ds:[unk_858ce8]
push ebx
push 1
add eax, 090h
push eax
push ecx
fstp dword ptr [esp]
push edx
push ecx
call near ptr _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector
add esp, 018h
test al, al
je near ptr loc_60f6eb
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr [esp + 034h]
fadd dword ptr [eax + 8]
mov ecx, esi
fstp dword ptr [esp + 014h]
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr [esp + 034h]
mov edi, dword ptr [esi + 0480h]
fadd dword ptr [eax + 014h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [edi + 090h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 1
jne short loc_60f6aa
mov byte ptr [edi + 08Eh], 064h
jmp short loc_60f701
loc_60f6aa:
fld dword ptr [edi + 090h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jp short loc_60f6c4
mov byte ptr [edi + 08Eh], 0
jmp short loc_60f701
loc_60f6c4:
fld dword ptr [edi + 090h]
fsub dword ptr [esp + 014h]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 014h]
fdivp st(1), st(0)
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
mov byte ptr [edi + 08Eh], al
jmp short loc_60f701
loc_60f6eb:
and dword ptr [esi + 040h], 0FFFFFEFFh
jmp short loc_60f701
loc_60f6f4:
mov ecx, dword ptr [esi + 0480h]
mov byte ptr [ecx + 08Eh], 0
loc_60f701:
test byte ptr ds:[_ZN6CTimer14m_FrameCounterE], 07Fh
jne near ptr loc_60f85a
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
jne near ptr loc_60f85a
mov eax, dword ptr [esi + 0480h]
mov edx, dword ptr [eax + 038h]
imul edx, edx, 02D4h
mov cl, byte ptr [edx + unk_c09924]
test cl, cl
je near ptr loc_60f85a
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
add ecx, offset unk_c09928
call near ptr _ZNK19CPedGroupMembership27CountMembersExcludingLeaderEv
mov edi, eax
test edi, edi
jle near ptr loc_60f85a
mov eax, dword ptr [esi + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
push 0
add ecx, offset _ZN10CPedGroups9ms_groupsE
call near ptr sub_5fb0a0
fcomp dword ptr ds:[g_blendDist_]
fnstsw ax
test ah, 041h
jne near ptr loc_60f85a
mov eax, dword ptr [esi + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
push 0
add ecx, offset _ZN10CPedGroups9ms_groupsE
call near ptr sub_5fb0a0
fcomp dword ptr ds:[unk_858628]
fnstsw ax
test ah, 5
jp near ptr loc_60f85a
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
jne near ptr loc_60f85a
cmp edi, 1
push 0
push 0
push 0
push 03F800000h
mov ecx, esi
push 0
jne short loc_60f7df
push 09Eh
jmp short loc_60f7e4
loc_60f7df:
push 09Dh
loc_60f7e4:
call near ptr _ZN4CPed3SayEtjfhhh
xor ebp, ebp
jmp short loc_60f7f0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_60f7f0:
mov eax, dword ptr [esi + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
push ebp
add ecx, offset unk_c09928
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
mov edi, eax
test edi, edi
je short loc_60f854
push 03F800000h
push 0
call near ptr randomf
fcomp dword ptr ds:[unk_858b8c]
add esp, 8
fnstsw ax
test ah, 5
jp short loc_60f854
push 0
push 0
push 0
push 03F800000h
push 01194h
push 0BB8h
call near ptr random
add esp, 8
push eax
push 05Ch
mov ecx, edi
call near ptr _ZN4CPed3SayEtjfhhh
loc_60f854:
inc ebp
cmp ebp, 7
jl short loc_60f7f0
loc_60f85a:
mov eax, dword ptr [esi + 046Ch]
test ah, 1
jne short loc_60f89b
mov ecx, esi
call near ptr _ZNK9CPhysical16GetLightingTotalEv
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 041h
jp short loc_60f89b
call near ptr dummy_43E400
test al, al
jne short loc_60f89b
push 0
push 0
push 0
push 03F800000h
push 0
push 0152h
mov ecx, esi
call near ptr _ZN4CPed3SayEtjfhhh
loc_60f89b:
pop edi
pop esi
pop ebp
pop ebx
add esp, 034h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
