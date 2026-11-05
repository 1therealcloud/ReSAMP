.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _atexit:near
extern nullsub_147:near
public sub_854da0
.text segment byte public use32 'CODE'
sub_854da0:
push offset nullsub_147
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
