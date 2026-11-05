.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _psAlwaysOnTop:near
public _RsAlwaysOnTop
.text segment byte public use32 'CODE'
_RsAlwaysOnTop:
jmp near ptr _psAlwaysOnTop
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
