.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RpSkinAtomicGetHAnimHierarchy:near
public _sub_734A10
.text segment byte public use32 'CODE'
_sub_734A10:
jmp near ptr RpSkinAtomicGetHAnimHierarchy
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
