.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17BoneNodeManager_cC2Ev:near
extern _atexit:near
extern g_boneNodeMan:byte
extern unknown_libname_193:near
public sub_851a70
.text segment byte public use32 'CODE'
sub_851a70:
mov ecx, offset g_boneNodeMan
call near ptr _ZN17BoneNodeManager_cC2Ev
push offset unknown_libname_193
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
