.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN4CPed9GrantAmmoE11eWeaponTypej:near
extern _ZN8CPickups14WeaponForModelEi:near
extern unk_8a5f50:byte
public _ZN7CPickup21ExtractAmmoFromPickupEP10CPlayerPed
public loc_454c18
public loc_454c22
public loc_454c31
public loc_454c4e
public loc_454c5d
.text segment byte public use32 'CODE'
_ZN7CPickup21ExtractAmmoFromPickupEP10CPlayerPed:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 4]
movsx ecx, word ptr [eax + 022h]
push edi
push ecx
call near ptr _ZN8CPickups14WeaponForModelEi
mov edi, eax
push 1
push edi
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov cl, byte ptr [esi + 01Ch]
mov eax, dword ptr [eax + 014h]
add esp, 0Ch
cmp cl, 1
je short loc_454c5d
cmp eax, 3
je short loc_454c18
cmp eax, 4
je short loc_454c18
cmp eax, 5
jne short loc_454c5d
loc_454c18:
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_454c22
push eax
jmp short loc_454c31
loc_454c22:
test byte ptr [esi + 01Dh], 2
jne short loc_454c4e
movzx edx, word ptr [edi*2 + unk_8a5f50]
push edx
loc_454c31:
mov ecx, dword ptr [esp + 010h]
push edi
call near ptr _ZN4CPed9GrantAmmoE11eWeaponTypej
push 03F800000h
push 0
mov ecx, offset AudioEngine
push 6
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
loc_454c4e:
mov al, byte ptr [esi + 01Dh]
or al, 2
mov dword ptr [esi + 8], 0
mov byte ptr [esi + 01Dh], al
loc_454c5d:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
