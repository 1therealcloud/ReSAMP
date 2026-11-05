.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __vector_destructor:near
extern nullsub_143:near
extern unk_c3a200:byte
public sub_856a90
.text segment byte public use32 'CODE'
sub_856a90:
push offset nullsub_143
push 040h
push 024h
push offset unk_c3a200
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
