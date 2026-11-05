.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AERadioTrackManager:byte
extern CAECutsceneTrackManager:byte
extern _ZN16CAEAudioHardware16GetTrackPlayTimeEv:near
extern _ZN16CAEAudioHardware7ServiceEv:near
extern _ZN20CAERadioTrackManager10StartRadioEP21tVehicleAudioSettings:near
extern _ZN20CAERadioTrackManager10StartRadioEaafh:near
extern _ZN20CAERadioTrackManager20IsVehicleRadioActiveEv:near
extern _ZN21CAEVehicleAudioEntity43StaticGetPlayerVehicleAudioSettingsForRadioEv:near
extern _ZN23CAECutsceneTrackManager17StopCutsceneTrackEv:near
extern _ZN23CAECutsceneTrackManager21IsCutsceneTrackActiveEv:near
extern _ZN23CAECutsceneTrackManager7ServiceEi:near
public _ZN12CAudioEngine17StopCutsceneTrackEh
public loc_5070b0
public loc_5070dd
public loc_507108
public loc_507113
public loc_507133
public loc_50713c
public loc_50713f
.text segment byte public use32 'CODE'
_ZN12CAudioEngine17StopCutsceneTrackEh:
push esi
mov esi, ecx
mov ecx, offset CAECutsceneTrackManager
call near ptr _ZN23CAECutsceneTrackManager17StopCutsceneTrackEv
mov al, byte ptr [esp + 8]
test al, al
je near ptr loc_507133
mov ecx, offset CAECutsceneTrackManager
call near ptr _ZN23CAECutsceneTrackManager21IsCutsceneTrackActiveEv
test al, al
je short loc_5070dd
jmp short loc_5070b0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5070b0:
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
jne short loc_5070b0
loc_5070dd:
mov al, byte ptr [esi + 2]
test al, al
mov ecx, offset AERadioTrackManager
jl short loc_507113
call near ptr _ZN20CAERadioTrackManager20IsVehicleRadioActiveEv
test al, al
je short loc_507108
xor eax, eax
mov al, byte ptr [esi + 2]
push 0
push 0
push 0
mov ecx, offset AERadioTrackManager
push eax
call near ptr _ZN20CAERadioTrackManager10StartRadioEaafh
loc_507108:
mov byte ptr [esi + 2], 0FFh
mov byte ptr [esi], 0
pop esi
ret 4
loc_507113:
call near ptr _ZN20CAERadioTrackManager20IsVehicleRadioActiveEv
test al, al
je short loc_50713c
call near ptr _ZN21CAEVehicleAudioEntity43StaticGetPlayerVehicleAudioSettingsForRadioEv
push eax
mov ecx, offset AERadioTrackManager
call near ptr _ZN20CAERadioTrackManager10StartRadioEP21tVehicleAudioSettings
mov byte ptr [esi], 0
pop esi
ret 4
loc_507133:
cmp byte ptr [esi], 0
je short loc_50713f
mov byte ptr [esi + 1], 1
loc_50713c:
mov byte ptr [esi], 0
loc_50713f:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
