.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __vector_constructor:near
extern _atexit:near
extern dummy_70F8D0:near
extern nullsub_144:near
extern sub_856ae0:near
extern unk_c6a198:byte
public sub_854b60
.text segment byte public use32 'CODE'
sub_854b60:
push offset nullsub_144
push offset dummy_70F8D0
push 040h
push 01Ch
push offset unk_c6a198
call near ptr __vector_constructor
push offset sub_856ae0
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
