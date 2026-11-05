.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CAEVehicleAudioEntity12ProcessNitroER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity15ProcessAircraftER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity17ProcessBoatEngineER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity18ProcessMovingPartsER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity18ProcessReverseGearER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity19ProcessDummyBicycleER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity19ProcessEngineDamageER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity19UpdateGasPedalAudioEP8CVehiclei:near
extern _ZN21CAEVehicleAudioEntity20ProcessPlayerBicycleER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity20ProcessPlayerCombineER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity20ProcessRainOnVehicleER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity21ProcessSpecialVehicleER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity22ProcessTrainTrackSoundER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity22ProcessVehicleFlatTyreER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity22ProcessVehicleSkiddingER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity23ProcessDummyTrainEngineER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity23ProcessVehicleRoadNoiseER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity24ProcessPlayerTrainBrakesER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity25ProcessDummyVehicleEngineER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity26ProcessBoatMovingOverWaterER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity26ProcessPlayerVehicleEngineER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity28ProcessVehicleSirenAlarmHornER14cVehicleParams:near
extern unk_858b38:byte
public _ZN21CAEVehicleAudioEntity14ProcessVehicleEP9CPhysical
public loc_501e7e
public loc_501e82
public loc_501ea8
public loc_501ec3
public loc_501ef2
public loc_501f07
public loc_501f34
public loc_501f69
public loc_501f7e
public loc_501fbb
public loc_501fdd
public loc_501fe9
public loc_502004
public loc_50201f
public loc_50203e
public loc_502093
public loc_5020b2
public loc_5020e8
public loc_502112
public loc_50213f
public loc_502175
public loc_50218e
public loc_5021a7
public loc_5021c9
public loc_5021d5
public loc_5021ee
public loc_502212
public loc_502236
public loc_502240
public loc_50224c
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity14ProcessVehicleEP9CPhysical:
sub esp, 04Ch
push ebx
xor ebx, ebx
push esi
or eax, 0FFFFFFFFh
push edi
mov edi, dword ptr [esp + 05Ch]
mov dword ptr [esp + 0Ch], eax
mov dword ptr [esp + 010h], eax
mov byte ptr [esp + 014h], bl
mov dword ptr [esp + 018h], ebx
mov dword ptr [esp + 020h], ebx
mov dword ptr [esp + 024h], ebx
mov dword ptr [esp + 028h], ebx
mov word ptr [esp + 02Ch], bx
mov word ptr [esp + 02Eh], bx
mov dword ptr [esp + 030h], ebx
mov dword ptr [esp + 038h], ebx
mov dword ptr [esp + 03Ch], ebx
mov dword ptr [esp + 040h], ebx
mov byte ptr [esp + 044h], bl
mov byte ptr [esp + 045h], bl
mov dword ptr [esp + 048h], ebx
mov dword ptr [esp + 04Ch], ebx
mov dword ptr [esp + 01Ch], edi
mov eax, dword ptr [edi + 0384h]
cmp eax, ebx
mov esi, ecx
je short loc_501e7e
add eax, 02Ch
mov dword ptr [esp + 020h], eax
jmp short loc_501e82
loc_501e7e:
mov dword ptr [esp + 020h], ebx
loc_501e82:
movsx eax, word ptr [edi + 022h]
sub eax, 0190h
mov dword ptr [esp + 024h], eax
mov cl, byte ptr [edi + 036h]
and cl, 0F8h
cmp cl, 010h
jne short loc_501ea8
fld dword ptr [edi + 03C8h]
fmul dword ptr ds:[unk_858b38]
jmp short loc_501ec3
loc_501ea8:
mov eax, dword ptr [edi + 014h]
fld dword ptr [edi + 04Ch]
fmul dword ptr [eax + 018h]
add eax, 010h
fld dword ptr [edi + 048h]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [edi + 044h]
fmul dword ptr [eax]
faddp st(1), st(0)
loc_501ec3:
movsx ecx, byte ptr [esi + 080h]
fstp dword ptr [esp + 028h]
cmp ecx, 9
mov eax, dword ptr [edi + 0590h]
mov dword ptr [esp + 010h], eax
mov edx, dword ptr [edi + 0594h]
mov dword ptr [esp + 0Ch], edx
db 0Fh,087h,055h,03h,00h,00h ; ja 0x502240
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x50224c]
dd offset loc_50224c
loc_501ef2:
lea eax, [esp + 0Ch]
push eax
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity21ProcessSpecialVehicleER14cVehicleParams
pop edi
pop esi
pop ebx
add esp, 04Ch
ret 4
loc_501f07:
lea ecx, [esp + 0Ch]
push ecx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity17ProcessBoatEngineER14cVehicleParams
lea edx, [esp + 0Ch]
push edx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity20ProcessRainOnVehicleER14cVehicleParams
lea eax, [esp + 0Ch]
push eax
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity26ProcessBoatMovingOverWaterER14cVehicleParams
pop edi
pop esi
pop ebx
add esp, 04Ch
ret 4
loc_501f34:
lea ecx, [esp + 0Ch]
push ecx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity22ProcessTrainTrackSoundER14cVehicleParams
cmp byte ptr [esi + 0A5h], bl
je short loc_501f69
lea edx, [esp + 0Ch]
push edx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity23ProcessDummyTrainEngineER14cVehicleParams
lea eax, [esp + 0Ch]
push eax
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity24ProcessPlayerTrainBrakesER14cVehicleParams
pop edi
pop esi
pop ebx
add esp, 04Ch
ret 4
loc_501f69:
lea ecx, [esp + 0Ch]
push ecx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity23ProcessDummyTrainEngineER14cVehicleParams
pop edi
pop esi
pop ebx
add esp, 04Ch
ret 4
loc_501f7e:
cmp byte ptr [esi + 0A8h], 1
je near ptr loc_502240
push eax
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity19UpdateGasPedalAudioEP8CVehiclei
lea edx, [esp + 0Ch]
push edx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity23ProcessVehicleRoadNoiseER14cVehicleParams
mov eax, dword ptr [esp + 01Ch]
mov cl, byte ptr [eax + 036h]
and cl, 0F8h
cmp cl, 010h
je short loc_501fbb
lea edx, [esp + 0Ch]
push edx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity22ProcessVehicleSkiddingER14cVehicleParams
loc_501fbb:
lea eax, [esp + 0Ch]
push eax
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity28ProcessVehicleSirenAlarmHornER14cVehicleParams
cmp byte ptr [esi + 0A5h], bl
je short loc_501fdd
lea ecx, [esp + 0Ch]
push ecx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity26ProcessPlayerVehicleEngineER14cVehicleParams
jmp short loc_501fe9
loc_501fdd:
lea edx, [esp + 0Ch]
push edx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity25ProcessDummyVehicleEngineER14cVehicleParams
loc_501fe9:
mov eax, dword ptr [esp + 01Ch]
mov cl, byte ptr [eax + 036h]
and cl, 0F8h
cmp cl, 010h
je short loc_502004
lea edx, [esp + 0Ch]
push edx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity19ProcessEngineDamageER14cVehicleParams
loc_502004:
mov eax, dword ptr [esp + 01Ch]
mov cl, byte ptr [eax + 036h]
and cl, 0F8h
cmp cl, 010h
je short loc_50201f
lea edx, [esp + 0Ch]
push edx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity22ProcessVehicleFlatTyreER14cVehicleParams
loc_50201f:
lea eax, [esp + 0Ch]
push eax
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity20ProcessRainOnVehicleER14cVehicleParams
mov ecx, dword ptr [esp + 028h]
mov dword ptr [edi + 07B8h], ecx
pop edi
pop esi
pop ebx
add esp, 04Ch
ret 4
loc_50203e:
cmp byte ptr [esi + 0A8h], 1
je near ptr loc_502240
push eax
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity19UpdateGasPedalAudioEP8CVehiclei
lea edx, [esp + 0Ch]
push edx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity22ProcessVehicleSkiddingER14cVehicleParams
lea eax, [esp + 0Ch]
push eax
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity28ProcessVehicleSirenAlarmHornER14cVehicleParams
cmp byte ptr [esi + 0A5h], bl
je short loc_502093
lea ecx, [esp + 0Ch]
push ecx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity20ProcessPlayerBicycleER14cVehicleParams
mov eax, dword ptr [esp + 028h]
mov dword ptr [edi + 07B8h], eax
pop edi
pop esi
pop ebx
add esp, 04Ch
ret 4
loc_502093:
lea edx, [esp + 0Ch]
push edx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity19ProcessDummyBicycleER14cVehicleParams
mov eax, dword ptr [esp + 028h]
mov dword ptr [edi + 07B8h], eax
pop edi
pop esi
pop ebx
add esp, 04Ch
ret 4
loc_5020b2:
push eax
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity19UpdateGasPedalAudioEP8CVehiclei
lea ecx, [esp + 0Ch]
push ecx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity15ProcessAircraftER14cVehicleParams
lea edx, [esp + 0Ch]
push edx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity20ProcessRainOnVehicleER14cVehicleParams
lea eax, [esp + 0Ch]
push eax
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity18ProcessMovingPartsER14cVehicleParams
pop edi
pop esi
pop ebx
add esp, 04Ch
ret 4
loc_5020e8:
push eax
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity19UpdateGasPedalAudioEP8CVehiclei
lea ecx, [esp + 0Ch]
push ecx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity15ProcessAircraftER14cVehicleParams
lea edx, [esp + 0Ch]
push edx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity20ProcessRainOnVehicleER14cVehicleParams
pop edi
pop esi
pop ebx
add esp, 04Ch
ret 4
loc_502112:
lea eax, [esp + 0Ch]
push eax
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity15ProcessAircraftER14cVehicleParams
lea ecx, [esp + 0Ch]
push ecx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity20ProcessRainOnVehicleER14cVehicleParams
lea edx, [esp + 0Ch]
push edx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity26ProcessBoatMovingOverWaterER14cVehicleParams
pop edi
pop esi
pop ebx
add esp, 04Ch
ret 4
loc_50213f:
push eax
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity19UpdateGasPedalAudioEP8CVehiclei
cmp byte ptr [esi + 0A8h], 1
je near ptr loc_502240
lea eax, [esp + 0Ch]
push eax
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity23ProcessVehicleRoadNoiseER14cVehicleParams
cmp byte ptr [esi + 0A5h], bl
je short loc_502175
lea ecx, [esp + 0Ch]
push ecx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity18ProcessReverseGearER14cVehicleParams
loc_502175:
mov edx, dword ptr [esp + 01Ch]
mov al, byte ptr [edx + 036h]
and al, 0F8h
cmp al, 010h
je short loc_50218e
lea ecx, [esp + 0Ch]
push ecx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity22ProcessVehicleSkiddingER14cVehicleParams
loc_50218e:
mov edx, dword ptr [esp + 01Ch]
mov al, byte ptr [edx + 036h]
and al, 0F8h
cmp al, 010h
je short loc_5021a7
lea ecx, [esp + 0Ch]
push ecx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity22ProcessVehicleFlatTyreER14cVehicleParams
loc_5021a7:
lea edx, [esp + 0Ch]
push edx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity28ProcessVehicleSirenAlarmHornER14cVehicleParams
cmp byte ptr [esi + 0A5h], bl
je short loc_5021c9
lea eax, [esp + 0Ch]
push eax
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity26ProcessPlayerVehicleEngineER14cVehicleParams
jmp short loc_5021d5
loc_5021c9:
lea ecx, [esp + 0Ch]
push ecx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity25ProcessDummyVehicleEngineER14cVehicleParams
loc_5021d5:
mov edx, dword ptr [esp + 01Ch]
mov al, byte ptr [edx + 036h]
and al, 0F8h
cmp al, 010h
je short loc_5021ee
lea ecx, [esp + 0Ch]
push ecx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity19ProcessEngineDamageER14cVehicleParams
loc_5021ee:
lea edx, [esp + 0Ch]
push edx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity20ProcessRainOnVehicleER14cVehicleParams
mov eax, dword ptr [esp + 01Ch]
cmp dword ptr [eax + 0590h], ebx
jne short loc_502212
lea ecx, [esp + 0Ch]
push ecx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity12ProcessNitroER14cVehicleParams
loc_502212:
lea edx, [esp + 0Ch]
push edx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity18ProcessMovingPartsER14cVehicleParams
mov eax, dword ptr [esp + 01Ch]
cmp word ptr [eax + 022h], 0214h
jne short loc_502236
lea ecx, [esp + 0Ch]
push ecx
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity20ProcessPlayerCombineER14cVehicleParams
loc_502236:
mov edx, dword ptr [esp + 028h]
mov dword ptr [edi + 08B0h], edx
loc_502240:
pop edi
pop esi
pop ebx
add esp, 04Ch
ret 4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_50224c:
dd offset loc_50213f
dd offset loc_501f7e
dd offset loc_50203e
dd offset loc_501f07
dd offset loc_5020e8
dd offset loc_5020b2
dd offset loc_502112
dd offset loc_502240
dd offset loc_501f34
dd offset loc_501ef2
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
