.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN33CTaskSimpleCarOpenDoorFromOutside34FinishAnimCarOpenDoorFromOutsideCBEP21CAnimBlendAssociationPv:near
extern dummy_645FA0:near
public sub_64ad90
.text segment byte public use32 'CODE'
sub_64ad90:
sub esp, 8
push esi
mov esi, ecx
lea eax, [esp + 4]
push eax
lea ecx, [esp + 0Ch]
push ecx
mov ecx, esi
call near ptr dummy_645FA0
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 010h]
push 040800000h
push edx
mov edx, dword ptr [ecx + 018h]
push eax
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push esi
push offset _ZN33CTaskSimpleCarOpenDoorFromOutside34FinishAnimCarOpenDoorFromOutsideCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [esi + 0Ch], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
pop esi
add esp, 8
ret 4
db 090h,090h,090h
.text ends
end
