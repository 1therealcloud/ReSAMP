.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __vector_destructor:near
extern nullsub_136:near
extern unk_c188f0:byte
public sub_856900
.text segment byte public use32 'CODE'
sub_856900:
push offset nullsub_136
push 030h
push 010h
push offset unk_c188f0
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
