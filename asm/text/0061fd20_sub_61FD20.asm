.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi:near
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
extern _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN13CLocalisation15KickingWhenDownEv:near
extern _ZN21CAnimBlendAssociation14SetCurrentTimeEf:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN27CTaskSimpleBeKickedOnGround28FinishAnimBeKickedOnGroundCBEP21CAnimBlendAssociationPv:near
extern sub_4d6a70:near
public _sub_61FD20
public loc_61fd3a
public loc_61fde5
.text segment byte public use32 'CODE'
_sub_61FD20:
sub esp, 0Ch
push edi
mov edi, ecx
call near ptr _ZN13CLocalisation15KickingWhenDownEv
test al, al
jne short loc_61fd3a
mov byte ptr [edi + 8], 1
pop edi
add esp, 0Ch
ret 4
loc_61fd3a:
push esi
mov esi, dword ptr [esp + 018h]
mov eax, dword ptr [esi + 018h]
push 0800h
push eax
call near ptr sub_4d6a70
mov ecx, dword ptr [esi + 018h]
neg eax
sbb eax, eax
and eax, 3
push 041000000h
add eax, 024h
push eax
push 0
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 018h
push 0
mov ecx, eax
mov dword ptr [edi + 0Ch], eax
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
mov eax, dword ptr [edi + 0Ch]
or byte ptr [eax + 02Eh], 1
mov eax, dword ptr [edi + 0Ch]
and byte ptr [eax + 02Eh], 0F7h
call near ptr _ZN13CLocalisation15KickingWhenDownEv
test al, al
je short loc_61fde5
mov edx, dword ptr [esi + 018h]
push ebx
push edx
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
mov ebx, eax
mov eax, dword ptr [esi + 0490h]
mov ecx, dword ptr [eax + 014h]
push ecx
push ebx
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push ebx
mov esi, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
shl esi, 6
add eax, esi
push eax
push 1
lea edx, [esp + 024h]
push edx
lea eax, [esp + 028h]
push eax
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
add esp, 020h
pop ebx
loc_61fde5:
mov ecx, dword ptr [edi + 0Ch]
push edi
push offset _ZN27CTaskSimpleBeKickedOnGround28FinishAnimBeKickedOnGroundCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
pop esi
pop edi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
