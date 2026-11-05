.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN18CTaskSimpleGiveCPR19FinishGiveCPRAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern sub_658900:near
public CTask_86F4C8__m1C
public loc_65a7dc
public loc_65a7f0
public loc_65a81f
.text segment byte public use32 'CODE'
CTask_86F4C8__m1C:
push esi
mov esi, ecx
mov al, byte ptr [esi + 8]
test al, 1
mov ecx, dword ptr [esp + 8]
je short loc_65a7dc
mov edx, dword ptr [ecx + 0540h]
and al, 0FEh
mov dword ptr [esi + 014h], edx
mov byte ptr [esi + 8], al
loc_65a7dc:
test byte ptr [esi + 8], 2
je short loc_65a7f0
push ecx
mov ecx, esi
call near ptr sub_658900
mov al, 1
pop esi
ret 4
loc_65a7f0:
mov eax, dword ptr [esi + 010h]
test eax, eax
jne short loc_65a81f
mov eax, dword ptr [ecx + 018h]
push 040800000h
push 0104h
push 02Eh
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push esi
push offset _ZN18CTaskSimpleGiveCPR19FinishGiveCPRAnimCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [esi + 010h], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
loc_65a81f:
xor al, al
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
