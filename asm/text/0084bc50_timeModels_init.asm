.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ModelTobjData__constructor:near
extern _atexit:near
extern timeModels:byte
extern unknown_libname_159:near
public timeModels_init
.text segment byte public use32 'CODE'
timeModels_init:
mov ecx, offset timeModels
call near ptr ModelTobjData__constructor
push offset unknown_libname_159
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
