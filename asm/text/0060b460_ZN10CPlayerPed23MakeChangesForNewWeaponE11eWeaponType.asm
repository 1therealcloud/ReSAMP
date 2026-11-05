.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN10CPlayerPed17ClearWeaponTargetEv:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed14GetWeaponSkillEv:near
extern _ZN4CPed16SetCurrentWeaponE11eWeaponType:near
extern _ZN7CCamera21ClearPlayerWeaponModeEv:near
extern sub_73b360:near
public _ZN10CPlayerPed23MakeChangesForNewWeaponE11eWeaponType
public loc_60b47d
public loc_60b490
public loc_60b4fa
public loc_60b50d
public loc_60b523
public loc_60b53d
.text segment byte public use32 'CODE'
_ZN10CPlayerPed23MakeChangesForNewWeaponE11eWeaponType:
push esi
mov esi, ecx
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
lea ecx, [eax + esi*1 + 05A0h]
test ecx, ecx
je short loc_60b47d
call near ptr sub_73b360
loc_60b47d:
cmp dword ptr [esi + 0530h], 0Ch
jne short loc_60b490
mov ecx, offset TheCamera
call near ptr _ZN7CCamera21ClearPlayerWeaponModeEv
loc_60b490:
mov ecx, dword ptr [esp + 8]
push edi
push ecx
mov ecx, esi
call near ptr _ZN4CPed16SetCurrentWeaponE11eWeaponType
mov edx, dword ptr [esi + 0480h]
mov al, byte ptr [esi + 0718h]
mov byte ptr [edx + 020h], al
mov ecx, dword ptr [esi + 0480h]
mov dword ptr [ecx + 02Ch], 0
movsx edx, byte ptr [esi + 0718h]
imul edx, edx, 01Ch
mov edi, dword ptr [edx + esi*1 + 05A0h]
mov ecx, esi
call near ptr _ZN4CPed14GetWeaponSkillEv
push eax
push edi
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov edi, eax
movsx eax, byte ptr [esi + 0718h]
movsx edx, word ptr [edi + 020h]
imul eax, eax, 01Ch
mov ecx, dword ptr [eax + esi*1 + 05ACh]
add eax, esi
add esp, 8
cmp ecx, edx
jl short loc_60b4fa
mov ecx, edx
loc_60b4fa:
mov dword ptr [eax + 05A8h], ecx
test byte ptr [edi + 018h], 1
jne short loc_60b50d
mov ecx, esi
call near ptr _ZN10CPlayerPed17ClearWeaponTargetEv
loc_60b50d:
mov ecx, dword ptr [edi + 018h]
shr ecx, 3
test cl, 1
pop edi
jne short loc_60b523
mov eax, dword ptr [esi + 0480h]
and dword ptr [eax + 034h], 0FFFFFFF7h
loc_60b523:
mov edx, dword ptr [esi + 018h]
push 0E0h
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
pop esi
je short loc_60b53d
or byte ptr [eax + 02Eh], 9
loc_60b53d:
mov ecx, offset TheCamera
call near ptr _ZN7CCamera21ClearPlayerWeaponModeEv
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
