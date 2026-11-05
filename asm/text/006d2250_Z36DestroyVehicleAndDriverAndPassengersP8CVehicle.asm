.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CGameLogic17IsCoopGameGoingOnEv:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN7CDarkel20RegisterKillByPlayerEPK4CPed11eWeaponTypebi:near
public _Z36DestroyVehicleAndDriverAndPassengersP8CVehicle
public loc_6d227e
public loc_6d2289
public loc_6d22a0
public loc_6d22bf
public loc_6d22c6
public loc_6d22d6
.text segment byte public use32 'CODE'
_Z36DestroyVehicleAndDriverAndPassengersP8CVehicle:
push ebx
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 0460h]
test eax, eax
je short loc_6d2289
call near ptr _ZN10CGameLogic17IsCoopGameGoingOnEv
test al, al
jne short loc_6d227e
mov eax, dword ptr [edi + 0460h]
push 0
push 0
push 037h
push eax
call near ptr _ZN7CDarkel20RegisterKillByPlayerEPK4CPed11eWeaponTypebi
add esp, 010h
loc_6d227e:
mov ecx, dword ptr [edi + 0460h]
mov edx, dword ptr [ecx]
call dword ptr [edx + 054h]
loc_6d2289:
mov al, byte ptr [edi + 0488h]
xor ebx, ebx
test al, al
jbe short loc_6d22d6
push esi
lea esi, [edi + 0464h]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6d22a0:
cmp dword ptr [esi], 0
je short loc_6d22c6
call near ptr _ZN10CGameLogic17IsCoopGameGoingOnEv
test al, al
jne short loc_6d22bf
mov eax, dword ptr [esi]
push 0
push 0
push 037h
push eax
call near ptr _ZN7CDarkel20RegisterKillByPlayerEPK4CPed11eWeaponTypebi
add esp, 010h
loc_6d22bf:
mov ecx, dword ptr [esi]
mov edx, dword ptr [ecx]
call dword ptr [edx + 054h]
loc_6d22c6:
movzx eax, byte ptr [edi + 0488h]
inc ebx
add esi, 4
cmp ebx, eax
jl short loc_6d22a0
pop esi
loc_6d22d6:
push edi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov edx, dword ptr [edi]
add esp, 4
push 1
mov ecx, edi
call dword ptr [edx]
pop edi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
