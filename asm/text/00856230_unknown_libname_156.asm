.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStoreI16CAtomicModelInfoLi14000EED2Ev:near
extern atomicModels:byte
public unknown_libname_156
.text segment byte public use32 'CODE'
unknown_libname_156:
mov ecx, offset atomicModels
jmp near ptr _ZN6CStoreI16CAtomicModelInfoLi14000EED2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
