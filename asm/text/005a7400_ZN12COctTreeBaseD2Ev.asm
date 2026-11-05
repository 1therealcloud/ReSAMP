.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8COctTree5emptyEv:near
extern _ZTV8COctTree:byte
public _ZN12COctTreeBaseD2Ev
.text segment byte public use32 'CODE'
_ZN12COctTreeBaseD2Ev:
mov dword ptr [ecx], offset _ZTV8COctTree
jmp near ptr _ZN8COctTree5emptyEv
db 090h,090h,090h,090h,090h
.text ends
end
