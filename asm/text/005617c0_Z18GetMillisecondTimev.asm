.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z7RsTimerv:near
public _Z18GetMillisecondTimev
.text segment byte public use32 'CODE'
_Z18GetMillisecondTimev:
call near ptr _Z7RsTimerv
xor edx, edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
