.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN10CStreaming20ReclassifyLoadedCarsEv:near
extern _ZN10CStreaming25StreamPedsIntoRandomSlotsEPi:near
extern _ZN15CPedClothesDesc18SetTextureAndModelEPKcS1_i:near
extern _ZN6CCheat28ClearVehiclePopulationCheatsENS_6eCheatE:near
extern _ZN8CClothes13RebuildPlayerEP10CPlayerPedb:near
extern _ZN8CWeather15ForceWeatherNowEs:near
extern aFlipflop:byte
extern aGlasses04:byte
extern aGlasses04dark:byte
extern aShorts:byte
extern aShortskhaki:byte
extern aTorso:byte
extern unk_969159:byte
public _ZN6CCheat15BeachPartyCheatEv
public loc_439345
public loc_43935b
.text segment byte public use32 'CODE'
_ZN6CCheat15BeachPartyCheatEv:
mov dl, byte ptr ds:[unk_969159]
sub esp, 020h
test dl, dl
sete al
test al, al
mov byte ptr ds:[unk_969159], al
je near ptr loc_43935b
mov eax, 0FFFFFFFEh
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 01Ch], eax
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
mov dword ptr [esp + 4], 012h
mov dword ptr [esp + 8], 02Dh
mov dword ptr [esp + 0Ch], 08Ah
mov dword ptr [esp + 010h], 08Bh
mov dword ptr [esp + 014h], 08Ch
call near ptr _ZN10CStreaming25StreamPedsIntoRandomSlotsEPi
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0480h]
mov ecx, dword ptr [ecx + 4]
add esp, 8
push 0
push 0
push offset aTorso
call near ptr _ZN15CPedClothesDesc18SetTextureAndModelEPKcS1_i
push -1
call near ptr _Z13FindPlayerPedi
mov edx, dword ptr [eax + 0480h]
mov ecx, dword ptr [edx + 4]
add esp, 4
push 2
push offset aShorts
push offset aShortskhaki
call near ptr _ZN15CPedClothesDesc18SetTextureAndModelEPKcS1_i
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
mov ecx, dword ptr [eax + 4]
add esp, 4
push 3
push offset aFlipflop
push offset aFlipflop
call near ptr _ZN15CPedClothesDesc18SetTextureAndModelEPKcS1_i
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0480h]
mov ecx, dword ptr [ecx + 4]
add esp, 4
push 0Fh
push offset aGlasses04
push offset aGlasses04dark
call near ptr _ZN15CPedClothesDesc18SetTextureAndModelEPKcS1_i
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0530h]
add esp, 4
cmp ecx, 032h
je short loc_439345
push 0
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
call near ptr _ZN8CClothes13RebuildPlayerEP10CPlayerPedb
add esp, 8
loc_439345:
push 0
call near ptr _ZN8CWeather15ForceWeatherNowEs
push 029h
call near ptr _ZN6CCheat28ClearVehiclePopulationCheatsENS_6eCheatE
add esp, 028h
jmp near ptr _ZN10CStreaming20ReclassifyLoadedCarsEv
loc_43935b:
add esp, 020h
ret
db 090h
.text ends
end
