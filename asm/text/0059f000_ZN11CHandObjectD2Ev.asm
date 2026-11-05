.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CObjectD2Ev:near
public _ZN11CHandObjectD2Ev
.text segment byte public use32 'CODE'
_ZN11CHandObjectD2Ev:
jmp near ptr _ZN7CObjectD2Ev
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
