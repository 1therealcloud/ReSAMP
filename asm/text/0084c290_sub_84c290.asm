.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESmoothFadeThread:byte
extern _atexit:near
extern sub_4ee9a0:near
extern unknown_libname_166:near
public sub_84c290
.text segment byte public use32 'CODE'
sub_84c290:
mov ecx, offset AESmoothFadeThread
call near ptr sub_4ee9a0
push offset unknown_libname_166
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
