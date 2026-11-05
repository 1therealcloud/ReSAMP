.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _psPathnameDestroy:near
public _RsPathnameDestroy
.text segment byte public use32 'CODE'
_RsPathnameDestroy:
jmp near ptr _psPathnameDestroy
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
