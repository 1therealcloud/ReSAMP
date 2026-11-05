.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN18CTaskSimpleTurn18019FinishAnimTurn180CBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN4CPed18RestoreHeadingRateEv:near
public CTask_86E01C__m1C
public loc_6399a9
public loc_6399e6
.text segment byte public use32 'CODE'
CTask_86E01C__m1C:
push esi
mov esi, ecx
mov al, byte ptr [esi + 8]
test al, al
je short loc_6399a9
mov ecx, dword ptr [esp + 8]
call near ptr _ZN4CPed18RestoreHeadingRateEv
mov al, 1
pop esi
ret 4
loc_6399a9:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_6399e6
mov eax, dword ptr [esp + 8]
push 040800000h
push 088h
mov dword ptr [eax + 0560h], 0
mov eax, dword ptr [eax + 018h]
push 0
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push esi
push offset _ZN18CTaskSimpleTurn18019FinishAnimTurn180CBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [esi + 0Ch], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
loc_6399e6:
xor al, al
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
