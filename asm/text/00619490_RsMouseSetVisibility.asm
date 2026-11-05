.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _psMouseSetVisibility:near
public _RsMouseSetVisibility
.text segment byte public use32 'CODE'
_RsMouseSetVisibility:
jmp near ptr _psMouseSetVisibility
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
