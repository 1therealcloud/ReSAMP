.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17BoneNodeManager_cD2Ev:near
extern g_boneNodeMan:byte
public unknown_libname_193
.text segment byte public use32 'CODE'
unknown_libname_193:
mov ecx, offset g_boneNodeMan
jmp near ptr _ZN17BoneNodeManager_cD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
