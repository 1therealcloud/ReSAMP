.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClumpP19CAnimBlendHierarchyif:near
extern _ZN15CTaskSimpleAnim15FinishRunAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
public _sub_61ADF0
public loc_61ae12
public loc_61ae2b
.text segment byte public use32 'CODE'
_sub_61ADF0:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 044h]
test eax, eax
je short loc_61ae12
mov ecx, dword ptr [esi + 048h]
mov edx, dword ptr [esi + 018h]
push ecx
push edx
push eax
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [eax + 018h]
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClumpP19CAnimBlendHierarchyif
jmp short loc_61ae2b
loc_61ae12:
mov edx, dword ptr [esi + 048h]
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 010h]
push edx
mov edx, dword ptr [esp + 0Ch]
push eax
mov eax, dword ptr [edx + 018h]
push ecx
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
loc_61ae2b:
add esp, 010h
push esi
push offset _ZN15CTaskSimpleAnim15FinishRunAnimCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [esi + 8], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
