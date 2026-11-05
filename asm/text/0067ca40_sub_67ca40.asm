.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN15CTaskSimpleFall16FinishAnimFallCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation14SetCurrentTimeEf:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
public sub_67ca40
public loc_67ca59
public loc_67ca89
public loc_67caa6
public loc_67cafa
public loc_67cb42
.text segment byte public use32 'CODE'
sub_67ca40:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 0FCh]
test eax, eax
mov esi, ecx
je short loc_67ca59
pop edi
xor al, al
pop esi
ret 4
loc_67ca59:
mov eax, dword ptr [esi + 0Ch]
cmp eax, 0BFh
jne short loc_67caa6
mov eax, dword ptr [edi + 018h]
push 069h
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
mov dword ptr [esi + 014h], eax
jne short loc_67ca89
mov ecx, dword ptr [edi + 018h]
push 06Ah
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
mov dword ptr [esi + 014h], eax
loc_67ca89:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je near ptr loc_67cb42
push esi
push offset _ZN15CTaskSimpleFall16FinishAnimFallCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
pop edi
mov al, 1
pop esi
ret 4
loc_67caa6:
mov edx, dword ptr [edi + 018h]
push eax
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
mov dword ptr [esi + 014h], eax
je short loc_67cafa
push 0
mov ecx, eax
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
mov eax, dword ptr [esi + 014h]
mov dword ptr [eax + 018h], 0
mov ecx, dword ptr [esi + 014h]
mov dword ptr [ecx + 01Ch], 041000000h
mov eax, dword ptr [esi + 014h]
or byte ptr [eax + 02Eh], 5
mov eax, dword ptr [esi + 014h]
and byte ptr [eax + 02Eh], 0F7h
mov ecx, dword ptr [esi + 014h]
push esi
push offset _ZN15CTaskSimpleFall16FinishAnimFallCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
pop edi
mov al, 1
pop esi
ret 4
loc_67cafa:
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [edi + 018h]
push 041000000h
push edx
push eax
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
mov dword ptr [esi + 014h], eax
or byte ptr [eax + 02Eh], 4
mov eax, dword ptr [esi + 014h]
and byte ptr [eax + 02Eh], 0F7h
mov ecx, dword ptr [esi + 014h]
add esp, 010h
push esi
push offset _ZN15CTaskSimpleFall16FinishAnimFallCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
cmp dword ptr [esi + 0Ch], 06Ah
jne short loc_67cb42
mov ecx, dword ptr [esi + 014h]
push 03ECCCCCDh
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
loc_67cb42:
pop edi
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
