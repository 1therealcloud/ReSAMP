.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _atexit:near
extern sub_8567c0:near
public sub_850f60
.text segment byte public use32 'CODE'
sub_850f60:
push offset sub_8567c0
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
