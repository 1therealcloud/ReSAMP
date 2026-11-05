.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __vector_constructor:near
extern _atexit:near
extern dummy_5173F0:near
extern nullsub_123:near
extern sub_8563f0:near
extern unk_b6fec0:byte
public sub_84d770
.text segment byte public use32 'CODE'
sub_84d770:
push offset nullsub_123
push offset dummy_5173F0
push 1
push 09Ch
push offset unk_b6fec0
call near ptr __vector_constructor
push offset sub_8563f0
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
