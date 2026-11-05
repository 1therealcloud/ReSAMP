.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN16CAEAudioHardware13DisableBassEqEv:near
extern _ZN16CAEAudioHardware15SetChannelFlagsEsts:near
extern _ZN16CAEAudioHardware16SetChannelVolumeEstfh:near
extern _ZN16CAEAudioHardware18StartTrackPlaybackEv:near
public _ZN23CAECutsceneTrackManager18StartTrackPlaybackEv
.text segment byte public use32 'CODE'
_ZN23CAECutsceneTrackManager18StartTrackPlaybackEv:
push esi
mov esi, ecx
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13DisableBassEqEv
xor eax, eax
mov ax, word ptr [esi + 4]
push 027h
push 0
mov ecx, offset AEAudioHardware
push eax
call near ptr _ZN16CAEAudioHardware15SetChannelFlagsEsts
xor ecx, ecx
mov cx, word ptr [esi + 4]
push 0
push 0C0400000h
push 0
push ecx
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware16SetChannelVolumeEstfh
mov ecx, offset AEAudioHardware
pop esi
jmp near ptr _ZN16CAEAudioHardware18StartTrackPlaybackEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
