.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStoreI16CAtomicModelInfoLi14000EEC2Ev:near
extern _atexit:near
extern atomicModels:byte
extern unknown_libname_156:near
public atomicModels_init
.text segment byte public use32 'CODE'
atomicModels_init:
mov ecx, offset atomicModels
call near ptr _ZN6CStoreI16CAtomicModelInfoLi14000EEC2Ev
push offset unknown_libname_156
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
