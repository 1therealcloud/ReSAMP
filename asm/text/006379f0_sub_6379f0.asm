.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN18CTaskSimpleSitDown19FinishAnimSitDownCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
public sub_6379f0
public loc_637a10
public loc_637a1f
.text segment byte public use32 'CODE'
sub_6379f0:
push esi
mov esi, ecx
mov al, byte ptr [esi + 8]
test al, al
push 040800000h
je short loc_637a10
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 018h]
push 0134h
push 035h
push ecx
jmp short loc_637a1f
loc_637a10:
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [edx + 018h]
push 094h
push 0
push eax
loc_637a1f:
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push esi
push offset _ZN18CTaskSimpleSitDown19FinishAnimSitDownCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [esi + 0Ch], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
