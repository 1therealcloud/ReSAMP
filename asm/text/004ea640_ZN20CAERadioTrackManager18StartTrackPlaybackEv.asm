.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN16CAEAudioHardware15SetChannelFlagsEsts:near
extern _ZN16CAEAudioHardware18StartTrackPlaybackEv:near
extern _ZN20CAERadioTrackManager18UpdateRadioVolumesEv:near
public _ZN20CAERadioTrackManager18StartTrackPlaybackEv
.text segment byte public use32 'CODE'
_ZN20CAERadioTrackManager18StartTrackPlaybackEv:
push esi
mov esi, ecx
xor eax, eax
mov ax, word ptr [esi + 064h]
push 037h
push 0
mov ecx, offset AEAudioHardware
push eax
call near ptr _ZN16CAEAudioHardware15SetChannelFlagsEsts
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware18StartTrackPlaybackEv
mov ecx, esi
pop esi
jmp near ptr _ZN20CAERadioTrackManager18UpdateRadioVolumesEv
db 090h,090h,090h,090h,090h,090h
.text ends
end
