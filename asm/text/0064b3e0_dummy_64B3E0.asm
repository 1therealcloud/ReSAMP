.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN17CVehicleAnimGroup8GetGroupEi:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN21CTaskSimpleCarShuffle22FinishAnimCarShuffleCBEP21CAnimBlendAssociationPv:near
extern _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE:byte
public dummy_64B3E0
.text segment byte public use32 'CODE'
dummy_64B3E0:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 0384h]
movzx ecx, byte ptr [ecx + 0DEh]
imul ecx, ecx, 094h
push 0174h
add ecx, offset _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE
call near ptr _ZN17CVehicleAnimGroup8GetGroupEi
mov edx, dword ptr [esp + 8]
push 0447A0000h
push 0174h
push eax
mov eax, dword ptr [edx + 018h]
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push esi
push offset _ZN21CTaskSimpleCarShuffle22FinishAnimCarShuffleCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [esi + 0Ch], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
