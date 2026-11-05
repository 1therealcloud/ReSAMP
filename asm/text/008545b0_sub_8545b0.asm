.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __vector_constructor:near
extern _atexit:near
extern nullsub_143:near
extern sub_6fa6d0:near
extern sub_856a90:near
extern unk_c3a200:byte
public sub_8545b0
.text segment byte public use32 'CODE'
sub_8545b0:
push offset nullsub_143
push offset sub_6fa6d0
push 040h
push 024h
push offset unk_c3a200
call near ptr __vector_constructor
push offset sub_856a90
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
