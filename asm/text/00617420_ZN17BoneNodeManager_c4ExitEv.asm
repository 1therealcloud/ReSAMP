.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6List_c9RemoveAllEv:near
public _ZN17BoneNodeManager_c4ExitEv
.text segment byte public use32 'CODE'
_ZN17BoneNodeManager_c4ExitEv:
add ecx, 04C00h
jmp near ptr _ZN6List_c9RemoveAllEv
db 090h,090h,090h,090h,090h
.text ends
end
