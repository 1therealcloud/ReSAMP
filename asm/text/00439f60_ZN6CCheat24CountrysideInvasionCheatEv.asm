.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN10CStreaming20ReclassifyLoadedCarsEv:near
extern _ZN10CStreaming25StreamPedsIntoRandomSlotsEPi:near
extern _ZN15CPedClothesDesc18SetTextureAndModelEPKcS1_i:near
extern _ZN6CCheat13FunhouseCheatEv:near
extern _ZN6CCheat15BeachPartyCheatEv:near
extern _ZN8CClothes13RebuildPlayerEP10CPlayerPedb:near
extern aBask1:byte
extern aCaptruck:byte
extern aCountrytr:byte
extern aTimberfawn:byte
extern unk_969159:byte
extern unk_96915e:byte
extern unk_96915f:byte
extern unk_969176:byte
extern unk_96917b:byte
public _ZN6CCheat24CountrysideInvasionCheatEv
public loc_43a05b
public loc_43a069
public loc_43a079
public loc_43a089
public loc_43a097
public loc_43a09f
.text segment byte public use32 'CODE'
_ZN6CCheat24CountrysideInvasionCheatEv:
mov dl, byte ptr ds:[unk_96917b]
sub esp, 020h
test dl, dl
sete al
test al, al
mov byte ptr ds:[unk_96917b], al
je near ptr loc_43a09f
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
mov dword ptr [esp + 4], 0C4h
mov dword ptr [esp + 8], 0C5h
mov dword ptr [esp + 0Ch], 0C6h
mov dword ptr [esp + 010h], 09Dh
mov dword ptr [esp + 014h], 09Eh
mov dword ptr [esp + 018h], 09Fh
mov dword ptr [esp + 01Ch], 0A0h
mov dword ptr [esp + 020h], 0A1h
call near ptr _ZN10CStreaming25StreamPedsIntoRandomSlotsEPi
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0480h]
mov ecx, dword ptr [ecx + 4]
add esp, 8
push 3
push offset aBask1
push offset aTimberfawn
call near ptr _ZN15CPedClothesDesc18SetTextureAndModelEPKcS1_i
push -1
call near ptr _Z13FindPlayerPedi
mov edx, dword ptr [eax + 0480h]
mov ecx, dword ptr [edx + 4]
add esp, 4
push 010h
push offset aCaptruck
push offset aCaptruck
call near ptr _ZN15CPedClothesDesc18SetTextureAndModelEPKcS1_i
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
mov ecx, dword ptr [eax + 4]
add esp, 4
push 011h
push offset aCountrytr
push offset aCountrytr
call near ptr _ZN15CPedClothesDesc18SetTextureAndModelEPKcS1_i
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0530h]
add esp, 4
cmp ecx, 032h
je short loc_43a05b
push 0
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
call near ptr _ZN8CClothes13RebuildPlayerEP10CPlayerPedb
add esp, 8
loc_43a05b:
mov al, byte ptr ds:[unk_969159]
test al, al
je short loc_43a069
call near ptr _ZN6CCheat15BeachPartyCheatEv
loc_43a069:
mov al, byte ptr ds:[unk_96915e]
test al, al
je short loc_43a079
mov byte ptr ds:[unk_96915e], 0
loc_43a079:
mov al, byte ptr ds:[unk_96915f]
test al, al
je short loc_43a089
mov byte ptr ds:[unk_96915f], 0
loc_43a089:
mov al, byte ptr ds:[unk_969176]
test al, al
je short loc_43a097
call near ptr _ZN6CCheat13FunhouseCheatEv
loc_43a097:
add esp, 020h
jmp near ptr _ZN10CStreaming20ReclassifyLoadedCarsEv
loc_43a09f:
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
