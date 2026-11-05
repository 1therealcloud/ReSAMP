.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlayerPed29GetPlayerInfoForThisPlayerPedEv:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed16SetCurrentWeaponEi:near
extern _ZN4CPed17RemoveWeaponModelEi:near
public _ZN4CPed31RemoveWeaponWhenEnteringVehicleEi
public loc_5e6384
public loc_5e63a4
public loc_5e63d7
public loc_5e63e8
public loc_5e63ed
public loc_5e6400
public loc_5e6418
public loc_5e641d
public loc_5e643d
public loc_5e6461
public loc_5e6488
.text segment byte public use32 'CODE'
_ZN4CPed31RemoveWeaponWhenEnteringVehicleEi:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0480h]
test eax, eax
je short loc_5e6384
or dword ptr [eax + 034h], 0800h
loc_5e6384:
cmp dword ptr [esi + 070Ch], 037h
jne near ptr loc_5e6488
mov eax, dword ptr [esi + 0598h]
test eax, eax
je short loc_5e63a4
cmp eax, 1
jne near ptr loc_5e6461
loc_5e63a4:
mov ecx, esi
call near ptr _ZN10CPlayerPed29GetPlayerInfoForThisPlayerPedEv
mov cl, byte ptr [eax + 0153h]
test cl, cl
je near ptr loc_5e6461
mov eax, dword ptr [esi + 0610h]
cmp eax, 01Ch
mov ecx, dword ptr [esp + 8]
je short loc_5e63d7
cmp eax, 020h
je short loc_5e63d7
cmp ecx, 1
je short loc_5e63ed
cmp eax, 01Dh
jne short loc_5e63e8
loc_5e63d7:
mov eax, dword ptr [esi + 061Ch]
test eax, eax
jle short loc_5e63e8
mov eax, 4
jmp short loc_5e641d
loc_5e63e8:
cmp ecx, 1
jne short loc_5e6461
loc_5e63ed:
cmp dword ptr [esi + 05F4h], 01Ah
jne short loc_5e6400
mov eax, dword ptr [esi + 0600h]
test eax, eax
jg short loc_5e6418
loc_5e6400:
cmp ecx, 1
jne short loc_5e6461
cmp dword ptr [esi + 05D8h], 016h
jne short loc_5e6461
mov eax, dword ptr [esi + 05E4h]
test eax, eax
jle short loc_5e6461
loc_5e6418:
mov eax, 2
loc_5e641d:
cmp dword ptr [esi + 070Ch], 037h
jne short loc_5e643d
movsx ecx, byte ptr [esi + 0718h]
imul ecx, ecx, 01Ch
mov edx, dword ptr [ecx + esi*1 + 05A0h]
mov dword ptr [esi + 070Ch], edx
loc_5e643d:
imul eax, eax, 01Ch
mov eax, dword ptr [eax + esi*1 + 05A0h]
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 014h]
add esp, 8
push eax
mov ecx, esi
call near ptr _ZN4CPed16SetCurrentWeaponEi
pop esi
ret 4
loc_5e6461:
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
mov eax, dword ptr [eax + esi*1 + 05A0h]
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax + 0Ch]
add esp, 8
push ecx
mov ecx, esi
call near ptr _ZN4CPed17RemoveWeaponModelEi
loc_5e6488:
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
