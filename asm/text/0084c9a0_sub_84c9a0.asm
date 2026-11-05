.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0Iostream_init@@QAE@XZ:near
extern _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE:byte
extern __vector_constructor:near
extern _atexit:near
extern nullsub_119:near
extern sub_856330:near
public sub_84c9a0
.text segment byte public use32 'CODE'
sub_84c9a0:
push offset nullsub_119
push offset ??0Iostream_init@@QAE@XZ
push 6
push 01Ch
push offset _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE
call near ptr __vector_constructor
push offset sub_856330
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
