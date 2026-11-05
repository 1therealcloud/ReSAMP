.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClumpP19CAnimBlendHierarchyif:near
extern _ZN12CAnimManager14ms_aAnimBlocksE:byte
extern _ZN12CAnimManager15AddAnimBlockRefEi:near
extern _ZN12CAnimManager16GetAnimBlockNameE12AssocGroupId:near
extern _ZN12CAnimManager17GetAnimationBlockEPKc:near
extern _ZN12CAnimManager19ms_aAnimAssocGroupsE:byte
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN21CTaskSimpleHoldEntity22FinishAnimHoldEntityCBEP21CAnimBlendAssociationPv:near
public sub_692ff0
public loc_693026
public loc_693055
public loc_693072
public loc_6930ab
public loc_6930cc
public loc_6930e1
.text segment byte public use32 'CODE'
sub_692ff0:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 030h]
test eax, eax
push edi
je short loc_693026
mov ecx, dword ptr [esi + 028h]
or ecx, 0414h
push 040800000h
push ecx
push eax
mov eax, dword ptr [esp + 018h]
mov dword ptr [esi + 028h], ecx
mov ecx, dword ptr [eax + 018h]
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClumpP19CAnimBlendHierarchyif
add esp, 010h
mov dword ptr [esi + 038h], eax
jmp near ptr loc_6930ab
loc_693026:
mov eax, dword ptr [esi + 024h]
test eax, eax
je short loc_693072
mov ecx, dword ptr [esi + 02Ch]
test ecx, ecx
jne short loc_693072
mov ecx, dword ptr ds:[_ZN12CAnimManager19ms_aAnimAssocGroupsE]
lea edx, [eax + eax*4]
mov edi, dword ptr [ecx + edx*4]
test edi, edi
jne short loc_693055
push eax
call near ptr _ZN12CAnimManager16GetAnimBlockNameE12AssocGroupId
push eax
call near ptr _ZN12CAnimManager17GetAnimationBlockEPKc
add esp, 8
mov edi, eax
loc_693055:
mov cl, byte ptr [edi + 010h]
mov eax, edi
sub eax, offset _ZN12CAnimManager14ms_aAnimBlocksE
sar eax, 5
test cl, cl
je short loc_6930cc
push eax
call near ptr _ZN12CAnimManager15AddAnimBlockRefEi
add esp, 4
mov dword ptr [esi + 02Ch], edi
loc_693072:
mov edx, dword ptr [esi + 020h]
mov eax, dword ptr [esi + 024h]
mov ecx, dword ptr [esp + 0Ch]
push 040800000h
push edx
mov edx, dword ptr [ecx + 018h]
push eax
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
mov dword ptr [esi + 038h], eax
or byte ptr [eax + 02Eh], 4
mov eax, dword ptr [esi]
add esp, 010h
mov ecx, esi
call dword ptr [eax + 010h]
cmp eax, 0133h
jne short loc_6930ab
mov eax, dword ptr [esi + 038h]
or byte ptr [eax + 02Fh], 4
loc_6930ab:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 010h]
cmp eax, 0134h
mov ecx, dword ptr [esi + 038h]
push esi
push offset _ZN21CTaskSimpleHoldEntity22FinishAnimHoldEntityCBEP21CAnimBlendAssociationPv
jne short loc_6930e1
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
pop edi
pop esi
ret 4
loc_6930cc:
add eax, 063E7h
push 8
push eax
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
pop edi
pop esi
ret 4
loc_6930e1:
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
