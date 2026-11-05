.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _psTerminate:near
public _RsTerminate
.text segment byte public use32 'CODE'
_RsTerminate:
jmp near ptr _psTerminate
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
