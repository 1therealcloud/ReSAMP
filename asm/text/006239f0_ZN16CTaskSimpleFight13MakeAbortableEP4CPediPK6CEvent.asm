.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
extern _ZNK4CPed8IsPlayerEv:near
extern fZero:byte
extern sub_61c9b0:near
public _ZN16CTaskSimpleFight13MakeAbortableEP4CPediPK6CEvent
public loc_623a0d
public loc_623a2e
public loc_623a36
public loc_623a49
public loc_623a5f
public loc_623ab2
public loc_623ac4
public loc_623acc
public loc_623ad3
public loc_623b00
.text segment byte public use32 'CODE'
_ZN16CTaskSimpleFight13MakeAbortableEP4CPediPK6CEvent:
push ebp
mov ebp, dword ptr [esp + 0Ch]
cmp ebp, 1
push esi
mov esi, ecx
je short loc_623a0d
cmp ebp, 2
je short loc_623a0d
mov byte ptr [esi + 026h], 1
pop esi
xor al, al
pop ebp
ret 0Ch
loc_623a0d:
push edi
mov edi, dword ptr [esp + 018h]
test edi, edi
je short loc_623a36
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 8]
cmp eax, 01Fh
jle short loc_623a2e
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 8]
cmp eax, 03Ch
jne short loc_623a36
loc_623a2e:
pop edi
pop esi
xor al, al
pop ebp
ret 0Ch
loc_623a36:
mov eax, dword ptr [esi + 01Ch]
test eax, eax
je short loc_623a5f
cmp ebp, 2
jne short loc_623a49
mov dword ptr [eax + 01Ch], 0C47A0000h
loc_623a49:
mov ecx, dword ptr [esi + 01Ch]
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
mov dword ptr [esi + 01Ch], 0
loc_623a5f:
mov ecx, dword ptr [esi + 020h]
test ecx, ecx
mov edi, dword ptr [esp + 010h]
je short loc_623ad3
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
mov ecx, dword ptr [esi + 020h]
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_623acc
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_623acc
cmp ebp, 2
jne short loc_623ab2
mov eax, dword ptr [edi + 04D4h]
mov ecx, dword ptr [edi + 018h]
push 0447A0000h
push 3
push eax
push ecx
jmp short loc_623ac4
loc_623ab2:
mov edx, dword ptr [edi + 04D4h]
mov eax, dword ptr [edi + 018h]
push 041800000h
push 3
push edx
push eax
loc_623ac4:
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
loc_623acc:
mov dword ptr [esi + 020h], 0
loc_623ad3:
test edi, edi
je short loc_623b00
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_623b00
mov eax, dword ptr [edi + 0480h]
add eax, 0Ch
push edi
mov ecx, esi
mov dword ptr [eax], 0
mov dword ptr [eax + 4], 0
call near ptr sub_61c9b0
loc_623b00:
pop edi
mov byte ptr [esi + 8], 1
pop esi
mov al, 1
pop ebp
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
