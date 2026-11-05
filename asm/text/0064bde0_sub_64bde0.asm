.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN20CTaskSimpleCarGetOut21FinishAnimCarGetOutCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern sub_647330:near
extern sub_64f680:near
public sub_64bde0
.text segment byte public use32 'CODE'
sub_64bde0:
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
call near ptr sub_647330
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
push offset _ZN20CTaskSimpleCarGetOut21FinishAnimCarGetOutCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [esi + 0Ch], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
pop edi
pop esi
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
