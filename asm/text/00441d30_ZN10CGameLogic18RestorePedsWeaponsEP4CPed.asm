.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CGameLogic16SavedWeaponSlotsE:byte
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed10GiveWeaponE11eWeaponTypejb:near
extern _ZN4CPed12ClearWeaponsEv:near
extern unk_8e4cd0:byte
extern unk_96ab24:byte
public _ZN10CGameLogic18RestorePedsWeaponsEP4CPed
public loc_441d4c
public loc_441d78
public loc_441d89
public loc_441d98
.text segment byte public use32 'CODE'
_ZN10CGameLogic18RestorePedsWeaponsEP4CPed:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
mov ecx, ebp
call near ptr _ZN4CPed12ClearWeaponsEv
mov esi, offset _ZN10CGameLogic16SavedWeaponSlotsE
mov ebx, 1
lea esp, [esp]
loc_441d4c:
mov eax, dword ptr [esi]
push ebx
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [esi]
mov edi, dword ptr [eax + 0Ch]
push ebx
push ecx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 010h]
add esp, 010h
cmp edi, -1
je short loc_441d78
lea edx, [edi + edi*4]
cmp byte ptr [edx*4 + unk_8e4cd0], bl
jne short loc_441d98
loc_441d78:
cmp eax, -1
je short loc_441d89
lea eax, [edi + edi*4]
cmp byte ptr [eax*4 + unk_8e4cd0], bl
jne short loc_441d98
loc_441d89:
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [esi]
push ebx
push ecx
push edx
mov ecx, ebp
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
loc_441d98:
add esi, 01Ch
cmp esi, offset unk_96ab24
jl short loc_441d4c
pop edi
pop esi
pop ebp
pop ebx
ret
db 0Dh,0FCh,0FFh,00h,090h,090h,090h,090h
.text ends
end
