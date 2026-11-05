.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStoreI17CLodTimeModelInfoLi1EED2Ev:near
extern lodTimeModels:byte
public unknown_libname_160
.text segment byte public use32 'CODE'
unknown_libname_160:
mov ecx, offset lodTimeModels
jmp near ptr _ZN6CStoreI17CLodTimeModelInfoLi1EED2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
