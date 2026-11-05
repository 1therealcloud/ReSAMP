.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN27CAEPedlessSpeechAudioEntity11AddSayEventEisP7CEntityjfhhh:near
public _ZN12CAudioEngine10SayPedlessEisP7CEntityjfhhh
.text segment byte public use32 'CODE'
_ZN12CAudioEngine10SayPedlessEisP7CEntityjfhhh:
add ecx, 01E38h
jmp near ptr _ZN27CAEPedlessSpeechAudioEntity11AddSayEventEisP7CEntityjfhhh
db 090h,090h,090h,090h,090h
.text ends
end
