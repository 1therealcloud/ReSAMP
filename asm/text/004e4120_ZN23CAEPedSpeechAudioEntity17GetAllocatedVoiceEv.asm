.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN23CAEPedSpeechAudioEntity17GetAllocatedVoiceEv
.text segment byte public use32 'CODE'
_ZN23CAEPedSpeechAudioEntity17GetAllocatedVoiceEv:
mov ax, word ptr [ecx + 094h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
