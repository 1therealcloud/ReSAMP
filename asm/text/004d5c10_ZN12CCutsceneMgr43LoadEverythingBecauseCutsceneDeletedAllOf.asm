.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _?CSRestoreWeaponAfterCutsceneFlag:byte
extern _Z13FindPlayerPedi:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming15LoadInitialPedsEv:near
extern _ZN10CStreaming18LoadInitialWeaponsEv:near
extern _ZN10CStreaming19SetModelIsDeletableEi:near
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed10GiveWeaponE11eWeaponTypejb:near
extern unk_8e4cc6:byte
extern unk_b5eb58:byte
extern unk_b5eb5c:byte
extern unk_b5eb90:byte
public _ZN12CCutsceneMgr43LoadEverythingBecauseCutsceneDeletedAllOfItEv
public loc_4d5c42
public loc_4d5cac
public loc_4d5cba
public loc_4d5cf2
.text segment byte public use32 'CODE'
_ZN12CCutsceneMgr43LoadEverythingBecauseCutsceneDeletedAllOfItEv:
push ecx
push edi
mov byte ptr ds:[_?CSRestoreWeaponAfterCutsceneFlag], 0
call near ptr _ZN10CStreaming15LoadInitialPedsEv
call near ptr _ZN10CStreaming18LoadInitialWeaponsEv
push -1
call near ptr _Z13FindPlayerPedi
mov dword ptr [esp + 8], eax
mov eax, dword ptr ds:[unk_b5eb58]
xor edi, edi
add esp, 4
cmp eax, edi
jle near ptr loc_4d5cf2
push ebx
push esi
loc_4d5c42:
mov eax, dword ptr [edi*4 + unk_b5eb90]
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov esi, dword ptr [eax + 0Ch]
lea ecx, [esi + esi*4]
movzx ebx, byte ptr [ecx*4 + unk_8e4cc6]
push 2
push esi
call near ptr _ZN10CStreaming12RequestModelEii
push 0
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
mov edx, dword ptr [edi*4 + unk_b5eb90]
push 1
push edx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax + 010h]
add esp, 01Ch
cmp ecx, -1
je short loc_4d5cac
mov eax, dword ptr [edi*4 + unk_b5eb90]
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax + 010h]
push 0
push ecx
call near ptr _ZN10CStreaming12RequestModelEii
push 0
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
add esp, 014h
loc_4d5cac:
test bl, 2
jne short loc_4d5cba
push esi
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
add esp, 4
loc_4d5cba:
mov edx, dword ptr [edi*4 + unk_b5eb5c]
mov eax, dword ptr [edi*4 + unk_b5eb90]
mov ecx, dword ptr [esp + 0Ch]
push 1
push edx
push eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
mov eax, dword ptr ds:[unk_b5eb58]
inc edi
cmp edi, eax
jl near ptr loc_4d5c42
pop esi
pop ebx
mov dword ptr ds:[unk_b5eb58], 0
pop edi
pop ecx
ret
loc_4d5cf2:
mov dword ptr ds:[unk_b5eb58], edi
pop edi
pop ecx
ret
db 090h,090h,090h,090h,090h
.text ends
end
