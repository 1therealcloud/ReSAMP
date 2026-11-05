.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventGunShot__ctor:near
extern CEventGunShot__dtor:near
extern _Z13FindPlayerPedi:near
extern _Z19GetEventGlobalGroupv:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN12CPointLights8AddLightEh7CVectorS0_ffffhbP7CEntity:near
extern _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity:near
extern _ZN6CBirds13HandleGunShotEPK7CVectorS2_:near
extern _ZN6CCrime11ReportCrimeE10eCrimeTypeP7CEntityP4CPed:near
extern _ZN6CWorld13pIgnoreEntityE:byte
extern _ZN6CWorld14bIncludeBikersE:byte
extern _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb:near
extern _ZN6CWorld20ResetLineTestOptionsEv:near
extern _ZN7CWeapon14DoBulletImpactEP7CEntityS1_P7CVectorS3_P9CColPointi:near
extern _ZN8CShadows20GunShotSetsOilOnFireEPK7CVectorS2_:near
extern _eh_handler_73cba0:near
extern g_InterestingEvents:byte
public _ZN7CWeapon22FireInstantHitFromCar2E7CVectorS0_P8CVehicleP7CEntity
public loc_73cbff
public loc_73cc01
public loc_73cc17
.text segment byte public use32 'CODE'
_ZN7CWeapon22FireInstantHitFromCar2E7CVectorS0_P8CVehicleP7CEntity:
push -1
push offset _eh_handler_73cba0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 070h
push ebp
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi]
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
push -1
mov dword ptr [esp + 018h], 0
call near ptr _Z13FindPlayerPedi
add esp, 0Ch
push eax
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
push 1
call near ptr _ZN6CCrime11ReportCrimeE10eCrimeTypeP7CEntityP4CPed
mov eax, dword ptr [edi]
add esp, 0Ch
cmp eax, 017h
je short loc_73cbff
cmp eax, 011h
je short loc_73cbff
xor cl, cl
jmp short loc_73cc01
loc_73cbff:
mov cl, 1
loc_73cc01:
mov esi, dword ptr [esp + 0A8h]
test esi, esi
mov ebp, dword ptr [esp + 0A4h]
mov eax, esi
jne short loc_73cc17
mov eax, ebp
loc_73cc17:
mov edx, dword ptr [esp + 098h]
push ecx
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 0ACh]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 0B0h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 09Ch]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 0ACh]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 0B0h]
mov dword ptr [ecx + 8], edx
push eax
lea ecx, [esp + 068h]
call near ptr CEventGunShot__ctor
lea eax, [esp + 048h]
push 0
push eax
mov dword ptr [esp + 08Ch], 0
call near ptr _Z19GetEventGlobalGroupv
mov ecx, eax
call near ptr _ZN11CEventGroup3AddER6CEventb
push esi
push 016h
mov ecx, offset g_InterestingEvents
call near ptr _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity
push 0
push 0
push 0
push 0
push 03E6147AEh
push 03E800000h
push 040400000h
sub esp, 0Ch
mov ecx, esp
mov dword ptr [esp + 038h], 0
mov edx, dword ptr [esp + 038h]
mov dword ptr [ecx], edx
mov dword ptr [esp + 03Ch], 0
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [ecx + 4], eax
mov dword ptr [esp + 040h], 0
mov edx, dword ptr [esp + 040h]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 0B4h]
mov edx, dword ptr [esp + 0B8h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 0C8h]
mov dword ptr [eax + 4], edx
push 0
mov dword ptr [eax + 8], ecx
call near ptr _ZN12CPointLights8AddLightEh7CVectorS0_ffffhbP7CEntity
lea edx, [esp + 0D0h]
push edx
lea eax, [esp + 0C8h]
push eax
mov byte ptr ds:[_ZN6CWorld14bIncludeBikersE], 1
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], ebp
call near ptr _ZN6CBirds13HandleGunShotEPK7CVectorS2_
add esp, 040h
lea ecx, [esp + 098h]
push ecx
lea edx, [esp + 090h]
push edx
call near ptr _ZN8CShadows20GunShotSetsOilOnFireEPK7CVectorS2_
push 1
push 0
push 0
push 1
push 1
push 1
push 1
push 1
lea eax, [esp + 034h]
push eax
lea ecx, [esp + 048h]
push ecx
lea edx, [esp + 0C8h]
push edx
lea eax, [esp + 0C0h]
push eax
call near ptr _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb
add esp, 038h
call near ptr _ZN6CWorld20ResetLineTestOptionsEv
push 0
lea ecx, [esp + 020h]
push ecx
mov ecx, dword ptr [esp + 014h]
lea edx, [esp + 0A0h]
push edx
lea eax, [esp + 098h]
push eax
push ecx
push esi
mov ecx, edi
call near ptr _ZN7CWeapon14DoBulletImpactEP7CEntityS1_P7CVectorS3_P9CColPointi
lea ecx, [esp + 048h]
mov dword ptr [esp + 084h], 0FFFFFFFFh
call near ptr CEventGunShot__dtor
mov ecx, dword ptr [esp + 07Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebp
add esp, 07Ch
ret 020h
db 090h
.text ends
end
