.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN30CTaskSimpleCarSlowBeDraggedOut31FinishAnimCarSlowBeDraggedOutCBEP21CAnimBlendAssociationPv:near
extern sub_648330:near
extern sub_64f680:near
public sub_64c190
.text segment byte public use32 'CODE'
sub_64c190:
push ecx
push esi
push edi
mov edi, dword ptr [esp + 010h]
push edi
mov esi, ecx
call near ptr sub_64f680
add esp, 4
lea eax, [esp + 010h]
push eax
lea ecx, [esp + 0Ch]
push ecx
mov ecx, esi
call near ptr sub_648330
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [edi + 018h]
push 0447A0000h
push edx
push eax
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push esi
push offset _ZN30CTaskSimpleCarSlowBeDraggedOut31FinishAnimCarSlowBeDraggedOutCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [esi + 0Ch], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov edx, dword ptr [esi + 0Ch]
xor eax, eax
mov ax, word ptr [edx + 02Eh]
pop edi
shr eax, 0Bh
and al, 1
mov byte ptr [esi + 019h], al
pop esi
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
