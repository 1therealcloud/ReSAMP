.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN17CVehicleAnimGroup8GetGroupEi:near
extern _ZN19CTaskSimpleCarGetIn20FinishAnimCarGetInCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE:byte
public sub_64b2d0
public loc_64b2ee
public loc_64b2f5
public loc_64b2fc
public loc_64b303
public loc_64b30a
public loc_64b311
public loc_64b315
public loc_64b368
public loc_64b36d
public loc_64b39c
public loc_64b3b4
.text segment byte public use32 'CODE'
sub_64b2d0:
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 01Ch]
add eax, -8
cmp eax, 0Ah
push edi
db 077h,031h ; ja 0x64b311
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x64b3b4]
dd offset loc_64b3b4
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x64b39c]
dd offset loc_64b39c
loc_64b2ee:
mov ebx, 0167h
jmp short loc_64b315
loc_64b2f5:
mov ebx, 0169h
jmp short loc_64b315
loc_64b2fc:
mov ebx, 0168h
jmp short loc_64b315
loc_64b303:
mov ebx, 016Ah
jmp short loc_64b315
loc_64b30a:
mov ebx, 016Bh
jmp short loc_64b315
loc_64b311:
mov ebx, dword ptr [esp + 010h]
loc_64b315:
mov ecx, dword ptr [esi + 018h]
mov edx, dword ptr [ecx + 0384h]
movzx ecx, byte ptr [edx + 0DEh]
imul ecx, ecx, 094h
push ebx
add ecx, offset _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE
call near ptr _ZN17CVehicleAnimGroup8GetGroupEi
mov edi, eax
cmp edi, 06Bh
jne short loc_64b36d
cmp dword ptr [esi + 01Ch], 0Ah
jne short loc_64b36d
mov ecx, dword ptr [esi + 018h]
mov eax, dword ptr [ecx]
push 0Ah
call dword ptr [eax + 094h]
test al, al
jne short loc_64b368
mov ecx, dword ptr [esi + 018h]
mov eax, dword ptr [esi + 01Ch]
mov edx, dword ptr [ecx]
push eax
call dword ptr [edx + 08Ch]
test al, al
jne short loc_64b36d
loc_64b368:
mov edi, 058h
loc_64b36d:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [ecx + 018h]
push 040800000h
push ebx
push edi
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push esi
push offset _ZN19CTaskSimpleCarGetIn20FinishAnimCarGetInCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [esi + 0Ch], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
pop edi
pop esi
pop ebx
ret 4
mov edi, edi
loc_64b39c:
dd offset loc_64b2fc
dd offset loc_64b303
dd offset loc_64b2ee
dd offset loc_64b2f5
dd offset loc_64b30a
dd offset loc_64b311
loc_64b3b4:
db 00h,01h,02h,03h,05h,05h,05h,05h,05h,05h,04h,090h
.text ends
end
