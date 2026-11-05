.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming20ReclassifyLoadedCarsEv:near
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN10CStreaming25StreamPedsIntoRandomSlotsEPi:near
extern _ZN4CPed10GiveWeaponE11eWeaponTypejb:near
extern _ZN4CPed16SetCurrentWeaponE11eWeaponType:near
extern _ZN6CCheat13FunhouseCheatEv:near
extern _ZN6CCheat15BeachPartyCheatEv:near
extern _ZN6CCheat24CountrysideInvasionCheatEv:near
extern unk_969150:byte
extern unk_969151:byte
extern unk_969159:byte
extern unk_96915c:byte
extern unk_96915e:byte
extern unk_96915f:byte
extern unk_969176:byte
extern unk_96917b:byte
public _ZN6CCheat10NinjaCheatEv
public loc_439eba
public loc_439ec8
public loc_439ed6
public loc_439ee3
public loc_439ef0
public loc_439f0a
public loc_439f4d
public loc_439f5b
.text segment byte public use32 'CODE'
_ZN6CCheat10NinjaCheatEv:
mov dl, byte ptr ds:[unk_96915c]
sub esp, 020h
push ebx
xor ebx, ebx
db 03Ah,0D3h ; cmp dl, bl
sete al
db 03Ah,0C3h ; cmp al, bl
mov byte ptr ds:[unk_96915c], al
je near ptr loc_439f4d
mov eax, 0FFFFFFFEh
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 020h], eax
lea eax, [esp + 4]
push eax
mov dword ptr [esp + 8], 075h
mov dword ptr [esp + 0Ch], 076h
mov dword ptr [esp + 010h], 078h
call near ptr _ZN10CStreaming25StreamPedsIntoRandomSlotsEPi
mov al, byte ptr ds:[unk_969159]
add esp, 4
db 03Ah,0C3h ; cmp al, bl
je short loc_439eba
call near ptr _ZN6CCheat15BeachPartyCheatEv
loc_439eba:
cmp byte ptr ds:[unk_96915e], bl
je short loc_439ec8
mov byte ptr ds:[unk_96915e], bl
loc_439ec8:
cmp byte ptr ds:[unk_96915f], bl
je short loc_439ed6
mov byte ptr ds:[unk_96915f], bl
loc_439ed6:
cmp byte ptr ds:[unk_969176], bl
je short loc_439ee3
call near ptr _ZN6CCheat13FunhouseCheatEv
loc_439ee3:
cmp byte ptr ds:[unk_96917b], bl
je short loc_439ef0
call near ptr _ZN6CCheat24CountrysideInvasionCheatEv
loc_439ef0:
call near ptr _ZN10CStreaming20ReclassifyLoadedCarsEv
cmp byte ptr ds:[unk_969151], bl
jne short loc_439f0a
mov byte ptr ds:[unk_969151], 1
mov byte ptr ds:[unk_969150], bl
loc_439f0a:
push 2
push 0153h
call near ptr _ZN10CStreaming12RequestModelEii
push ebx
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
add esp, 0Ch
push 1
push ebx
push 8
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 8
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed16SetCurrentWeaponE11eWeaponType
pop ebx
add esp, 020h
ret
loc_439f4d:
cmp byte ptr ds:[unk_969151], bl
je short loc_439f5b
mov byte ptr ds:[unk_969151], bl
loc_439f5b:
pop ebx
add esp, 020h
ret
.text ends
end
