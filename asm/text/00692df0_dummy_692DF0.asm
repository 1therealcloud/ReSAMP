.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN20CTaskSimpleShakeFist21FinishAnimShakeFistCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
public dummy_692DF0
.text segment byte public use32 'CODE'
dummy_692DF0:
mov eax, dword ptr [esp + 4]
push esi
push 040800000h
push 090h
mov esi, ecx
mov ecx, dword ptr [eax + 018h]
push 0
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
mov dword ptr [esi + 0Ch], eax
or byte ptr [eax + 02Eh], 8
mov eax, dword ptr [esi + 0Ch]
or byte ptr [eax + 02Eh], 4
mov ecx, dword ptr [esi + 0Ch]
add esp, 010h
push esi
push offset _ZN20CTaskSimpleShakeFist21FinishAnimShakeFistCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
pop esi
ret 4
db 090h
.text ends
end
