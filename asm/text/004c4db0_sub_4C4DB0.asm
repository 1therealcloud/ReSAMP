.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z25GetAnimHierarchyFromClumpP7RpClump:near
public _sub_4C4DB0
.text segment byte public use32 'CODE'
_sub_4C4DB0:
jmp near ptr _Z25GetAnimHierarchyFromClumpP7RpClump
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
