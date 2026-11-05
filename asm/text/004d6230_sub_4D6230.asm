.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
public _sub_4D6230
.text segment byte public use32 'CODE'
_sub_4D6230:
jmp near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
