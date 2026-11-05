.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN10CStreaming20ReclassifyLoadedCarsEv:near
extern _ZN10CStreaming25StreamPedsIntoRandomSlotsEPi:near
extern _ZN12CPostEffects13m_bHeatHazeFXE:byte
extern _ZN15CPedClothesDesc18SetTextureAndModelEPKcS1_i:near
extern _ZN6CCheat28ClearVehiclePopulationCheatsENS_6eCheatE:near
extern _ZN8CClothes13RebuildPlayerEP10CPlayerPedb:near
extern _ZN8CWeather15ForceWeatherNowEs:near
extern aBask1:byte
extern aGroucho:byte
extern aGrouchos:byte
extern aHairpink:byte
extern aHead:byte
extern aLegs:byte
extern aLegsheart:byte
extern aTimberhike:byte
extern aTorso:byte
extern unk_969176:byte
public _ZN6CCheat13FunhouseCheatEv
public loc_439854
public loc_439875
.text segment byte public use32 'CODE'
_ZN6CCheat13FunhouseCheatEv:
mov dl, byte ptr ds:[unk_969176]
sub esp, 020h
test dl, dl
sete al
test al, al
mov byte ptr ds:[unk_969176], al
je near ptr loc_439875
mov eax, 0FFFFFFFEh
mov dword ptr [esp + 0Ch], eax
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 01Ch], eax
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
mov dword ptr [esp + 4], 0A7h
mov dword ptr [esp + 8], 0CDh
mov dword ptr [esp + 0Ch], 0108h
call near ptr _ZN10CStreaming25StreamPedsIntoRandomSlotsEPi
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0480h]
mov ecx, dword ptr [ecx + 4]
add esp, 8
push 0
push offset aTorso
push offset aTorso
call near ptr _ZN15CPedClothesDesc18SetTextureAndModelEPKcS1_i
push -1
call near ptr _Z13FindPlayerPedi
mov edx, dword ptr [eax + 0480h]
mov ecx, dword ptr [edx + 4]
add esp, 4
push 2
push offset aLegs
push offset aLegsheart
call near ptr _ZN15CPedClothesDesc18SetTextureAndModelEPKcS1_i
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
mov ecx, dword ptr [eax + 4]
add esp, 4
push 3
push offset aBask1
push offset aTimberhike
call near ptr _ZN15CPedClothesDesc18SetTextureAndModelEPKcS1_i
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0480h]
mov ecx, dword ptr [ecx + 4]
add esp, 4
push 0Fh
push offset aGrouchos
push offset aGroucho
call near ptr _ZN15CPedClothesDesc18SetTextureAndModelEPKcS1_i
push -1
call near ptr _Z13FindPlayerPedi
mov edx, dword ptr [eax + 0480h]
mov ecx, dword ptr [edx + 4]
add esp, 4
push 1
push offset aHead
push offset aHairpink
call near ptr _ZN15CPedClothesDesc18SetTextureAndModelEPKcS1_i
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0530h]
add esp, 4
cmp ecx, 032h
je short loc_439854
push 0
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
call near ptr _ZN8CClothes13RebuildPlayerEP10CPlayerPedb
add esp, 8
loc_439854:
push 046h
call near ptr _ZN6CCheat28ClearVehiclePopulationCheatsENS_6eCheatE
call near ptr _ZN10CStreaming20ReclassifyLoadedCarsEv
push 0
call near ptr _ZN8CWeather15ForceWeatherNowEs
add esp, 8
mov byte ptr ds:[_ZN12CPostEffects13m_bHeatHazeFXE], 1
add esp, 020h
ret
loc_439875:
mov byte ptr ds:[_ZN12CPostEffects13m_bHeatHazeFXE], 0
add esp, 020h
ret
.text ends
end
