.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN10CGameLogic16SavedWeaponSlotsE:byte
extern _ZN10CPlayerPed27PickWeaponAllowedFor2PlayerEv:near
extern _ZN4CPed10GiveWeaponE11eWeaponTypejb:near
extern unk_96ab24:byte
public _ZN10CGameLogic33DoWeaponStuffAtStartOf2PlayerGameEb
public loc_4428c6
public loc_4428ef
public loc_44293b
public loc_44297a
.text segment byte public use32 'CODE'
_ZN10CGameLogic33DoWeaponStuffAtStartOf2PlayerGameEb:
push 0
call near ptr _Z13FindPlayerPedi
add esp, 4
push esi
mov edx, offset _ZN10CGameLogic16SavedWeaponSlotsE
add eax, 05A0h
push edi
loc_4428c6:
mov edi, edx
mov esi, eax
add edx, 01Ch
mov ecx, 7
add eax, 01Ch
cmp edx, offset unk_96ab24
rep movsd
jl short loc_4428c6
mov al, byte ptr [esp + 0Ch]
test al, al
je near ptr loc_44297a
xor esi, esi
lea ecx, [ecx]
loc_4428ef:
push 0
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [esi + eax*1 + 05A0h]
add esp, 4
test ecx, ecx
je short loc_44293b
push 1
push 0
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [esi + eax*1 + 05ACh]
add esp, 4
push eax
push 0
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [esi + eax*1 + 05A0h]
add esp, 4
push ecx
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
loc_44293b:
add esi, 01Ch
cmp esi, 016Ch
jl short loc_4428ef
push 0
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN10CPlayerPed27PickWeaponAllowedFor2PlayerEv
push 0
call near ptr _Z13FindPlayerPedi
mov esi, dword ptr [eax + 0480h]
push 1
call near ptr _Z13FindPlayerPedi
mov edx, dword ptr [eax + 0480h]
mov al, byte ptr [esi + 020h]
add esp, 8
mov byte ptr [edx + 020h], al
loc_44297a:
pop edi
pop esi
ret
db 02Ch,090h,090h
.text ends
end
