.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _atexit:near
extern nullsub_151:near
public sub_855fc0
.text segment byte public use32 'CODE'
sub_855fc0:
push offset nullsub_151
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
