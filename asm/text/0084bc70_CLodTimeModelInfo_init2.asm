.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CLodTimeModelInfo_init:near
extern _atexit:near
extern lodTimeModels:byte
extern unknown_libname_160:near
public CLodTimeModelInfo_init2
.text segment byte public use32 'CODE'
CLodTimeModelInfo_init2:
mov ecx, offset lodTimeModels
call near ptr CLodTimeModelInfo_init
push offset unknown_libname_160
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
