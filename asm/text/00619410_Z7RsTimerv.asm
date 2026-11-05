.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z7psTimerv:near
public _Z7RsTimerv
.text segment byte public use32 'CODE'
_Z7RsTimerv:
jmp near ptr _Z7psTimerv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
