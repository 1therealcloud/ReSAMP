.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _enableTimedebug:byte
public _ZN6CTimer8ShutdownEv
.text segment byte public use32 'CODE'
_ZN6CTimer8ShutdownEv:
mov byte ptr ds:[_enableTimedebug], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
