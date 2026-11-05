.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStoreI14CTimeModelInfoLi169EED2Ev:near
extern timeModels:byte
public unknown_libname_159
.text segment byte public use32 'CODE'
unknown_libname_159:
mov ecx, offset timeModels
jmp near ptr _ZN6CStoreI14CTimeModelInfoLi169EED2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
