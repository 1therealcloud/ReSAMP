.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _atexit:near
extern lodAtomicModels:byte
extern lodAtomicModels_init2:near
extern unknown_libname_158:near
public lodAtomicModels_init
.text segment byte public use32 'CODE'
lodAtomicModels_init:
mov ecx, offset lodAtomicModels
call near ptr lodAtomicModels_init2
push offset unknown_libname_158
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
