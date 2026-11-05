.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN17CVehicleAnimGroup8GetGroupEi:near
extern _ZN19CTaskSimpleCarAlign20FinishAnimCarAlignCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE:byte
extern fZero:byte
extern sub_64e740:near
extern unk_86ec44:byte
public sub_64ac00
public loc_64ac2d
public loc_64ac30
public loc_64ac4c
public loc_64ac6d
public loc_64ac74
public loc_64ac8b
.text segment byte public use32 'CODE'
sub_64ac00:
sub esp, 0Ch
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 020h]
mov ecx, dword ptr [esi + 010h]
push edi
push eax
push ecx
lea edx, [esp + 014h]
push edx
call near ptr sub_64e740
mov ebx, dword ptr [esp + 028h]
mov eax, dword ptr [ebx + 014h]
add esp, 0Ch
test eax, eax
je short loc_64ac2d
add eax, 030h
jmp short loc_64ac30
loc_64ac2d:
lea eax, [ebx + 4]
loc_64ac30:
fld dword ptr [esp + 014h]
fsub dword ptr [eax + 8]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_64ac4c
fstp st(0)
fld dword ptr ds:[fZero]
loc_64ac4c:
mov eax, dword ptr [esi + 020h]
cmp eax, 0Ah
je short loc_64ac74
cmp eax, 0Bh
je short loc_64ac74
fcomp dword ptr ds:[unk_86ec44]
fnstsw ax
test ah, 041h
jne short loc_64ac6d
mov edi, 0162h
jmp short loc_64ac8b
loc_64ac6d:
mov edi, 0160h
jmp short loc_64ac8b
loc_64ac74:
fcomp dword ptr ds:[unk_86ec44]
mov edi, 0161h
fnstsw ax
test ah, 041h
je short loc_64ac8b
mov edi, 015Fh
loc_64ac8b:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 0384h]
movzx ecx, byte ptr [ecx + 0DEh]
imul ecx, ecx, 094h
push edi
add ecx, offset _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE
call near ptr _ZN17CVehicleAnimGroup8GetGroupEi
mov edx, dword ptr [ebx + 018h]
push 040800000h
push edi
push eax
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push esi
push offset _ZN19CTaskSimpleCarAlign20FinishAnimCarAlignCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [esi + 0Ch], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
