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
extern _ZN23CAECutsceneTrackManager16PreloadBeatTrackEsh:near
extern _ZN23CAECutsceneTrackManager17StopCutsceneTrackEv:near
extern _ZN23CAECutsceneTrackManager21IsCutsceneTrackActiveEv:near
extern _ZN23CAECutsceneTrackManager7ServiceEi:near
public _ZN12CAudioEngine16PreloadBeatTrackEs
public loc_507f96
public loc_507fc5
public loc_507fde
public loc_507ff6
public loc_508004
public loc_508031
.text segment byte public use32 'CODE'
_ZN12CAudioEngine16PreloadBeatTrackEs:
push esi
mov esi, ecx
mov ecx, offset AERadioTrackManager
call near ptr _ZN20CAERadioTrackManager9IsRadioOnEv
test al, al
je short loc_507fc5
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
je near ptr loc_508031
loc_507f96:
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
jne short loc_507f96
jmp short loc_508031
loc_507fc5:
mov ecx, offset AEAmbienceTrackManager
call near ptr _ZN23CAEAmbienceTrackManager21IsAmbienceTrackActiveEv
test al, al
je short loc_507fde
push 1
mov ecx, esi
call near ptr _ZN12CAudioEngine17StopAmbienceTrackEh
jmp short loc_508031
loc_507fde:
mov ecx, offset CAECutsceneTrackManager
call near ptr _ZN23CAECutsceneTrackManager21IsCutsceneTrackActiveEv
test al, al
je short loc_507ff6
mov ecx, offset CAECutsceneTrackManager
call near ptr _ZN23CAECutsceneTrackManager17StopCutsceneTrackEv
loc_507ff6:
mov ecx, offset CAECutsceneTrackManager
call near ptr _ZN23CAECutsceneTrackManager21IsCutsceneTrackActiveEv
test al, al
je short loc_508031
loc_508004:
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
jne short loc_508004
loc_508031:
mov eax, dword ptr [esp + 8]
push 0
push eax
mov ecx, offset CAECutsceneTrackManager
call near ptr _ZN23CAECutsceneTrackManager16PreloadBeatTrackEsh
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
