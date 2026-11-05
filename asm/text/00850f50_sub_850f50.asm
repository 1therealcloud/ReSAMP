.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _atexit:near
extern sub_856780:near
public sub_850f50
.text segment byte public use32 'CODE'
sub_850f50:
push offset sub_856780
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
