.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _atexit:near
extern nullsub_148:near
public sub_854db0
.text segment byte public use32 'CODE'
sub_854db0:
push offset nullsub_148
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
