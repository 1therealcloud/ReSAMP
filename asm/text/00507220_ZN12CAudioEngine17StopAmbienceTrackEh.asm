.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAmbienceTrackManager:byte
extern AEAudioHardware:byte
extern _ZN16CAEAudioHardware16GetTrackPlayTimeEv:near
extern _ZN16CAEAudioHardware7ServiceEv:near
extern _ZN23CAEAmbienceTrackManager17StopAmbienceTrackEv:near
extern _ZN23CAEAmbienceTrackManager21IsAmbienceTrackActiveEv:near
extern _ZN23CAEAmbienceTrackManager7ServiceEi:near
public _ZN12CAudioEngine17StopAmbienceTrackEh
public loc_507240
public loc_50726d
.text segment byte public use32 'CODE'
_ZN12CAudioEngine17StopAmbienceTrackEh:
mov ecx, offset AEAmbienceTrackManager
call near ptr _ZN23CAEAmbienceTrackManager17StopAmbienceTrackEv
mov al, byte ptr [esp + 4]
test al, al
je short loc_50726d
mov ecx, offset AEAmbienceTrackManager
call near ptr _ZN23CAEAmbienceTrackManager21IsAmbienceTrackActiveEv
test al, al
je short loc_50726d
loc_507240:
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware16GetTrackPlayTimeEv
push eax
mov ecx, offset AEAmbienceTrackManager
call near ptr _ZN23CAEAmbienceTrackManager7ServiceEi
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware7ServiceEv
mov ecx, offset AEAmbienceTrackManager
call near ptr _ZN23CAEAmbienceTrackManager21IsAmbienceTrackActiveEv
test al, al
jne short loc_507240
loc_50726d:
ret 4
.text ends
end
