.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _psPathGetSeparator:near
public _RsPathGetSeparator
.text segment byte public use32 'CODE'
_RsPathGetSeparator:
jmp near ptr _psPathGetSeparator
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
