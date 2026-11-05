.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN16CAEAudioHardware11GetBeatInfoEP9tBeatInfo:near
public _ZN12CAudioEngine11GetBeatInfoEv
.text segment byte public use32 'CODE'
_ZN12CAudioEngine11GetBeatInfoEv:
push esi
lea esi, [ecx + 8]
push esi
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware11GetBeatInfoEP9tBeatInfo
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
