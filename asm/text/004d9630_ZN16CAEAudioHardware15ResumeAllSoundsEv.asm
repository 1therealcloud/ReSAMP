.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CAEAudioHardware21RescaleChannelVolumesEv:near
public _ZN16CAEAudioHardware15ResumeAllSoundsEv
public loc_4d963a
.text segment byte public use32 'CODE'
_ZN16CAEAudioHardware15ResumeAllSoundsEv:
cmp byte ptr [ecx], 0
je short loc_4d963a
jmp near ptr _ZN16CAEAudioHardware21RescaleChannelVolumesEv
loc_4d963a:
ret
db 090h,090h,090h,090h,090h
.text ends
end
