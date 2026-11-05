.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CAEPedSpeechAudioEntityC2Ev:near
extern _ZTV27CAEPedlessSpeechAudioEntity:byte
public _ZN27CAEPedlessSpeechAudioEntityC2Ev
.text segment byte public use32 'CODE'
_ZN27CAEPedlessSpeechAudioEntityC2Ev:
mov edx, ecx
call near ptr _ZN23CAEPedSpeechAudioEntityC2Ev
mov dword ptr [edx], offset _ZTV27CAEPedlessSpeechAudioEntity
mov eax, edx
ret
.text ends
end
