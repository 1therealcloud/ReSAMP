.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN16CTaskSimpleBeHit17FinishAnimBeHitCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation14SetCurrentTimeEf:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZNK16CPedIntelligence15GetTaskFightingEv:near
extern meleeData:byte
public _ZN16CTaskSimpleBeHit9StartAnimEP4CPed
public loc_62096e
public loc_620997
public loc_6209a0
public loc_6209a9
public loc_6209b2
public loc_6209b9
public loc_6209ed
public loc_6209ff
.text segment byte public use32 'CODE'
_ZN16CTaskSimpleBeHit9StartAnimEP4CPed:
push esi
mov esi, ecx
cmp dword ptr [esi + 010h], 0BFh
jne near ptr loc_6209b9
mov eax, dword ptr [esi + 020h]
test eax, eax
jne short loc_62096e
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_62096e
mov ecx, dword ptr [eax + 047Ch]
call near ptr _ZNK16CPedIntelligence15GetTaskFightingEv
test eax, eax
je short loc_62096e
mov cl, byte ptr [eax + 024h]
cmp cl, 4
jl short loc_62096e
mov al, byte ptr [eax + 025h]
cmp al, 2
jg short loc_62096e
movsx ecx, cl
movsx eax, al
add eax, 0DBh
sub ecx, 4
imul ecx, ecx, 088h
mov dword ptr [esi + 010h], eax
mov edx, dword ptr [ecx + meleeData]
mov dword ptr [esi + 014h], edx
jmp short loc_6209b9
loc_62096e:
cmp dword ptr [esi + 018h], 3
je short loc_6209b2
mov eax, dword ptr [esi + 020h]
dec eax
je short loc_6209a9
dec eax
je short loc_6209a0
dec eax
je short loc_620997
mov edx, dword ptr [esi + 01Ch]
xor eax, eax
cmp edx, 5
setle al
dec eax
and eax, 5
add eax, 020h
mov dword ptr [esi + 010h], eax
jmp short loc_6209b9
loc_620997:
mov dword ptr [esi + 010h], 023h
jmp short loc_6209b9
loc_6209a0:
mov dword ptr [esi + 010h], 022h
jmp short loc_6209b9
loc_6209a9:
mov dword ptr [esi + 010h], 021h
jmp short loc_6209b9
loc_6209b2:
mov dword ptr [esi + 010h], 020h
loc_6209b9:
mov al, byte ptr [esi + 0Dh]
test al, al
mov eax, dword ptr [esp + 8]
jne short loc_6209ff
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [esi + 014h]
push 041000000h
push ecx
mov ecx, dword ptr [eax + 018h]
push edx
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push 0
mov ecx, eax
mov dword ptr [esi + 024h], eax
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
mov byte ptr [esi + 0Dh], 1
loc_6209ed:
mov ecx, dword ptr [esi + 024h]
push esi
push offset _ZN16CTaskSimpleBeHit17FinishAnimBeHitCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
pop esi
ret 4
loc_6209ff:
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 018h]
push edx
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
mov dword ptr [esi + 024h], eax
jne short loc_6209ed
mov byte ptr [esi + 0Ch], 1
pop esi
ret 4
db 090h,090h
.text ends
end
