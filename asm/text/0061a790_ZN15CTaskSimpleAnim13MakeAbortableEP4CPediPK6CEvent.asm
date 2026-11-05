.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
public _ZN15CTaskSimpleAnim13MakeAbortableEP4CPediPK6CEvent
public loc_61a7c3
public loc_61a7db
public loc_61a80b
public loc_61a832
public loc_61a855
public loc_61a864
public loc_61a86e
public loc_61a88c
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleAnim13MakeAbortableEP4CPediPK6CEvent:
push ecx
push ebx
push ebp
mov ebp, dword ptr [esp + 014h]
cmp ebp, 2
push esi
mov esi, ecx
mov al, byte ptr [esi + 0Ch]
push edi
mov edi, dword ptr [esp + 020h]
mov dword ptr [esp + 010h], 0C0800000h
mov ebx, 4
jne short loc_61a7c3
and al, 0FBh
mov dword ptr [esp + 010h], 0C47A0000h
mov byte ptr [esi + 0Ch], al
jmp short loc_61a7db
loc_61a7c3:
test al, 2
je short loc_61a7db
test edi, edi
je short loc_61a80b
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 4]
cmp eax, 020h
jne near ptr loc_61a864
loc_61a7db:
test edi, edi
je short loc_61a80b
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 4]
cmp eax, 020h
jne short loc_61a80b
mov ecx, dword ptr [edi + 010h]
test ecx, ecx
je short loc_61a80b
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0191h
jne short loc_61a80b
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_61a855
or word ptr [eax + 02Eh], bx
jmp short loc_61a855
loc_61a80b:
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_61a855
or word ptr [eax + 02Eh], bx
test byte ptr [esi + 0Ch], bl
jne short loc_61a855
mov eax, dword ptr [esi + 8]
mov cl, byte ptr [eax + 02Eh]
shr cl, 4
test cl, 1
je short loc_61a832
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + 01Ch], edx
jmp short loc_61a855
loc_61a832:
fld dword ptr [esp + 010h]
mov eax, dword ptr [esp + 018h]
mov edx, dword ptr [eax + 018h]
fchs
push ecx
mov ecx, dword ptr [eax + 04D4h]
fstp dword ptr [esp]
push 3
push ecx
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
loc_61a855:
cmp ebp, 1
je short loc_61a86e
cmp ebp, 2
je short loc_61a86e
test byte ptr [esi + 0Ch], bl
jne short loc_61a86e
loc_61a864:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
pop ecx
ret 0Ch
loc_61a86e:
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_61a88c
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
or byte ptr [esi + 0Ch], 1
mov dword ptr [esi + 8], 0
loc_61a88c:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
pop ecx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
