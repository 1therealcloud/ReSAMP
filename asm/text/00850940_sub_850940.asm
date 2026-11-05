.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __vector_constructor:near
extern _atexit:near
extern dummy_5DB2B0:near
extern nullsub_132:near
extern sub_856720:near
extern unk_c03a48:byte
public sub_850940
.text segment byte public use32 'CODE'
sub_850940:
push offset nullsub_132
push offset dummy_5DB2B0
push 0100h
push 054h
push offset unk_c03a48
call near ptr __vector_constructor
push offset sub_856720
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
