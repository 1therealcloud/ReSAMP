.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN15CTaskSimpleDuck10ProcessPedEP4CPed:near
extern _ZN15CTaskSimpleDuck16DeleteDuckAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
public _ZN33CTaskSimpleDuckWhileShotsWhizzing10ProcessPedEP4CPed
public loc_694677
.text segment byte public use32 'CODE'
_ZN33CTaskSimpleDuckWhileShotsWhizzing10ProcessPedEP4CPed:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 010h]
test eax, eax
push edi
mov edi, dword ptr [esp + 0Ch]
jne short loc_694677
mov eax, dword ptr [edi + 018h]
push 040800000h
push 08Dh
push 0
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push esi
push offset _ZN15CTaskSimpleDuck16DeleteDuckAnimCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [esi + 010h], eax
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
loc_694677:
push edi
mov ecx, esi
call near ptr _ZN15CTaskSimpleDuck10ProcessPedEP4CPed
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
