.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStoreI22CDamageAtomicModelInfoLi70EED2Ev:near
extern damageAtomicModels:byte
public unknown_libname_157
.text segment byte public use32 'CODE'
unknown_libname_157:
mov ecx, offset damageAtomicModels
jmp near ptr _ZN6CStoreI22CDamageAtomicModelInfoLi70EED2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
