.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN17CVehicleAnimGroup8GetGroupEi:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN21CTaskSimplePickUpBike22FinishAnimPickUpBikeCBEP21CAnimBlendAssociationPv:near
extern _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE:byte
extern fZero:byte
public sub_64ae90
public loc_64aebe
public loc_64aec5
public loc_64aee5
.text segment byte public use32 'CODE'
sub_64ae90:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
cmp eax, 0Ah
push edi
je short loc_64aec5
cmp eax, 0Bh
je short loc_64aec5
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx + 014h]
fld dword ptr [eax + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_64aebe
mov edi, 0160h
jmp short loc_64aee5
loc_64aebe:
mov edi, 0162h
jmp short loc_64aee5
loc_64aec5:
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [ecx + 014h]
fld dword ptr [edx + 8]
mov edi, 015Fh
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_64aee5
mov edi, 0161h
loc_64aee5:
mov eax, dword ptr [ecx + 0384h]
movzx ecx, byte ptr [eax + 0DEh]
imul ecx, ecx, 094h
push edi
add ecx, offset _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE
call near ptr _ZN17CVehicleAnimGroup8GetGroupEi
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [ecx + 018h]
push 041000000h
push edi
push eax
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push esi
push offset _ZN21CTaskSimplePickUpBike22FinishAnimPickUpBikeCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [esi + 0Ch], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
pop edi
pop esi
ret 4
.text ends
end
