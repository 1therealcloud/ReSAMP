.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAmbienceTrackManager:byte
extern AEAudioHardware:byte
extern AERadioTrackManager:byte
extern CAECutsceneTrackManager:byte
extern _ZN12CAudioEngine17StopAmbienceTrackEh:near
extern _ZN16CAEAudioHardware16GetTrackPlayTimeEv:near
extern _ZN16CAEAudioHardware7ServiceEv:near
extern _ZN20CAERadioTrackManager24GetCurrentRadioStationIDEv:near
extern _ZN20CAERadioTrackManager7ServiceEi:near
extern _ZN20CAERadioTrackManager9IsRadioOnEv:near
extern _ZN20CAERadioTrackManager9StopRadioEP21tVehicleAudioSettingsh:near
extern _ZN21CAEVehicleAudioEntity43StaticGetPlayerVehicleAudioSettingsForRadioEv:near
extern _ZN22CAEFrontendAudioEntity13AddAudioEventEiff:near
extern _ZN23CAEAmbienceTrackManager21IsAmbienceTrackActiveEv:near
extern _ZN23CAECutsceneTrackManager17StopCutsceneTrackEv:near
extern _ZN23CAECutsceneTrackManager21IsCutsceneTrackActiveEv:near
extern _ZN23CAECutsceneTrackManager7ServiceEi:near
extern sub_4dc0e0:near
public _ZN12CAudioEngine20PreloadCutsceneTrackEsh
public loc_507e86
public loc_507ebe
public loc_507ee0
public loc_507ef8
public loc_507f06
public loc_507f33
.text segment byte public use32 'CODE'
_ZN12CAudioEngine20PreloadCutsceneTrackEsh:
push esi
mov esi, ecx
mov ecx, offset AERadioTrackManager
call near ptr _ZN20CAERadioTrackManager9IsRadioOnEv
test al, al
je short loc_507ebe
mov ecx, offset AERadioTrackManager
call near ptr _ZN20CAERadioTrackManager24GetCurrentRadioStationIDEv
push 1
mov byte ptr [esi + 2], al
call near ptr _ZN21CAEVehicleAudioEntity43StaticGetPlayerVehicleAudioSettingsForRadioEv
push eax
mov ecx, offset AERadioTrackManager
call near ptr _ZN20CAERadioTrackManager9StopRadioEP21tVehicleAudioSettingsh
push 03F800000h
push 0
push 023h
lea ecx, [esi + 0B4h]
call near ptr _ZN22CAEFrontendAudioEntity13AddAudioEventEiff
mov ecx, offset AERadioTrackManager
call near ptr _ZN20CAERadioTrackManager9IsRadioOnEv
test al, al
je near ptr loc_507f33
loc_507e86:
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware16GetTrackPlayTimeEv
push eax
mov ecx, offset AERadioTrackManager
call near ptr _ZN20CAERadioTrackManager7ServiceEi
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware7ServiceEv
mov ecx, offset AERadioTrackManager
call near ptr _ZN20CAERadioTrackManager9IsRadioOnEv
test al, al
jne short loc_507e86
pop esi
mov ecx, offset CAECutsceneTrackManager
jmp near ptr sub_4dc0e0
loc_507ebe:
mov ecx, offset AEAmbienceTrackManager
call near ptr _ZN23CAEAmbienceTrackManager21IsAmbienceTrackActiveEv
test al, al
je short loc_507ee0
push 1
mov ecx, esi
call near ptr _ZN12CAudioEngine17StopAmbienceTrackEh
pop esi
mov ecx, offset CAECutsceneTrackManager
jmp near ptr sub_4dc0e0
loc_507ee0:
mov ecx, offset CAECutsceneTrackManager
call near ptr _ZN23CAECutsceneTrackManager21IsCutsceneTrackActiveEv
test al, al
je short loc_507ef8
mov ecx, offset CAECutsceneTrackManager
call near ptr _ZN23CAECutsceneTrackManager17StopCutsceneTrackEv
loc_507ef8:
mov ecx, offset CAECutsceneTrackManager
call near ptr _ZN23CAECutsceneTrackManager21IsCutsceneTrackActiveEv
test al, al
je short loc_507f33
loc_507f06:
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware16GetTrackPlayTimeEv
push eax
mov ecx, offset CAECutsceneTrackManager
call near ptr _ZN23CAECutsceneTrackManager7ServiceEi
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware7ServiceEv
mov ecx, offset CAECutsceneTrackManager
call near ptr _ZN23CAECutsceneTrackManager21IsCutsceneTrackActiveEv
test al, al
jne short loc_507f06
loc_507f33:
pop esi
mov ecx, offset CAECutsceneTrackManager
jmp near ptr sub_4dc0e0
db 090h,090h
.text ends
end
