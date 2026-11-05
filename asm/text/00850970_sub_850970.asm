.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __vector_constructor:near
extern _atexit:near
extern dummy_5DB290:near
extern nullsub_133:near
extern sub_856740:near
extern unk_c08e48:byte
public sub_850970
.text segment byte public use32 'CODE'
sub_850970:
push offset nullsub_133
push offset dummy_5DB290
push 028h
push 014h
push offset unk_c08e48
call near ptr __vector_constructor
push offset sub_856740
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
