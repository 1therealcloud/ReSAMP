.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __vector_destructor:near
extern nullsub_144:near
extern unk_c6a198:byte
public sub_856ae0
.text segment byte public use32 'CODE'
sub_856ae0:
push offset nullsub_144
push 040h
push 01Ch
push offset unk_c6a198
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
