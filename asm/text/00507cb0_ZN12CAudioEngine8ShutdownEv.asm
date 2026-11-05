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
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN15CAESoundManager5ResetEv:near
extern _ZN15CAESoundManager9TerminateEv:near
extern _ZN16CAEAudioHardware9TerminateEv:near
extern _ZN20CAERadioTrackManager5ResetEv:near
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
extern _ZN23CAEPedSpeechAudioEntity5ResetEv:near
extern _ZN26CAEGlobalWeaponAudioEntityD2Ev:near
extern _ZdaPv:near
extern _ZdlPv:near
extern sub_4f2fb0:near
extern userTracksStuff:byte
public _ZN12CAudioEngine8ShutdownEv
public loc_507cd1
public loc_507cea
public loc_507d02
public loc_507d75
.text segment byte public use32 'CODE'
_ZN12CAudioEngine8ShutdownEv:
push esi
mov esi, ecx
mov ecx, offset AERadioTrackManager
call near ptr _ZN20CAERadioTrackManager9IsRadioOnEv
test al, al
je short loc_507cd1
push 1
push 0
mov ecx, offset AERadioTrackManager
call near ptr _ZN20CAERadioTrackManager9StopRadioEP21tVehicleAudioSettingsh
jmp short loc_507d02
loc_507cd1:
mov ecx, offset AEAmbienceTrackManager
call near ptr _ZN23CAEAmbienceTrackManager21IsAmbienceTrackActiveEv
test al, al
je short loc_507cea
push 1
mov ecx, esi
call near ptr _ZN12CAudioEngine17StopAmbienceTrackEh
jmp short loc_507d02
loc_507cea:
mov ecx, offset CAECutsceneTrackManager
call near ptr _ZN23CAECutsceneTrackManager21IsCutsceneTrackActiveEv
test al, al
je short loc_507d02
mov ecx, offset CAECutsceneTrackManager
call near ptr _ZN23CAECutsceneTrackManager17StopCutsceneTrackEv
loc_507d02:
push edi
lea ecx, [esi + 04BCh]
call near ptr _ZN23CAECollisionAudioEntity5ResetEv
mov ecx, offset AERadioTrackManager
call near ptr _ZN20CAERadioTrackManager5ResetEv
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
call near ptr _ZN21CAEWeatherAudioEntity11StaticResetEv
call near ptr _ZN23CAEPedSpeechAudioEntity5ResetEv
mov esi, dword ptr [esi + 01E34h]
test esi, esi
pop edi
je short loc_507d75
mov ecx, esi
call near ptr _ZN26CAEGlobalWeaponAudioEntityD2Ev
push esi
call near ptr _ZdlPv
add esp, 4
loc_507d75:
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager5ResetEv
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager9TerminateEv
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware9TerminateEv
mov eax, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
push eax
call near ptr _ZdaPv
add esp, 4
mov dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE], 0
mov ecx, offset userTracksStuff
pop esi
jmp near ptr sub_4f2fb0
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
