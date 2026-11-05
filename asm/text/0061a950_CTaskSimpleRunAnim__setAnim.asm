.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN15CTaskSimpleAnim15FinishRunAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
public CTaskSimpleRunAnim__setAnim
.text segment byte public use32 'CODE'
CTaskSimpleRunAnim__setAnim:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esi + 010h]
push eax
mov eax, dword ptr [esp + 0Ch]
push ecx
mov ecx, dword ptr [eax + 018h]
push edx
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push esi
push offset _ZN15CTaskSimpleAnim15FinishRunAnimCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [esi + 8], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
