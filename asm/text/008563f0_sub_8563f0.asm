.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __vector_destructor:near
extern nullsub_123:near
extern unk_b6fec0:byte
public sub_8563f0
.text segment byte public use32 'CODE'
sub_8563f0:
push offset nullsub_123
push 1
push 09Ch
push offset unk_b6fec0
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
