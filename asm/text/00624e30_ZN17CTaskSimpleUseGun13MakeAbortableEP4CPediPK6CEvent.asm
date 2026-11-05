.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN17CTaskSimpleUseGun7AbortIKEP4CPed:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
extern sub_61e8e0:near
public _ZN17CTaskSimpleUseGun13MakeAbortableEP4CPediPK6CEvent
public loc_624e4d
public loc_624e7e
public loc_624e91
public loc_624ea7
public loc_624ec5
.text segment byte public use32 'CODE'
_ZN17CTaskSimpleUseGun13MakeAbortableEP4CPediPK6CEvent:
push ebx
mov ebx, dword ptr [esp + 0Ch]
cmp ebx, 1
push esi
mov esi, ecx
je short loc_624e4d
cmp ebx, 2
je short loc_624e4d
mov byte ptr [esi + 0Fh], 6
pop esi
xor al, al
pop ebx
ret 0Ch
loc_624e4d:
push edi
mov edi, dword ptr [esp + 010h]
push 0C0800000h
push edi
mov ecx, esi
call near ptr sub_61e8e0
cmp ebx, 2
jne short loc_624e7e
mov eax, dword ptr [edi + 04D4h]
mov ecx, dword ptr [edi + 018h]
push 0447A0000h
push 3
push eax
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
loc_624e7e:
mov eax, dword ptr [esi + 02Ch]
test eax, eax
je short loc_624ea7
cmp ebx, 2
jne short loc_624e91
mov dword ptr [eax + 01Ch], 0C47A0000h
loc_624e91:
mov ecx, dword ptr [esi + 02Ch]
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
mov dword ptr [esi + 02Ch], 0
loc_624ea7:
push edi
mov ecx, esi
mov byte ptr [esi + 8], 1
call near ptr _ZN17CTaskSimpleUseGun7AbortIKEP4CPed
mov eax, dword ptr [edi + 0480h]
test eax, eax
pop edi
je short loc_624ec5
mov dword ptr [eax + 02Ch], 0
loc_624ec5:
pop esi
mov al, 1
pop ebx
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
