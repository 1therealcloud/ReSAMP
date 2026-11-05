.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _?CSRestoreWeaponAfterCutsceneFlag:byte
extern _Z13FindPlayerPedi:near
extern _Z15FindPlayerCoorsi:near
extern _ZN10CStreaming19RemoveLoadedVehicleEv:near
extern _ZN10CStreaming19SetModelIsDeletableEi:near
extern _ZN10CStreaming22SetModelTxdIsDeletableEi:near
extern _ZN10CStreaming24RemoveCurrentZonesModelsEv:near
extern _ZN4CPed12ClearWeaponsEv:near
extern _ZN4CPed17RemoveWeaponAnimsEif:near
extern _ZN5CGame19DrasticTidyUpMemoryEb:near
extern _ZN6CRadar19RemoveRadarSectionsEv:near
extern _ZN6CWorld20bProcessCutsceneOnlyE:byte
extern _ZN6CWorld26ClearExcitingStuffFromAreaERK7CVectorfh:near
extern _ZN9CColStore18RemoveAllCollisionEv:near
extern unk_b5eb58:byte
extern unk_b5eb5c:byte
extern unk_b5eb90:byte
public _ZN12CCutsceneMgr48RemoveEverythingBecauseCutsceneDoesntFitInMemoryEv
public loc_4d5b0a
public loc_4d5b38
public loc_4d5bc0
public loc_4d5bd8
.text segment byte public use32 'CODE'
_ZN12CCutsceneMgr48RemoveEverythingBecauseCutsceneDoesntFitInMemoryEv:
mov al, byte ptr ds:[_?CSRestoreWeaponAfterCutsceneFlag]
sub esp, 0Ch
test al, al
push 1
je short loc_4d5b0a
call near ptr _ZN5CGame19DrasticTidyUpMemoryEb
add esp, 4
add esp, 0Ch
ret
loc_4d5b0a:
push 042F00000h
lea eax, [esp + 8]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
add esp, 8
push eax
call near ptr _ZN6CWorld26ClearExcitingStuffFromAreaERK7CVectorfh
add esp, 0Ch
call near ptr _ZN9CColStore18RemoveAllCollisionEv
mov byte ptr ds:[_ZN6CWorld20bProcessCutsceneOnlyE], 1
call near ptr _ZN10CStreaming24RemoveCurrentZonesModelsEv
loc_4d5b38:
call near ptr _ZN10CStreaming19RemoveLoadedVehicleEv
test al, al
jne short loc_4d5b38
push esi
push edi
call near ptr _ZN6CRadar19RemoveRadarSectionsEv
push 7
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
push 7
call near ptr _ZN10CStreaming22SetModelTxdIsDeletableEi
push 015Ah
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
push 015Ah
call near ptr _ZN10CStreaming22SetModelTxdIsDeletableEi
push 014Eh
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
push 014Eh
call near ptr _ZN10CStreaming22SetModelTxdIsDeletableEi
push 0159h
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
push 0159h
call near ptr _ZN10CStreaming22SetModelTxdIsDeletableEi
push -1
call near ptr _Z13FindPlayerPedi
add esp, 024h
mov esi, eax
push 0C47A0000h
push 0
mov ecx, esi
call near ptr _ZN4CPed17RemoveWeaponAnimsEif
xor ecx, ecx
mov dword ptr ds:[unk_b5eb58], ecx
lea eax, [esi + 05A0h]
mov edi, 0Dh
nop
loc_4d5bc0:
mov edx, dword ptr [eax]
test edx, edx
je short loc_4d5bd8
mov dword ptr [ecx*4 + unk_b5eb90], edx
mov edx, dword ptr [eax + 0Ch]
mov dword ptr [ecx*4 + unk_b5eb5c], edx
inc ecx
loc_4d5bd8:
add eax, 01Ch
dec edi
jne short loc_4d5bc0
mov dword ptr ds:[unk_b5eb58], ecx
mov ecx, esi
call near ptr _ZN4CPed12ClearWeaponsEv
push 1
mov byte ptr ds:[_?CSRestoreWeaponAfterCutsceneFlag], 1
call near ptr _ZN5CGame19DrasticTidyUpMemoryEb
add esp, 4
pop edi
pop esi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
