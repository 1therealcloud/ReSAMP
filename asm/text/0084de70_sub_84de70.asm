.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CFireManager__constructor:near
extern _atexit:near
extern gFireManager:byte
extern unknown_libname_173:near
public sub_84de70
.text segment byte public use32 'CODE'
sub_84de70:
mov ecx, offset gFireManager
call near ptr CFireManager__constructor
push offset unknown_libname_173
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
