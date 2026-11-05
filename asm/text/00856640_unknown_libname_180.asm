.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19FurnitureSubGroup_cD2Ev:near
extern g_subGroupStore:byte
public unknown_libname_180
.text segment byte public use32 'CODE'
unknown_libname_180:
mov ecx, offset g_subGroupStore
jmp near ptr _ZN19FurnitureSubGroup_cD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
