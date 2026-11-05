.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEStreamThread16GetActiveTrackIDEv:near
public _ZN16CAEAudioHardware16GetActiveTrackIDEv
.text segment byte public use32 'CODE'
_ZN16CAEAudioHardware16GetActiveTrackIDEv:
add ecx, 0E14h
jmp near ptr _ZN15CAEStreamThread16GetActiveTrackIDEv
db 090h,090h,090h,090h,090h
.text ends
end
