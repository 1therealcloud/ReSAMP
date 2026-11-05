.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __vector_destructor:near
extern nullsub_133:near
extern unk_c08e48:byte
public sub_856740
.text segment byte public use32 'CODE'
sub_856740:
push offset nullsub_133
push 028h
push 014h
push offset unk_c08e48
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
