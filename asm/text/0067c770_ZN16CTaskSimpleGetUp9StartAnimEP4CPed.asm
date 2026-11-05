.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedDamageResponseCalculator__dtor:near
extern CPlaceable__GetMatrix:near
extern _Z21IsVehiclePointerValidP8CVehicle:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb:near
extern _ZN12CEventDamageD2Ev:near
extern _ZN16CTaskSimpleGetUp17FinishAnimGetUpCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN28CPedDamageResponseCalculator21ComputeDamageResponseEP4CPedR18CPedDamageResponseb:near
extern _ZN28CPedDamageResponseCalculatorC2EPK7CEntityf11eWeaponType14ePedPieceTypesb:near
extern _ZN4CPad6GetPadEi:near
extern _ZN4CPed11SetPedStateE9ePedState:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK12CEventDamage10AffectsPedEP4CPed:near
extern _ZNK4CPed8IsPlayerEv:near
extern _eh_handler_67c770:near
extern fZero:byte
extern sub_4185c0:near
extern sub_4d6a70:near
extern sub_616a40:near
extern unk_c18f98:byte
public _ZN16CTaskSimpleGetUp9StartAnimEP4CPed
public loc_67c7ca
public loc_67c870
public loc_67c8a9
public loc_67c918
public loc_67c939
public loc_67c93e
public loc_67c972
public loc_67c988
public loc_67c98c
public loc_67c9ba
public loc_67c9c2
.text segment byte public use32 'CODE'
_ZN16CTaskSimpleGetUp9StartAnimEP4CPed:
push -1
push offset _eh_handler_67c770
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 05Ch
push ebx
push esi
mov esi, dword ptr [esp + 074h]
push edi
mov ebx, ecx
push esi
mov dword ptr [esp + 010h], ebx
call near ptr sub_616a40
mov edi, eax
add esp, 4
test edi, edi
je short loc_67c7ca
cmp dword ptr [edi + 0590h], 9
je short loc_67c7ca
cmp dword ptr [edi + 0594h], 2
je short loc_67c7ca
cmp edi, dword ptr [esi + 0FCh]
je short loc_67c7ca
cmp edi, dword ptr [esi + 0568h]
jne near ptr loc_67c870
loc_67c7ca:
mov eax, dword ptr [esi + 0128h]
test eax, eax
je near ptr loc_67c98c
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 2
jne near ptr loc_67c98c
cmp dword ptr [eax + 0590h], 9
je near ptr loc_67c98c
cmp dword ptr [eax + 0594h], 2
je near ptr loc_67c98c
push eax
call near ptr _Z21IsVehiclePointerValidP8CVehicle
add esp, 4
test al, al
je near ptr loc_67c98c
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
xor edx, edx
mov dl, byte ptr [esi + 020h]
lea ecx, [edx + eax*1 - 3]
test cl, 7
jne short loc_67c870
mov ecx, dword ptr [esi + 0128h]
movsx edx, word ptr [ecx + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx edx, word ptr [esi + 022h]
mov eax, dword ptr [eax + 014h]
mov edx, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ebx, dword ptr [esi + 014h]
push ebp
mov ebp, dword ptr [edx + 014h]
push 0
push 0
push 0
push offset unk_c18f98
push eax
call near ptr CPlaceable__GetMatrix
push eax
push ebp
push ebx
call near ptr sub_4185c0
add esp, 020h
test eax, eax
pop ebp
jle near ptr loc_67c988
loc_67c870:
mov edx, dword ptr [esi + 0478h]
or edx, 8
mov ecx, esi
mov dword ptr [esi + 0478h], edx
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_67c918
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fst dword ptr [esp + 078h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_67c972
loc_67c8a9:
mov eax, dword ptr [esp + 078h]
push 0
push 3
push 032h
push eax
push edi
lea ecx, [esp + 024h]
call near ptr _ZN28CPedDamageResponseCalculatorC2EPK7CEntityf11eWeaponType14ePedPieceTypesb
mov ecx, dword ptr [esi + 046Ch]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
shr ecx, 8
and ecx, 0FFFFFF01h
push ecx
push 0
push 0
push 3
push 032h
push edx
push edi
lea ecx, [esp + 040h]
mov dword ptr [esp + 08Ch], 0
call near ptr _ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb
push esi
lea ecx, [esp + 028h]
mov byte ptr [esp + 074h], 1
call near ptr _ZNK12CEventDamage10AffectsPedEP4CPed
test al, al
je short loc_67c939
push 1
lea eax, [esp + 060h]
push eax
push esi
lea ecx, [esp + 01Ch]
call near ptr _ZN28CPedDamageResponseCalculator21ComputeDamageResponseEP4CPedR18CPedDamageResponseb
jmp short loc_67c93e
loc_67c918:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 010Eh], 0
je short loc_67c972
mov dword ptr [esp + 078h], 0447A0000h
jmp near ptr loc_67c8a9
loc_67c939:
mov byte ptr [esp + 066h], 1
loc_67c93e:
mov esi, dword ptr [esi + 047Ch]
push 0
lea ecx, [esp + 028h]
push ecx
lea ecx, [esi + 068h]
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 024h]
mov byte ptr [esp + 070h], 0
call near ptr _ZN12CEventDamageD2Ev
lea ecx, [esp + 010h]
mov dword ptr [esp + 070h], 0FFFFFFFFh
call near ptr CPedDamageResponseCalculator__dtor
loc_67c972:
pop edi
pop esi
xor al, al
pop ebx
mov ecx, dword ptr [esp + 05Ch]
mov dword ptr fs:[0], ecx
add esp, 068h
ret 4
loc_67c988:
mov ebx, dword ptr [esp + 0Ch]
loc_67c98c:
mov edx, dword ptr [esi + 018h]
push 0800h
push edx
mov dword ptr [esi + 0128h], 0
call near ptr sub_4d6a70
add esp, 8
test eax, eax
push 0447A0000h
je short loc_67c9ba
mov eax, dword ptr [esi + 018h]
push 073h
push 0
push eax
jmp short loc_67c9c2
loc_67c9ba:
mov ecx, dword ptr [esi + 018h]
push 070h
push 0
push ecx
loc_67c9c2:
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push ebx
push offset _ZN16CTaskSimpleGetUp17FinishAnimGetUpCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [ebx + 0Ch], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
push 1
mov ecx, esi
call near ptr _ZN4CPed11SetPedStateE9ePedState
mov ecx, dword ptr [esp + 068h]
pop edi
pop esi
mov al, 1
pop ebx
mov dword ptr fs:[0], ecx
add esp, 068h
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
