.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE:byte
extern __vector_destructor:near
extern nullsub_119:near
public sub_856330
.text segment byte public use32 'CODE'
sub_856330:
push offset nullsub_119
push 6
push 01Ch
push offset _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
