.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStoreI22CDamageAtomicModelInfoLi70EEC2Ev:near
extern _atexit:near
extern damageAtomicModels:byte
extern unknown_libname_157:near
public damageAtomicModels_init
.text segment byte public use32 'CODE'
damageAtomicModels_init:
mov ecx, offset damageAtomicModels
call near ptr _ZN6CStoreI22CDamageAtomicModelInfoLi70EEC2Ev
push offset unknown_libname_157
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
