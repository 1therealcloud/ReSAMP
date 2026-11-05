.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStoreI19CLodAtomicModelInfoLi1EED2Ev:near
extern lodAtomicModels:byte
public unknown_libname_158
.text segment byte public use32 'CODE'
unknown_libname_158:
mov ecx, offset lodAtomicModels
jmp near ptr _ZN6CStoreI19CLodAtomicModelInfoLi1EED2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
