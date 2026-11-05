.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ModelHierData__constructor:near
extern _atexit:near
extern clumpModels:byte
extern unknown_libname_162:near
public clumpModels_init
.text segment byte public use32 'CODE'
clumpModels_init:
mov ecx, offset clumpModels
call near ptr ModelHierData__constructor
push offset unknown_libname_162
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
