.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN16CAEAudioHardware21DisableEffectsLoadingEv:near
public _ZN12CAudioEngine21DisableEffectsLoadingEv
.text segment byte public use32 'CODE'
_ZN12CAudioEngine21DisableEffectsLoadingEv:
mov ecx, offset AEAudioHardware
jmp near ptr _ZN16CAEAudioHardware21DisableEffectsLoadingEv
db 090h,090h,090h,090h,090h,090h
.text ends
end
