.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __vector_destructor:near
extern nullsub_132:near
extern unk_c03a48:byte
public sub_856720
.text segment byte public use32 'CODE'
sub_856720:
push offset nullsub_132
push 0100h
push 054h
push offset unk_c03a48
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
