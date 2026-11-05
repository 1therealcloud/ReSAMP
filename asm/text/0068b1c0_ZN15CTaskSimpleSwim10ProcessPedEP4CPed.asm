.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedDamageResponseCalculator__dtor:near
extern CVector__Sub:near
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN10CPlayerPed18HandlePlayerBreathEbf:near
extern _ZN10FxSystem_c4KillEv:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb:near
extern _ZN12CEventDamageD2Ev:near
extern _ZN15CTaskSimpleSwim14ProcessEffectsEP4CPed:near
extern _ZN15CTaskSimpleSwim15DestroyFxSystemEv:near
extern _ZN15CTaskSimpleSwim16ProcessControlAIEP4CPed:near
extern _ZN15CTaskSimpleSwim16ProcessSwimAnimsEP4CPed:near
extern _ZN15CTaskSimpleSwim19ProcessControlInputEP10CPlayerPed:near
extern _ZN15CTaskSimpleSwim25ProcessSwimmingResistanceEP4CPed:near
extern _ZN28CPedDamageResponseCalculator21ComputeDamageResponseEP4CPedR18CPedDamageResponseb:near
extern _ZN28CPedDamageResponseCalculatorC2EPK7CEntityf11eWeaponType14ePedPieceTypesb:near
extern _ZN4CPed12SetMoveStateE10eMoveState:near
extern _ZN4CPed18RestoreHeadingRateEv:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK12CEventDamage10AffectsPedEP4CPed:near
extern _ZNK4CPed8IsPlayerEv:near
extern __ftol2:near
extern _eh_handler_68b1c0:near
extern fOne:byte
extern unk_858b38:byte
extern unk_858b8c:byte
extern unk_858c4c:byte
extern unk_85a310:byte
extern unk_870878:byte
extern unk_8d2fc0:byte
public _ZN15CTaskSimpleSwim10ProcessPedEP4CPed
public loc_68b21b
public loc_68b2a1
public loc_68b2a4
public loc_68b2b0
public loc_68b2b3
public loc_68b32b
public loc_68b344
public loc_68b34f
public loc_68b38c
public loc_68b3e3
public loc_68b3f1
public loc_68b469
public loc_68b46d
public loc_68b4a0
public loc_68b4bf
public loc_68b4d9
public loc_68b501
public loc_68b508
public loc_68b529
public loc_68b543
public loc_68b563
public loc_68b572
public loc_68b574
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleSwim10ProcessPedEP4CPed:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_68b1c0
push eax
mov dword ptr fs:[0], esp
sub esp, 05Ch
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 078h]
push edi
mov edi, ecx
mov eax, dword ptr [edi + 038h]
xor ebp, ebp
cmp eax, ebp
je short loc_68b21b
mov eax, dword ptr [esi + 04D4h]
mov ecx, dword ptr [esi + 018h]
push 041000000h
push 3
push eax
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
mov ebx, 1
add esp, 010h
mov dword ptr [esi + 0534h], ebx
mov dword ptr [esi + 0538h], ebx
jmp near ptr loc_68b563
loc_68b21b:
fld dword ptr [edi + 054h]
fcomp dword ptr ds:[unk_8d2fc0]
fnstsw ax
test ah, 041h
je near ptr loc_68b4bf
mov eax, dword ptr [esi + 046Ch]
test ah, 1
jne near ptr loc_68b4bf
and eax, 0FFFFFDFFh
mov ecx, esi
mov dword ptr [esi + 046Ch], eax
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_68b3f1
mov eax, dword ptr [edi + 058h]
xor ebx, ebx
cmp eax, ebx
mov ebp, 4
jbe near ptr loc_68b344
cmp word ptr [edi + 0Ah], bp
je near ptr loc_68b344
push esi
mov ecx, edi
call near ptr _ZN15CTaskSimpleSwim16ProcessControlAIEP4CPed
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
mov ecx, dword ptr [edi + 058h]
cmp ecx, eax
jbe short loc_68b2a1
sub ecx, eax
mov dword ptr [edi + 058h], ecx
jmp short loc_68b2a4
loc_68b2a1:
mov dword ptr [edi + 058h], ebx
loc_68b2a4:
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
je short loc_68b2b0
add eax, 030h
jmp short loc_68b2b3
loc_68b2b0:
lea eax, [esi + 4]
loc_68b2b3:
push eax
lea edx, [edi + 014h]
push edx
lea eax, [esp + 01Ch]
push eax
call near ptr CVector__Sub
fld dword ptr [eax + 4]
fld dword ptr [eax]
mov ecx, dword ptr [esi + 0480h]
fld st(0)
add esp, 0Ch
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fstp dword ptr [ecx + 014h]
mov ecx, dword ptr [esi + 0480h]
fld dword ptr [ecx + 014h]
fcomp dword ptr ds:[unk_870878]
fnstsw ax
test ah, 5
jp short loc_68b32b
push 040800000h
mov dword ptr [ecx + 014h], ebx
mov edx, dword ptr [esi + 04D4h]
mov eax, dword ptr [esi + 018h]
push 3
push edx
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov ecx, esi
call near ptr _ZN4CPed18RestoreHeadingRateEv
mov ecx, edi
call near ptr _ZN15CTaskSimpleSwim15DestroyFxSystemEv
mov al, 1
jmp near ptr loc_68b574
loc_68b32b:
fld dword ptr [ecx + 014h]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 041h
jne short loc_68b34f
mov dword ptr [ecx + 014h], 03F800000h
jmp short loc_68b34f
loc_68b344:
push esi
mov ecx, edi
call near ptr _ZN15CTaskSimpleSwim19ProcessControlInputEP10CPlayerPed
mov dword ptr [edi + 058h], ebx
loc_68b34f:
cmp word ptr [edi + 0Ah], bp
mov byte ptr [esp + 010h], 0
mov dword ptr [esp + 07Ch], 03F800000h
jne short loc_68b38c
mov ecx, dword ptr [esi + 018h]
push 013Ah
push ecx
mov byte ptr [esp + 018h], 1
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
cmp eax, ebx
je short loc_68b38c
fld dword ptr [eax + 024h]
fmul dword ptr [eax + 018h]
fadd dword ptr ds:[fOne]
fstp dword ptr [esp + 07Ch]
loc_68b38c:
mov edx, dword ptr [esp + 07Ch]
mov eax, dword ptr [esp + 010h]
push edx
push eax
mov ecx, esi
call near ptr _ZN10CPlayerPed18HandlePlayerBreathEbf
mov al, byte ptr [edi + 8]
test al, al
je short loc_68b3e3
cmp word ptr [edi + 0Ah], bp
je short loc_68b3e3
mov ebp, dword ptr [esi + 0480h]
push 8
call near ptr _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities
fmul dword ptr ds:[unk_858b8c]
fcomp dword ptr [ebp + 044h]
add esp, 4
fnstsw ax
test ah, 041h
jne short loc_68b3e3
push 0
push 0
push 0
push 03F800000h
push 0
push 0164h
mov ecx, esi
call near ptr _ZN4CPed3SayEtjfhhh
loc_68b3e3:
push 0
mov ecx, esi
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
jmp near ptr loc_68b4a0
loc_68b3f1:
push esi
mov ecx, edi
call near ptr _ZN15CTaskSimpleSwim16ProcessControlAIEP4CPed
cmp word ptr [edi + 0Ah], 4
jne near ptr loc_68b4a0
mov ecx, dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push ebp
push 3
push 035h
push ecx
push ebp
lea ecx, [esp + 028h]
call near ptr _ZN28CPedDamageResponseCalculatorC2EPK7CEntityf11eWeaponType14ePedPieceTypesb
mov edx, dword ptr [esi + 046Ch]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
shr edx, 8
mov ebx, 1
and dl, bl
lea ecx, [esp + 028h]
mov dword ptr [esp + 074h], ebp
push edx
push ebp
push ebp
push 3
push 035h
push eax
push ebp
call near ptr _ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb
push esi
lea ecx, [esp + 02Ch]
mov byte ptr [esp + 078h], bl
call near ptr _ZNK12CEventDamage10AffectsPedEP4CPed
test al, al
je short loc_68b469
push ebx
lea ecx, [esp + 064h]
push ecx
push esi
lea ecx, [esp + 020h]
call near ptr _ZN28CPedDamageResponseCalculator21ComputeDamageResponseEP4CPedR18CPedDamageResponseb
jmp short loc_68b46d
loc_68b469:
mov byte ptr [esp + 06Ah], bl
loc_68b46d:
mov eax, dword ptr [esi + 047Ch]
push ebp
lea edx, [esp + 02Ch]
push edx
lea ecx, [eax + 068h]
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 028h]
mov byte ptr [esp + 074h], 0
call near ptr _ZN12CEventDamageD2Ev
lea ecx, [esp + 014h]
mov dword ptr [esp + 074h], 0FFFFFFFFh
call near ptr CPedDamageResponseCalculator__dtor
loc_68b4a0:
push esi
mov ecx, edi
call near ptr _ZN15CTaskSimpleSwim16ProcessSwimAnimsEP4CPed
push esi
mov ecx, edi
call near ptr _ZN15CTaskSimpleSwim25ProcessSwimmingResistanceEP4CPed
push esi
mov ecx, edi
call near ptr _ZN15CTaskSimpleSwim14ProcessEffectsEP4CPed
xor al, al
jmp near ptr loc_68b574
loc_68b4bf:
mov ecx, dword ptr [edi + 0Ch]
xor eax, eax
cmp ecx, 0BFh
je short loc_68b4d9
mov eax, dword ptr [esi + 018h]
push ecx
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
loc_68b4d9:
cmp eax, ebp
mov ebx, 1
mov ecx, 3
mov dword ptr [esi + 0538h], ebx
mov dword ptr [esi + 0534h], ebx
je short loc_68b543
cmp word ptr [eax + 02Ch], 080h
jne short loc_68b501
or byte ptr [eax + 02Eh], 8
jmp short loc_68b508
loc_68b501:
mov dword ptr [eax + 01Ch], 0C0800000h
loc_68b508:
mov eax, dword ptr [edi + 0Ch]
cmp eax, 0137h
jne short loc_68b529
mov ebp, 4
xor ecx, ecx
mov dword ptr [esi + 0538h], ebp
mov dword ptr [esi + 0534h], ebp
xor ebp, ebp
jmp short loc_68b543
loc_68b529:
cmp eax, 0138h
jne short loc_68b543
mov eax, 6
mov ecx, ebx
mov dword ptr [esi + 0538h], eax
mov dword ptr [esi + 0534h], eax
loc_68b543:
mov edx, dword ptr [esi + 018h]
push 040800000h
push ecx
mov ecx, dword ptr [esi + 04D4h]
push ecx
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov ecx, esi
call near ptr _ZN4CPed18RestoreHeadingRateEv
loc_68b563:
mov ecx, dword ptr [edi + 05Ch]
cmp ecx, ebp
je short loc_68b572
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [edi + 05Ch], ebp
loc_68b572:
mov al, bl
loc_68b574:
mov ecx, dword ptr [esp + 06Ch]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 068h
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
