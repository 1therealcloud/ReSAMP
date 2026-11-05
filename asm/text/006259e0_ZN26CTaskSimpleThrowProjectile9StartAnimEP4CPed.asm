.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN26CTaskSimpleThrowProjectile27FinishAnimThrowProjectileCBEP21CAnimBlendAssociationPv:near
extern sub_509760:near
extern unk_858628:byte
public _ZN26CTaskSimpleThrowProjectile9StartAnimEP4CPed
public loc_625a30
public loc_625a45
public loc_625a51
public loc_625a54
public loc_625a8b
public loc_625ac4
public loc_625ac7
public loc_625afa
public loc_625b15
public loc_625b29
public loc_625b3b
public loc_625b44
.text segment byte public use32 'CODE'
_ZN26CTaskSimpleThrowProjectile9StartAnimEP4CPed:
sub esp, 0Ch
push ebp
push esi
mov esi, dword ptr [esp + 018h]
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
mov eax, dword ptr [eax + esi*1 + 05A0h]
push edi
push 1
push eax
mov edi, ecx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ebp, eax
mov al, byte ptr [edi + 9]
add esp, 8
test al, al
jne short loc_625a30
mov eax, dword ptr [ebp + 01Ch]
mov ecx, dword ptr [esi + 018h]
push 041800000h
push 0E4h
push eax
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
jmp near ptr loc_625b44
loc_625a30:
mov ecx, dword ptr [edi + 010h]
test ecx, ecx
push ebx
je short loc_625a8b
mov eax, dword ptr [esi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_625a45
lea edx, [esi + 4]
loc_625a45:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_625a51
add eax, 030h
jmp short loc_625a54
loc_625a51:
lea eax, [ecx + 4]
loc_625a54:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858628]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je near ptr loc_625b15
loc_625a8b:
lea edx, [esp + 010h]
push edx
lea ebx, [edi + 014h]
push ebx
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
call near ptr sub_509760
add esp, 8
test al, al
je short loc_625afa
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_625ac4
add eax, 030h
jmp short loc_625ac7
loc_625ac4:
lea eax, [esi + 4]
loc_625ac7:
fld dword ptr [ebx]
fsub dword ptr [eax]
fld dword ptr [ebx + 4]
fsub dword ptr [eax + 4]
fld dword ptr [ebx + 8]
fsub dword ptr [eax + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858628]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je short loc_625b15
loc_625afa:
mov al, byte ptr [edi + 0Ah]
test al, al
jne short loc_625b29
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
cmp dword ptr [eax + esi*1 + 05A0h], 027h
je short loc_625b29
loc_625b15:
mov eax, dword ptr [ebp + 01Ch]
mov ecx, dword ptr [esi + 018h]
push 0447A0000h
push 0E6h
push eax
push ecx
jmp short loc_625b3b
loc_625b29:
mov eax, dword ptr [ebp + 01Ch]
mov edx, dword ptr [esi + 018h]
push 0447A0000h
push 0E5h
push eax
push edx
loc_625b3b:
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
pop ebx
loc_625b44:
push edi
push offset _ZN26CTaskSimpleThrowProjectile27FinishAnimThrowProjectileCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [edi + 0Ch], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
pop edi
pop esi
pop ebp
add esp, 0Ch
ret 4
db 090h,090h,090h
.text ends
end
