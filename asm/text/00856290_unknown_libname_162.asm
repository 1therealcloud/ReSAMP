.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStoreI15CClumpModelInfoLi92EED2Ev:near
extern clumpModels:byte
public unknown_libname_162
.text segment byte public use32 'CODE'
unknown_libname_162:
mov ecx, offset clumpModels
jmp near ptr _ZN6CStoreI15CClumpModelInfoLi92EED2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
