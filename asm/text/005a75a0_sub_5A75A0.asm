.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8COctTree14RemoveChildrenEv:near
public _sub_5A75A0
.text segment byte public use32 'CODE'
_sub_5A75A0:
mov byte ptr [ecx + 8], 1
jmp near ptr _ZN8COctTree14RemoveChildrenEv
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
