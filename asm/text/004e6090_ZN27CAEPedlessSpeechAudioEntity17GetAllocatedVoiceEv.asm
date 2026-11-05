.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN27CAEPedlessSpeechAudioEntity17GetAllocatedVoiceEv
.text segment byte public use32 'CODE'
_ZN27CAEPedlessSpeechAudioEntity17GetAllocatedVoiceEv:
db 066h,0Dh,0FFh,0FFh ; or ax, 0xffff
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
