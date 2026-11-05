.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _psPathnameCreate:near
public _RsPathnameCreate
.text segment byte public use32 'CODE'
_RsPathnameCreate:
jmp near ptr _psPathnameCreate
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
