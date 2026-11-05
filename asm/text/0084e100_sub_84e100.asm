.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _atexit:near
extern nullsub_126:near
public sub_84e100
.text segment byte public use32 'CODE'
sub_84e100:
push offset nullsub_126
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
