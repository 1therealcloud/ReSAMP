.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c4KillEv:near
extern _ZN17CAEPedAudioEntity14TurnOffJetPackEv:near
extern _ZN4CPed31ReplaceWeaponWhenExitingVehicleEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern fZero:byte
public _ZN18CTaskSimpleJetPack13MakeAbortableEP4CPediPK6CEvent
public loc_67e721
public loc_67e738
public loc_67e744
public loc_67e74c
public loc_67e769
public loc_67e780
public loc_67e793
public loc_67e79e
.text segment byte public use32 'CODE'
_ZN18CTaskSimpleJetPack13MakeAbortableEP4CPediPK6CEvent:
push ebp
mov ebp, dword ptr [esp + 8]
push esi
push edi
mov edi, dword ptr [esp + 018h]
test edi, edi
mov esi, ecx
je short loc_67e74c
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 4]
cmp eax, 9
jne short loc_67e721
fld dword ptr [ebp + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_67e744
test byte ptr [ebp + 046Ch], 1
jne short loc_67e721
mov eax, dword ptr [ebp + 040h]
test ah, 1
je short loc_67e744
loc_67e721:
mov ecx, ebp
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_67e738
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 4]
cmp eax, 03Ah
je short loc_67e79e
loc_67e738:
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 8]
cmp eax, 03Fh
jge short loc_67e74c
loc_67e744:
pop edi
pop esi
xor al, al
pop ebp
ret 0Ch
loc_67e74c:
mov al, byte ptr [esi + 0Ch]
test al, al
je short loc_67e769
mov ecx, ebp
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_67e769
mov ecx, ebp
call near ptr _ZN4CPed31ReplaceWeaponWhenExitingVehicleEv
mov byte ptr [esi + 0Ch], 0
loc_67e769:
mov ecx, dword ptr [esi + 064h]
test ecx, ecx
mov byte ptr [esi + 8], 1
je short loc_67e780
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 064h], 0
loc_67e780:
mov ecx, dword ptr [esi + 068h]
test ecx, ecx
je short loc_67e793
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 068h], 0
loc_67e793:
lea ecx, [ebp + 0138h]
call near ptr _ZN17CAEPedAudioEntity14TurnOffJetPackEv
loc_67e79e:
pop edi
pop esi
mov al, 1
pop ebp
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
