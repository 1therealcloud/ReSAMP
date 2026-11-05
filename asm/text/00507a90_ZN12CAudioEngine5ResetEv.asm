.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAmbienceTrackManager:byte
extern AEAudioHardware:byte
extern AERadioTrackManager:byte
extern AESoundManager:byte
extern CAECutsceneTrackManager:byte
extern _ZN12CAudioEngine17StopAmbienceTrackEh:near
extern _ZN15CAESoundManager13PauseManuallyEh:near
extern _ZN15CAESoundManager5ResetEv:near
extern _ZN15CAESoundManager7ServiceEv:near
extern _ZN16CAEAudioHardware16GetTrackPlayTimeEv:near
extern _ZN16CAEAudioHardware7ServiceEv:near
extern _ZN20CAERadioTrackManager5ResetEv:near
extern _ZN20CAERadioTrackManager7ServiceEi:near
extern _ZN20CAERadioTrackManager9IsRadioOnEv:near
extern _ZN20CAERadioTrackManager9StopRadioEP21tVehicleAudioSettingsh:near
extern _ZN20CAEScriptAudioEntity5ResetEv:near
extern _ZN21CAEWeatherAudioEntity11StaticResetEv:near
extern _ZN22CAEFrontendAudioEntity13AddAudioEventEiff:near
extern _ZN22CAEFrontendAudioEntity5ResetEv:near
extern _ZN23CAEAmbienceTrackManager21IsAmbienceTrackActiveEv:near
extern _ZN23CAECollisionAudioEntity5ResetEv:near
extern _ZN23CAECutsceneTrackManager17StopCutsceneTrackEv:near
extern _ZN23CAECutsceneTrackManager21IsCutsceneTrackActiveEv:near
extern _ZN23CAECutsceneTrackManager7ServiceEi:near
extern _ZN23CAEPedSpeechAudioEntity5ResetEv:near
extern sub_4d6ca0:near
extern sub_4d6d60:near
extern sub_4e6e90:near
extern sub_503490:near
public _ZN12CAudioEngine5ResetEv
public loc_507ad0
public loc_507b02
public loc_507b25
public loc_507b50
public loc_507b7d
public loc_507be5
.text segment byte public use32 'CODE'
_ZN12CAudioEngine5ResetEv:
push esi
mov esi, ecx
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager7ServiceEv
mov ecx, offset AERadioTrackManager
call near ptr _ZN20CAERadioTrackManager9IsRadioOnEv
test al, al
je short loc_507b02
push 1
push 0
mov ecx, offset AERadioTrackManager
call near ptr _ZN20CAERadioTrackManager9StopRadioEP21tVehicleAudioSettingsh
mov ecx, offset AERadioTrackManager
call near ptr _ZN20CAERadioTrackManager9IsRadioOnEv
test al, al
je near ptr loc_507b7d
jmp short loc_507ad0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_507ad0:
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
jne short loc_507ad0
jmp near ptr loc_507b7d
loc_507b02:
mov ecx, offset AEAmbienceTrackManager
call near ptr _ZN23CAEAmbienceTrackManager21IsAmbienceTrackActiveEv
test al, al
je short loc_507b25
push 1
mov ecx, esi
call near ptr _ZN12CAudioEngine17StopAmbienceTrackEh
mov ecx, offset AEAmbienceTrackManager
call near ptr sub_4d6d60
jmp short loc_507b7d
loc_507b25:
mov ecx, offset CAECutsceneTrackManager
call near ptr _ZN23CAECutsceneTrackManager21IsCutsceneTrackActiveEv
test al, al
je short loc_507b7d
mov ecx, offset CAECutsceneTrackManager
call near ptr _ZN23CAECutsceneTrackManager17StopCutsceneTrackEv
mov ecx, offset CAECutsceneTrackManager
call near ptr _ZN23CAECutsceneTrackManager21IsCutsceneTrackActiveEv
test al, al
je short loc_507b7d
jmp short loc_507b50
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_507b50:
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
jne short loc_507b50
loc_507b7d:
push edi
lea ecx, [esi + 04BCh]
call near ptr _ZN23CAECollisionAudioEntity5ResetEv
mov ecx, offset AERadioTrackManager
call near ptr _ZN20CAERadioTrackManager5ResetEv
mov ecx, offset AEAmbienceTrackManager
call near ptr sub_4d6ca0
push 03F800000h
push 0
lea edi, [esi + 0B4h]
push 024h
mov ecx, edi
call near ptr _ZN22CAEFrontendAudioEntity13AddAudioEventEiff
push 03F800000h
push 0
push 023h
mov ecx, edi
call near ptr _ZN22CAEFrontendAudioEntity13AddAudioEventEiff
mov ecx, edi
call near ptr _ZN22CAEFrontendAudioEntity5ResetEv
lea ecx, [esi + 02A0h]
call near ptr _ZN20CAEScriptAudioEntity5ResetEv
mov ecx, dword ptr [esi + 01E34h]
test ecx, ecx
pop edi
je short loc_507be5
call near ptr sub_503490
loc_507be5:
call near ptr _ZN21CAEWeatherAudioEntity11StaticResetEv
call near ptr _ZN23CAEPedSpeechAudioEntity5ResetEv
call near ptr sub_4e6e90
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager5ResetEv
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager7ServiceEv
push 1
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager13PauseManuallyEh
mov byte ptr [esi + 2], 0FFh
mov byte ptr [esi], 0
mov byte ptr [esi + 1], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
