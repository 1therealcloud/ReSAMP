.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CAEVehicleAudioEntity17ProcessDummyRCCarER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity18ProcessDummyRCHeliER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity19ProcessDummyRCPlaneER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity19ProcessEngineDamageER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity20ProcessDummyGolfCartER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity20ProcessRainOnVehicleER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity22ProcessDummyHovercraftER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity22ProcessVehicleFlatTyreER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity22ProcessVehicleSkiddingER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity23ProcessVehicleRoadNoiseER14cVehicleParams:near
extern _ZN21CAEVehicleAudioEntity28ProcessVehicleSirenAlarmHornER14cVehicleParams:near
public _ZN21CAEVehicleAudioEntity21ProcessSpecialVehicleER14cVehicleParams
public loc_501add
public loc_501aea
public loc_501af7
public loc_501b0a
public loc_501b27
public loc_501b76
public loc_501b86
public loc_501b8c
public loc_501ba8
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity21ProcessSpecialVehicleER14cVehicleParams:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 010h]
movsx eax, word ptr [eax + 022h]
add eax, 0FFFFFE4Dh
cmp eax, 09Ch
mov esi, ecx
db 0Fh,087h,0B7h,00h,00h,00h ; ja 0x501b86
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x501ba8]
dd offset loc_501ba8
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x501b8c]
dd offset loc_501b8c
loc_501add:
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity18ProcessDummyRCHeliER14cVehicleParams
pop edi
pop esi
ret 4
loc_501aea:
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity19ProcessDummyRCPlaneER14cVehicleParams
pop edi
pop esi
ret 4
loc_501af7:
mov al, byte ptr [esi + 0A5h]
mov ecx, esi
push edi
call near ptr _ZN21CAEVehicleAudioEntity17ProcessDummyRCCarER14cVehicleParams
pop edi
pop esi
ret 4
loc_501b0a:
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity22ProcessDummyHovercraftER14cVehicleParams
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity20ProcessRainOnVehicleER14cVehicleParams
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity28ProcessVehicleSirenAlarmHornER14cVehicleParams
pop edi
pop esi
ret 4
loc_501b27:
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity23ProcessVehicleRoadNoiseER14cVehicleParams
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity22ProcessVehicleSkiddingER14cVehicleParams
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity22ProcessVehicleFlatTyreER14cVehicleParams
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity28ProcessVehicleSirenAlarmHornER14cVehicleParams
mov al, byte ptr [esi + 0A5h]
mov ecx, esi
push edi
call near ptr _ZN21CAEVehicleAudioEntity20ProcessDummyGolfCartER14cVehicleParams
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity20ProcessRainOnVehicleER14cVehicleParams
mov edx, dword ptr [edi + 010h]
mov al, byte ptr [edx + 036h]
and al, 0F8h
cmp al, 010h
je short loc_501b86
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity19ProcessEngineDamageER14cVehicleParams
pop edi
pop esi
ret 4
loc_501b76:
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity23ProcessVehicleRoadNoiseER14cVehicleParams
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity20ProcessRainOnVehicleER14cVehicleParams
loc_501b86:
pop edi
pop esi
ret 4
nop
loc_501b8c:
dd offset loc_501b76
dd offset loc_501af7
dd offset loc_501b27
dd offset loc_501aea
dd offset loc_501add
dd offset loc_501b0a
dd offset loc_501b86
loc_501ba8:
db 00h,06h,06h,06h,06h,06h,01h,06h,06h,06h,06h,06h,06h,06h,06h,00h
db 06h,06h,06h,06h,06h,06h,02h,06h,06h,06h,06h,06h,06h,03h,04h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,04h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,05h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,01h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,00h,06h,06h,06h,06h,06h,06h,00h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
