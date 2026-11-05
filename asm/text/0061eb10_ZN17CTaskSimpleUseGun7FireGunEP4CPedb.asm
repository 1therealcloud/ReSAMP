.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c14IsFacingTargetEP4CPedi:near
extern _ZN4CPed10DoGunFlashEib:near
extern _ZN4CPed15GetBonePositionER5RwV3djb:near
extern _ZN4CPed26GetTransformedBonePositionER5RwV3djb:near
extern _ZN7CWeapon4FireEP7CEntityP7CVectorS3_S1_S3_S3_:near
extern fZero:byte
extern g_ikChainMan:byte
extern unk_858cb0:byte
extern unk_86d628:byte
extern unk_8d2e88:byte
public _ZN17CTaskSimpleUseGun7FireGunEP4CPedb
public loc_61eb64
public loc_61eb67
public loc_61ebb9
public loc_61ec05
public loc_61ec3f
public loc_61ec59
public loc_61ec5c
public loc_61ec62
public loc_61eca9
public loc_61eccc
public loc_61ecfa
.text segment byte public use32 'CODE'
_ZN17CTaskSimpleUseGun7FireGunEP4CPedb:
sub esp, 018h
push esi
mov esi, dword ptr [esp + 020h]
push edi
mov edi, ecx
mov eax, dword ptr [edi + 030h]
add eax, 024h
mov dword ptr [esp + 8], 0
mov dword ptr [esp + 0Ch], 0
mov dword ptr [esp + 010h], 0
mov ecx, dword ptr [eax]
mov dword ptr [esp + 014h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 018h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr [esi + 0474h]
test ah, 4
jne short loc_61ebb9
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_61eb64
add eax, 030h
jmp short loc_61eb67
loc_61eb64:
lea eax, [esi + 4]
loc_61eb67:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 8], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 0Ch], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 010h], eax
fld dword ptr [esp + 010h]
fadd dword ptr ds:[unk_858cb0]
mov dword ptr [esp + 018h], edx
mov edx, dword ptr [esi + 0528h]
mov dword ptr [esp + 014h], ecx
fstp dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 010h]
shr edx, 2
test dl, 1
mov dword ptr [esp + 01Ch], ecx
je near ptr loc_61ec62
mov eax, dword ptr [esi + 0528h]
or eax, 1
jmp near ptr loc_61ec5c
loc_61ebb9:
mov al, byte ptr [esp + 028h]
test al, al
mov ecx, esi
push 0
lea eax, [esp + 0Ch]
je short loc_61ec05
push 022h
push eax
call near ptr _ZN4CPed15GetBonePositionER5RwV3djb
fld dword ptr ds:[unk_86d628]
fadd dword ptr [esp + 01Ch]
push 0
push 022h
lea ecx, [esp + 01Ch]
fadd dword ptr [esp + 018h]
push ecx
mov ecx, esi
fstp dword ptr [esp + 01Ch]
call near ptr _ZN4CPed26GetTransformedBonePositionER5RwV3djb
mov edx, dword ptr [esi + 0528h]
shr edx, 2
test dl, 1
je short loc_61ec62
push 2
jmp short loc_61ec3f
loc_61ec05:
push 018h
push eax
call near ptr _ZN4CPed15GetBonePositionER5RwV3djb
fld dword ptr ds:[unk_86d628]
fadd dword ptr [esp + 01Ch]
push 0
push 018h
lea ecx, [esp + 01Ch]
fadd dword ptr [esp + 018h]
push ecx
mov ecx, esi
fstp dword ptr [esp + 01Ch]
call near ptr _ZN4CPed26GetTransformedBonePositionER5RwV3djb
mov edx, dword ptr [esi + 0528h]
shr edx, 2
test dl, 1
je short loc_61ec62
push 1
loc_61ec3f:
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c14IsFacingTargetEP4CPedi
test al, al
mov eax, dword ptr [esi + 0528h]
je short loc_61ec59
or eax, 1
jmp short loc_61ec5c
loc_61ec59:
and eax, 0FFFFFFFEh
loc_61ec5c:
mov dword ptr [esi + 0528h], eax
loc_61ec62:
fld dword ptr [edi + 020h]
lea ecx, [edi + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_61eca9
fld dword ptr [edi + 024h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_61eca9
mov eax, dword ptr [edi + 01Ch]
push 0
push ecx
push eax
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 018h]
push edx
lea ecx, [eax + esi*1 + 05A0h]
jmp short loc_61eccc
loc_61eca9:
mov ecx, dword ptr [edi + 01Ch]
push 0
push 0
push ecx
movsx ecx, byte ptr [esi + 0718h]
imul ecx, ecx, 01Ch
lea edx, [esp + 020h]
push edx
lea eax, [esp + 018h]
push eax
lea ecx, [ecx + esi*1 + 05A0h]
loc_61eccc:
push esi
call near ptr _ZN7CWeapon4FireEP7CEntityP7CVectorS3_S1_S3_S3_
movsx edx, byte ptr [esi + 0718h]
imul edx, edx, 01Ch
cmp dword ptr [edx + esi*1 + 05A4h], 1
jne short loc_61ecfa
movzx ecx, word ptr ds:[unk_8d2e88]
mov eax, dword ptr [esp + 028h]
push eax
push ecx
mov ecx, esi
call near ptr _ZN4CPed10DoGunFlashEib
loc_61ecfa:
pop edi
pop esi
add esp, 018h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
