.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEStreamThread16GetTrackPlayTimeEv:near
public _ZN16CAEAudioHardware16GetTrackPlayTimeEv
.text segment byte public use32 'CODE'
_ZN16CAEAudioHardware16GetTrackPlayTimeEv:
add ecx, 0E14h
jmp near ptr _ZN15CAEStreamThread16GetTrackPlayTimeEv
db 090h,090h,090h,090h,090h
.text ends
end
