.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _ZN14CWeaponEffects14ClearCrossHairEi:near
extern _ZN7CCamera21ClearPlayerWeaponModeEv:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _ZN10CPlayerPed17ClearWeaponTargetEv
public loc_609c92
public loc_609ca9
public loc_609cc9
.text segment byte public use32 'CODE'
_ZN10CPlayerPed17ClearWeaponTargetEv:
push edi
mov edi, ecx
mov eax, dword ptr [edi + 0598h]
test eax, eax
je short loc_609c92
cmp eax, 1
jne short loc_609cc9
loc_609c92:
mov ecx, dword ptr [edi + 071Ch]
test ecx, ecx
push esi
lea esi, [edi + 071Ch]
je short loc_609ca9
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_609ca9:
mov ecx, offset TheCamera
mov dword ptr [esi], 0
call near ptr _ZN7CCamera21ClearPlayerWeaponModeEv
mov eax, dword ptr [edi + 0598h]
push eax
call near ptr _ZN14CWeaponEffects14ClearCrossHairEi
add esp, 4
pop esi
loc_609cc9:
pop edi
ret
db 090h,090h,090h,090h,090h
.text ends
end
