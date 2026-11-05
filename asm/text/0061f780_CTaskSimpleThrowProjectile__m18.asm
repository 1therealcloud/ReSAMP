.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
public CTaskSimpleThrowProjectile__m18
public loc_61f7b4
public loc_61f7d7
public loc_61f7dd
public loc_61f801
public loc_61f805
public loc_61f806
.text segment byte public use32 'CODE'
CTaskSimpleThrowProjectile__m18:
cmp dword ptr [esp + 8], 2
push esi
mov esi, ecx
jne short loc_61f7b4
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
je short loc_61f806
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov eax, dword ptr [esi + 0Ch]
mov dword ptr [eax + 01Ch], 0C47A0000h
mov dword ptr [esi + 0Ch], 0
mov al, 1
pop esi
ret 0Ch
loc_61f7b4:
push edi
mov edi, dword ptr [esp + 014h]
test edi, edi
je short loc_61f805
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 4]
cmp eax, 9
jne short loc_61f805
mov al, byte ptr [edi + 040h]
test al, al
je short loc_61f7d7
mov al, byte ptr [edi + 0Ch]
test al, al
jne short loc_61f7dd
loc_61f7d7:
test byte ptr [edi + 025h], 2
je short loc_61f805
loc_61f7dd:
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
je short loc_61f801
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov eax, dword ptr [esi + 0Ch]
mov dword ptr [eax + 01Ch], 0C0800000h
mov dword ptr [esi + 0Ch], 0
loc_61f801:
mov byte ptr [esi + 8], 1
loc_61f805:
pop edi
loc_61f806:
mov al, 1
pop esi
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
