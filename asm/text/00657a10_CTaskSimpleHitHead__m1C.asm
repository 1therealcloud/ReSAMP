.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN18CTaskSimpleHitHead19FinishAnimHitHeadCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
public CTaskSimpleHitHead__m1C
public loc_657a20
public loc_657a50
.text segment byte public use32 'CODE'
CTaskSimpleHitHead__m1C:
push esi
mov esi, ecx
mov al, byte ptr [esi + 8]
test al, al
je short loc_657a20
mov al, 1
pop esi
ret 4
loc_657a20:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_657a50
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [eax + 018h]
push 041000000h
push 026h
push 0
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push esi
push offset _ZN18CTaskSimpleHitHead19FinishAnimHitHeadCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [esi + 0Ch], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
loc_657a50:
mov al, byte ptr [esi + 8]
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
