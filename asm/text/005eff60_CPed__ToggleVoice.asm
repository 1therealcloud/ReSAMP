.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CAEPedSound__DisablePedSpeech:near
public CPed__ToggleVoice
.text segment byte public use32 'CODE'
CPed__ToggleVoice:
add ecx, 0294h
jmp near ptr CAEPedSound__DisablePedSpeech
db 090h,090h,090h,090h,090h
.text ends
end
