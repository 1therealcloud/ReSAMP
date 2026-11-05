.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClumpP19CAnimBlendHierarchyif:near
extern _ZN14CTaskSimpleDie15FinishAnimDieCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern fZero:byte
extern sub_5ded10:near
extern sub_5e5320:near
public sub_637520
public loc_637543
public loc_637554
public loc_637587
.text segment byte public use32 'CODE'
sub_637520:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 010h]
test eax, eax
mov ecx, dword ptr [esi + 018h]
push edi
mov edi, dword ptr [esp + 0Ch]
push ecx
je short loc_637543
mov edx, dword ptr [esi + 014h]
push edx
push eax
mov eax, dword ptr [edi + 018h]
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClumpP19CAnimBlendHierarchyif
jmp short loc_637554
loc_637543:
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [edi + 018h]
push edx
push eax
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
loc_637554:
add esp, 010h
push esi
push offset _ZN14CTaskSimpleDie15FinishAnimDieCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [esi + 024h], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov eax, dword ptr [esi + 024h]
and byte ptr [eax + 02Eh], 0F7h
fld dword ptr [esi + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_637587
mov edx, dword ptr [esi + 024h]
mov eax, dword ptr [esi + 01Ch]
mov dword ptr [edx + 024h], eax
loc_637587:
mov ecx, edi
call near ptr sub_5e5320
mov ecx, edi
mov dword ptr [edi + 0540h], 0
call near ptr sub_5ded10
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [edi + 0750h], ecx
pop edi
pop esi
ret 4
.text ends
end
