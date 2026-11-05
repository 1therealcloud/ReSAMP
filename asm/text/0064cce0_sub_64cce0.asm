.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN17CVehicleAnimGroup8GetGroupEi:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE:byte
extern sub_648ee0:near
extern sub_64f680:near
public sub_64cce0
public loc_64cd04
public loc_64cd09
.text segment byte public use32 'CODE'
sub_64cce0:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
push ebx
mov esi, ecx
call near ptr sub_64f680
mov eax, dword ptr [esi + 014h]
add esp, 4
cmp eax, 0Ah
je short loc_64cd04
cmp eax, 0Bh
mov edi, 0184h
jne short loc_64cd09
loc_64cd04:
mov edi, 0183h
loc_64cd09:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 0384h]
movzx ecx, byte ptr [ecx + 0DEh]
imul ecx, ecx, 094h
push edi
add ecx, offset _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE
call near ptr _ZN17CVehicleAnimGroup8GetGroupEi
mov edx, dword ptr [ebx + 018h]
push 0447A0000h
push edi
push eax
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push esi
push offset sub_648ee0
mov ecx, eax
mov dword ptr [esi + 0Ch], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
