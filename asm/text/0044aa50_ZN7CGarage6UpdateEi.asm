.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern CGarage__IsAnyCarBlockingDoor:near
extern CGarage__IsAnyOtherCarTouchingGarage:near
extern CGarage__IsAnythingTourchingGarage:near
extern CGarage__IsEntityEntirelyOutside:near
extern CGarage__IsPlayerEntirelyOutside:near
extern CGarage__IsStaticPlayerCarEntirelyInside:near
extern CGarage__IsVehicleAcceptByThisTunningGarage:near
extern CGarage__MakeCarCoorsForImpoundLot:near
extern CGarage__PushOutVehicles:near
extern CGarage__RemoveCarsBlockingDoorNotInside:near
extern CGarages__CountCarsInGarage:near
extern CGarages__GivePlayerDetonator:near
extern TheText:byte
extern _Z13FindPlayerPedi:near
extern _Z15FindPlayerCoorsi:near
extern _Z16FindPlayerWantedi:near
extern _Z17FindPlayerVehicleib:near
extern _Z36DestroyVehicleAndDriverAndPassengersP8CVehicle:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN11FxPrtMult_cC2Efffffff:near
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN17CVehicleModelInfo19ChooseVehicleColourERhS0_S0_S0_i:near
extern _ZN17CVehicleModelInfo21ms_vehicleColourTableE:byte
extern _ZN4CHud14SetHelpMessageEPcbbb:near
extern _ZN4CPad6GetPadEi:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CStats12GetStatValueEt:near
extern _ZN6CStats12SetStatValueEtf:near
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld19CallOffChaseForAreaEffff:near
extern _ZN7CGarage13SlideDoorOpenEv:near
extern _ZN7CGarage15SlideDoorClosedEv:near
extern _ZN7CGarage18IsEntityTouching3DEP7CEntity:near
extern _ZN7CGarage19FindDoorsWithGarageEPP7CObjectS2_:near
extern _ZN7CGarage24IsEntityEntirelyInside3DEP7CEntityf:near
extern _ZN7CGarage25RestoreCarsForThisHideOutEP10CStoredCar:near
extern _ZN7CGarage32CalcDistToGarageRectangleSquaredEff:near
extern _ZN7CGarage32StoreAndRemoveCarsForThisHideOutEP10CStoredCari:near
extern _ZN7CGarage34RestoreCarsForThisImpoundingGarageEP10CStoredCar:near
extern _ZN7CGarage41StoreAndRemoveCarsForThisImpoundingGarageEP10CStoredCari:near
extern _ZN7CWanted29ClearWantedLevelAndGoOnParoleEv:near
extern _ZN8CGarages10NoRespraysE:byte
extern _ZN8CGarages12BombsAreFreeE:byte
extern _ZN8CGarages14IsCarSprayableEP8CVehicle:near
extern _ZN8CGarages14TriggerMessageEPcsts:near
extern _ZN8CGarages15RespraysAreFreeE:byte
extern _ZN8CGarages16aCarsInSafeHouseE:byte
extern _ZN8CGarages19LastTimeHelpMessageE:byte
extern _ZN8CGarages19bCamShouldBeOutsideE:byte
extern _ZN8CGarages21LastGaragePlayerWasInE:byte
extern _ZN8CGarages24CountCarsInHideoutGarageEh:near
extern _ZN8CGarages31FindSafeHouseIndexForGarageTypeEi:near
extern _ZN8CVehicle13GetRemapIndexEv:near
extern _ZN8CVehicle8SetRemapEi:near
extern _ZNK8CVehicle20GetVehicleAppearanceEv:near
extern _max_0:near
extern _rand:near
extern aGa_1:byte
extern aGa_15:byte
extern aGa_16:byte
extern aGa_1b:byte
extern aGa_2:byte
extern aGa_21:byte
extern aGa_22:byte
extern aGa_4:byte
extern aGa_5:byte
extern aGa_6:byte
extern aGa_6b:byte
extern aGa_7:byte
extern aGa_7b:byte
extern aGa_8:byte
extern aGa_xx:byte
extern fZero:byte
extern pSmokehugeFx:byte
extern pVeh:byte
extern randomf:near
extern unk_858628:byte
extern unk_85862c:byte
extern unk_858978:byte
extern unk_858b8c:byte
extern unk_858ca0:byte
extern unk_858ee8:byte
extern unk_858f4c:byte
extern unk_858fe8:byte
extern unk_8599b8:byte
extern unk_8599bc:byte
extern unk_8599c8:byte
extern unk_8599cc:byte
extern unk_8599d0:byte
extern unk_8599d4:byte
extern unk_8599d8:byte
extern unk_859a3c:byte
extern unk_859a40:byte
extern unk_859a44:byte
extern unk_8e6940:byte
extern unk_b6f844:byte
extern unk_b6f848:byte
extern unk_b7ce50:byte
public _ZN7CGarage6UpdateEi
public loc_44aaf3
public loc_44ab0f
public loc_44ab2a
public loc_44ab42
public loc_44ab45
public loc_44abb6
public loc_44abc9
public loc_44abe6
public loc_44abeb
public loc_44abf0
public loc_44abf3
public loc_44abf6
public loc_44ac16
public loc_44ac50
public loc_44acc0
public loc_44ace4
public loc_44ad0a
public loc_44ad0f
public loc_44ad1f
public loc_44ad2d
public loc_44ad50
public loc_44ad7f
public loc_44ada3
public loc_44adce
public loc_44ade5
public loc_44ade8
public loc_44ae0c
public loc_44ae2e
public loc_44ae81
public loc_44aec0
public loc_44af15
public loc_44af57
public loc_44af7a
public loc_44afce
public loc_44afd9
public loc_44b0d7
public loc_44b15a
public loc_44b15c
public loc_44b228
public loc_44b234
public loc_44b237
public loc_44b2c0
public loc_44b2da
public loc_44b2de
public loc_44b2f8
public loc_44b335
public loc_44b35c
public loc_44b363
public loc_44b380
public loc_44b385
public loc_44b38d
public loc_44b3bf
public loc_44b3c1
public loc_44b40c
public loc_44b419
public loc_44b42d
public loc_44b4f8
public loc_44b52b
public loc_44b564
public loc_44b586
public loc_44b5a4
public loc_44b5ae
public loc_44b5ca
public loc_44b5e6
public loc_44b5fd
public loc_44b607
public loc_44b60f
public loc_44b619
public loc_44b654
public loc_44b692
public loc_44b6d9
public loc_44b6e8
public loc_44b706
public loc_44b737
public loc_44b742
public loc_44b773
public loc_44b77c
public loc_44b79c
public loc_44b7ab
public loc_44b7ee
public loc_44b802
public loc_44b8be
public loc_44b909
public loc_44b913
public loc_44b963
public loc_44b972
public loc_44b9ab
public loc_44b9c3
public loc_44b9e1
public loc_44b9ff
public loc_44ba1c
public loc_44ba3c
public loc_44ba5c
public loc_44ba70
public loc_44bb83
public loc_44bb92
public loc_44bbc8
public loc_44bbcc
public loc_44bbfb
public loc_44bc31
public loc_44bc48
public loc_44bc4b
public loc_44bc7b
public loc_44bca4
public loc_44bcaa
public loc_44bcb7
public loc_44bcb8
public loc_44bcbe
public loc_44bcc5
public loc_44bcde
public loc_44bcf2
public loc_44bd6a
public loc_44bd79
public loc_44bdc4
public loc_44bdf1
public loc_44be56
public loc_44bef7
public loc_44bef9
public loc_44bf64
public loc_44bf6b
public loc_44bf87
public loc_44bf8e
public loc_44bf9e
public loc_44bfa5
public loc_44bfbe
public loc_44bfcb
public loc_44bfe4
public loc_44bff0
public loc_44bff3
public loc_44c00b
public loc_44c00e
public loc_44c045
public loc_44c05d
public loc_44c060
public loc_44c080
public loc_44c087
public loc_44c097
public loc_44c09e
public loc_44c0b7
public loc_44c0c4
public loc_44c0dd
public loc_44c0e9
public loc_44c0ec
public loc_44c104
public loc_44c107
public loc_44c13e
public loc_44c1c3
public loc_44c1ee
public loc_44c1ff
public loc_44c213
public loc_44c2e3
public loc_44c2f3
public loc_44c331
public loc_44c395
public loc_44c428
public loc_44c447
public loc_44c477
public loc_44c4f4
public loc_44c564
public loc_44c578
public loc_44c652
public loc_44c65a
public loc_44c662
public loc_44c67b
public loc_44c695
public loc_44c69d
public loc_44c6ac
public loc_44c6bd
public loc_44c6d7
public loc_44c6da
public loc_44c6f9
public loc_44c70a
public loc_44c71d
public loc_44c7c0
public loc_44c7c4
public loc_44c7d4
public loc_44c80c
public loc_44c83c
public loc_44c850
public loc_44c864
public loc_44c874
public loc_44c88c
public loc_44c89c
public loc_44c8ac
.text segment byte public use32 'CODE'
_ZN7CGarage6UpdateEi:
sub esp, 01E8h
push ebx
push ebp
push esi
mov esi, ecx
mov al, byte ptr [esi + 04Ch]
xor ebx, ebx
cmp al, 0Dh
push edi
je near ptr loc_44abb6
cmp byte ptr [esi + 04Dh], 5
ja near ptr loc_44abb6
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je near ptr loc_44abb6
test byte ptr [esi + 04Eh], 020h
jne near ptr loc_44abb6
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
push -1
mov edi, eax
call near ptr _Z13FindPlayerPedi
push -1
mov ebp, eax
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 046Ch]
add esp, 010h
test ch, 1
je short loc_44aaf3
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 058Ch]
add esp, 4
cmp ecx, ebx
je short loc_44aaf3
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 058Ch]
add esp, 4
cmp word ptr [eax + 022h], 023Bh
jne short loc_44aaf3
push -1
call near ptr _Z13FindPlayerPedi
mov ebp, dword ptr [eax + 058Ch]
add esp, 4
loc_44aaf3:
push 03E800000h
push ebp
mov ecx, esi
call near ptr _ZN7CGarage24IsEntityEntirelyInside3DEP7CEntityf
cmp al, 1
jne short loc_44ab0f
mov byte ptr ds:[_ZN8CGarages19bCamShouldBeOutsideE], al
mov dword ptr ds:[unk_b6f844], esi
loc_44ab0f:
cmp edi, ebx
je near ptr loc_44abb6
push ebx
push edi
mov ecx, esi
call near ptr CGarage__IsEntityEntirelyOutside
test al, al
jne short loc_44ab2a
mov dword ptr ds:[unk_b6f848], esi
loc_44ab2a:
cmp word ptr [edi + 022h], 01A7h
jne near ptr loc_44abb6
mov eax, dword ptr [edi + 014h]
cmp eax, ebx
je short loc_44ab42
add eax, 030h
jmp short loc_44ab45
loc_44ab42:
lea eax, [edi + 4]
loc_44ab45:
fld dword ptr [esi + 028h]
mov ecx, dword ptr [eax]
fsub dword ptr ds:[unk_858b8c]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 02Ch], ecx
fcomp dword ptr [esp + 02Ch]
mov dword ptr [esp + 034h], eax
mov dword ptr [esp + 030h], edx
fnstsw ax
test ah, 5
jp short loc_44abb6
fld dword ptr [esi + 02Ch]
fadd dword ptr ds:[unk_858b8c]
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 041h
jne short loc_44abb6
fld dword ptr [esi + 030h]
fsub dword ptr ds:[unk_858b8c]
fcomp dword ptr [esp + 030h]
fnstsw ax
test ah, 5
jp short loc_44abb6
fld dword ptr [esi + 034h]
fadd dword ptr ds:[unk_858b8c]
fcomp dword ptr [esp + 030h]
fnstsw ax
test ah, 041h
jne short loc_44abb6
mov byte ptr ds:[_ZN8CGarages19bCamShouldBeOutsideE], 1
mov dword ptr ds:[unk_b6f844], esi
loc_44abb6:
mov cl, byte ptr [esi + 04Eh]
test cl, 2
je short loc_44abc9
mov al, byte ptr [esi + 04Dh]
test al, al
db 0Fh,084h,0FBh,01Bh,00h,00h ; je 0x44c7c4
loc_44abc9:
test cl, 8
je short loc_44abf6
mov dl, byte ptr [esi + 04Dh]
cmp dl, 3
jne short loc_44abe6
fld dword ptr [esi + 038h]
fcomp dword ptr ds:[unk_858ee8]
fnstsw ax
test ah, 041h
je short loc_44abeb
loc_44abe6:
cmp dl, 1
jne short loc_44abf0
loc_44abeb:
and cl, 0BFh
jmp short loc_44abf3
loc_44abf0:
or cl, 040h
loc_44abf3:
mov byte ptr [esi + 04Eh], cl
loc_44abf6:
mov dl, byte ptr [esi + 04Ch]
movzx ecx, dl
lea eax, [ecx - 1]
cmp eax, 02Ch
db 0Fh,087h,0BCh,01Bh,00h,00h ; ja 0x44c7c4
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x44c80c]
dd offset loc_44c80c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x44c7d4]
dd offset loc_44c7d4
loc_44ac16:
lea ecx, [esp + 0168h]
push -1
push ecx
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax + 8]
fcomp dword ptr ds:[unk_858f4c]
add esp, 8
fnstsw ax
test ah, 5
db 0Fh,08Ah,088h,01Bh,00h,00h ; jp 0x44c7c4
movzx eax, byte ptr [esi + 04Dh]
cmp eax, 4
db 0Fh,087h,07Bh,01Bh,00h,00h ; ja 0x44c7c4
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x44c83c]
dd offset loc_44c83c
loc_44ac50:
mov al, byte ptr ds:[_ZN8CGarages10NoRespraysE]
test al, al
db 0Fh,085h,067h,01Bh,00h,00h ; jne 0x44c7c4
mov ecx, esi
call near ptr CGarage__IsStaticPlayerCarEntirelyInside
test al, al
push ebx
je near ptr loc_44ad50
push -1
call near ptr _Z17FindPlayerVehicleib
push eax
call near ptr _ZN8CGarages14IsCarSprayableEP8CVehicle
add esp, 0Ch
test al, al
je short loc_44ace4
movzx edx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul edx, edx, 0190h
cmp dword ptr [edx + unk_b7ce50], 064h
jge short loc_44acc0
mov al, byte ptr ds:[_ZN8CGarages15RespraysAreFreeE]
test al, al
jne short loc_44acc0
push -1
push 0FA0h
push -1
push offset pVeh
call near ptr _ZN8CGarages14TriggerMessageEPcsts
add esp, 010h
push 03F800000h
push ebx
push 0Eh
jmp short loc_44ad1f
loc_44acc0:
push ebx
mov byte ptr [esi + 04Dh], 2
call near ptr _ZN4CPad6GetPadEi
or byte ptr [eax + 010Eh], 4
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 0Ch
mov dword ptr [eax + 04B0h], ebx
jmp short loc_44ad2d
loc_44ace4:
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0594h]
add esp, 8
cmp ecx, 0Ah
push -1
push 0FA0h
push -1
jne short loc_44ad0a
push offset aGa_1b
jmp short loc_44ad0f
loc_44ad0a:
push offset aGa_1
loc_44ad0f:
call near ptr _ZN8CGarages14TriggerMessageEPcsts
add esp, 010h
push 03F800000h
push ebx
push 0Fh
loc_44ad1f:
mov ecx, offset AudioEngine
mov byte ptr [esi + 04Dh], 4
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
loc_44ad2d:
push -1
call near ptr _Z16FindPlayerWantedi
mov cl, byte ptr [eax + 01Eh]
add eax, 01Eh
add esp, 4
or cl, 2
mov byte ptr [eax], cl
mov eax, dword ptr [esp + 01FCh]
mov dword ptr ds:[_ZN8CGarages21LastGaragePlayerWasInE], eax
jmp short loc_44ada3
loc_44ad50:
mov ecx, esi
call near ptr CGarage__IsPlayerEntirelyOutside
test al, al
jne short loc_44ad7f
push -1
call near ptr _Z16FindPlayerWantedi
mov cl, byte ptr [eax + 01Eh]
add eax, 01Eh
add esp, 4
or cl, 2
mov byte ptr [eax], cl
mov ecx, dword ptr [esp + 01FCh]
mov dword ptr ds:[_ZN8CGarages21LastGaragePlayerWasInE], ecx
jmp short loc_44ada3
loc_44ad7f:
mov edx, dword ptr [esp + 01FCh]
cmp edx, dword ptr ds:[_ZN8CGarages21LastGaragePlayerWasInE]
jne short loc_44ada3
push -1
call near ptr _Z16FindPlayerWantedi
mov cl, byte ptr [eax + 01Eh]
add eax, 01Eh
add esp, 4
and cl, 0FDh
mov byte ptr [eax], cl
loc_44ada3:
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
db 0Fh,084h,0Eh,01Ah,00h,00h ; je 0x44c7c4
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 014h]
add esp, 8
cmp ecx, ebx
lea edi, [ecx + 030h]
jne short loc_44adce
lea edi, [eax + 4]
loc_44adce:
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 014h]
add esp, 8
cmp ecx, ebx
je short loc_44ade5
lea eax, [ecx + 030h]
jmp short loc_44ade8
loc_44ade5:
add eax, 4
loc_44ade8:
mov ecx, dword ptr [edi + 4]
mov edx, dword ptr [eax]
push ecx
push edx
mov ecx, esi
call near ptr _ZN7CGarage32CalcDistToGarageRectangleSquaredEff
fcomp dword ptr ds:[unk_859a44]
fnstsw ax
test ah, 5
db 0Fh,08Ah,0BDh,019h,00h,00h ; jp 0x44c7c4
jmp near ptr loc_44b3c1
loc_44ae0c:
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_44ae2e
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
push eax
mov ecx, esi
call near ptr CGarage__PushOutVehicles
loc_44ae2e:
mov ecx, esi
call near ptr _ZN7CGarage15SlideDoorClosedEv
test al, al
je short loc_44ae81
push 03F800000h
push ebx
push 010h
mov ecx, offset AudioEngine
mov byte ptr [esi + 04Dh], 0
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 07D0h
push 0B0h
mov dword ptr [esi + 03Ch], eax
call near ptr _ZN6CStats12GetStatValueEt
fstp dword ptr [esp]
push 0B1h
call near ptr _ZN6CStats13IncrementStatEtf
push ebx
push 0B0h
call near ptr _ZN6CStats12SetStatValueEtf
add esp, 010h
loc_44ae81:
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je near ptr loc_44b3c1
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
push ebx
push -1
mov dword ptr [eax + 08E4h], ebx
call near ptr _Z17FindPlayerVehicleib
mov cl, byte ptr [eax + 042Eh]
add eax, 042Eh
add esp, 010h
or cl, 080h
jmp near ptr loc_44b3bf
loc_44aec0:
mov al, byte ptr ds:[_ZN8CGarages10NoRespraysE]
test al, al
db 0Fh,085h,0F7h,018h,00h,00h ; jne 0x44c7c4
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp ecx, dword ptr [esi + 03Ch]
jbe near ptr loc_44b3c1
push -1
mov byte ptr [esi + 04Dh], 3
mov byte ptr [esp + 01Bh], 0
call near ptr _Z16FindPlayerWantedi
mov edx, dword ptr [eax + 02Ch]
add esp, 4
cmp edx, ebx
setne al
test al, al
mov byte ptr [esp + 01Ch], al
je short loc_44af15
push -1
mov byte ptr [esp + 01Bh], 1
call near ptr _Z16FindPlayerWantedi
add esp, 4
mov ecx, eax
call near ptr _ZN7CWanted29ClearWantedLevelAndGoOnParoleEv
loc_44af15:
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je near ptr loc_44b2da
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0590h]
add esp, 8
cmp ecx, ebx
je short loc_44af57
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0590h]
add esp, 8
cmp ecx, 9
jne near ptr loc_44b2da
loc_44af57:
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
fld dword ptr [eax + 04C0h]
fcomp dword ptr ds:[unk_859a40]
add esp, 8
fnstsw ax
test ah, 5
jp short loc_44af7a
mov byte ptr [esp + 017h], 1
loc_44af7a:
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov edx, dword ptr [eax + 04C0h]
push edx
push 0447A0000h
call near ptr _max_0
fstp dword ptr [esp + 020h]
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [esp + 028h]
push ebx
push -1
mov dword ptr [eax + 04C0h], ecx
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0590h]
add esp, 020h
cmp ecx, ebx
push ebx
push -1
jne short loc_44afce
call near ptr _Z17FindPlayerVehicleib
mov dword ptr [eax + 08E4h], ebx
jmp short loc_44afd9
loc_44afce:
call near ptr _Z17FindPlayerVehicleib
mov dword ptr [eax + 07BCh], ebx
loc_44afd9:
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov edx, dword ptr [eax]
mov ecx, eax
add esp, 010h
call dword ptr [edx + 0C8h]
push 03F800000h
push 08Ah
call near ptr _ZN6CStats13IncrementStatEtf
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov eax, dword ptr [eax + 014h]
fld dword ptr [eax + 028h]
add esp, 010h
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_44b0d7
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov edi, dword ptr [eax + 014h]
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
fld dword ptr [edi + 020h]
mov ecx, dword ptr [eax + 014h]
fchs
push ebx
fstp dword ptr [ecx + 020h]
push -1
call near ptr _Z17FindPlayerVehicleib
mov edi, dword ptr [eax + 014h]
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
fld dword ptr [edi + 024h]
mov edx, dword ptr [eax + 014h]
fchs
push ebx
fstp dword ptr [edx + 024h]
push -1
call near ptr _Z17FindPlayerVehicleib
mov edi, dword ptr [eax + 014h]
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
fld dword ptr [edi + 028h]
mov eax, dword ptr [eax + 014h]
fchs
push ebx
fstp dword ptr [eax + 028h]
push -1
call near ptr _Z17FindPlayerVehicleib
mov edi, dword ptr [eax + 014h]
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
fld dword ptr [edi]
mov ecx, dword ptr [eax + 014h]
fchs
add esp, 040h
fstp dword ptr [ecx]
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov edi, dword ptr [eax + 014h]
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
fld dword ptr [edi + 4]
mov edx, dword ptr [eax + 014h]
fchs
push ebx
fstp dword ptr [edx + 4]
push -1
call near ptr _Z17FindPlayerVehicleib
mov edi, dword ptr [eax + 014h]
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
fld dword ptr [edi + 8]
mov eax, dword ptr [eax + 014h]
fchs
fstp dword ptr [eax + 8]
add esp, 020h
loc_44b0d7:
push 0
push -1
xor bl, bl
call near ptr _Z17FindPlayerVehicleib
mov edi, eax
mov al, byte ptr [edi + 0868h]
add esp, 8
test al, 2
jne near ptr loc_44b2c0
mov ecx, edi
call near ptr _ZN8CVehicle13GetRemapIndexEv
test eax, eax
jge near ptr loc_44b2c0
push 1
lea ecx, [esp + 021h]
push ecx
lea edx, [esp + 026h]
push edx
movsx edx, word ptr [edi + 022h]
lea eax, [esp + 02Bh]
push eax
lea ecx, [esp + 037h]
push ecx
mov ecx, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
call near ptr _ZN17CVehicleModelInfo19ChooseVehicleColourERhS0_S0_S0_i
mov al, byte ptr [esp + 027h]
cmp byte ptr [edi + 0434h], al
jne short loc_44b15a
mov cl, byte ptr [edi + 0435h]
cmp cl, byte ptr [esp + 01Fh]
jne short loc_44b15a
mov dl, byte ptr [edi + 0436h]
cmp dl, byte ptr [esp + 01Eh]
jne short loc_44b15a
mov cl, byte ptr [edi + 0437h]
cmp cl, byte ptr [esp + 01Dh]
je short loc_44b15c
loc_44b15a:
mov bl, 1
loc_44b15c:
mov byte ptr [edi + 0434h], al
mov dl, byte ptr [esp + 01Fh]
mov byte ptr [edi + 0435h], dl
mov al, byte ptr [esp + 01Eh]
mov byte ptr [edi + 0436h], al
mov cl, byte ptr [esp + 01Dh]
mov byte ptr [edi + 0437h], cl
push -1
mov ecx, edi
call near ptr _ZN8CVehicle8SetRemapEi
test bl, bl
je near ptr loc_44b2c0
push 03ECCCCCDh
push 03F800000h
push 03F333333h
push 03F19999Ah
push 0
push 0
push 03F800000h
lea ecx, [esp + 060h]
call near ptr _ZN11FxPrtMult_cC2Efffffff
movzx edx, byte ptr [edi + 0434h]
mov eax, dword ptr [edx*4 + _ZN17CVehicleModelInfo21ms_vehicleColourTableE]
movzx ecx, al
mov dword ptr [esp + 010h], ecx
movzx edx, ah
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], edx
fmul dword ptr ds:[unk_859a3c]
mov dword ptr [esp + 020h], eax
shr eax, 010h
movzx eax, al
fstp dword ptr [esp + 044h]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 038h], 0
fmul dword ptr ds:[unk_859a3c]
mov dword ptr [esp + 03Ch], 0
mov dword ptr [esp + 040h], 0
mov ebp, 0Ah
fstp dword ptr [esp + 048h]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859a3c]
fstp dword ptr [esp + 04Ch]
loc_44b228:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_44b234
add eax, 030h
jmp short loc_44b237
loc_44b234:
lea eax, [edi + 4]
loc_44b237:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 02Ch], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 030h], edx
mov eax, dword ptr [eax + 8]
push 040400000h
push 0C0400000h
mov dword ptr [esp + 03Ch], eax
call near ptr randomf
fadd dword ptr [esp + 034h]
push 040400000h
push 0C0400000h
fstp dword ptr [esp + 03Ch]
call near ptr randomf
fadd dword ptr [esp + 040h]
push 03D4CCCCDh
push 0
fstp dword ptr [esp + 048h]
call near ptr randomf
add esp, 018h
fstp dword ptr [esp + 040h]
push 0
push 03F19999Ah
push 03F99999Ah
push 0BF800000h
lea ecx, [esp + 054h]
push ecx
mov ecx, dword ptr ds:[pSmokehugeFx]
push 0
lea edx, [esp + 050h]
push edx
lea eax, [esp + 048h]
push eax
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
dec ebp
jne near ptr loc_44b228
loc_44b2c0:
mov al, byte ptr [edi + 042Eh]
and al, 07Fh
mov dword ptr [edi + 04B0h], 0
mov byte ptr [edi + 042Eh], al
jmp short loc_44b2de
loc_44b2da:
mov bl, byte ptr [esp + 01Ch]
loc_44b2de:
mov al, byte ptr [esi + 04Eh]
test al, al
jns short loc_44b2f8
push -1
push 0FA0h
push -1
push offset aGa_22
jmp near ptr loc_44b385
loc_44b2f8:
mov al, byte ptr [esp + 017h]
test al, al
je short loc_44b363
mov al, byte ptr ds:[_ZN8CGarages15RespraysAreFreeE]
test al, al
jne short loc_44b363
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul ecx, ecx, 0190h
mov eax, dword ptr [ecx + unk_b7ce50]
test eax, eax
lea ecx, [ecx + unk_b7ce50]
jle short loc_44b335
add eax, -064h
xor edx, edx
test eax, eax
setl dl
dec edx
and eax, edx
mov dword ptr [ecx], eax
loc_44b335:
push 042C80000h
push 010h
call near ptr _ZN6CStats13IncrementStatEtf
mov al, byte ptr [esp + 024h]
add esp, 8
test al, al
push -1
push 0FA0h
push -1
je short loc_44b35c
push offset aGa_2
jmp short loc_44b385
loc_44b35c:
push offset aGa_xx
jmp short loc_44b385
loc_44b363:
test bl, bl
je short loc_44b38d
call near ptr _rand
test al, 1
push -1
push 0FA0h
push -1
je short loc_44b380
push offset aGa_15
jmp short loc_44b385
loc_44b380:
push offset aGa_16
loc_44b385:
call near ptr _ZN8CGarages14TriggerMessageEPcsts
add esp, 010h
loc_44b38d:
mov al, byte ptr [esi + 04Eh]
or al, 4
push 0
push -1
mov byte ptr [esi + 04Eh], al
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_44b3c1
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov cl, byte ptr [eax + 042Fh]
add eax, 042Fh
add esp, 8
or cl, 1
loc_44b3bf:
mov byte ptr [eax], cl
loc_44b3c1:
fld dword ptr [esi + 034h]
sub esp, 010h
fadd dword ptr ds:[unk_85862c]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esi + 02Ch]
fadd dword ptr ds:[unk_85862c]
fstp dword ptr [esp + 8]
fld dword ptr [esi + 030h]
fsub dword ptr ds:[unk_85862c]
fstp dword ptr [esp + 4]
fld dword ptr [esi + 028h]
fsub dword ptr ds:[unk_85862c]
fstp dword ptr [esp]
call near ptr _ZN6CWorld19CallOffChaseForAreaEffff
add esp, 010h
pop edi
pop esi
pop ebp
pop ebx
add esp, 01E8h
ret 4
loc_44b40c:
push ebx
mov ecx, esi
call near ptr CGarage__IsPlayerEntirelyOutside
db 0E9h,0ACh,08h,00h,00h ; jmp 0x44bcc5
loc_44b419:
movzx eax, byte ptr [esi + 04Dh]
cmp eax, 4
db 0Fh,087h,09Eh,013h,00h,00h ; ja 0x44c7c4
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x44c850]
dd offset loc_44c850
loc_44b42d:
mov ecx, esi
call near ptr CGarage__IsStaticPlayerCarEntirelyInside
test al, al
db 0Fh,084h,088h,013h,00h,00h ; je 0x44c7c4
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
db 0Fh,084h,075h,013h,00h,00h ; je 0x44c7c4
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0594h]
add esp, 8
cmp ecx, 9
db 0Fh,084h,05Bh,013h,00h,00h ; je 0x44c7c4
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0594h]
add esp, 8
cmp ecx, 0Ah
db 0Fh,084h,041h,013h,00h,00h ; je 0x44c7c4
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov cl, byte ptr [eax + 04A8h]
add esp, 8
test cl, 7
jne near ptr loc_44b52b
mov al, byte ptr ds:[_ZN8CGarages12BombsAreFreeE]
test al, al
jne short loc_44b4f8
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
cmp dword ptr [eax + unk_b7ce50], 01F4h
jge short loc_44b4f8
push -1
push 0FA0h
push -1
push offset aGa_4
call near ptr _ZN8CGarages14TriggerMessageEPcsts
add esp, 010h
push 03F800000h
push ebx
push 0Eh
mov ecx, offset AudioEngine
mov byte ptr [esi + 04Dh], 4
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
pop edi
pop esi
pop ebp
pop ebx
add esp, 01E8h
ret 4
loc_44b4f8:
push ebx
mov byte ptr [esi + 04Dh], 2
call near ptr _ZN4CPad6GetPadEi
or byte ptr [eax + 010Eh], 4
push -1
call near ptr _Z16FindPlayerWantedi
mov cl, byte ptr [eax + 01Eh]
add esp, 8
add eax, 01Eh
pop edi
pop esi
or cl, 2
pop ebp
mov byte ptr [eax], cl
pop ebx
add esp, 01E8h
ret 4
loc_44b52b:
push -1
push 0FA0h
push -1
push offset aGa_5
call near ptr _ZN8CGarages14TriggerMessageEPcsts
add esp, 010h
push 03F800000h
push ebx
push 011h
mov ecx, offset AudioEngine
mov byte ptr [esi + 04Dh], 4
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
pop edi
pop esi
pop ebp
pop ebx
add esp, 01E8h
ret 4
loc_44b564:
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_44b586
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
push eax
mov ecx, esi
call near ptr CGarage__PushOutVehicles
loc_44b586:
mov ecx, esi
call near ptr _ZN7CGarage15SlideDoorClosedEv
test al, al
je short loc_44b5a4
mov byte ptr [esi + 04Dh], 0
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, 07D0h
mov dword ptr [esi + 03Ch], ecx
loc_44b5a4:
cmp byte ptr [esi + 04Ch], 4
db 0Fh,085h,016h,012h,00h,00h ; jne 0x44c7c4
loc_44b5ae:
push 2
push 016Ch
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 01E8h
ret 4
loc_44b5ca:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp eax, dword ptr [esi + 03Ch]
db 0Fh,086h,0ECh,011h,00h,00h ; jbe 0x44c7c4
cmp dl, 4
jne short loc_44b5e6
cmp byte ptr ds:[unk_8e6940], 1
jne short loc_44b5ae
loc_44b5e6:
mov eax, ecx
sub eax, 2
je short loc_44b607
dec eax
je short loc_44b5fd
dec eax
jne short loc_44b619
push 03F800000h
push ebx
push 014h
jmp short loc_44b60f
loc_44b5fd:
push 03F800000h
push ebx
push 013h
jmp short loc_44b60f
loc_44b607:
push 03F800000h
push ebx
push 012h
loc_44b60f:
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
loc_44b619:
mov byte ptr [esi + 04Dh], 3
mov al, byte ptr ds:[_ZN8CGarages12BombsAreFreeE]
test al, al
jne short loc_44b654
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul ecx, ecx, 0190h
mov eax, dword ptr [ecx + unk_b7ce50]
cmp eax, ebx
lea ecx, [ecx + unk_b7ce50]
jle short loc_44b654
add eax, 0FFFFFE0Ch
xor edx, edx
cmp eax, ebx
setl dl
dec edx
and eax, edx
mov dword ptr [ecx], eax
loc_44b654:
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je near ptr loc_44b6e8
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0590h]
add esp, 8
cmp ecx, ebx
je short loc_44b692
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0590h]
add esp, 8
cmp ecx, 9
jne short loc_44b6e8
loc_44b692:
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov cl, byte ptr [esi + 04Ch]
mov dl, byte ptr [eax + 04A8h]
add eax, 04A8h
dec cl
xor cl, dl
and cl, 7
xor dl, cl
push -1
mov byte ptr [eax], dl
call near ptr _Z13FindPlayerPedi
push ebx
push -1
mov edi, eax
call near ptr _Z17FindPlayerVehicleib
mov dword ptr [eax + 04CCh], edi
mov al, byte ptr [esi + 04Ch]
add esp, 014h
cmp al, 4
jne short loc_44b6d9
call near ptr CGarages__GivePlayerDetonator
loc_44b6d9:
push 041200000h
push 07Fh
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
loc_44b6e8:
movzx eax, byte ptr [esi + 04Ch]
sub eax, 2
je short loc_44b742
dec eax
je short loc_44b706
dec eax
db 0Fh,085h,0C9h,010h,00h,00h ; jne 0x44c7c4
push 1
push ebx
push ebx
push offset aGa_8
jmp short loc_44b77c
loc_44b706:
push ebx
call near ptr _ZN4CPad6GetPadEi
movzx eax, word ptr [eax + 010Ah]
add esp, 4
cmp eax, ebx
db 0Fh,08Ch,0A6h,010h,00h,00h ; jl 0x44c7c4
cmp eax, 2
jle short loc_44b737
cmp eax, 3
db 0Fh,085h,098h,010h,00h,00h ; jne 0x44c7c4
push 1
push ebx
push ebx
push offset aGa_7b
jmp short loc_44b77c
loc_44b737:
push 1
push ebx
push ebx
push offset aGa_7
jmp short loc_44b77c
loc_44b742:
push ebx
call near ptr _ZN4CPad6GetPadEi
movzx eax, word ptr [eax + 010Ah]
add esp, 4
cmp eax, ebx
db 0Fh,08Ch,06Ah,010h,00h,00h ; jl 0x44c7c4
cmp eax, 2
jle short loc_44b773
cmp eax, 3
db 0Fh,085h,05Ch,010h,00h,00h ; jne 0x44c7c4
push 1
push ebx
push ebx
push offset aGa_6b
jmp short loc_44b77c
loc_44b773:
push 1
push ebx
push ebx
push offset aGa_6
loc_44b77c:
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN4CHud14SetHelpMessageEPcbbb
add esp, 010h
pop edi
pop esi
pop ebp
pop ebx
add esp, 01E8h
ret 4
loc_44b79c:
mov ecx, esi
call near ptr _ZN7CGarage13SlideDoorOpenEv
test al, al
je short loc_44b7ab
mov byte ptr [esi + 04Dh], 4
loc_44b7ab:
fld dword ptr [esi + 038h]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
db 0Fh,085h,05h,010h,00h,00h ; jne 0x44c7c4
push ebx
call near ptr _ZN4CPad6GetPadEi
and byte ptr [eax + 010Eh], 0FBh
push -1
call near ptr _Z16FindPlayerWantedi
mov cl, byte ptr [eax + 01Eh]
add esp, 8
add eax, 01Eh
pop edi
pop esi
and cl, 0FDh
pop ebp
mov byte ptr [eax], cl
pop ebx
add esp, 01E8h
ret 4
loc_44b7ee:
movzx eax, byte ptr [esi + 04Dh]
cmp eax, 3
db 0Fh,087h,0C9h,0Fh,00h,00h ; ja 0x44c7c4
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x44c864]
dd offset loc_44c864
loc_44b802:
lea edx, [esp + 01ECh]
push -1
push edx
call near ptr _Z15FindPlayerCoorsi
mov edi, eax
lea eax, [esp + 080h]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
lea ecx, [esp + 0148h]
push -1
push ecx
mov ebp, eax
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [esi + 030h]
fadd dword ptr [esi + 034h]
lea edx, [esp + 0A8h]
push -1
push edx
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr [eax + 4]
fstp dword ptr [esp + 030h]
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [esi + 030h]
fadd dword ptr [esi + 034h]
add esp, 020h
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr [eax + 4]
fmul dword ptr [esp + 010h]
fld dword ptr [esi + 02Ch]
fadd dword ptr [esi + 028h]
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr [ebp]
fld dword ptr [esi + 02Ch]
fadd dword ptr [esi + 028h]
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr [edi]
fmulp st(1), st(0)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858978]
fnstsw ax
test ah, 041h
jne short loc_44b8be
test byte ptr ds:[_ZN6CTimer14m_FrameCounterE], 01Fh
db 0Fh,085h,01Eh,0Fh,00h,00h ; jne 0x44c7c4
mov eax, dword ptr [esi + 040h]
cmp eax, ebx
db 0Fh,084h,0B1h,0Dh,00h,00h ; je 0x44c662
push eax
mov ecx, esi
call near ptr _ZN7CGarage18IsEntityTouching3DEP7CEntity
db 0E9h,09Ch,0Dh,00h,00h ; jmp 0x44c65a
loc_44b8be:
mov edi, dword ptr [esi + 040h]
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp eax, edi
db 0Fh,084h,0F0h,0Eh,00h,00h ; je 0x44c7c4
cmp edi, ebx
db 0Fh,084h,0E8h,0Eh,00h,00h ; je 0x44c7c4
push ebx
push edi
mov ecx, esi
call near ptr _ZN7CGarage24IsEntityEntirelyInside3DEP7CEntityf
test al, al
db 0Fh,084h,0D7h,0Eh,00h,00h ; je 0x44c7c4
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_44b909
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
jmp short loc_44b913
loc_44b909:
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
loc_44b913:
push 040000000h
push eax
mov ecx, esi
call near ptr CGarage__IsEntityEntirelyOutside
test al, al
db 0Fh,084h,09Ch,0Eh,00h,00h ; je 0x44c7c4
push ebx
call near ptr _ZN4CPad6GetPadEi
or byte ptr [eax + 010Eh], 4
push -1
call near ptr _Z16FindPlayerWantedi
mov cl, byte ptr [eax + 01Eh]
add eax, 01Eh
or cl, 2
mov byte ptr [eax], cl
mov al, byte ptr [esi + 04Eh]
add esp, 8
pop edi
and al, 0FEh
mov byte ptr [esi + 04Eh], al
mov byte ptr [esi + 04Dh], 2
pop esi
pop ebp
pop ebx
add esp, 01E8h
ret 4
loc_44b963:
mov eax, dword ptr [esi + 040h]
cmp eax, ebx
je short loc_44b972
push eax
mov ecx, esi
call near ptr CGarage__PushOutVehicles
loc_44b972:
mov ecx, esi
call near ptr _ZN7CGarage15SlideDoorClosedEv
test al, al
db 0Fh,084h,043h,0Eh,00h,00h ; je 0x44c7c4
test byte ptr [esi + 04Eh], 1
db 0Fh,085h,021h,0Dh,00h,00h ; jne 0x44c6ac
mov eax, dword ptr [esi + 040h]
cmp eax, ebx
db 0Fh,084h,032h,02h,00h,00h ; je 0x44bbc8
push eax
mov byte ptr [esi + 04Dh], 5
call near ptr _Z36DestroyVehicleAndDriverAndPassengersP8CVehicle
add esp, 4
mov dword ptr [esi + 040h], ebx
db 0E9h,021h,02h,00h,00h ; jmp 0x44bbcc
loc_44b9ab:
mov edi, dword ptr [esi + 040h]
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp eax, edi
db 0Fh,085h,03h,0Eh,00h,00h ; jne 0x44c7c4
cmp edi, ebx
loc_44b9c3:
db 0Fh,084h,0FBh,0Dh,00h,00h ; je 0x44c7c4
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 014h]
add esp, 8
cmp ecx, ebx
lea edi, [ecx + 030h]
jne short loc_44b9e1
lea edi, [eax + 4]
loc_44b9e1:
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 014h]
add esp, 8
cmp ecx, ebx
db 0Fh,084h,0E0h,0Ch,00h,00h ; je 0x44c6d7
lea eax, [ecx + 030h]
db 0E9h,0DBh,0Ch,00h,00h ; jmp 0x44c6da
loc_44b9ff:
movzx eax, byte ptr [esi + 04Dh]
dec eax
je short loc_44ba3c
dec eax
db 0Fh,085h,0AAh,02h,00h,00h ; jne 0x44bcb7
mov ecx, esi
call near ptr _ZN7CGarage15SlideDoorClosedEv
test al, al
je short loc_44ba1c
mov byte ptr [esi + 04Dh], 0
loc_44ba1c:
mov ecx, esi
call near ptr CGarage__IsAnythingTourchingGarage
test al, al
db 0Fh,085h,099h,0Dh,00h,00h ; jne 0x44c7c4
pop edi
mov byte ptr [esi + 04Dh], 3
pop esi
pop ebp
pop ebx
add esp, 01E8h
ret 4
loc_44ba3c:
mov ecx, esi
call near ptr CGarage__IsAnythingTourchingGarage
test al, al
db 0Fh,084h,079h,0Dh,00h,00h ; je 0x44c7c4
pop edi
mov byte ptr [esi + 04Dh], 2
pop esi
pop ebp
pop ebx
add esp, 01E8h
ret 4
loc_44ba5c:
movzx eax, byte ptr [esi + 04Dh]
cmp eax, 5
db 0Fh,087h,05Bh,0Dh,00h,00h ; ja 0x44c7c4
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x44c874]
dd offset loc_44c874
loc_44ba70:
lea eax, [esp + 0198h]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
lea ecx, [esp + 0B0h]
push -1
push ecx
mov edi, eax
call near ptr _Z15FindPlayerCoorsi
lea edx, [esp + 0160h]
push -1
push edx
mov ebp, eax
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [esi + 030h]
fadd dword ptr [esi + 034h]
push -1
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr [eax + 4]
lea eax, [esp + 0DCh]
push eax
fstp dword ptr [esp + 030h]
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [esi + 030h]
fadd dword ptr [esi + 034h]
add esp, 020h
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr [eax + 4]
fmul dword ptr [esp + 010h]
fld dword ptr [esi + 02Ch]
fadd dword ptr [esi + 028h]
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr [ebp]
fld dword ptr [esi + 02Ch]
fadd dword ptr [esi + 028h]
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr [edi]
fmulp st(1), st(0)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858978]
fnstsw ax
test ah, 041h
db 0Fh,084h,057h,0Bh,00h,00h ; je 0x44c662
cmp dword ptr [esi + 040h], ebx
db 0Fh,084h,04Eh,0Bh,00h,00h ; je 0x44c662
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [esi + 040h]
add esp, 8
cmp ecx, eax
db 0Fh,085h,09Ah,0Ch,00h,00h ; jne 0x44c7c4
mov ecx, esi
call near ptr CGarage__IsStaticPlayerCarEntirelyInside
test al, al
db 0Fh,084h,08Bh,0Ch,00h,00h ; je 0x44c7c4
mov ecx, esi
call near ptr CGarage__IsAnyCarBlockingDoor
test al, al
db 0Fh,085h,07Ch,0Ch,00h,00h ; jne 0x44c7c4
push ebx
call near ptr _ZN4CPad6GetPadEi
or byte ptr [eax + 010Eh], 4
push -1
call near ptr _Z16FindPlayerWantedi
mov cl, byte ptr [eax + 01Eh]
add eax, 01Eh
or cl, 2
mov byte ptr [eax], cl
mov al, byte ptr [esi + 04Eh]
add esp, 8
pop edi
and al, 0FEh
mov byte ptr [esi + 04Eh], al
mov byte ptr [esi + 04Dh], 2
pop esi
pop ebp
pop ebx
add esp, 01E8h
ret 4
loc_44bb83:
mov eax, dword ptr [esi + 040h]
cmp eax, ebx
je short loc_44bb92
push eax
mov ecx, esi
call near ptr CGarage__PushOutVehicles
loc_44bb92:
mov ecx, esi
call near ptr _ZN7CGarage15SlideDoorClosedEv
test al, al
db 0Fh,084h,023h,0Ch,00h,00h ; je 0x44c7c4
test byte ptr [esi + 04Eh], 1
db 0Fh,085h,01h,0Bh,00h,00h ; jne 0x44c6ac
cmp dword ptr [esi + 040h], ebx
je short loc_44bbc8
mov byte ptr [esi + 04Dh], 5
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, 07D0h
mov dword ptr [esi + 03Ch], ecx
mov dword ptr [esi + 040h], ebx
jmp short loc_44bbcc
loc_44bbc8:
mov byte ptr [esi + 04Dh], 0
loc_44bbcc:
push ebx
call near ptr _ZN4CPad6GetPadEi
and byte ptr [eax + 010Eh], 0FBh
push -1
call near ptr _Z16FindPlayerWantedi
mov cl, byte ptr [eax + 01Eh]
add esp, 8
add eax, 01Eh
pop edi
pop esi
and cl, 0FDh
pop ebp
mov byte ptr [eax], cl
pop ebx
add esp, 01E8h
ret 4
loc_44bbfb:
mov edi, dword ptr [esi + 040h]
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp eax, edi
db 0Fh,085h,0B3h,0Bh,00h,00h ; jne 0x44c7c4
cmp edi, ebx
db 0Fh,084h,0ABh,0Bh,00h,00h ; je 0x44c7c4
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 014h]
add esp, 8
cmp ecx, ebx
lea edi, [ecx + 030h]
jne short loc_44bc31
lea edi, [eax + 4]
loc_44bc31:
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 014h]
add esp, 8
cmp ecx, ebx
je short loc_44bc48
lea eax, [ecx + 030h]
jmp short loc_44bc4b
loc_44bc48:
add eax, 4
loc_44bc4b:
mov edx, dword ptr [edi + 4]
mov eax, dword ptr [eax]
push edx
push eax
mov ecx, esi
call near ptr _ZN7CGarage32CalcDistToGarageRectangleSquaredEff
fcomp dword ptr ds:[unk_8599d8]
fnstsw ax
test ah, 5
db 0Fh,08Ah,05Ah,0Bh,00h,00h ; jp 0x44c7c4
pop edi
mov byte ptr [esi + 04Dh], 3
pop esi
pop ebp
pop ebx
add esp, 01E8h
ret 4
loc_44bc7b:
cmp dl, 0Eh
db 0Fh,085h,040h,0Bh,00h,00h ; jne 0x44c7c4
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp ecx, dword ptr [esi + 03Ch]
db 0Fh,086h,031h,0Bh,00h,00h ; jbe 0x44c7c4
pop edi
mov byte ptr [esi + 04Dh], 3
pop esi
pop ebp
pop ebx
add esp, 01E8h
ret 4
loc_44bca4:
cmp byte ptr [esi + 04Dh], 3
jmp short loc_44bcb8
loc_44bcaa:
movzx eax, byte ptr [esi + 04Dh]
sub eax, 2
db 0Fh,084h,0E6h,09h,00h,00h ; je 0x44c69d
loc_44bcb7:
dec eax
loc_44bcb8:
db 0Fh,085h,06h,0Bh,00h,00h ; jne 0x44c7c4
loc_44bcbe:
mov ecx, esi
call near ptr _ZN7CGarage13SlideDoorOpenEv
loc_44bcc5:
test al, al
db 0Fh,084h,0F7h,0Ah,00h,00h ; je 0x44c7c4
pop edi
mov byte ptr [esi + 04Dh], 1
pop esi
pop ebp
pop ebx
add esp, 01E8h
ret 4
loc_44bcde:
movzx eax, byte ptr [esi + 04Dh]
cmp eax, 3
db 0Fh,087h,0D9h,0Ah,00h,00h ; ja 0x44c7c4
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x44c88c]
dd offset loc_44c88c
loc_44bcf2:
lea edx, [esp + 01C8h]
push -1
push edx
call near ptr _Z15FindPlayerCoorsi
mov edi, eax
lea eax, [esp + 0E0h]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr [edi]
add esp, 010h
push ecx
push edx
mov ecx, esi
call near ptr _ZN7CGarage32CalcDistToGarageRectangleSquaredEff
fst dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_8599d4]
fnstsw ax
test ah, 041h
je short loc_44bd6a
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_8599d0]
fnstsw ax
test ah, 041h
jne short loc_44bd79
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_44bd6a
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0594h]
add esp, 8
cmp ecx, 0Ah
jne short loc_44bd79
loc_44bd6a:
mov ecx, esi
call near ptr CGarage__IsAnyCarBlockingDoor
test al, al
db 0Fh,084h,047h,0Ah,00h,00h ; je 0x44c7c0
loc_44bd79:
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_44bdc4
mov cl, byte ptr [esi + 04Ch]
xor eax, eax
cmp cl, 010h
setne al
push ebx
push -1
lea eax, [eax + eax*1 + 2]
mov edi, eax
call near ptr _Z17FindPlayerVehicleib
add esp, 8
push eax
mov ecx, esi
call near ptr _ZN8CGarages24CountCarsInHideoutGarageEh
cmp eax, edi
jl short loc_44bdc4
push 03E800000h
mov ecx, esi
call near ptr CGarage__IsPlayerEntirelyOutside
test al, al
db 0Fh,085h,0FCh,09h,00h,00h ; jne 0x44c7c0
loc_44bdc4:
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_8599cc]
fnstsw ax
test ah, 041h
db 0Fh,085h,0EBh,09h,00h,00h ; jne 0x44c7c4
mov ecx, esi
mov byte ptr [esi + 04Dh], 2
call near ptr CGarage__RemoveCarsBlockingDoorNotInside
pop edi
pop esi
pop ebp
pop ebx
add esp, 01E8h
ret 4
loc_44bdf1:
mov ecx, esi
call near ptr _ZN7CGarage15SlideDoorClosedEv
push ebx
mov ecx, esi
call near ptr CGarage__IsPlayerEntirelyOutside
test al, al
db 0Fh,084h,0F1h,08h,00h,00h ; je 0x44c6f9
fld dword ptr [esi + 038h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
db 0Fh,08Ah,0A8h,09h,00h,00h ; jp 0x44c7c4
mov al, byte ptr [esi + 04Ch]
cmp al, 02Ch
mov byte ptr [esi + 04Dh], 0
db 0Fh,084h,099h,09h,00h,00h ; je 0x44c7c4
movzx ecx, al
push 4
push ecx
call near ptr _ZN8CGarages31FindSafeHouseIndexForGarageTypeEi
shl eax, 8
add esp, 4
add eax, offset _ZN8CGarages16aCarsInSafeHouseE
push eax
mov ecx, esi
call near ptr _ZN7CGarage32StoreAndRemoveCarsForThisHideOutEP10CStoredCari
pop edi
pop esi
pop ebp
pop ebx
add esp, 01E8h
ret 4
loc_44be56:
lea edx, [esp + 060h]
push -1
push edx
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax + 8]
fcomp dword ptr ds:[unk_858f4c]
add esp, 8
fnstsw ax
test ah, 5
db 0Fh,08Ah,04Bh,09h,00h,00h ; jp 0x44c7c4
lea eax, [esp + 0F0h]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
lea ecx, [esp + 01B8h]
push -1
push ecx
mov edi, eax
call near ptr _Z15FindPlayerCoorsi
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [edi]
add esp, 010h
push edx
push eax
mov ecx, esi
call near ptr _ZN7CGarage32CalcDistToGarageRectangleSquaredEff
fcom dword ptr ds:[unk_8599c8]
fnstsw ax
test ah, 5
jnp short loc_44bef7
fcomp dword ptr ds:[unk_858628]
fnstsw ax
test ah, 5
db 0Fh,08Ah,0FCh,08h,00h,00h ; jp 0x44c7c4
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
db 0Fh,084h,0E9h,08h,00h,00h ; je 0x44c7c4
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0594h]
add esp, 8
cmp ecx, 0Ah
db 0Fh,084h,0CFh,08h,00h,00h ; je 0x44c7c4
jmp short loc_44bef9
loc_44bef7:
fstp st(0)
loc_44bef9:
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je near ptr loc_44c1c3
xor eax, eax
mov al, byte ptr [esi + 04Ch]
cmp al, 02Ch
je near ptr loc_44c1c3
xor ecx, ecx
cmp al, 010h
setne cl
push eax
lea ecx, [ecx + ecx*1 + 2]
mov edi, ecx
call near ptr CGarages__CountCarsInGarage
add esp, 4
cmp eax, edi
jl near ptr loc_44c1c3
lea edx, [esp + 028h]
push edx
lea eax, [esp + 014h]
push eax
mov ecx, esi
call near ptr _ZN7CGarage19FindDoorsWithGarageEPP7CObjectS2_
mov esi, dword ptr [esp + 010h]
cmp esi, ebx
je near ptr loc_44c045
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_44bf64
add eax, 030h
mov dword ptr [esp + 020h], eax
jmp short loc_44bf6b
loc_44bf64:
lea ecx, [esi + 4]
mov dword ptr [esp + 020h], ecx
loc_44bf6b:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 014h]
add esp, 8
test ecx, ecx
je short loc_44bf87
add ecx, 030h
mov dword ptr [esp + 010h], ecx
jmp short loc_44bf8e
loc_44bf87:
add eax, 4
mov dword ptr [esp + 010h], eax
loc_44bf8e:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_44bf9e
add eax, 030h
mov dword ptr [esp + 018h], eax
jmp short loc_44bfa5
loc_44bf9e:
lea edx, [esi + 4]
mov dword ptr [esp + 018h], edx
loc_44bfa5:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 014h]
add esp, 8
test ecx, ecx
lea ebx, [ecx + 030h]
jne short loc_44bfbe
lea ebx, [eax + 4]
loc_44bfbe:
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ebp, [eax + 030h]
jne short loc_44bfcb
lea ebp, [esi + 4]
loc_44bfcb:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 014h]
add esp, 8
test ecx, ecx
lea edi, [ecx + 030h]
jne short loc_44bfe4
lea edi, [eax + 4]
loc_44bfe4:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_44bff0
lea esi, [eax + 030h]
jmp short loc_44bff3
loc_44bff0:
add esi, 4
loc_44bff3:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 014h]
add esp, 8
test ecx, ecx
je short loc_44c00b
lea eax, [ecx + 030h]
jmp short loc_44c00e
loc_44c00b:
add eax, 4
loc_44c00e:
fld dword ptr [esi + 4]
mov ecx, dword ptr [esp + 020h]
fsub dword ptr [eax + 4]
mov eax, dword ptr [esp + 018h]
fld dword ptr [ebp + 4]
mov edx, dword ptr [esp + 010h]
fsub dword ptr [edi + 4]
fmulp st(1), st(0)
fld dword ptr [eax]
fsub dword ptr [ebx]
fld dword ptr [ecx]
fsub dword ptr [edx]
fmulp st(1), st(0)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858fe8]
fnstsw ax
test ah, 5
jnp near ptr loc_44c13e
loc_44c045:
mov esi, dword ptr [esp + 028h]
test esi, esi
db 0Fh,084h,073h,07h,00h,00h ; je 0x44c7c4
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_44c05d
add eax, 030h
jmp short loc_44c060
loc_44c05d:
lea eax, [esi + 4]
loc_44c060:
push 0
push -1
mov dword ptr [esp + 028h], eax
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 014h]
add esp, 8
test ecx, ecx
je short loc_44c080
add ecx, 030h
mov dword ptr [esp + 018h], ecx
jmp short loc_44c087
loc_44c080:
add eax, 4
mov dword ptr [esp + 018h], eax
loc_44c087:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_44c097
add eax, 030h
mov dword ptr [esp + 010h], eax
jmp short loc_44c09e
loc_44c097:
lea ecx, [esi + 4]
mov dword ptr [esp + 010h], ecx
loc_44c09e:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 014h]
add esp, 8
test ecx, ecx
lea ebx, [ecx + 030h]
jne short loc_44c0b7
lea ebx, [eax + 4]
loc_44c0b7:
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ebp, [eax + 030h]
jne short loc_44c0c4
lea ebp, [esi + 4]
loc_44c0c4:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 014h]
add esp, 8
test ecx, ecx
lea edi, [ecx + 030h]
jne short loc_44c0dd
lea edi, [eax + 4]
loc_44c0dd:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_44c0e9
lea esi, [eax + 030h]
jmp short loc_44c0ec
loc_44c0e9:
add esi, 4
loc_44c0ec:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 014h]
add esp, 8
test ecx, ecx
je short loc_44c104
lea eax, [ecx + 030h]
jmp short loc_44c107
loc_44c104:
add eax, 4
loc_44c107:
fld dword ptr [esi + 4]
mov edx, dword ptr [esp + 010h]
fsub dword ptr [eax + 4]
mov eax, dword ptr [esp + 020h]
fld dword ptr [ebp + 4]
mov ecx, dword ptr [esp + 018h]
fsub dword ptr [edi + 4]
fmulp st(1), st(0)
fld dword ptr [edx]
fsub dword ptr [ebx]
fld dword ptr [eax]
fsub dword ptr [ecx]
fmulp st(1), st(0)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858fe8]
fnstsw ax
test ah, 5
db 0Fh,08Ah,086h,06h,00h,00h ; jp 0x44c7c4
loc_44c13e:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub edx, dword ptr ds:[_ZN8CGarages19LastTimeHelpMessageE]
cmp edx, 04650h
db 0Fh,086h,06Eh,06h,00h,00h ; jbe 0x44c7c4
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
mov ecx, eax
call near ptr _ZNK8CVehicle20GetVehicleAppearanceEv
cmp eax, 3
db 0Fh,084h,052h,06h,00h,00h ; je 0x44c7c4
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
mov ecx, eax
call near ptr _ZNK8CVehicle20GetVehicleAppearanceEv
cmp eax, 5
db 0Fh,084h,036h,06h,00h,00h ; je 0x44c7c4
push 1
push 0
push 0
push offset aGa_21
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN4CHud14SetHelpMessageEPcbbb
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add esp, 010h
pop edi
pop esi
pop ebp
mov dword ptr ds:[_ZN8CGarages19LastTimeHelpMessageE], eax
pop ebx
add esp, 01E8h
ret 4
loc_44c1c3:
mov al, byte ptr [esi + 04Ch]
cmp al, 02Ch
je short loc_44c1ee
movzx ecx, al
push ecx
call near ptr _ZN8CGarages31FindSafeHouseIndexForGarageTypeEi
shl eax, 8
add esp, 4
add eax, offset _ZN8CGarages16aCarsInSafeHouseE
push eax
mov ecx, esi
call near ptr _ZN7CGarage25RestoreCarsForThisHideOutEP10CStoredCar
test al, al
db 0Fh,084h,0D6h,05h,00h,00h ; je 0x44c7c4
loc_44c1ee:
pop edi
mov byte ptr [esi + 04Dh], 3
pop esi
pop ebp
pop ebx
add esp, 01E8h
ret 4
loc_44c1ff:
movzx eax, byte ptr [esi + 04Dh]
cmp eax, 3
db 0Fh,087h,0B8h,05h,00h,00h ; ja 0x44c7c4
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x44c89c]
dd offset loc_44c89c
loc_44c213:
lea edx, [esp + 0108h]
push -1
push edx
call near ptr _Z15FindPlayerCoorsi
mov edi, eax
lea eax, [esp + 0188h]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
lea ecx, [esp + 0130h]
push -1
push ecx
mov ebp, eax
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [esi + 030h]
fadd dword ptr [esi + 034h]
lea edx, [esp + 01F8h]
push -1
push edx
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr [eax + 4]
fstp dword ptr [esp + 048h]
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [esi + 030h]
fadd dword ptr [esi + 034h]
add esp, 020h
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr [eax + 4]
fmul dword ptr [esp + 028h]
fld dword ptr [esi + 02Ch]
fadd dword ptr [esi + 028h]
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr [edi]
fld dword ptr [esi + 02Ch]
fadd dword ptr [esi + 028h]
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr [ebp]
fmulp st(1), st(0)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858978]
fnstsw ax
test ah, 041h
db 0Fh,085h,016h,05h,00h,00h ; jne 0x44c7c4
mov eax, dword ptr [esi + 040h]
cmp eax, ebx
db 0Fh,084h,0Bh,05h,00h,00h ; je 0x44c7c4
push ebx
push eax
mov ecx, esi
call near ptr CGarage__IsEntityEntirelyOutside
test al, al
db 0Fh,084h,0FAh,04h,00h,00h ; je 0x44c7c4
mov al, byte ptr [esi + 04Eh]
pop edi
or al, 1
mov byte ptr [esi + 04Eh], al
mov byte ptr [esi + 04Dh], 2
pop esi
pop ebp
pop ebx
add esp, 01E8h
ret 4
loc_44c2e3:
mov eax, dword ptr [esi + 040h]
cmp eax, ebx
db 0Fh,084h,0AFh,03h,00h,00h ; je 0x44c69d
db 0E9h,0A2h,03h,00h,00h ; jmp 0x44c695
loc_44c2f3:
movzx eax, byte ptr [esi + 04Dh]
dec eax
je short loc_44c331
dec eax
db 0Fh,085h,0B6h,0F9h,0FFh,0FFh ; jne 0x44bcb7
mov ecx, esi
call near ptr _ZN7CGarage15SlideDoorClosedEv
test al, al
db 0Fh,084h,0B4h,04h,00h,00h ; je 0x44c7c4
push ebx
mov byte ptr [esi + 04Dh], 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
and byte ptr [eax + 010Eh], 0FBh
pop edi
pop esi
pop ebp
pop ebx
add esp, 01E8h
ret 4
loc_44c331:
mov eax, dword ptr [esi + 040h]
cmp eax, ebx
db 0Fh,084h,088h,04h,00h,00h ; je 0x44c7c4
push ebx
push eax
mov ecx, esi
call near ptr _ZN7CGarage24IsEntityEntirelyInside3DEP7CEntityf
test al, al
db 0Fh,084h,077h,04h,00h,00h ; je 0x44c7c4
mov ecx, esi
call near ptr CGarage__IsAnyCarBlockingDoor
test al, al
db 0Fh,085h,068h,04h,00h,00h ; jne 0x44c7c4
push ebx
mov ecx, esi
call near ptr CGarage__IsPlayerEntirelyOutside
test al, al
db 0Fh,084h,058h,04h,00h,00h ; je 0x44c7c4
push ebx
call near ptr _ZN4CPad6GetPadEi
or byte ptr [eax + 010Eh], 4
mov al, byte ptr [esi + 04Eh]
add esp, 4
pop edi
and al, 0FEh
mov byte ptr [esi + 04Eh], al
mov byte ptr [esi + 04Dh], 2
pop esi
pop ebp
pop ebx
add esp, 01E8h
ret 4
loc_44c395:
mov al, byte ptr [esi + 04Dh]
test al, al
je near ptr loc_44c477
db 0Fh,086h,01Eh,04h,00h,00h ; jbe 0x44c7c4
cmp al, 2
db 0Fh,087h,016h,04h,00h,00h ; ja 0x44c7c4
lea eax, [esp + 06Ch]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
lea ecx, [esp + 08Ch]
push -1
push ecx
mov edi, eax
call near ptr _Z15FindPlayerCoorsi
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [edi]
add esp, 010h
push edx
push eax
mov ecx, esi
call near ptr _ZN7CGarage32CalcDistToGarageRectangleSquaredEff
fstp dword ptr [esp + 018h]
lea ecx, [esp + 09Ch]
push -1
push ecx
xor bl, bl
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [esi + 01Ch]
fsub dword ptr ds:[unk_858ca0]
add esp, 8
fcomp dword ptr [eax + 8]
fnstsw ax
test ah, 041h
jne short loc_44c428
lea edx, [esp + 0B4h]
push -1
push edx
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax + 8]
fcomp dword ptr [esi + 8]
add esp, 8
fnstsw ax
test ah, 041h
jne short loc_44c428
mov bl, 1
loc_44c428:
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_8599bc]
fnstsw ax
test ah, 041h
je short loc_44c447
test bl, bl
je short loc_44c447
cmp byte ptr [esi + 04Dh], 2
db 0Fh,085h,07Dh,03h,00h,00h ; jne 0x44c7c4
loc_44c447:
movzx eax, byte ptr [esi + 04Ch]
push 3
push eax
mov byte ptr [esi + 04Dh], 0
call near ptr _ZN8CGarages31FindSafeHouseIndexForGarageTypeEi
shl eax, 8
add esp, 4
add eax, offset _ZN8CGarages16aCarsInSafeHouseE
push eax
mov ecx, esi
call near ptr _ZN7CGarage41StoreAndRemoveCarsForThisImpoundingGarageEP10CStoredCari
pop edi
pop esi
pop ebp
pop ebx
add esp, 01E8h
ret 4
loc_44c477:
lea ecx, [esp + 0CCh]
push -1
push ecx
call near ptr _Z15FindPlayerCoorsi
lea edx, [esp + 0ECh]
push -1
push edx
mov edi, eax
call near ptr _Z15FindPlayerCoorsi
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [edi]
add esp, 010h
push eax
push ecx
mov ecx, esi
call near ptr _ZN7CGarage32CalcDistToGarageRectangleSquaredEff
fstp dword ptr [esp + 018h]
lea edx, [esp + 0FCh]
push -1
push edx
xor bl, bl
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [esi + 01Ch]
fsub dword ptr ds:[unk_858ca0]
add esp, 8
fcomp dword ptr [eax + 8]
fnstsw ax
test ah, 041h
jne short loc_44c4f4
lea eax, [esp + 0114h]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax + 8]
fcomp dword ptr [esi + 8]
add esp, 8
fnstsw ax
test ah, 041h
jne short loc_44c4f4
mov bl, 1
loc_44c4f4:
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_8599b8]
fnstsw ax
test ah, 5
db 0Fh,08Ah,0BBh,02h,00h,00h ; jp 0x44c7c4
test bl, bl
db 0Fh,084h,0B3h,02h,00h,00h ; je 0x44c7c4
movzx ecx, byte ptr [esi + 04Ch]
push ecx
call near ptr _ZN8CGarages31FindSafeHouseIndexForGarageTypeEi
shl eax, 8
add esp, 4
add eax, offset _ZN8CGarages16aCarsInSafeHouseE
push eax
mov ecx, esi
call near ptr CGarage__MakeCarCoorsForImpoundLot
movzx edx, byte ptr [esi + 04Ch]
push edx
call near ptr _ZN8CGarages31FindSafeHouseIndexForGarageTypeEi
shl eax, 8
add esp, 4
add eax, offset _ZN8CGarages16aCarsInSafeHouseE
push eax
mov ecx, esi
call near ptr _ZN7CGarage34RestoreCarsForThisImpoundingGarageEP10CStoredCar
test al, al
db 0Fh,084h,071h,02h,00h,00h ; je 0x44c7c4
pop edi
mov byte ptr [esi + 04Dh], 1
pop esi
pop ebp
pop ebx
add esp, 01E8h
ret 4
loc_44c564:
movzx eax, byte ptr [esi + 04Dh]
cmp eax, 3
db 0Fh,087h,053h,02h,00h,00h ; ja 0x44c7c4
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x44c8ac]
dd offset loc_44c8ac
loc_44c578:
lea eax, [esp + 012Ch]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
lea ecx, [esp + 014Ch]
push -1
push ecx
mov edi, eax
call near ptr _Z15FindPlayerCoorsi
lea edx, [esp + 016Ch]
push -1
push edx
mov ebp, eax
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [esi + 030h]
fadd dword ptr [esi + 034h]
push -1
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr [eax + 4]
lea eax, [esp + 0190h]
push eax
fstp dword ptr [esp + 048h]
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [esi + 030h]
fadd dword ptr [esi + 034h]
add esp, 020h
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr [eax + 4]
fmul dword ptr [esp + 028h]
fld dword ptr [esi + 02Ch]
fadd dword ptr [esi + 028h]
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr [ebp]
fld dword ptr [esi + 02Ch]
fadd dword ptr [esi + 028h]
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr [edi]
fmulp st(1), st(0)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858978]
fnstsw ax
test ah, 041h
jne near ptr loc_44c7c4
test byte ptr ds:[_ZN6CTimer14m_FrameCounterE], 01Fh
jne near ptr loc_44c7c4
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
push eax
mov ecx, esi
call near ptr CGarage__IsVehicleAcceptByThisTunningGarage
test al, al
je short loc_44c652
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
push eax
mov ecx, esi
call near ptr _ZN7CGarage18IsEntityTouching3DEP7CEntity
test al, al
jne near ptr loc_44c7c4
loc_44c652:
push ebx
mov ecx, esi
call near ptr CGarage__IsAnyOtherCarTouchingGarage
loc_44c65a:
test al, al
jne near ptr loc_44c7c4
loc_44c662:
mov al, byte ptr [esi + 04Eh]
pop edi
or al, 1
mov byte ptr [esi + 04Eh], al
mov byte ptr [esi + 04Dh], 2
pop esi
pop ebp
pop ebx
add esp, 01E8h
ret 4
loc_44c67b:
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_44c69d
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
loc_44c695:
push eax
mov ecx, esi
call near ptr CGarage__PushOutVehicles
loc_44c69d:
mov ecx, esi
call near ptr _ZN7CGarage15SlideDoorClosedEv
test al, al
je near ptr loc_44c7c4
loc_44c6ac:
pop edi
mov byte ptr [esi + 04Dh], 0
pop esi
pop ebp
pop ebx
add esp, 01E8h
ret 4
loc_44c6bd:
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
push eax
mov ecx, esi
call near ptr CGarage__IsVehicleAcceptByThisTunningGarage
test al, al
db 0E9h,0ECh,0F2h,0FFh,0FFh ; jmp 0x44b9c3
loc_44c6d7:
add eax, 4
loc_44c6da:
mov ecx, dword ptr [edi + 4]
mov edx, dword ptr [eax]
push ecx
push edx
mov ecx, esi
call near ptr _ZN7CGarage32CalcDistToGarageRectangleSquaredEff
fcomp dword ptr ds:[unk_859a44]
fnstsw ax
test ah, 5
jp near ptr loc_44c7c4
loc_44c6f9:
pop edi
mov byte ptr [esi + 04Dh], 3
pop esi
pop ebp
pop ebx
add esp, 01E8h
ret 4
loc_44c70a:
movzx eax, byte ptr [esi + 04Dh]
dec eax
je short loc_44c71d
dec eax
db 0Fh,085h,09Fh,0F5h,0FFh,0FFh ; jne 0x44bcb7
jmp near ptr loc_44c67b
loc_44c71d:
lea eax, [esp + 018Ch]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
lea ecx, [esp + 01ACh]
push -1
push ecx
mov edi, eax
call near ptr _Z15FindPlayerCoorsi
lea edx, [esp + 01CCh]
push -1
push edx
mov ebp, eax
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [esi + 030h]
fadd dword ptr [esi + 034h]
push -1
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr [eax + 4]
lea eax, [esp + 01F0h]
push eax
fstp dword ptr [esp + 048h]
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [esi + 030h]
fadd dword ptr [esi + 034h]
add esp, 020h
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr [eax + 4]
fmul dword ptr [esp + 028h]
fld dword ptr [esi + 02Ch]
fadd dword ptr [esi + 028h]
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr [ebp]
fld dword ptr [esi + 02Ch]
fadd dword ptr [esi + 028h]
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr [edi]
fmulp st(1), st(0)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858978]
fnstsw ax
test ah, 041h
jne short loc_44c7c4
push ebx
mov ecx, esi
call near ptr CGarage__IsAnyOtherCarTouchingGarage
test al, al
jne short loc_44c7c4
loc_44c7c0:
mov byte ptr [esi + 04Dh], 2
loc_44c7c4:
pop edi
pop esi
pop ebp
pop ebx
add esp, 01E8h
ret 4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_44c7d4:
dd offset loc_44b7ee
dd offset loc_44b419
dd offset loc_44ac16
dd offset loc_44b9ff
dd offset loc_44ba5c
dd offset loc_44bca4
dd offset loc_44bcde
dd offset loc_44bcaa
dd offset loc_44c1ff
dd offset loc_44c2f3
dd offset loc_44c395
dd offset loc_44c564
dd offset loc_44c70a
dd offset loc_44c7c4
loc_44c80c:
db 00h,01h,01h,01h,02h,0Dh,0Dh,0Dh,0Dh,0Dh,03h,0Dh,0Dh,04h,05h,06h
db 06h,06h,07h,08h,04h,0Dh,09h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 0Ah,0Ah,0Ah,0Bh,0Bh,0Bh,06h,06h,06h,06h,0Ch,06h,06h,08Dh,049h,00h
loc_44c83c:
dd offset loc_44aec0
dd offset loc_44ac50
dd offset loc_44ae0c
dd offset loc_44b79c
dd offset loc_44b40c
loc_44c850:
dd offset loc_44b5ca
dd offset loc_44b42d
dd offset loc_44b564
dd offset loc_44b79c
dd offset loc_44b40c
loc_44c864:
dd offset loc_44b9ab
dd offset loc_44b802
dd offset loc_44b963
dd offset loc_44bcbe
loc_44c874:
dd offset loc_44bbfb
dd offset loc_44ba70
dd offset loc_44bb83
dd offset loc_44bcbe
dd offset loc_44c7c4
dd offset loc_44bc7b
loc_44c88c:
dd offset loc_44be56
dd offset loc_44bcf2
dd offset loc_44bdf1
dd offset loc_44bcbe
loc_44c89c:
dd offset loc_44b9ab
dd offset loc_44c213
dd offset loc_44c2e3
dd offset loc_44bcbe
loc_44c8ac:
dd offset loc_44c6bd
dd offset loc_44c578
dd offset loc_44c67b
dd offset loc_44bcbe
db 090h,090h,090h,090h
.text ends
end
