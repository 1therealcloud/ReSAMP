.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern timerDef:byte
public _ZN6CTimer23GetCyclesPerMillisecondEv
.text segment byte public use32 'CODE'
_ZN6CTimer23GetCyclesPerMillisecondEv:
mov eax, dword ptr ds:[timerDef]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
