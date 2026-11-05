.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CBaseModelInfo8ShutdownEv:near
public _ZN15CClumpModelInfo8ShutdownEv
.text segment byte public use32 'CODE'
_ZN15CClumpModelInfo8ShutdownEv:
jmp near ptr _ZN14CBaseModelInfo8ShutdownEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
