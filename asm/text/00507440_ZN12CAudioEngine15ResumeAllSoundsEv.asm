.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN16CAEAudioHardware15ResumeAllSoundsEv:near
public _ZN12CAudioEngine15ResumeAllSoundsEv
.text segment byte public use32 'CODE'
_ZN12CAudioEngine15ResumeAllSoundsEv:
mov ecx, offset AEAudioHardware
jmp near ptr _ZN16CAEAudioHardware15ResumeAllSoundsEv
db 090h,090h,090h,090h,090h,090h
.text ends
end
