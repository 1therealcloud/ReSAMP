.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN17CVehicleAnimGroup8GetGroupEi:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE:byte
extern _ZN39CTaskSimpleCarOpenLockedDoorFromOutside40FinishAnimCarOpenLockedDoorFromOutsideCBEP21CAnimBlendAssociationPv:near
public sub_64ae00
public loc_64ae16
public loc_64ae1b
.text segment byte public use32 'CODE'
sub_64ae00:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
cmp eax, 0Ah
push edi
je short loc_64ae16
cmp eax, 0Bh
mov edi, 0186h
jne short loc_64ae1b
loc_64ae16:
mov edi, 0185h
loc_64ae1b:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 0384h]
movzx ecx, byte ptr [ecx + 0DEh]
imul ecx, ecx, 094h
push edi
add ecx, offset _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE
call near ptr _ZN17CVehicleAnimGroup8GetGroupEi
mov edx, dword ptr [esp + 0Ch]
push 040800000h
push edi
push eax
mov eax, dword ptr [edx + 018h]
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push esi
push offset _ZN39CTaskSimpleCarOpenLockedDoorFromOutside40FinishAnimCarOpenLockedDoorFromOutsideCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [esi + 0Ch], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
