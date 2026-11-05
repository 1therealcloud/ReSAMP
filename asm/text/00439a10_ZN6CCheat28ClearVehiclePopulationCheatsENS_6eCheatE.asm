.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CCheat13FunhouseCheatEv:near
extern _ZN6CCheat15BeachPartyCheatEv:near
extern _ZN6CCheat24CountrysideInvasionCheatEv:near
extern unk_969159:byte
extern unk_96915e:byte
extern unk_96915f:byte
extern unk_969176:byte
extern unk_96917b:byte
public _ZN6CCheat28ClearVehiclePopulationCheatsENS_6eCheatE
public loc_439a28
public loc_439a3d
public loc_439a52
public loc_439a65
public loc_439a79
.text segment byte public use32 'CODE'
_ZN6CCheat28ClearVehiclePopulationCheatsENS_6eCheatE:
mov al, byte ptr ds:[unk_969159]
test al, al
push esi
mov esi, dword ptr [esp + 8]
je short loc_439a28
cmp esi, 029h
je short loc_439a28
call near ptr _ZN6CCheat15BeachPartyCheatEv
loc_439a28:
mov al, byte ptr ds:[unk_96915e]
test al, al
je short loc_439a3d
cmp esi, 02Eh
je short loc_439a3d
mov byte ptr ds:[unk_96915e], 0
loc_439a3d:
mov al, byte ptr ds:[unk_96915f]
test al, al
je short loc_439a52
cmp esi, 02Fh
je short loc_439a52
mov byte ptr ds:[unk_96915f], 0
loc_439a52:
mov al, byte ptr ds:[unk_969176]
test al, al
je short loc_439a65
cmp esi, 046h
je short loc_439a65
call near ptr _ZN6CCheat13FunhouseCheatEv
loc_439a65:
mov al, byte ptr ds:[unk_96917b]
test al, al
je short loc_439a79
cmp esi, 04Bh
je short loc_439a79
pop esi
jmp near ptr _ZN6CCheat24CountrysideInvasionCheatEv
loc_439a79:
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
