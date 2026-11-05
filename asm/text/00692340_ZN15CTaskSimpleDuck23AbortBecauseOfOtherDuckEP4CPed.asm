.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
public _ZN15CTaskSimpleDuck23AbortBecauseOfOtherDuckEP4CPed
public loc_69235d
public loc_692381
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleDuck23AbortBecauseOfOtherDuckEP4CPed:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
je short loc_69235d
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov dword ptr [esi + 010h], 0
loc_69235d:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_692381
push 0
mov dword ptr [eax + 01Ch], 0C1000000h
mov ecx, dword ptr [esi + 014h]
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov dword ptr [esi + 014h], 0
loc_692381:
mov al, 1
mov byte ptr [esi + 01Ah], al
mov byte ptr [esi + 018h], al
pop esi
ret 4
db 090h,090h,090h
.text ends
end
