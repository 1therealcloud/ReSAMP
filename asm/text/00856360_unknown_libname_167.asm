.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern sub_4efd60:near
public unknown_libname_167
.text segment byte public use32 'CODE'
unknown_libname_167:
mov ecx, offset AESoundManager
jmp near ptr sub_4efd60
db 090h,090h,090h,090h,090h,090h
.text ends
end
