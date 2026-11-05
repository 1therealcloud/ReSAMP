.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern _atexit:near
extern sub_4efd30:near
extern unknown_libname_167:near
public sub_84cd20
.text segment byte public use32 'CODE'
sub_84cd20:
mov ecx, offset AESoundManager
call near ptr sub_4efd30
push offset unknown_libname_167
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
